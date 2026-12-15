import Lean
import Lean.Replay

open Lean

/-- Recheck all locally compiled constants against just the upstream environment. -/
unsafe def main : IO Unit := do
  initSearchPath (← findSysroot)
  Lean.withImportModules #[{module := `Grassmannian}] {} fun env => do
    let mut imports : Array Import := #[]
    let mut seen : NameSet := {}
    let mut localDefs : Std.HashMap Name ConstantInfo := {}
    for m in env.header.moduleNames, data in env.header.moduleData do
      unless (`Grassmannian).isPrefixOf m do continue
      for imp in data.imports do
        if (`Grassmannian).isPrefixOf imp.module || seen.contains imp.module then continue
        imports := imports.push {module := imp.module}
        seen := seen.insert imp.module
      for n in data.constNames do
        let some idx := env.getModuleIdxFor? n | throw <| IO.userError s!"absent owner {n}"
        unless (`Grassmannian).isPrefixOf env.header.moduleNames[idx.toNat]! do continue
        let some ci := env.find? n | throw <| IO.userError s!"absent {n}"
        if ci.isUnsafe || ci.isPartial then
          IO.println s!"Skipped executable {n}"
          continue
        localDefs := localDefs.insert n ci
    IO.println s!"Replaying {localDefs.size} constants over {imports.size} upstream imports"
    Lean.withImportModules imports {} fun base => do
      for (n, _) in localDefs do
        if base.contains n then IO.println s!"Matching upstream lemma checked by Lean.Replay {n}"

      let checked ← base.toKernelEnv.replay localDefs
      for (n, _) in localDefs do
        if (checked.find? n).isNone then throw <| IO.userError s!"not replayed {n}"
      IO.println "Kernel replay passed."
