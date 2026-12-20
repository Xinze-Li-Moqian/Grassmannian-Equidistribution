module

public import Grassmannian.Paper.Theorem_1_3.Alternative.PeriodicDensity
public import Grassmannian.Dynamics.Flow.PeriodicRigidity

/-! # Local constancy from projected equidistribution -/

open MeasureTheory
@[expose] public noncomputable section

open Filter Set
open scoped Topology
namespace Grassmannian.PeriodicRigidity

variable {Y : Type*} [TopologicalSpace Y] {φ : Flow ℝ Y} {p : Y}
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- The input about support concerns every admissible limit. The function u
may come from a different admissible probability altogether. -/
theorem constant_from_base
    {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
    [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y] [T2Space Y] [CompactSpace M]
    [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]
    {R : C(Y,Y)} {π : C(Y,M)} {area : ProbabilityMeasure M} {K : Set Y}
    {γ : ℕ → φ.PeriodicTrajectory}
    (hi : Function.Involutive R) (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    (hp : ∀ y, π (R y) = π y) (hb : ProjectedEquidistributed γ π area)
    (hs : ∀ μ, IsAdmissible φ R π area μ → K ⊆ (μ : Measure Y).support)
    (e : FlowCoordinates φ p E) (hK : K ∈ 𝓝 p) (hret : RegularReturns e)
    {u : Y → ℂ} (hf : ContDiffAt ℝ 1 (u ∘ e.slice) 0)
    (hu : ∀ y ∈ K, ∀ t, φ t y ∈ K → u (φ t y) = u y) :
    ∃ W : Set Y, IsOpen W ∧ p ∈ W ∧ W ⊆ K ∧ ∀ y ∈ W, u y = u p := by
  have h := local_constancy e hK (periodic_dense hi hr hp hb hs) hret hf hu
  obtain ⟨W, hW, ho, hw⟩ := mem_nhds_iff.mp (inter_mem hK h)
  exact ⟨W, ho, hw, fun _ hy ↦ (hW hy).1, fun _ hy ↦ (hW hy).2⟩


end Grassmannian.PeriodicRigidity
