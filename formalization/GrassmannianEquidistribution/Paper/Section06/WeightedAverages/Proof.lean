module

public import GrassmannianEquidistribution.Paper.Equidistribution
public import TauCeti.Dynamics.Flow.PeriodBound
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics

/-!
# From individual convergence to the cumulative limit

Section 6, proof of `thm:main` on the interior of the no-conjugate-points
region. All return times below count the full traversal.
-/

@[expose] public section

open Filter MeasureTheory Finset Asymptotics
open scoped Topology

namespace GrassmannianEquidistribution

theorem tendsto_length_sum {ℓ : ℕ → ℝ} {c : ℝ} (hc : 0 < c) (h : ∀ j, c ≤ ℓ j) :
    Tendsto (fun n ↦ ∑ j ∈ range n, ℓ j) atTop atTop := by
  refine tendsto_atTop_mono (f := fun n : ℕ ↦ (n : ℝ) * c) (fun n ↦ ?_)
    (tendsto_natCast_atTop_atTop.atTop_mul_const hc)
  simpa using sum_le_sum (s := range n) (fun j _ ↦ h j)

theorem tendsto_weighted_averages {ℓ a : ℕ → ℝ} {L : ℝ}
    (hpos : ∀ j, 0 < ℓ j)
    (hdiv : Tendsto (fun n ↦ ∑ j ∈ range n, ℓ j) atTop atTop)
    (ha : Tendsto a atTop (𝓝 L)) :
    Tendsto (fun n ↦ (∑ j ∈ range (n + 1), ℓ j * a j) /
      (∑ j ∈ range (n + 1), ℓ j)) atTop (𝓝 L) := by
  have h : (fun j ↦ ℓ j * (a j - L)) =o[atTop] ℓ := by
    apply isLittleO_of_tendsto (fun j h ↦ ((hpos j).ne' h).elim)
    simpa only [mul_div_cancel_left₀ _ (hpos _).ne'] using tendsto_sub_nhds_zero_iff.mpr ha
  have he := ((h.sum_range (fun j ↦ (hpos j).le) hdiv).tendsto_div_nhds_zero).comp
    (tendsto_add_atTop_nat 1)
  rw [← tendsto_sub_nhds_zero_iff]
  apply he.congr
  intro n
  simp only [Function.comp_apply, mul_sub, sum_sub_distrib, ← sum_mul, sub_div]
  rw [mul_div_cancel_left₀ _ (sum_pos (fun j _ ↦ hpos j) (nonempty_range_iff.mpr
    (Nat.succ_ne_zero n))).ne']

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  [CompactSpace Z] [MeasurableSpace Y] [BorelSpace Y]
  [MeasurableSpace Z] [BorelSpace Z]

/-- The same sequence works for all continuous tests after projection. -/
theorem lengthEquidistributed_of_tendsto {η : ℕ → ProbabilityMeasure Y}
    {m : ProbabilityMeasure Y} {ℓ : ℕ → ℝ} (q : C(Y, Z))
    (hpos : ∀ j, 0 < ℓ j)
    (hdiv : Tendsto (fun n ↦ ∑ j ∈ range n, ℓ j) atTop atTop)
    (hη : Tendsto η atTop (𝓝 m)) :
    LengthEquidistributed ℓ (fun j ↦ (η j).map q) (m.map q) := by
  refine ⟨hpos, fun H ↦ tendsto_weighted_averages hpos hdiv ?_⟩
  exact ((ProbabilityMeasure.continuous_integral_continuousMap H).tendsto _).comp
    (ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous η m hη q.continuous)

omit [MeasurableSpace Y] [BorelSpace Y] in
/-- A uniform lower bound on all positive periods, including iterates,
implies divergence of the total length in the unit-speed case. -/
theorem tendsto_sum_period [T2Space Y] [CompactSpace Y] {φ : Flow ℝ Y} (h : ∀ y, ∃ t, φ t y ≠ y)
    (γ : ℕ → φ.PeriodicTrajectory) :
    Tendsto (fun n ↦ ∑ j ∈ range n, (γ j).period) atTop atTop := by
  obtain ⟨c, hc, hb⟩ := φ.exists_pos_period_le_closedOrbit h
  exact tendsto_length_sum hc fun j ↦ by
    simpa only [Flow.ClosedOrbit.period_mk] using hb (Flow.ClosedOrbit.mk (γ j))

end GrassmannianEquidistribution
