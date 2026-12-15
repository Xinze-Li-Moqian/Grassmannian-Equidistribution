module

public import GrassmannianYangyang.Frozen.Hyperbolic.ContinuousReplacement
public import GrassmannianYangyang.Frozen.Hyperbolic.ContinuousTracking
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Quantitative Morse tracking in a geodesic metric space

This is the reduction from general quasi-geodesics in Sébastien Gouëzel's AFP
`Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

private theorem shortEndpointTracking {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hc : SegmentMap c (f a) (f b))
    (hshort : dist (f a) (f b) ≤ 2 * C) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 4 * L^2 * C := by
  obtain ⟨hab, hL, hC, hq⟩ := hf
  have hLpos : 0 < L := lt_of_lt_of_le zero_lt_one hL
  have ha : a ∈ Icc a b := left_mem_Icc.mpr hab
  have hb : b ∈ Icc a b := right_mem_Icc.mpr hab
  have hspan : b - a ≤ 3 * L * C := by
    have hlow := (hq a b ha hb).1
    rw [abs_of_nonpos (sub_nonpos.mpr hab), neg_sub] at hlow
    have hdiv : (b - a) / L ≤ 3 * C := by linarith
    have hm := (div_le_iff₀ hLpos).mp hdiv
    nlinarith only [hm]
  have hLsq : 1 ≤ L^2 := by nlinarith only [hL, sq_nonneg (L - 1)]
  have hCLsq : C ≤ L^2 * C := by simpa only [one_mul] using mul_le_mul_of_nonneg_right hLsq hC
  have hzero : (0 : ℝ) ∈ Icc 0 (dist (f a) (f b)) := left_mem_Icc.mpr dist_nonneg
  refine Metric.hausdorffDist_le_of_mem_dist (by positivity) ?_ ?_
  · rintro _ ⟨t, ht, rfl⟩
    refine ⟨c 0, ⟨0, hzero, rfl⟩, ?_⟩
    rw [hc.1]
    have hupper := (hq t a ht ha).2
    rw [abs_of_nonneg (sub_nonneg.mpr ht.1)] at hupper
    have htspan : t - a ≤ 3 * L * C := by linarith only [ht.2, hspan]
    calc
      dist (f t) (f a) ≤ L * (t - a) + C := hupper
      _ ≤ L * (3 * L * C) + C :=
        add_le_add (mul_le_mul_of_nonneg_left htspan hLpos.le) le_rfl
      _ ≤ 4 * L^2 * C := by nlinarith only [hCLsq]
  · rintro _ ⟨t, ht, rfl⟩
    refine ⟨f a, ⟨a, ha, rfl⟩, ?_⟩
    rw [← hc.1, hc.2.2 t 0 ht hzero, sub_zero, abs_of_nonneg ht.1]
    exact ht.2.trans (hshort.trans (by nlinarith only [hC, hCLsq]))

private theorem segmentImage_bounded {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) :
    Bornology.IsBounded (c '' Icc 0 (dist x y)) := by
  refine (Metric.isBounded_closedBall (x := x) (r := dist x y)).subset ?_
  rintro _ ⟨t, ht, rfl⟩
  rw [Metric.mem_closedBall]
  calc
    dist (c t) x = t := by
      rw [← hc.1, hc.2.2 t 0 ht (left_mem_Icc.mpr dist_nonneg),
        sub_zero, abs_of_nonneg ht.1]
    _ ≤ dist x y := ht.2

/-- Quantitative tracking of an interval quasi-geodesic by its supplied segment. -/
theorem geodesicMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92 * L^2 * (C+δ) := by
  have hab := hf.1
  have hL := hf.2.1
  have hC := hf.2.2.1
  have hLsq : 1 ≤ L^2 := by nlinarith only [hL, sq_nonneg (L - 1)]
  have hCLsq : C ≤ L^2 * C := by simpa only [one_mul] using mul_le_mul_of_nonneg_right hLsq hC
  have hCnonneg : 0 ≤ L^2 * C := mul_nonneg (sq_nonneg L) hC
  have hδnonneg : 0 ≤ L^2 * δ := mul_nonneg (sq_nonneg L) hδ.1
  by_cases hs : dist (f a) (f b) ≤ 2 * C
  · exact (shortEndpointTracking hf hc hs).trans (by nlinarith only [hCnonneg, hδnonneg])
  · obtain ⟨g, hgcont, hga, hgb, _, hg, _, hclose⟩ :=
      continuousReplacement hX hf (le_of_lt (lt_of_not_ge hs))
    have hgseg : SegmentMap c (g a) (g b) := by simpa only [hga, hgb] using hc
    have htrack := continuousMorseTracking hδ hX hg hgcont hgseg
    rw [hga, hgb] at htrack
    have hgne : (g '' Icc a b).Nonempty := ⟨g a, ⟨a, left_mem_Icc.mpr hab, rfl⟩⟩
    have hcne : (c '' Icc 0 (dist (f a) (f b))).Nonempty :=
      ⟨c 0, ⟨0, left_mem_Icc.mpr dist_nonneg, rfl⟩⟩
    have hgbd := (isCompact_Icc.image_of_continuousOn hgcont).isBounded
    have hfin := Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded hgne hcne hgbd
      (segmentImage_bounded hc)
    exact (Metric.hausdorffDist_triangle' hfin).trans
      ((add_le_add hclose htrack).trans (by nlinarith only [hCLsq, hCnonneg]))

end GrassmannianYangyang.Hyperbolic.Provider
