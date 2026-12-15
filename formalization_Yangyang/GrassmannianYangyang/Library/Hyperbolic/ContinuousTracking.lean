module

public import GrassmannianYangyang.Frozen.Hyperbolic.ForwardTracking
public import GrassmannianYangyang.Frozen.Hyperbolic.ReverseTracking
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Hausdorff tracking for continuous quasi-geodesics

The proof follows Morse_Gromov_theorem_aux2 in Sébastien Gouëzel's AFP
`Morse_Gromov_Theorem` development for Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- The two directed continuous tracking estimates give the Hausdorff bound. -/
theorem continuousMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤
      L ^ 2 * (11 * C / 2 + 92 * δ) := by
  have hL := hf.2.1
  have hC := hf.2.2.1
  have hδ₀ := hδ.1
  have hLpos : 0 < L := lt_of_lt_of_le zero_lt_one hL
  let D := L ^ 2 * (11 * C / 2 + 91 * δ)
  have hD : 0 ≤ D := by dsimp [D]; positivity
  have hnear (t : ℝ) (ht : t ∈ Icc a b) :
      Metric.infDist (f t) (c '' Icc 0 (dist (f a) (f b))) ≤ D := by
    by_contra h
    let r := Metric.infDist (f t) (c '' Icc 0 (dist (f a) (f b)))
    have hr : D < r := lt_of_not_ge h
    let η := δ + (r - D) / (182 * L ^ 2)
    have hη : δ < η := by
      exact lt_add_of_pos_right _ (div_pos (sub_pos.mpr hr) (by positivity))
    have hforward := continuousForwardTracking hδ hX hη hf hcont hc ht
    have hcalc : L ^ 2 * (11 * C / 2 + 91 * η) = (D + r) / 2 := by
      dsimp [η, D]
      field_simp [ne_of_gt hLpos]
      ring
    rw [hcalc] at hforward
    change r ≤ (D + r) / 2 at hforward
    linarith only [hr, hforward]
  have hreverse := continuousReverseTracking hδ hD hf.1 hcont hc hnear
  have hLsq : 1 ≤ L ^ 2 := by nlinarith only [hL, sq_nonneg (L - 1)]
  have hδle : δ ≤ L ^ 2 * δ := by
    simpa only [one_mul] using mul_le_mul_of_nonneg_right hLsq hδ₀
  have hbound : D + δ ≤ L ^ 2 * (11 * C / 2 + 92 * δ) := by
    dsimp [D]
    nlinarith only [hδle]
  refine Metric.hausdorffDist_le_of_infDist (by positivity) ?_
    (fun x hx => (hreverse x hx).trans hbound)
  rintro _ ⟨t, ht, rfl⟩
  exact (hnear t ht).trans ((le_add_of_nonneg_right hδ₀).trans hbound)

end GrassmannianYangyang.Hyperbolic.Provider
