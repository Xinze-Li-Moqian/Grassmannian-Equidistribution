module

public import GrassmannianEquidistribution.Paper.Admissible
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Cumulative
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Orbital
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# Uniqueness implies equidistribution, second assertion of `thm:rigidity`

Only the projected averages are assumed to converge. We take cluster
points on the unit bundle before using the unoriented quotient.
-/

@[expose] public section

open Filter MeasureTheory Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {Y M : Type*} [TopologicalSpace Y] [TopologicalSpace M]
  [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M]
  [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]

theorem invariant_of_mapClusterPt {μ : ProbabilityMeasure Y} {η : ℕ → ProbabilityMeasure Y}
    (hμ : MapClusterPt μ atTop η) {f : Y → Y} (hf : Continuous f)
    (h : ∀ j, (η j).map f = η j) : μ.map f = μ := by
  have hc : IsClosed {ν : ProbabilityMeasure Y | ν.map f = ν} :=
    isClosed_eq (ProbabilityMeasure.continuous_map hf) continuous_id
  by_contra hn
  exact (hμ.frequently (hc.isOpen_compl.mem_nhds hn)) (Eventually.of_forall fun j hn ↦ hn (h j))

variable {φ : Flow ℝ Y} {R : C(Y, Y)} {π : C(Y, M)}
  {m : ProbabilityMeasure Y} {area : ProbabilityMeasure M}

theorem admissible_of_mapClusterPt {μ : ProbabilityMeasure Y} {η : ℕ → ProbabilityMeasure Y}
    (hμ : MapClusterPt μ atTop η)
    (hf : ∀ t j, (η j).map (φ t) = η j)
    (hr : ∀ j, (η j).map R = η j)
    (hp : Tendsto (fun j ↦ (η j).map π) atTop (𝓝 area)) :
    IsAdmissible φ R π area μ := by
  refine ⟨fun t ↦ invariant_of_mapClusterPt hμ (φ.continuous_toFun t) (hf t),
    invariant_of_mapClusterPt hμ R.continuous hr, ?_⟩
  have hc := hμ.continuousAt_comp (ProbabilityMeasure.continuous_map π.continuous).continuousAt
  exact eq_of_nhds_neBot (hc.clusterPt.mono hp)

variable [CompactSpace Y] [T2Space Y]

theorem tendsto_of_unique_admissible
    (hu : admissibleProbabilities φ R π area = {m}) {η : ℕ → ProbabilityMeasure Y}
    (hf : ∀ t j, (η j).map (φ t) = η j)
    (hr : ∀ j, (η j).map R = η j)
    (hp : Tendsto (fun j ↦ (η j).map π) atTop (𝓝 area)) :
    Tendsto η atTop (𝓝 m) := by
  apply tendsto_nhds_of_unique_mapClusterPt
  intro μ hμ
  rw [← mem_singleton_iff, ← hu]
  exact admissible_of_mapClusterPt hμ hf hr hp

theorem cumulative_tendsto_of_unique_admissible [CompactSpace M]
    (hu : admissibleProbabilities φ R π area = {m})
    (hi : Function.Involutive R) (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    (γ : ℕ → φ.PeriodicTrajectory)
    (hb : LengthEquidistributed (fun j ↦ (γ j).period)
      (fun j ↦ (symmetrizedOrbit R (γ j)).map π) area) :
    Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit R (γ j)))
      atTop (𝓝 m) := by
  refine tendsto_of_unique_admissible hu (fun t ↦ cumulative_invariant _ _
    (φ.continuous_toFun t).measurable (fun j ↦ symmetrizedOrbit_flow R (γ j) hr t))
    (cumulative_invariant _ _ R.continuous.measurable
      (fun j ↦ symmetrizedOrbit_reversal R (γ j) hi)) ?_
  simp_rw [map_cumulative _ _ _ π.continuous.measurable]
  exact (lengthEquidistributed_iff _ _).mp hb

end GrassmannianEquidistribution
