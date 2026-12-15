module

public import GrassmannianYangyang.Frozen.Hyperbolic.Frame
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import GrassmannianYangyang.Frozen.Hyperbolic.Potential
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.GromovProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Near case of the quantitative Morse tracking induction

This module proves the shallow (near) case of the forward Morse tracking
induction, following Sébastien Gouëzel's AFP entry `Morse_Gromov_Theorem`
(`Morse_Gromov_Theorem.thy`, `Morse_Gromov_theorem_aux1`, case 2.1, lines
1544–1612) and Gouëzel–Shchur, arXiv:1810.04579.

Retaining the `- dist (f s) (f t)` term from the Gromov product yields the
coefficient `L ^ 2 - 1 ≥ 0` on `dist (f s) (f t)`, giving the same potential
bound directly without splitting on `dist (f s) (f t) ≤ 12 * η`.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (MorseFrame QuasiGeodesicOn morsePotential)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- Step 1: Bound the distance between the two shallow image points via their
projections onto the connector. -/
private theorem dist_shallow_le {X : Type*} [MetricSpace X] {η C u l z r v s t : ℝ}
    {f p : ℝ → X} {H : Set X} {m : X}
    (hF : MorseFrame η u l z r v f p H m)
    (hs : s ∈ Icc u l) (ht : t ∈ Icc r v)
    (hsH : Metric.infDist (f s) H ≤ 55 * η + 4 * C)
    (htH : Metric.infDist (f t) H ≤ 55 * η + 4 * C) :
    dist (f s) (f t) ≤ 130 * η + 8 * C := by
  obtain ⟨hl, hr, _, hp, _, _, hpst, _⟩ := hF
  have hs_uv : s ∈ Icc u v := ⟨hs.1, hs.2.trans (hl.2.trans (hr.1.trans hr.2))⟩
  have ht_uv : t ∈ Icc u v := ⟨hl.1.trans (hl.2.trans (hr.1.trans ht.1)), ht.2⟩
  have hsp : dist (f s) (p s) ≤ 55 * η + 4 * C := (hp s hs_uv).2.le.trans hsH
  have hpt : dist (p t) (f t) ≤ 55 * η + 4 * C := by
    rw [dist_comm]
    exact (hp t ht_uv).2.le.trans htH
  have hpspt : dist (p s) (p t) ≤ 20 * η := hpst s t hs ht
  linarith [dist_triangle (f s) (p s) (f t), dist_triangle (p s) (p t) (f t)]

/-- Step 2 (quasi-geodesic estimate): Bound twice the Gromov product at the
shallow replacement pair in terms of `dist (f s) (f t)`. -/
private theorem two_mul_gromovProduct_shallow_le {X : Type*} [MetricSpace X]
    {L C u v s z t : ℝ} {f : ℝ → X}
    (hf : QuasiGeodesicOn u v L C f)
    (hs_uv : s ∈ Icc u v) (hz_uv : z ∈ Icc u v) (ht_uv : t ∈ Icc u v)
    (hsz : s ≤ z) (hzt : z ≤ t) :
    2 * Metric.gromovProduct (f z) (f s) (f t) ≤
      (L ^ 2 - 1) * dist (f s) (f t) + L ^ 2 * C + 2 * C := by
  obtain ⟨_, hL, _, hqg⟩ := hf
  have hL_pos : 0 < L := lt_of_lt_of_le zero_lt_one hL
  have hst : s ≤ t := hsz.trans hzt
  have hlow := (hqg s t hs_uv ht_uv).1
  rw [abs_of_nonpos (sub_nonpos.mpr hst), neg_sub] at hlow
  have hts : t - s ≤ L * (dist (f s) (f t) + C) := by
    have hdiv : (t - s) / L ≤ dist (f s) (f t) + C := by linarith
    have hmul := (div_le_iff₀ hL_pos).mp hdiv
    linarith [mul_comm (dist (f s) (f t) + C) L]
  have hLts : L * (t - s) ≤ L ^ 2 * (dist (f s) (f t) + C) := by
    have hmul := mul_le_mul_of_nonneg_left hts hL_pos.le
    linarith [sq L]
  have hup1 := (hqg s z hs_uv hz_uv).2
  rw [abs_of_nonpos (sub_nonpos.mpr hsz), neg_sub] at hup1
  have hup2 := (hqg z t hz_uv ht_uv).2
  rw [abs_of_nonpos (sub_nonpos.mpr hzt), neg_sub] at hup2
  rw [Metric.gromovProduct_eq, dist_comm (f z) (f s)]
  linarith

/-- Step 2 (potential correction): For a nonnegative span `v - u`, the
exponential term in `morsePotential` is nonnegative. -/
private theorem base_le_morsePotential {η L C u v : ℝ}
    (hη : 0 < η) (hL : 1 ≤ L) (huv : u ≤ v) :
    L ^ 2 * (83 * η + 11 * C / 2) - 2 * η ≤ morsePotential η L C (v - u) := by
  unfold morsePotential
  have hlog2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  have hL_pos : 0 < L := lt_of_lt_of_le zero_lt_one hL
  have hcoeff :
      0 ≤ 3200 * L ^ 2 * η * Real.exp (-(459 / 50 : ℝ) * Real.log 2) / Real.log 2 := by
    positivity
  have hrate : 0 ≤ 11 * Real.log 2 / (2000 * η * L) := by positivity
  have hexp_arg : -(11 * Real.log 2 / (2000 * η * L)) * (v - u) ≤ 0 := by
    rw [neg_mul]
    exact neg_nonpos.mpr (mul_nonneg hrate (sub_nonneg.mpr huv))
  have hfactor : 0 ≤ 1 - Real.exp (-(11 * Real.log 2 / (2000 * η * L)) * (v - u)) :=
    sub_nonneg.mpr (Real.exp_le_one_iff.mpr hexp_arg)
  linarith [mul_nonneg hcoeff hfactor]

/-- When both outer intervals of a `MorseFrame` contain points within
`55 * η + 4 * C` of the connector `H`, the endpoint Gromov product at `f z`
is bounded by `morsePotential η L C (v - u)`. -/
theorem morseNearCase {X : Type*} [MetricSpace X] {η L C u l z r v s t : ℝ}
    (hη : 0 < η) {f p : ℝ → X} {H : Set X} {m : X}
    (hf : QuasiGeodesicOn u v L C f) (hF : MorseFrame η u l z r v f p H m)
    (hs : s ∈ Icc u l) (ht : t ∈ Icc r v)
    (hsH : Metric.infDist (f s) H ≤ 55 * η + 4 * C)
    (htH : Metric.infDist (f t) H ≤ 55 * η + 4 * C) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v - u) := by
  have ⟨huv, hL, hC, _⟩ := hf
  have hsz : s ≤ z := hs.2.trans hF.1.2
  have hzt : z ≤ t := hF.2.1.1.trans ht.1
  have hs_uv : s ∈ Icc u v := ⟨hs.1, hsz.trans (hzt.trans ht.2)⟩
  have hz_uv : z ∈ Icc u v := ⟨hF.1.1.trans hF.1.2, hF.2.1.1.trans hF.2.1.2⟩
  have ht_uv : t ∈ Icc u v := ⟨hF.1.1.trans (hF.1.2.trans (hF.2.1.1.trans ht.1)), ht.2⟩
  have hdist : dist (f s) (f t) ≤ 130 * η + 8 * C := dist_shallow_le hF hs ht hsH htH
  have hprod := two_mul_gromovProduct_shallow_le hf hs_uv hz_uv ht_uv hsz hzt
  have hL2_sub : 0 ≤ L ^ 2 - 1 := sub_nonneg.mpr (one_le_pow₀ hL)
  have hsubst : (L ^ 2 - 1) * dist (f s) (f t) ≤ (L ^ 2 - 1) * (130 * η + 8 * C) :=
    mul_le_mul_of_nonneg_left hdist hL2_sub
  have hframe :
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η :=
    hF.2.2.2.2.2.2.2 s t hs ht
  have hgap : 0 ≤ 36 * L ^ 2 * η + 82 * η + 2 * L ^ 2 * C + 6 * C := by positivity
  have hbase :
      Metric.gromovProduct (f z) (f u) (f v) ≤ L ^ 2 * (83 * η + 11 * C / 2) - 2 * η := by
    linarith
  exact hbase.trans (base_le_morsePotential hη hL huv)

end GrassmannianYangyang.Library.Hyperbolic
