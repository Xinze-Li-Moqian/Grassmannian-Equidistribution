module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Lipschitz
import GrassmannianYangyang.Frozen.Hyperbolic.ReplacementInterpolation
import GrassmannianYangyang.Frozen.Hyperbolic.ReplacementLower
import GrassmannianYangyang.Frozen.Hyperbolic.ReplacementMesh
import GrassmannianYangyang.Frozen.Hyperbolic.ReplacementUpper
import Mathlib.Tactic.Linarith

/-!
# Lipschitz replacement of a quasi-geodesic

Following Sébastien Gouëzel's AFP theory Isometries.thy,
`quasi_geodesic_made_lipschitz`, in the proof of Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

section

variable {X : Type*} [MetricSpace X] {a b L C : ℝ} {f g : ℝ → X}

/-- On a short interval the nearer endpoint witnesses both image inclusions. -/
private lemma shortImages (hf : QuasiGeodesicOn a b L C f)
    (hshort : b - a ≤ 2 * (C / L)) (ha : g a = f a) (hb : g b = f b)
    (hspeed : ∀ s t, s ∈ Icc a b → t ∈ Icc a b → dist (g s) (g t) ≤ 2 * L * |s - t|) :
    (∀ t ∈ Icc a b, dist (f t) (g t) ≤ 4 * C) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2 * C := by
  have hL : 0 < L := lt_of_lt_of_le zero_lt_one hf.2.1
  have near : ∀ t ∈ Icc a b, ∃ x ∈ f '' Icc a b, x ∈ g '' Icc a b ∧
      dist (f t) x ≤ 2 * C ∧ dist (g t) x ≤ 2 * C := by
    intro t ht
    obtain ⟨u, hu, he, hd⟩ : ∃ u ∈ Icc a b, g u = f u ∧ |t - u| ≤ C / L := by
      rcases le_total (t - a) (C / L) with h | h
      · exact ⟨a, left_mem_Icc.mpr hf.1, ha, by rwa [abs_of_nonneg (sub_nonneg.mpr ht.1)]⟩
      · refine ⟨b, right_mem_Icc.mpr hf.1, hb, ?_⟩
        rw [abs_of_nonpos (sub_nonpos.mpr ht.2)]
        linarith
    have hmul := (le_div_iff₀' hL).mp hd
    refine ⟨f u, ⟨u, hu, rfl⟩, ⟨u, hu, he⟩, ?_, ?_⟩
    · linarith [(hf.2.2.2 t u ht hu).2]
    · rw [← he]
      linarith [hspeed t u ht hu]
  constructor
  · intro t ht
    obtain ⟨x, _, _, h1, h2⟩ := near t ht
    linarith [dist_triangle_right (f t) (g t) x]
  · refine Metric.hausdorffDist_le_of_mem_dist (by linarith [hf.2.2.1]) ?_ ?_
    · rintro _ ⟨t, ht, rfl⟩
      obtain ⟨x, _, hx, h, _⟩ := near t ht
      exact ⟨x, hx, h⟩
    · rintro _ ⟨t, ht, rfl⟩
      obtain ⟨x, hx, _, _, h⟩ := near t ht
      exact ⟨x, hx, h⟩

/-- On a single short cell the scaled parameter gap is at most twice the error. -/
private lemma shortQuasi (hf : QuasiGeodesicOn a b L C f)
    (hshort : b - a ≤ 2 * (C / L))
    (hspeed : ∀ s t, s ∈ Icc a b → t ∈ Icc a b → dist (g s) (g t) ≤ 2 * L * |s - t|) :
    QuasiGeodesicOn a b L (4 * C) g := by
  have hC := hf.2.2.1
  have hL : 0 < L := lt_of_lt_of_le zero_lt_one hf.2.1
  refine ⟨hf.1, hf.2.1, by linarith, ?_⟩
  intro s t hs ht
  have hgap : |s - t| ≤ b - a := by
    exact abs_le.mpr ⟨by linarith [hs.1, ht.2], by linarith [hs.2, ht.1]⟩
  have hscaled : L * |s - t| ≤ 2 * C := by
    apply (le_div_iff₀' hL).mp
    rw [mul_div_assoc]
    exact hgap.trans hshort
  constructor
  · have hdiv := div_le_self (abs_nonneg (s - t)) hf.2.1
    have hmul := le_mul_of_one_le_left (abs_nonneg (s - t)) hf.2.1
    linarith [dist_nonneg (x := g s) (y := g t)]
  · linarith [hspeed s t hs ht]

end

/-- The conclusion with image loss 2C is separate from the pointwise loss 4C. -/
theorem continuousReplacement {X : Type*} [MetricSpace X] (hX : HasSegments X)
    {a b L C : ℝ} {f : ℝ → X} (hf : QuasiGeodesicOn a b L C f)
    (hsep : 2*C ≤ dist (f a) (f b)) :
    ∃ g : ℝ → X, ContinuousOn g (Icc a b) ∧ g a = f a ∧ g b = f b ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      QuasiGeodesicOn a b L (4*C) g ∧ LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C := by
  have hL : 0 < L := lt_of_lt_of_le zero_lt_one hf.2.1
  rcases hf.2.2.1.eq_or_lt with hzero | hC
  · subst C
    have hlip : LipschitzOnWith (Real.toNNReal (2 * L)) f (Icc a b) := by
      rw [lipschitzOnWith_iff_dist_le_mul]
      intro s hs t ht
      rw [Real.coe_toNNReal _ (by linarith), Real.dist_eq]
      linarith [(hf.2.2.2 s t hs ht).2, mul_nonneg hL.le (abs_nonneg (s - t))]
    exact ⟨f, hlip.continuousOn, rfl, rfl, by simp, by simpa using hf, hlip,
      by simp [Metric.hausdorffDist_self_zero]⟩
  have hh := div_pos hC hL
  rcases le_or_gt (b - a) (2 * (C / L)) with hshort | hlong
  · have hup := (hf.2.2.2 a b (left_mem_Icc.mpr hf.1) (right_mem_Icc.mpr hf.1)).2
    rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hf.1)] at hup
    have hspan : C ≤ L * (b - a) := by linarith
    have hw := hh.trans_le ((div_le_iff₀' hL).mpr hspan)
    let p : ℕ → ℝ := fun i => if i = 0 then a else b
    obtain ⟨g, hk, hc⟩ := existsReplacementInterpolation hX f 1 p Nat.one_pos (by
      intro i hi
      obtain rfl : i = 0 := by omega
      exact hw)
    have ha : g a = f a := hk 0 (Nat.zero_le _)
    have hb : g b = f b := hk 1 le_rfl
    have hslope : dist (f a) (f b) / (b - a) ≤ 2 * L := by
      apply (div_le_iff₀ hw).mpr
      linarith
    have hspeed : ∀ s t, s ∈ Icc a b → t ∈ Icc a b → dist (g s) (g t) ≤ 2 * L * |s - t| := by
      intro s t hs ht
      exact (hc 0 Nat.one_pos s t hs ht).le.trans
        (mul_le_mul_of_nonneg_right hslope (abs_nonneg _))
    have hlip : LipschitzOnWith (Real.toNNReal (2 * L)) g (Icc a b) := by
      rw [lipschitzOnWith_iff_dist_le_mul]
      intro s hs t ht
      rw [Real.coe_toNNReal _ (by linarith), Real.dist_eq]
      exact hspeed s t hs ht
    obtain ⟨hpt, him⟩ := shortImages hf hshort ha hb hspeed
    exact ⟨g, hlip.continuousOn, ha, hb, hpt, shortQuasi hf hshort hspeed, hlip, him⟩
  · obtain ⟨n, p, hn, ha, hb, hw, he⟩ := existsReplacementMesh a b _ hh (by linarith)
    obtain ⟨g, hk, hc⟩ := existsReplacementInterpolation hX f n p hn
      (fun i hi => hh.trans_le (hw i hi).1)
    obtain ⟨hlip, hup, hpt, him⟩ := replacementUpper hf hC hn ha hb hw hk hc
    have hlo := replacementLower hf hC hn ha hb hw hk hc he hlip
    refine ⟨g, hlip.continuousOn, ha ▸ hk 0 (Nat.zero_le _), hb ▸ hk n le_rfl, hpt,
      ⟨hf.1, hf.2.1, by linarith, ?_⟩, hlip, him⟩
    intro s t hs ht
    exact ⟨hlo s t hs ht, by linarith [hup s t hs ht]⟩

end GrassmannianYangyang.Hyperbolic.Provider
