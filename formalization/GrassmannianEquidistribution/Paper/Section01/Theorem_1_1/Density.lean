module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Projected
import Mathlib.Topology.UrysohnsLemma
import Mathlib.MeasureTheory.Measure.OpenPos

/-!
# Full support and density of the line lifts in `thm:main`
-/

@[expose] public section

open Filter Set MeasureTheory
open scoped Topology

namespace GrassmannianEquidistribution

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  [MeasurableSpace Z] [BorelSpace Z] [CompactSpace Z] [T2Space Z]
  {φ : Flow ℝ Y} {γ : ℕ → φ.PeriodicTrajectory} {q : C(Y, Z)}

/-- The actual projected trajectories in the given sequence are dense. -/
theorem ProjectedEquidistributed.dense {target : ProbabilityMeasure Z}
    [Measure.IsOpenPosMeasure (target : Measure Z)]
    (h : ProjectedEquidistributed γ q target) :
    Dense (⋃ j, q '' φ.orbit (γ j).point) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨H, h0, h1, hI⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl
    (isClosed_singleton (x := x)) (by simpa using hx)
  have hx' : H x ≠ 0 := by
    rw [show H x = 1 from h1 (mem_singleton x)]
    exact one_ne_zero
  have hp : 0 < ∫ z, H z ∂(target : Measure Z) :=
    integral_pos_of_integrable_nonneg_ne_zero H.continuous
      (H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (fun z ↦ (hI z).1) hx'
  by_contra hn
  have he (j : ℕ) (t : ℝ) : H (q (φ t (γ j).point)) = 0 := by
    apply h0
    intro hm
    exact hn ⟨_, hm, mem_iUnion.mpr ⟨j, _, (φ.mem_orbit_iff).mpr ⟨t, rfl⟩, rfl⟩⟩
  have hh := h H
  simp only [he, intervalIntegral.integral_zero, Finset.sum_const_zero, zero_div] at hh
  exact hp.ne (tendsto_nhds_unique tendsto_const_nhds hh)

theorem ProjectedEquidistributed.dense_of_surjective [MeasurableSpace Y] [BorelSpace Y]
    {m : ProbabilityMeasure Y} [Measure.IsOpenPosMeasure (m : Measure Y)]
    (h : ProjectedEquidistributed γ q (m.map q)) (hs : Function.Surjective q) :
    Dense (⋃ j, q '' φ.orbit (γ j).point) := by
  let : Measure.IsOpenPosMeasure (m.map q : Measure Z) :=
    q.continuous.isOpenPosMeasure_map hs
  exact h.dense

end GrassmannianEquidistribution
