module

public import Grassmannian.Paper.Preliminaries.AdmissibleLimits

/-! # Periodic density from a single projected sequence -/

@[expose] public section

open MeasureTheory Filter Set
open scoped Topology
namespace Grassmannian.PeriodicRigidity

variable {Y : Type*} [TopologicalSpace Y] {φ : Flow ℝ Y}

section Density
variable {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y] [T2Space Y] [CompactSpace M]
  [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]
  {R : C(Y,Y)} {π : C(Y,M)} {area : ProbabilityMeasure M}
  {γ : ℕ → φ.PeriodicTrajectory} {K : Set Y}

/-- Base equidistribution and support inclusion give periodic vectors near
every point of K, without assuming equidistribution in the bundle. -/
theorem periodic_dense
    (hi : Function.Involutive R) (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    (hp : ∀ y, π (R y) = π y) (hb : ProjectedEquidistributed γ π area)
    (hs : ∀ μ, IsAdmissible φ R π area μ → K ⊆ (μ : Measure Y).support) :
    K ⊆ closure {y | ∃ t : ℝ, 0 < t ∧ φ t y = y} := by
  obtain ⟨μ, hμ, hc⟩ := exists_admissible_cluster hi hr hp hb
  intro z hz
  rw [mem_closure_iff]
  intro U ho hu
  obtain ⟨j, t, hj⟩ := orbit_hits_open_of_cluster_support hc ho hu (hs μ hμ hz)
  let y := φ t (γ j).point
  have hy : φ (γ j).period y = y := by
    dsimp [y]
    rw [← φ.map_add, add_comm, φ.map_add, (γ j).apply_period]
  rcases hj with h|h
  · exact ⟨y, h, (γ j).period, (γ j).period_pos, hy⟩
  · refine ⟨R y, h, (γ j).period, (γ j).period_pos, ?_⟩
    rw [hr]
    congr 1
    exact (congrArg (φ (-(γ j).period)) hy.symm).trans (by
      rw [← φ.map_add, neg_add_cancel, φ.map_zero_apply])
end Density


end Grassmannian.PeriodicRigidity
