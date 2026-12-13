module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.WeakLimits
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Projected

/-!
# The implication in `thm:rigidity` for each fixed metric
-/

@[expose] public section

open Filter MeasureTheory
open scoped Topology

namespace GrassmannianEquidistribution

variable {Y M Z : Type*} [TopologicalSpace Y] [TopologicalSpace M] [TopologicalSpace Z]
  [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M]
  [MeasurableSpace Z] [BorelSpace Z] [CompactSpace Y] [T2Space Y]
  [CompactSpace M] [CompactSpace Z]
  [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]
  {φ : Flow ℝ Y} {R : C(Y, Y)} {π : C(Y, M)} {q : C(Y, Z)}
  {m : ProbabilityMeasure Y} {area : ProbabilityMeasure M}

/-- Uniqueness on the unit bundle upgrades *every* base-equidistributed
sequence, with no reordering, extraction or change of multiplicities. -/
theorem projectedEquidistributed_of_unique_admissible
    (hu : admissibleProbabilities φ R π area = {m})
    (hi : Function.Involutive R) (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    (hp : ∀ y, π (R y) = π y) (hq : ∀ y, q (R y) = q y)
    (γ : ℕ → φ.PeriodicTrajectory) (hb : ProjectedEquidistributed γ π area) :
    ProjectedEquidistributed γ q (m.map q) := by
  have ht := cumulative_tendsto_of_unique_admissible hu hi hr γ
    ((projectedEquidistributed_iff γ R π hp area).mp hb)
  rw [projectedEquidistributed_iff γ R q hq, lengthEquidistributed_iff
    (fun j ↦ (γ j).period_pos)]
  have ht' := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht q.continuous
  simp_rw [map_cumulative _ _ _ q.continuous.measurable] at ht'
  exact ht'

end GrassmannianEquidistribution
