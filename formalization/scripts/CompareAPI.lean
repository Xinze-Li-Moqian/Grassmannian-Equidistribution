import Lean

/-!
# Check the migration against a built copy of the old package

Run from the new package using the same toolchain. Pass the old package
directory and its verification/source-declarations.tsv file. Read the full
objects of the old modules directly. Do not import an old module into the new
package. All user declarations, including private ones, are paired by name.
For structures we also compare the constructor and the projections.
-/

open Lean System

def objectData (path : FilePath) : IO ModuleData := do
  let mut paths := #[path]
  for level in [OLeanLevel.server, OLeanLevel.private] do
    let p := level.adjustFileName path
    if ← p.pathExists then paths := paths.push p
  let parts ← readModuleDataParts paths
  if h : parts.size = 0 then throw <| IO.userError s!"no data in {path}" else
  return parts[parts.size-1].1

def readBaseline (dir : FilePath) : IO (NameMap ConstantInfo) := do
  let mut ret := {}
  for file in (← (dir / ".lake/build/lib/lean/GrassmannianEquidistribution").walkDir) do
    if file.extension != some "olean" then continue
    let data ← objectData file
    for n in data.constNames, c in data.constants do
      ret := ret.insert n c
  return ret

def params : Expr → List BinderInfo
  | .forallE _ _ b bi => bi :: params b
  | _ => []

def compare (env : Environment) (a : ConstantInfo) (b : ConstantInfo)
    (names : NameMap Name) : IO Bool := do
  if a.levelParams.length != b.levelParams.length || params a.type != params b.type then
    IO.println s!"parameter mismatch {a.name}"
    return false
  let convert := fun e : Expr =>
    let e := e.instantiateLevelParams a.levelParams (b.levelParams.map mkLevelParam)
    e.replace fun s => match s with
      | .const n ls => if isPrivateName n then
          (names.find? (privateToUserName n)).map (fun k => mkConst k ls) else none
      | _ => none
  let same := fun e f => e == f || Kernel.isDefEqGuarded env {} e f
  if !same (convert a.type) b.type then
    IO.println s!"type mismatch {a.name}"
    return false
  match a, b with
  | .defnInfo v, .defnInfo w =>
    if !same (convert v.value) w.value then
      IO.println s!"definition mismatch {a.name}"
      return false
  | .inductInfo v, .inductInfo w =>
    if v.ctors != w.ctors || v.numParams != w.numParams || v.numIndices != w.numIndices then
      IO.println s!"structure mismatch {a.name}"
      return false
  | .thmInfo _, .thmInfo _ | .ctorInfo _, .ctorInfo _ => pure ()
  | _, _ =>
    IO.println s!"declaration kind mismatch {a.name}"
    return false
  return true

def main (args : List String) : IO UInt32 := do
  let [dir, inventory] := args | throw <| IO.userError "expected old package and source inventory"
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `GrassmannianEquidistribution}] {}
  let old ← readBaseline dir
  let mut names : NameMap Name := {}
  for m in env.header.moduleNames, d in env.header.moduleData do
    if (`GrassmannianEquidistribution).isPrefixOf m then
      for n in d.constNames do
        names := names.insert (privateToUserName n) n
  let mut count := 0
  let mut extra := 0
  let mut failed := 0
  for line in (← IO.FS.lines inventory) do
    let [_, k, raw, _] := line.splitOn "\t" | throw <| IO.userError "bad inventory row"
    let n := raw.toName
    let some v := old.find? n | throw <| IO.userError s!"no baseline declaration {n}"
    let some newName := names.find? (privateToUserName n) | throw <| IO.userError s!"name lost {n}"
    let some w := env.find? newName | throw <| IO.userError s!"new declaration missing {newName}"
    count := count + 1
    unless ← compare env v w names do failed := failed+1
    if k == "structure" then
      for (p, c) in old do
        if n.isPrefixOf p && (c.isCtor || (env.getProjectionFnInfo? p).isSome) then
          let some d := env.find? p | throw <| IO.userError s!"missing constructor or projection {p}"
          extra := extra + 1
          unless ← compare env c d names do failed := failed+1
  IO.println s!"{count} declarations, {extra} constructors/projections, {failed} mismatches"
  return if failed == 0 && count > 0 then 0 else 1
