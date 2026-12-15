import Lean
import Grassmannian
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Paper.Theorem_1_4.Lemma_6_1.MarkedLength
import Grassmannian.Dynamics.Contact.ContactReturn
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Proof
import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.Proof
import Grassmannian.Geometry.Jacobi.ThreeTimes

/-!
Import the built library without project-local changes to the environment.
Write all its declarations and the upstream constants reached from them.
The three dependency columns record types, values and inductive links separately.
-/

#check @Grassmannian.theorem11
#check @Grassmannian.corollary12
#check @Grassmannian.theorem13
#check @Grassmannian.theorem14
#print axioms Grassmannian.theorem11
#print axioms Grassmannian.corollary12
#print axioms Grassmannian.theorem13
#print axioms Grassmannian.theorem14
#print axioms Grassmannian.Surfaces.conjugate_fraction
#print axioms Grassmannian.Surfaces.Dynamics.symplecticReturn
#print axioms Grassmannian.Surfaces.indexCriterion
#print axioms Grassmannian.Fundamental.three_times
#print axioms Grassmannian.smooth_dualMode
#print axioms Grassmannian.hasSum_dualMode
#print axioms Grassmannian.hasDerivAt_markedLength

open Lean
set_option maxHeartbeats 0

private def ownCode (m : Name) : Bool :=
  (`Grassmannian).isPrefixOf m

private def kindOf : ConstantInfo → String
  | .thmInfo _ => "thm"
  | .defnInfo _ => "def"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "ctor"
  | .recInfo _ => "rec"
  | .opaqueInfo _ => "opaque"
  | .axiomInfo _ => "axiom"
  | .quotInfo _ => "quot"

private def cleanName (n : Name) : String :=
  ((n.toString.replace "\t" "\\t").replace "\n" "\\n").replace "\r" "\\r"

run_cmd do
  let env ← getEnv
  let some dest ← IO.getEnv "GE_GRAPH" | return
  let h ← IO.FS.Handle.mk dest .write
  let mut todo : Array Name := #[]
  let mut ids : Std.HashMap Name Nat := {}
  for m in env.header.moduleNames, data in env.header.moduleData do
    unless ownCode m do continue
    for n in data.constNames do
      unless ids.contains n do
        ids := ids.insert n todo.size
        todo := todo.push n
  let mut i := 0
  h.putStrLn "id\tname\tmodule\tkind\tisInstance\tisClass\ttypeNodes\tbodyNodes\ttype\tvalue\tstructural"
  while i < todo.size do
    let n := todo[i]!
    let some ci := env.find? n | throwError "missing constant {n}"
    let owner := match env.getModuleIdxFor? n with
      | some j => env.header.moduleNames[j.toNat]!
      | none => .anonymous
    let v := ci.value? (allowOpaque := true)
    let tdeps := ci.type.getUsedConstants
    let vdeps := match v with | some e => e.getUsedConstants | none => #[]
    let misc : Array Name := match ci with
      | .inductInfo d => d.ctors.toArray
      | .recInfo d => d.all.toArray
      | _ => #[]
    let mut cols := #[]
    for deps in #[tdeps, vdeps, misc] do
      let mut ns := #[]
      for k in deps do
        if !ids.contains k then
          ids := ids.insert k todo.size
          todo := todo.push k
        ns := ns.push (toString ids[k]!)
      cols := cols.push (String.intercalate "," ns.toList)
    let tn ← ci.type.numObjs
    let bn ← match v with | some e => e.numObjs | none => pure 0
    let inst := if Meta.isInstanceCore env n then "1" else "0"
    let cls := if isClass env n then "1" else "0"
    h.putStrLn (String.intercalate "\t" ([toString i, cleanName n, cleanName owner, kindOf ci,
      inst, cls, toString tn, toString bn] ++ cols.toList))
    i := i+1
  h.flush
  IO.println s!"{i} declarations, including upstream constants"
