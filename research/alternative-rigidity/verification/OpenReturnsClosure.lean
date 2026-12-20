import Lean
import Grassmannian.Dynamics.Flow.NondegenerateContinuation
import Grassmannian.Paper.Theorem_1_3.Alternative.OpenReturns

open Lean

-- The final two statements show precisely the period and topology requirements.
#check Grassmannian.Surfaces.Alternative.nondegenerateReturn_persists
#check Grassmannian.Surfaces.Alternative.isOpen_nondegenerateVectors
#print axioms Grassmannian.Planar.no_one_iff_invertible
#print axioms Grassmannian.EmbeddedFlow.section_of_flowCoordinates
#print axioms Grassmannian.EmbeddedFlow.SectionFamily.continue_nondegenerate
#print axioms Grassmannian.Surfaces.Alternative.radial_comp
#print axioms Grassmannian.Surfaces.Alternative.nondegenerateReturn_persists
#print axioms Grassmannian.Surfaces.Alternative.isOpen_nondegenerateVectors

private def roots : Array Name := #[
  `Grassmannian.Planar.no_one_iff_invertible,
  `Grassmannian.EmbeddedFlow.section_of_flowCoordinates,
  `Grassmannian.EmbeddedFlow.SectionFamily.continue_nondegenerate,
  `Grassmannian.Surfaces.Alternative.radial_comp,
  `Grassmannian.Surfaces.Alternative.nondegenerateReturn_persists,
  `Grassmannian.Surfaces.Alternative.isOpen_nondegenerateVectors]

private def ownCode (env : Environment) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | some j => (`Grassmannian).isPrefixOf env.header.moduleNames[j.toNat]!
  | none => false

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  for root in roots do
    let mut seen : Std.HashSet Name := {}
    let mut todo := #[root]
    let mut i := 0
    let mut matched : Array String := #[]
    seen := seen.insert root
    while i < todo.size do
      let n := todo[i]!
      i := i+1
      let some ci := env.find? n | throwError "missing constant {n}"
      let m := match env.getModuleIdxFor? n with
        | some j => env.header.moduleNames[j.toNat]!.toString
        | none => "?"
      if m.startsWith "Grassmannian.External." ||
        m.startsWith "Grassmannian.Paper.Theorem_1_3.Lemma_4" ||
        m.startsWith "Grassmannian.Paper.Theorem_1_3.Proposition_4" ||
        m.startsWith "Grassmannian.Dynamics.StableManifold." ||
        m.startsWith "Grassmannian.Dynamics.Hyperbolicity." ||
        n.toString.contains "Homoclinic" || n.toString.contains "Saddle" then
        matched := matched.push n.toString
      let valdeps := match ci.value? (allowOpaque := true) with
        | some e => e.getUsedConstants
        | none => #[]
      let misc : Array Name := match ci with
        | .inductInfo d => d.ctors.toArray
        | .recInfo d => d.all.toArray
        | _ => #[]
      for ns in #[ci.type.getUsedConstants, valdeps, misc] do
        for k in ns do
          unless seen.contains k || !(ownCode env k) do
            seen := seen.insert k
            todo := todo.push k
    IO.println s!"ROOT {root} | project declarations {seen.size} | monitored declarations {matched.size}"
    for n in matched do
      IO.println s!"  {n}"
