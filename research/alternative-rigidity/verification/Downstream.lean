import Lean
import Grassmannian.Paper.Theorem_1_1.Proof
import Grassmannian.Paper.Theorem_1_2.Proof
import Grassmannian.Paper.Theorem_1_3.Alternative.Proof
import Grassmannian.Paper.Theorem_1_4.Proof
import Grassmannian.Paper.Preliminaries.GenericBase
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate

/-! A downstream substitution test outside the paper library.
All four original proofs remain unchanged. -/

open Grassmannian Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace RigidityCheck

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

theorem assemble11
    (hb : ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.base g.areaProbability) (hi : Target14 B M) : Target11 B M :=
  assemble Surfaces.closedNoConjugate hb theorem13_alternative hi

theorem downstream11 : Target11 B M := assemble11 Surfaces.genericBase theorem14

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
theorem downstream12 : Target12 B M := by
  let _ : SecondCountableTopology M := ChartedSpace.secondCountable_of_sigmaCompact B M
  let _ : MeasurableSpace M := borel M
  let _ : BorelSpace M := ⟨rfl⟩
  exact close_of_tangent (downstream11 (B := B) (M := M))

end RigidityCheck

#print axioms RigidityCheck.assemble11
#print axioms RigidityCheck.downstream11
#print axioms RigidityCheck.downstream12

open Lean Meta Elab Command

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  for (root,old) in #[(`RigidityCheck.downstream11, `Grassmannian.theorem11),
                       (`RigidityCheck.downstream12, `Grassmannian.corollary12)] do
    let some t := env.find? old | throwError "missing {old}"
    let some s := env.find? root | throwError "missing {root}"
    liftTermElabM do
      unless ← isDefEq t.type (s.instantiateTypeLevelParams (t.levelParams.map Level.param)) do
        throwError "type mismatch {root}"
    let mut todo := #[root]
    let mut visited : Std.HashSet Name := {}
    let mut i := 0
    let mut direct := #[]
    while i < todo.size do
      let n := todo[i]!
      i := i+1
      if visited.contains n then continue
      visited := visited.insert n
      let some ci := env.find? n | throwError "missing {n}"
      if ci.isUnsafe || ci.isPartial then throwError "unsafe or partial dependency {n}"
      if [`Grassmannian.theorem11, `Grassmannian.corollary12, `Grassmannian.theorem13].contains n then
        throwError "original entry reached {n}"
      if let .axiomInfo _ := ci then
        unless [`propext, `Classical.choice, `Quot.sound, `sorryAx].contains n do
          throwError "unexpected axiom {n}"
      let deps := ci.getUsedConstantsAsSet
      if deps.contains `sorryAx then direct := direct.push n
      for d in deps do
        if !visited.contains d then todo := todo.push d
      match ci with
      | .inductInfo d => todo := todo ++ d.all.toArray ++ d.ctors.toArray
      | .ctorInfo d => todo := todo.push d.induct
      | .recInfo d => todo := todo ++ d.all.toArray
      | _ => pure ()
    unless visited.contains `Grassmannian.theorem13_alternative do
      throwError "new proof missing"
    unless direct.size == 2 && direct.contains `Grassmannian.Surfaces.externalLiStaffa &&
        direct.contains `Grassmannian.Surfaces.externalBonahon do
      throwError "unexpected direct admissions {direct}"
    IO.println s!"PASS. {root}, same type as {old}, direct admissions {direct}"
