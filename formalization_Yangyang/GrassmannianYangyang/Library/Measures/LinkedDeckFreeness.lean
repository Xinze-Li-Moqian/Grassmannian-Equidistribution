module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

/-!
# Linked ideal pairs and deck freeness on the Poincaré disk

Support lemmas for `GE-S4-actual`: openness and irreflexivity of linked unordered ideal endpoint
pairs, countability of the fundamental group via a disk homeomorphism, and freeness of the
diagonal boundary action on linked pairs via the Klein chord cross-ratio invariant.
-/

@[expose] public noncomputable section

open Bundle Filter Function Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.LinkedDeck

universe u v

/-- Open unit disk in `ℂ`. -/
abbrev ADisk : Set ℂ := Metric.ball 0 1
/-- Closed unit disk in `ℂ`. -/
abbrev AClosedDisk : Set ℂ := Metric.closedBall 0 1
/-- Ideal boundary circle in `ℂ`. -/
abbrev ACircle : Set ℂ := Metric.sphere 0 1
/-- Unordered pairs of distinct ideal endpoints encoded by elementary symmetric polynomials. -/
abbrev AEndPairs : Type :=
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
/-- Space of continuous paths from `ℝ` to the open unit disk. -/
abbrev APaths : Type := C(ℝ, ADisk)

/-- Two-dimensional determinant on `ℂ` viewed as `ℝ²`. -/
def aDet (z w : ℂ) : ℝ := z.re * w.im - z.im * w.re

/-- Every point of `ADisk` has norm strictly less than `1`. -/
lemma adisk_norm_lt (z : ADisk) : ‖z.val‖ < 1 :=
  mem_ball_zero_iff.mp z.property

/-- Every point of `ADisk` has squared norm strictly less than `1`. -/
lemma adisk_normSq_lt (z : ADisk) : Complex.normSq z.val < 1 := by
  have hz := adisk_norm_lt z
  rw [Complex.normSq_eq_norm_sq]
  nlinarith [norm_nonneg z.val]

/-- Every point of `ACircle` has norm equal to `1`. -/
lemma acircle_norm (a : ACircle) : ‖a.val‖ = 1 :=
  mem_sphere_zero_iff_norm.mp a.property

/-- A unit-modulus complex number multiplied by its conjugate equals `1`. -/
lemma circle_mul_conj_eq_one {a : ℂ} (ha : ‖a‖ = 1) : a * starRingEnd ℂ a = 1 := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, ha]; norm_num

/-- Equal sum and product determine an unordered pair of complex numbers uniquely. -/
lemma unit_roots_eq_of_sum_mul {a b c d : ℂ}
    (hs : a + b = c + d) (hm : a * b = c * d) : (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  have hfac : (a - c) * (a - d) = 0 := by
    calc (a - c) * (a - d) = a * a - (c + d) * a + c * d := by ring
      _ = a * a - (a + b) * a + a * b := by rw [hs, hm]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hfac with hac | had
  · left
    have h1 : a = c := sub_eq_zero.mp hac
    exact ⟨h1, by linear_combination hs - h1⟩
  · right
    have h1 : a = d := sub_eq_zero.mp had
    exact ⟨h1, by linear_combination hs - h1⟩

private def linkedRes (q₁ q₂ : AEndPairs) : ℝ :=
  let s₁ := q₁.val.1
  let p₁ := q₁.val.2
  let s₂ := q₂.val.1
  let p₂ := q₂.val.2
  (((p₁ - p₂) ^ 2 - s₁ * s₂ * (p₁ + p₂) + p₁ * s₂ ^ 2 + p₂ * s₁ ^ 2) / (p₁ * p₂)).re

private lemma det_prod_eq_res {a b c d : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hc : ‖c‖ = 1) (hd : ‖d‖ = 1) :
    4 * (aDet (b - a) (c - a) * aDet (b - a) (d - a)) =
      Complex.normSq (b - a) *
        (((a * b - c * d) ^ 2 - (a + b) * (c + d) * (a * b + c * d) +
          a * b * (c + d) ^ 2 + c * d * (a + b) ^ 2) / (a * b * (c * d))).re := by
  have ha0 : a ≠ 0 := by intro h; rw [h, norm_zero] at ha; norm_num at ha
  have hb0 : b ≠ 0 := by intro h; rw [h, norm_zero] at hb; norm_num at hb
  have hc0 : c ≠ 0 := by intro h; rw [h, norm_zero] at hc; norm_num at hc
  have hd0 : d ≠ 0 := by intro h; rw [h, norm_zero] at hd; norm_num at hd
  have hca : starRingEnd ℂ a = a⁻¹ := by
    apply mul_left_cancel₀ ha0; rw [circle_mul_conj_eq_one ha, mul_inv_cancel₀ ha0]
  have hcb : starRingEnd ℂ b = b⁻¹ := by
    apply mul_left_cancel₀ hb0; rw [circle_mul_conj_eq_one hb, mul_inv_cancel₀ hb0]
  have hcc : starRingEnd ℂ c = c⁻¹ := by
    apply mul_left_cancel₀ hc0; rw [circle_mul_conj_eq_one hc, mul_inv_cancel₀ hc0]
  have hcd : starRingEnd ℂ d = d⁻¹ := by
    apply mul_left_cancel₀ hd0; rw [circle_mul_conj_eq_one hd, mul_inv_cancel₀ hd0]
  have hdet (x : ℂ) (hx : starRingEnd ℂ x = x⁻¹) (hx0 : x ≠ 0) :
      (2 * Complex.I) * (aDet (b - a) (x - a) : ℂ) =
        -(b - a) * (x - a) * (x - b) / (a * b * x) := by
    have h1 : (2 * Complex.I) * (aDet (b - a) (x - a) : ℂ) =
        starRingEnd ℂ (b - a) * (x - a) - (b - a) * starRingEnd ℂ (x - a) := by
      apply Complex.ext <;> simp [aDet] <;> ring
    rw [h1, map_sub, map_sub, hca, hcb, hx]
    field_simp [ha0, hb0, hx0]; ring
  have hnorm : (Complex.normSq (b - a) : ℂ) = -(b - a) ^ 2 / (a * b) := by
    rw [← Complex.mul_conj, map_sub, hca, hcb]; field_simp [ha0, hb0]; ring
  have hprod :
      ((4 * (aDet (b - a) (c - a) * aDet (b - a) (d - a)) : ℝ) : ℂ) =
        (Complex.normSq (b - a) : ℂ) *
          (((a * b - c * d) ^ 2 - (a + b) * (c + d) * (a * b + c * d) +
            a * b * (c + d) ^ 2 + c * d * (a + b) ^ 2) / (a * b * (c * d))) := by
    have hL : ((4 * (aDet (b - a) (c - a) * aDet (b - a) (d - a)) : ℝ) : ℂ) =
        -((2 * Complex.I) * (aDet (b - a) (c - a) : ℂ)) *
          ((2 * Complex.I) * (aDet (b - a) (d - a) : ℂ)) := by
      push_cast; ring_nf; rw [Complex.I_sq]; ring
    rw [hL, hdet c hcc hc0, hdet d hcd hd0, hnorm]
    field_simp [ha0, hb0, hc0, hd0]; ring
  have hre := congrArg Complex.re hprod
  simpa only [Complex.ofReal_re, Complex.re_ofReal_mul] using hre

private lemma linked_iff_res_neg {Γ : Type u} [Group Γ]
    (action : Γ →* (AEndPairs ≃ₜ AEndPairs)) (q₁ q₂ : AEndPairs) :
    (q₁, q₂) ∈ (currentIntersection action).1 ↔ linkedRes q₁ q₂ < 0 := by
  constructor
  · rintro ⟨a, b, c, d, ha, hb, hc, hd, hab, hcd, hneg⟩
    dsimp only at hab hcd
    change aDet (b - a) (c - a) * aDet (b - a) (d - a) < 0 at hneg
    rcases q₁.property with ⟨a', b', _, _, hab', heq'⟩
    have hne : a ≠ b := by
      rcases unit_roots_eq_of_sum_mul (congrArg Prod.fst (hab.trans heq'.symm))
          (congrArg Prod.snd (hab.trans heq'.symm)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hab'
      · exact hab'.symm
    have hpos : 0 < Complex.normSq (b - a) :=
      Complex.normSq_pos.mpr (sub_ne_zero.mpr hne.symm)
    have hEq := det_prod_eq_res ha hb hc hd
    have hres : linkedRes q₁ q₂ =
        (((a * b - c * d) ^ 2 - (a + b) * (c + d) * (a * b + c * d) +
          a * b * (c + d) ^ 2 + c * d * (a + b) ^ 2) / (a * b * (c * d))).re := by
      simp only [linkedRes, ← hab, ← hcd]
    rw [hres]; nlinarith
  · intro hneg
    rcases q₁.property with ⟨a, b, ha, hb, hab, heq1⟩
    rcases q₂.property with ⟨c, d, hc, hd, _, heq2⟩
    refine ⟨a, b, c, d, ha, hb, hc, hd, heq1, heq2, ?_⟩
    change aDet (b - a) (c - a) * aDet (b - a) (d - a) < 0
    have hpos : 0 < Complex.normSq (b - a) :=
      Complex.normSq_pos.mpr (sub_ne_zero.mpr hab.symm)
    have hEq := det_prod_eq_res ha hb hc hd
    have hres : linkedRes q₁ q₂ =
        (((a * b - c * d) ^ 2 - (a + b) * (c + d) * (a * b + c * d) +
          a * b * (c + d) ^ 2 + c * d * (a + b) ^ 2) / (a * b * (c * d))).re := by
      simp only [linkedRes, ← heq1, ← heq2]
    rw [hres] at hneg; nlinarith

/-- The linked endpoint-pair relation is open in `AEndPairs × AEndPairs`. -/
lemma isOpen_linked {Γ : Type u} [Group Γ] (action : Γ →* (AEndPairs ≃ₜ AEndPairs)) :
    IsOpen (currentIntersection action).1 := by
  have heq : (currentIntersection action).1 =
      (fun q : AEndPairs × AEndPairs ↦ linkedRes q.1 q.2) ⁻¹' Iio 0 := by
    ext ⟨q₁, q₂⟩; exact linked_iff_res_neg action q₁ q₂
  rw [heq]
  refine isOpen_Iio.preimage ?_
  unfold linkedRes
  have hne : ∀ q : AEndPairs × AEndPairs, q.1.val.2 * q.2.val.2 ≠ 0 := by
    rintro ⟨⟨v₁, ⟨a, b, ha, hb, _, hab⟩⟩, ⟨v₂, ⟨c, d, hc, hd, _, hcd⟩⟩⟩
    have hp1 : ‖a * b‖ = 1 := by rw [norm_mul, ha, hb, mul_one]
    have hp2 : ‖c * d‖ = 1 := by rw [norm_mul, hc, hd, mul_one]
    have h1 : a * b ≠ 0 := by intro h; rw [h, norm_zero] at hp1; norm_num at hp1
    have h2 : c * d ≠ 0 := by intro h; rw [h, norm_zero] at hp2; norm_num at hp2
    change v₁.2 * v₂.2 ≠ 0
    rw [← hab, ← hcd]
    exact mul_ne_zero h1 h2
  have hs1 : Continuous (fun q : AEndPairs × AEndPairs ↦ q.1.val.1) :=
    continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)
  have hp1 : Continuous (fun q : AEndPairs × AEndPairs ↦ q.1.val.2) :=
    continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)
  have hs2 : Continuous (fun q : AEndPairs × AEndPairs ↦ q.2.val.1) :=
    continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)
  have hp2 : Continuous (fun q : AEndPairs × AEndPairs ↦ q.2.val.2) :=
    continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)
  exact Complex.continuous_re.comp <|
    (((hp1.sub hp2).pow 2).sub ((hs1.mul hs2).mul (hp1.add hp2))
      |>.add (hp1.mul (hs2.pow 2)) |>.add (hp2.mul (hs1.pow 2))).div (hp1.mul hp2) hne

/-- No unordered endpoint pair is linked with itself. -/
lemma self_not_linked {Γ : Type u} [Group Γ]
    (action : Γ →* (AEndPairs ≃ₜ AEndPairs)) (q : AEndPairs) :
    (q, q) ∉ (currentIntersection action).1 := by
  rintro ⟨a, b, c, d, _, _, _, _, hab, hcd, hneg⟩
  dsimp only at hab hcd
  change aDet (b - a) (c - a) * aDet (b - a) (d - a) < 0 at hneg
  rcases unit_roots_eq_of_sum_mul (congrArg Prod.fst (hab.trans hcd.symm))
      (congrArg Prod.snd (hab.trans hcd.symm)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · simp [aDet] at hneg
  · simp [aDet] at hneg

private def aKlein (z : ℂ) : ℂ := ((2 / (1 + Complex.normSq z)) : ℝ) • z

private def aFromKlein (w : ℂ) : ℂ := ((1 / (1 + Real.sqrt (1 - Complex.normSq w))) : ℝ) • w

private lemma aFromKlein_mem {w : ℂ} (hw : ‖w‖ < 1) : aFromKlein w ∈ ADisk := by
  rw [mem_ball_zero_iff]
  have hden : 1 ≤ 1 + Real.sqrt (1 - Complex.normSq w) :=
    le_add_of_nonneg_right (Real.sqrt_nonneg _)
  have hden_pos : 0 < 1 + Real.sqrt (1 - Complex.normSq w) := by linarith
  rw [aFromKlein, norm_smul, Real.norm_of_nonneg (by positivity)]
  calc 1 / (1 + Real.sqrt (1 - Complex.normSq w)) * ‖w‖
      ≤ 1 * ‖w‖ := by gcongr; exact div_le_one_of_le₀ hden hden_pos.le
    _ < 1 := by linarith

private lemma aKlein_aFromKlein {w : ℂ} (hw : ‖w‖ < 1) : aKlein (aFromKlein w) = w := by
  have hns : Complex.normSq w < 1 := by
    rw [Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg w]
  set r := Real.sqrt (1 - Complex.normSq w)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r ^ 2 = 1 - Complex.normSq w := Real.sq_sqrt (by linarith)
  have hden_pos : 0 < 1 + r := by linarith
  have hnorm : Complex.normSq (aFromKlein w) = Complex.normSq w / (1 + r) ^ 2 := by
    rw [aFromKlein, Complex.normSq_eq_norm_sq, norm_smul,
      Real.norm_of_nonneg (by positivity), mul_pow, one_div, inv_pow,
      ← Complex.normSq_eq_norm_sq]
    ring
  have hcoeff : 2 / (1 + Complex.normSq (aFromKlein w)) * (1 / (1 + r)) = 1 := by
    rw [hnorm]
    have hsum : 1 + Complex.normSq w / (1 + r) ^ 2 = 2 / (1 + r) := by
      field_simp [hden_pos.ne']; nlinarith [hr2]
    rw [hsum]; field_simp [hden_pos.ne']
  change ((2 / (1 + Complex.normSq (aFromKlein w))) : ℝ) • (((1 / (1 + r)) : ℝ) • w) = w
  rw [smul_smul, hcoeff, one_smul]

private lemma aKlein_injective : Set.InjOn aKlein ADisk := by
  intro z₁ hz₁ z₂ hz₂ heq
  have hn1 : Complex.normSq z₁ < 1 := adisk_normSq_lt ⟨z₁, hz₁⟩
  have hn2 : Complex.normSq z₂ < 1 := adisk_normSq_lt ⟨z₂, hz₂⟩
  have hns_eq : Complex.normSq (aKlein z₁) = Complex.normSq (aKlein z₂) :=
    congrArg Complex.normSq heq
  have hformula (z : ℂ) : Complex.normSq (aKlein z) =
      4 * Complex.normSq z / (1 + Complex.normSq z) ^ 2 := by
    have hpos : 0 < 1 + Complex.normSq z := by linarith [Complex.normSq_nonneg z]
    rw [aKlein, Complex.normSq_eq_norm_sq, norm_smul,
      Real.norm_of_nonneg (by positivity), mul_pow, ← Complex.normSq_eq_norm_sq]
    field_simp [hpos.ne']; ring
  rw [hformula, hformula] at hns_eq
  have hd1 : 0 < 1 + Complex.normSq z₁ := by linarith [Complex.normSq_nonneg z₁]
  have hd2 : 0 < 1 + Complex.normSq z₂ := by linarith [Complex.normSq_nonneg z₂]
  have hcross : 4 * Complex.normSq z₁ * (1 + Complex.normSq z₂) ^ 2 =
      4 * Complex.normSq z₂ * (1 + Complex.normSq z₁) ^ 2 := by
    field_simp [hd1.ne', hd2.ne'] at hns_eq; linarith
  have hdiff : (Complex.normSq z₁ - Complex.normSq z₂) *
      (1 - Complex.normSq z₁ * Complex.normSq z₂) = 0 := by nlinarith
  have hprod_lt : Complex.normSq z₁ * Complex.normSq z₂ < 1 := by
    nlinarith [Complex.normSq_nonneg z₁, Complex.normSq_nonneg z₂]
  have hsq : Complex.normSq z₁ = Complex.normSq z₂ := by
    rcases mul_eq_zero.mp hdiff with h | h <;> linarith
  have hcpos : (2 / (1 + Complex.normSq z₁) : ℝ) ≠ 0 := by positivity
  have hsmul : (2 / (1 + Complex.normSq z₁) : ℝ) • z₁ =
      (2 / (1 + Complex.normSq z₁) : ℝ) • z₂ := by
    simpa [aKlein, hsq] using heq
  exact smul_right_injective ℂ hcpos hsmul

private lemma chord_klein_identity (w a b : ℂ) (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    Complex.normSq (b - a) *
      (4 * (1 - (w * starRingEnd ℂ a).re) * (1 - (w * starRingEnd ℂ b).re) -
        (1 - Complex.normSq w) * Complex.normSq (b - a)) =
      4 * aDet (b - a) (w - a) ^ 2 := by
  have ha2 : a.re ^ 2 = 1 - a.im ^ 2 := by
    have h := Complex.normSq_eq_norm_sq a; rw [ha, one_pow, Complex.normSq_apply] at h; nlinarith
  have hb2 : b.re ^ 2 = 1 - b.im ^ 2 := by
    have h := Complex.normSq_eq_norm_sq b; rw [hb, one_pow, Complex.normSq_apply] at h; nlinarith
  have ha3 : a.re ^ 3 = a.re * (1 - a.im ^ 2) := by rw [pow_succ, ha2]; ring
  have hb3 : b.re ^ 3 = b.re * (1 - b.im ^ 2) := by rw [pow_succ, hb2]; ring
  have ha4 : a.re ^ 4 = (1 - a.im ^ 2) ^ 2 := by rw [show a.re ^ 4 = (a.re ^ 2) ^ 2 by ring, ha2]
  have hb4 : b.re ^ 4 = (1 - b.im ^ 2) ^ 2 := by rw [show b.re ^ 4 = (b.re ^ 2) ^ 2 by ring, hb2]
  simp only [aDet, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
    Complex.conj_re, Complex.conj_im, mul_neg, sub_neg_eq_add]
  ring_nf
  simp only [ha4, hb4, ha3, hb3, ha2, hb2]
  ring

private lemma chord_cross_ratio_identity (z a b : ℂ) (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    Complex.normSq (b - a) *
      (4 * Complex.normSq (z - a) * Complex.normSq (z - b) -
        (1 - Complex.normSq z) ^ 2 * Complex.normSq (b - a)) =
      (1 + Complex.normSq z) ^ 2 * (4 * aDet (b - a) (aKlein z - a) ^ 2) := by
  have hpos : 1 + Complex.normSq z ≠ 0 := by linarith [Complex.normSq_nonneg z]
  have hza (c : ℂ) (hc : ‖c‖ = 1) :
      Complex.normSq (z - c) =
        (1 + Complex.normSq z) * (1 - (aKlein z * starRingEnd ℂ c).re) := by
    have hc2 : c.re * c.re + c.im * c.im = 1 := by
      have h := Complex.normSq_eq_norm_sq c; rw [hc, one_pow, Complex.normSq_apply] at h; exact h
    simp only [aKlein, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.real_smul,
      Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.conj_re,
      Complex.conj_im, zero_mul, sub_zero, add_zero, mul_neg, sub_neg_eq_add]
    field_simp [show 1 + (z.re * z.re + z.im * z.im) ≠ 0 by
      nlinarith [sq_nonneg z.re, sq_nonneg z.im]]
    nlinarith [hc2]
  have hgap : (1 - Complex.normSq z) ^ 2 =
      (1 + Complex.normSq z) ^ 2 * (1 - Complex.normSq (aKlein z)) := by
    have hns : Complex.normSq (aKlein z) = 4 * Complex.normSq z / (1 + Complex.normSq z) ^ 2 := by
      have hp : 0 < 1 + Complex.normSq z := by linarith [Complex.normSq_nonneg z]
      rw [aKlein, Complex.normSq_eq_norm_sq, norm_smul,
        Real.norm_of_nonneg (by positivity), mul_pow, ← Complex.normSq_eq_norm_sq]
      field_simp [hp.ne']; ring
    rw [hns]; field_simp [hpos]; ring
  rw [hza a ha, hza b hb, hgap, ← chord_klein_identity (aKlein z) a b ha hb]
  ring

private def crossPhi (z a b : ℂ) : ℝ :=
  Complex.normSq (z - a) * Complex.normSq (z - b) /
    ((1 - Complex.normSq z) ^ 2 * Complex.normSq (b - a))

private lemma crossPhi_eq_quarter_iff {z : ADisk} {a b : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) :
    crossPhi z.val a b = 1 / 4 ↔ aDet (b - a) (aKlein z.val - a) = 0 := by
  have h1z : 0 < 1 - Complex.normSq z.val := by linarith [adisk_normSq_lt z]
  have hab_pos : 0 < Complex.normSq (b - a) :=
    Complex.normSq_pos.mpr (sub_ne_zero.mpr hab.symm)
  have h1pz : 0 < 1 + Complex.normSq z.val := by linarith [Complex.normSq_nonneg z.val]
  have hId := chord_cross_ratio_identity z.val a b ha hb
  constructor
  · intro hphi
    have hnum : 4 * Complex.normSq (z.val - a) * Complex.normSq (z.val - b) -
        (1 - Complex.normSq z.val) ^ 2 * Complex.normSq (b - a) = 0 := by
      unfold crossPhi at hphi
      have hden : (1 - Complex.normSq z.val) ^ 2 * Complex.normSq (b - a) ≠ 0 := by positivity
      field_simp [hden] at hphi; linarith
    rw [hnum, mul_zero] at hId
    have h1pz2 : 0 < (1 + Complex.normSq z.val) ^ 2 := by positivity
    have hsq : aDet (b - a) (aKlein z.val - a) ^ 2 = 0 := by nlinarith
    exact sq_eq_zero_iff.mp hsq
  · intro hdet
    rw [hdet] at hId
    have hnum : 4 * Complex.normSq (z.val - a) * Complex.normSq (z.val - b) =
        (1 - Complex.normSq z.val) ^ 2 * Complex.normSq (b - a) := by
      have hzero : Complex.normSq (b - a) *
          (4 * Complex.normSq (z.val - a) * Complex.normSq (z.val - b) -
            (1 - Complex.normSq z.val) ^ 2 * Complex.normSq (b - a)) = 0 := by
        simpa using hId
      rcases mul_eq_zero.mp hzero with h | h <;> linarith
    unfold crossPhi
    have hden : (1 - Complex.normSq z.val) ^ 2 * Complex.normSq (b - a) ≠ 0 := by positivity
    field_simp [hden]; linarith

private lemma linked_unique_klein_intersection {a b c d : ℂ}
    (hc : ‖c‖ = 1) (hd : ‖d‖ = 1)
    (hneg : aDet (b - a) (c - a) * aDet (b - a) (d - a) < 0) :
    ∃! w : ℂ, ‖w‖ < 1 ∧ aDet (b - a) (w - a) = 0 ∧ aDet (d - c) (w - c) = 0 := by
  set r₁ := aDet (b - a) (c - a)
  set r₂ := aDet (b - a) (d - a)
  have hr_ne : r₁ - r₂ ≠ 0 := by
    intro h; have : r₁ = r₂ := sub_eq_zero.mp h; rw [this] at hneg; nlinarith [sq_nonneg r₂]
  have hcd : c ≠ d := by rintro rfl; exact hr_ne (sub_self _)
  set t : ℝ := -r₂ / (r₁ - r₂)
  have ht0 : 0 < t := div_pos_iff.mpr (by
    rcases lt_or_gt_of_ne hr_ne with h | h
    · right; exact ⟨by nlinarith [sq_nonneg r₂], h⟩
    · left; exact ⟨by nlinarith [sq_nonneg r₂], h⟩)
  have ht1 : t < 1 := by
    have h1mt : 1 - t = r₁ / (r₁ - r₂) := by unfold t; field_simp [hr_ne]; ring
    have hpos : 0 < 1 - t := by
      rw [h1mt]
      exact div_pos_iff.mpr (by
        rcases lt_or_gt_of_ne hr_ne with h | h
        · right; exact ⟨by nlinarith [sq_nonneg r₁], h⟩
        · left; exact ⟨by nlinarith [sq_nonneg r₁], h⟩)
    linarith
  let w₀ : ℂ := t • c + (1 - t) • d
  have hw₀_norm : ‖w₀‖ < 1 := by
    have hc2 : c.re * c.re + c.im * c.im = 1 := by
      have h := Complex.normSq_eq_norm_sq c; rw [hc, one_pow, Complex.normSq_apply] at h; exact h
    have hd2 : d.re * d.re + d.im * d.im = 1 := by
      have h := Complex.normSq_eq_norm_sq d; rw [hd, one_pow, Complex.normSq_apply] at h; exact h
    have hsq : Complex.normSq w₀ = 1 - t * (1 - t) * Complex.normSq (c - d) := by
      simp only [w₀, Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im, Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
        Complex.ofReal_im, zero_mul, sub_zero, add_zero]
      nlinarith [hc2, hd2]
    have hcd_pos : 0 < Complex.normSq (c - d) := Complex.normSq_pos.mpr (sub_ne_zero.mpr hcd)
    have hprod_pos : 0 < t * (1 - t) * Complex.normSq (c - d) :=
      mul_pos (mul_pos ht0 (by linarith)) hcd_pos
    have hlt1 : Complex.normSq w₀ < 1 := by rw [hsq]; linarith
    rw [Complex.normSq_eq_norm_sq] at hlt1
    nlinarith [norm_nonneg w₀]
  have hw₀_ab : aDet (b - a) (w₀ - a) = 0 := by
    have hlin : aDet (b - a) (w₀ - a) = t * r₁ + (1 - t) * r₂ := by
      simp only [w₀, r₁, r₂, aDet, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im, Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
        Complex.ofReal_im, zero_mul, sub_zero, add_zero]
      ring
    rw [hlin]; unfold t; field_simp [hr_ne]; ring
  have hw₀_cd : aDet (d - c) (w₀ - c) = 0 := by
    simp only [w₀, aDet, Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
      Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero, add_zero]
    ring
  refine ⟨w₀, ⟨hw₀_norm, hw₀_ab, hw₀_cd⟩, fun w ⟨_, hab_w, hcd_w⟩ ↦ ?_⟩
  have hdet_ne : aDet (b - a) (d - c) ≠ 0 := by
    have : aDet (b - a) (d - c) = r₂ - r₁ := by simp [r₁, r₂, aDet]; ring
    rw [this]; intro h; exact hr_ne (by linarith)
  have h1 : aDet (b - a) (w - w₀) = 0 := by
    have : aDet (b - a) (w - w₀) = aDet (b - a) (w - a) - aDet (b - a) (w₀ - a) := by
      simp [aDet]; ring
    rw [this, hab_w, hw₀_ab, sub_self]
  have h2 : aDet (d - c) (w - w₀) = 0 := by
    have : aDet (d - c) (w - w₀) = aDet (d - c) (w - c) - aDet (d - c) (w₀ - c) := by
      simp [aDet]; ring
    rw [this, hcd_w, hw₀_cd, sub_self]
  have hre : aDet (b - a) (d - c) * (w - w₀).re = 0 := by
    have hmul : aDet (b - a) (d - c) * (w - w₀).re =
        (d - c).re * aDet (b - a) (w - w₀) - (b - a).re * aDet (d - c) (w - w₀) := by
      simp [aDet]; ring
    rw [hmul, h1, h2]; ring
  have him : aDet (b - a) (d - c) * (w - w₀).im = 0 := by
    have hmul : aDet (b - a) (d - c) * (w - w₀).im =
        (d - c).im * aDet (b - a) (w - w₀) - (b - a).im * aDet (d - c) (w - w₀) := by
      simp [aDet]; ring
    rw [hmul, h1, h2]; ring
  exact sub_eq_zero.mp (Complex.ext ((mul_eq_zero.mp hre).resolve_left hdet_ne)
    ((mul_eq_zero.mp him).resolve_left hdet_ne))

private lemma arsinh_ratio_eq {z w z' w' : ADisk}
    (h : ENNReal.ofReal (2 * Real.arsinh
        (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))) =
      ENNReal.ofReal (2 * Real.arsinh
        (‖z'.val - w'.val‖ / Real.sqrt ((1 - ‖z'.val‖ ^ 2) * (1 - ‖w'.val‖ ^ 2))))) :
    Complex.normSq (z.val - w.val) / ((1 - Complex.normSq z.val) * (1 - Complex.normSq w.val)) =
      Complex.normSq (z'.val - w'.val) /
        ((1 - Complex.normSq z'.val) * (1 - Complex.normSq w'.val)) := by
  have hz := adisk_norm_lt z
  have hw := adisk_norm_lt w
  have hz' := adisk_norm_lt z'
  have hw' := adisk_norm_lt w'
  have harg1 : 0 ≤ ‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) := by
    positivity
  have harg2 : 0 ≤ ‖z'.val - w'.val‖ / Real.sqrt ((1 - ‖z'.val‖ ^ 2) * (1 - ‖w'.val‖ ^ 2)) := by
    positivity
  have hreal := (ENNReal.ofReal_eq_ofReal_iff
    (mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr harg1))
    (mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr harg2))).mp h
  have hdiv : ‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) =
      ‖z'.val - w'.val‖ / Real.sqrt ((1 - ‖z'.val‖ ^ 2) * (1 - ‖w'.val‖ ^ 2)) :=
    Real.arsinh_injective (by linarith)
  have hsq := congrArg (fun t : ℝ ↦ t ^ 2) hdiv
  have hp1 : 0 < (1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2) :=
    mul_pos (by nlinarith [norm_nonneg z.val]) (by nlinarith [norm_nonneg w.val])
  have hp2 : 0 < (1 - ‖z'.val‖ ^ 2) * (1 - ‖w'.val‖ ^ 2) :=
    mul_pos (by nlinarith [norm_nonneg z'.val]) (by nlinarith [norm_nonneg w'.val])
  rw [div_pow, div_pow, Real.sq_sqrt hp1.le, Real.sq_sqrt hp2.le] at hsq
  simp only [← Complex.normSq_eq_norm_sq] at hsq
  exact hsq

private lemma crossPhi_ratio_cancel {z u v Fz Fu Fv : ADisk} (huv : u ≠ v) (hFuv : Fu ≠ Fv)
    (h1 : Complex.normSq (Fz.val - Fu.val) /
        ((1 - Complex.normSq Fz.val) * (1 - Complex.normSq Fu.val)) =
      Complex.normSq (z.val - u.val) /
        ((1 - Complex.normSq z.val) * (1 - Complex.normSq u.val)))
    (h2 : Complex.normSq (Fz.val - Fv.val) /
        ((1 - Complex.normSq Fz.val) * (1 - Complex.normSq Fv.val)) =
      Complex.normSq (z.val - v.val) /
        ((1 - Complex.normSq z.val) * (1 - Complex.normSq v.val)))
    (h3 : Complex.normSq (Fu.val - Fv.val) /
        ((1 - Complex.normSq Fu.val) * (1 - Complex.normSq Fv.val)) =
      Complex.normSq (u.val - v.val) /
        ((1 - Complex.normSq u.val) * (1 - Complex.normSq v.val))) :
    Complex.normSq (Fz.val - Fu.val) * Complex.normSq (Fz.val - Fv.val) /
        ((1 - Complex.normSq Fz.val) ^ 2 * Complex.normSq (Fv.val - Fu.val)) =
      Complex.normSq (z.val - u.val) * Complex.normSq (z.val - v.val) /
        ((1 - Complex.normSq z.val) ^ 2 * Complex.normSq (v.val - u.val)) := by
  have hgu : 1 - Complex.normSq u.val ≠ 0 := by linarith [adisk_normSq_lt u]
  have hgv : 1 - Complex.normSq v.val ≠ 0 := by linarith [adisk_normSq_lt v]
  have hgFu : 1 - Complex.normSq Fu.val ≠ 0 := by linarith [adisk_normSq_lt Fu]
  have hgFv : 1 - Complex.normSq Fv.val ≠ 0 := by linarith [adisk_normSq_lt Fv]
  have hgz : 1 - Complex.normSq z.val ≠ 0 := by linarith [adisk_normSq_lt z]
  have hgFz : 1 - Complex.normSq Fz.val ≠ 0 := by linarith [adisk_normSq_lt Fz]
  have hne_uv : Complex.normSq (u.val - v.val) ≠ 0 :=
    (Complex.normSq_pos.mpr (sub_ne_zero.mpr fun h ↦ huv (Subtype.ext h))).ne'
  have hne_Fuv : Complex.normSq (Fu.val - Fv.val) ≠ 0 :=
    (Complex.normSq_pos.mpr (sub_ne_zero.mpr fun h ↦ hFuv (Subtype.ext h))).ne'
  rw [← Complex.normSq_neg (Fv.val - Fu.val), neg_sub,
    ← Complex.normSq_neg (v.val - u.val), neg_sub]
  have hmul : (Complex.normSq (Fz.val - Fu.val) /
      ((1 - Complex.normSq Fz.val) * (1 - Complex.normSq Fu.val))) *
      (Complex.normSq (Fz.val - Fv.val) /
      ((1 - Complex.normSq Fz.val) * (1 - Complex.normSq Fv.val))) /
      (Complex.normSq (Fu.val - Fv.val) /
      ((1 - Complex.normSq Fu.val) * (1 - Complex.normSq Fv.val))) =
      (Complex.normSq (z.val - u.val) /
      ((1 - Complex.normSq z.val) * (1 - Complex.normSq u.val))) *
      (Complex.normSq (z.val - v.val) /
      ((1 - Complex.normSq z.val) * (1 - Complex.normSq v.val))) /
      (Complex.normSq (u.val - v.val) /
      ((1 - Complex.normSq u.val) * (1 - Complex.normSq v.val))) := by
    rw [h1, h2, h3]
  convert hmul using 1 <;> field_simp [hgu, hgv, hgFu, hgFv, hgz, hgFz, hne_uv, hne_Fuv]

private lemma crossPhi_limit_eq {z Fz : ADisk} {a b a' b' : ACircle}
    (hab : a ≠ b) (hab' : a' ≠ b') (u v Fu Fv : ℕ → ADisk)
    (hu : Tendsto (fun n ↦ (u n).val) atTop (𝓝 a.val))
    (hv : Tendsto (fun n ↦ (v n).val) atTop (𝓝 b.val))
    (hFu : Tendsto (fun n ↦ (Fu n).val) atTop (𝓝 a'.val))
    (hFv : Tendsto (fun n ↦ (Fv n).val) atTop (𝓝 b'.val))
    (hseq : ∀ n : ℕ,
      Complex.normSq (Fz.val - (Fu n).val) * Complex.normSq (Fz.val - (Fv n).val) /
        ((1 - Complex.normSq Fz.val) ^ 2 * Complex.normSq ((Fv n).val - (Fu n).val)) =
      Complex.normSq (z.val - (u n).val) * Complex.normSq (z.val - (v n).val) /
        ((1 - Complex.normSq z.val) ^ 2 * Complex.normSq ((v n).val - (u n).val))) :
    crossPhi Fz.val a'.val b'.val = crossPhi z.val a.val b.val := by
  have hdenR : (1 - Complex.normSq z.val) ^ 2 * Complex.normSq (b.val - a.val) ≠ 0 := by
    have h1z : 0 < 1 - Complex.normSq z.val := by linarith [adisk_normSq_lt z]
    have hab0 : 0 < Complex.normSq (b.val - a.val) :=
      Complex.normSq_pos.mpr (sub_ne_zero.mpr (fun heq ↦ hab (Subtype.ext heq.symm)))
    positivity
  have hdenL : (1 - Complex.normSq Fz.val) ^ 2 * Complex.normSq (b'.val - a'.val) ≠ 0 := by
    have h1z : 0 < 1 - Complex.normSq Fz.val := by linarith [adisk_normSq_lt Fz]
    have hab0 : 0 < Complex.normSq (b'.val - a'.val) :=
      Complex.normSq_pos.mpr (sub_ne_zero.mpr (fun heq ↦ hab' (Subtype.ext heq.symm)))
    positivity
  have hT_L :=
    ((Complex.continuous_normSq.tendsto _ |>.comp (tendsto_const_nhds (x := Fz.val) |>.sub hFu)).mul
    (Complex.continuous_normSq.tendsto _ |>.comp (tendsto_const_nhds (x := Fz.val) |>.sub hFv))).div
    ((tendsto_const_nhds (x := (1 - Complex.normSq Fz.val) ^ 2)).mul
      (Complex.continuous_normSq.tendsto _ |>.comp (hFv.sub hFu))) hdenL
  have hT_R :=
    ((Complex.continuous_normSq.tendsto _ |>.comp (tendsto_const_nhds (x := z.val) |>.sub hu)).mul
    (Complex.continuous_normSq.tendsto _ |>.comp (tendsto_const_nhds (x := z.val) |>.sub hv))).div
    ((tendsto_const_nhds (x := (1 - Complex.normSq z.val) ^ 2)).mul
      (Complex.continuous_normSq.tendsto _ |>.comp (hv.sub hu))) hdenR
  exact tendsto_nhds_unique (hT_L.congr hseq) hT_R

private lemma crossPhi_invariant
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))))
    (deck : FundamentalGroup M o →* (AClosedDisk ≃ₜ AClosedDisk))
    (boundary : FundamentalGroup M o →* (ACircle ≃ₜ ACircle))
    (hdeck_disk : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
        (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val = (e (δ • x)).val)
    (hdeck_circle : ∀ (δ : FundamentalGroup M o) (z : ACircle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (γ : FundamentalGroup M o) (z : ADisk) (a b : ACircle) (hab : a ≠ b) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    crossPhi (e (γ • e.symm z)).val (boundary γ a).val (boundary γ b).val =
      crossPhi z.val a.val b.val := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun m : M ↦ TangentSpace 𝓘(ℝ, B) m) := ⟨h.toRiemannianMetric⟩
  have hcov := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have hloc := h.isLocalRiemannianIsometry_universalCoverProj o
  have hratio : ∀ u v : ADisk,
      Complex.normSq ((e (γ • e.symm u)).val - (e (γ • e.symm v)).val) /
        ((1 - Complex.normSq (e (γ • e.symm u)).val) *
          (1 - Complex.normSq (e (γ • e.symm v)).val)) =
      Complex.normSq (u.val - v.val) /
        ((1 - Complex.normSq u.val) * (1 - Complex.normSq v.val)) := fun u v ↦ by
    have hed : Manifold.riemannianEDist 𝓘(ℝ, B) (γ • e.symm u) (γ • e.symm v) =
        Manifold.riemannianEDist 𝓘(ℝ, B) (e.symm u) (e.symm v) := by
      simpa using (hcov.deckIsometry hloc γ).riemannianEDist_eq (e.symm u) (e.symm v)
    have hEq := (hdist (γ • e.symm u) (γ • e.symm v)).symm.trans
      (hed.trans (hdist (e.symm u) (e.symm v)))
    simp only [Homeomorph.apply_symm_apply] at hEq
    exact arsinh_ratio_eq (z := e (γ • e.symm u)) (w := e (γ • e.symm v)) (z' := u) (w' := v) hEq
  let rad : ℕ → ℝ := fun n ↦ 1 - 1 / ((n : ℝ) + 2)
  have hrad_pos (n : ℕ) : 0 < rad n := by
    unfold rad
    have : 1 / ((n : ℝ) + 2) ≤ 1 / 2 := by gcongr; linarith
    linarith
  have hrad_mem (n : ℕ) (c : ACircle) : rad n • c.val ∈ ADisk := by
    rw [mem_ball_zero_iff, norm_smul, Real.norm_of_nonneg (hrad_pos n).le,
      acircle_norm c, mul_one]
    unfold rad; linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 2) by positivity]
  have hrad_tend (c : ACircle) :
      Tendsto (fun n : ℕ ↦ (⟨rad n • c.val, Metric.ball_subset_closedBall (hrad_mem n c)⟩ :
        AClosedDisk)) atTop (𝓝 ⟨c.val, Metric.sphere_subset_closedBall c.property⟩) := by
    rw [tendsto_subtype_rng]
    have ht : Tendsto rad atTop (𝓝 (1 : ℝ)) := by
      have hinv : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop
          (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
      simpa only [sub_zero] using tendsto_const_nhds (x := (1 : ℝ)).sub hinv
    simpa only [one_smul] using ht.smul (tendsto_const_nhds (x := c.val))
  let u : ℕ → ADisk := fun n ↦ ⟨rad n • a.val, hrad_mem n a⟩
  let v : ℕ → ADisk := fun n ↦ ⟨rad n • b.val, hrad_mem n b⟩
  let Fu : ℕ → ADisk := fun n ↦ e (γ • e.symm (u n))
  let Fv : ℕ → ADisk := fun n ↦ e (γ • e.symm (v n))
  have hFu : Tendsto (fun n ↦ (Fu n).val) atTop (𝓝 (boundary γ a).val) := by
    have h2 := continuous_subtypeVal.continuousAt.tendsto.comp
      (((deck γ).continuous.tendsto _).comp (hrad_tend a))
    rw [hdeck_circle] at h2
    exact h2.congr fun n ↦ by
      simpa only [Fu, u, Function.comp_apply, Homeomorph.apply_symm_apply] using
        hdeck_disk γ (e.symm (u n))
  have hFv : Tendsto (fun n ↦ (Fv n).val) atTop (𝓝 (boundary γ b).val) := by
    have h2 := continuous_subtypeVal.continuousAt.tendsto.comp
      (((deck γ).continuous.tendsto _).comp (hrad_tend b))
    rw [hdeck_circle] at h2
    exact h2.congr fun n ↦ by
      simpa only [Fv, v, Function.comp_apply, Homeomorph.apply_symm_apply] using
        hdeck_disk γ (e.symm (v n))
  refine crossPhi_limit_eq hab (fun heq ↦ hab ((boundary γ).injective heq)) u v Fu Fv
    (continuous_subtypeVal.continuousAt.tendsto.comp (hrad_tend a))
    (continuous_subtypeVal.continuousAt.tendsto.comp (hrad_tend b)) hFu hFv fun n ↦ ?_
  have huv : u n ≠ v n := fun heq ↦
    hab (Subtype.ext (smul_right_injective ℂ (hrad_pos n).ne' (congrArg Subtype.val heq)))
  have hFuv : Fu n ≠ Fv n := fun heq ↦
    huv (e.symm.injective (MulAction.injective γ (e.injective heq)))
  exact crossPhi_ratio_cancel huv hFuv (hratio z (u n)) (hratio z (v n)) (hratio (u n) (v n))

private lemma aKlein_norm_lt (z : ADisk) : ‖aKlein z.val‖ < 1 := by
  have hns := adisk_normSq_lt z
  have hpos : 0 < 1 + Complex.normSq z.val := by linarith [Complex.normSq_nonneg z.val]
  rw [aKlein, norm_smul, Real.norm_of_nonneg (by positivity)]
  have hsq : (2 / (1 + Complex.normSq z.val) * ‖z.val‖) ^ 2 < 1 := by
    rw [mul_pow, ← Complex.normSq_eq_norm_sq, div_pow, div_mul_eq_mul_div,
      div_lt_one (by positivity)]
    nlinarith
  nlinarith [norm_nonneg z.val, show 0 ≤ 2 / (1 + Complex.normSq z.val) * ‖z.val‖ by positivity]

private lemma crossPhi_eq_of_act_fix {z : ADisk} {a b a' b' : ℂ}
    (hs : a' + b' = a + b) (hm : a' * b' = a * b) (hphi : crossPhi z.val a' b' = 1 / 4) :
    crossPhi z.val a b = 1 / 4 := by
  have hsym (x y : ℂ) : crossPhi z.val x y = crossPhi z.val y x := by
    unfold crossPhi
    rw [mul_comm (Complex.normSq (z.val - x)), ← Complex.normSq_neg (y - x), neg_sub]
  rcases unit_roots_eq_of_sum_mul hs hm with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact hphi
  · rwa [hsym]

/-- The diagonal deck action on linked unordered ideal endpoint pairs is free. -/
lemma action_free_on_linked
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))))
    (deck : FundamentalGroup M o →* (AClosedDisk ≃ₜ AClosedDisk))
    (boundary : FundamentalGroup M o →* (ACircle ≃ₜ ACircle))
    (action : FundamentalGroup M o →* (AEndPairs ≃ₜ AEndPairs))
    (hdeck_disk : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
        (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val = (e (δ • x)).val)
    (hdeck_circle : ∀ (δ : FundamentalGroup M o) (z : ACircle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (haction : ∀ (δ : FundamentalGroup M o) (a b : ACircle) (q : AEndPairs),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    {γ : FundamentalGroup M o} {q₁ q₂ : AEndPairs}
    (hlink : (q₁, q₂) ∈ (currentIntersection action).1)
    (h1 : action γ q₁ = q₁) (h2 : action γ q₂ = q₂) : γ = 1 := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  rcases hlink with ⟨a, b, c, d, ha, hb, hc, hd, hab, hcd, hneg⟩
  dsimp only at hab hcd
  change aDet (b - a) (c - a) * aDet (b - a) (d - a) < 0 at hneg
  rcases q₁.property with ⟨a', b', _, _, hab', heq1'⟩
  have hab_ne : a ≠ b := by
    rcases unit_roots_eq_of_sum_mul (congrArg Prod.fst (hab.trans heq1'.symm))
        (congrArg Prod.snd (hab.trans heq1'.symm)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hab'
    · exact hab'.symm
  rcases q₂.property with ⟨c', d', _, _, hcd', heq2'⟩
  have hcd_ne : c ≠ d := by
    rcases unit_roots_eq_of_sum_mul (congrArg Prod.fst (hcd.trans heq2'.symm))
        (congrArg Prod.snd (hcd.trans heq2'.symm)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hcd'
    · exact hcd'.symm
  let ac : ACircle := ⟨a, mem_sphere_zero_iff_norm.mpr ha⟩
  let bc : ACircle := ⟨b, mem_sphere_zero_iff_norm.mpr hb⟩
  let cc : ACircle := ⟨c, mem_sphere_zero_iff_norm.mpr hc⟩
  let dc : ACircle := ⟨d, mem_sphere_zero_iff_norm.mpr hd⟩
  obtain ⟨w₀, ⟨hw₀_lt, hw₀_ab, hw₀_cd⟩, hw₀_uniq⟩ := linked_unique_klein_intersection hc hd hneg
  let z₀ : ADisk := ⟨aFromKlein w₀, aFromKlein_mem hw₀_lt⟩
  let z₁ : ADisk := e (γ • e.symm z₀)
  have hz₀_ab : crossPhi z₀.val a b = 1 / 4 :=
    (crossPhi_eq_quarter_iff ha hb hab_ne).mpr
      (by simpa [z₀, aKlein_aFromKlein hw₀_lt] using hw₀_ab)
  have hz₀_cd : crossPhi z₀.val c d = 1 / 4 :=
    (crossPhi_eq_quarter_iff hc hd hcd_ne).mpr
      (by simpa [z₀, aKlein_aFromKlein hw₀_lt] using hw₀_cd)
  have hact1 := haction γ ac bc q₁ hab.symm; rw [h1, ← hab] at hact1
  have hact2 := haction γ cc dc q₂ hcd.symm; rw [h2, ← hcd] at hact2
  have hz₁_ab : crossPhi z₁.val a b = 1 / 4 :=
    crossPhi_eq_of_act_fix (congrArg Prod.fst hact1.symm) (congrArg Prod.snd hact1.symm)
      ((crossPhi_invariant h o e hdist deck boundary hdeck_disk hdeck_circle γ z₀ ac bc
        (fun heq ↦ hab_ne (congrArg Subtype.val heq))).trans hz₀_ab)
  have hz₁_cd : crossPhi z₁.val c d = 1 / 4 :=
    crossPhi_eq_of_act_fix (congrArg Prod.fst hact2.symm) (congrArg Prod.snd hact2.symm)
      ((crossPhi_invariant h o e hdist deck boundary hdeck_disk hdeck_circle γ z₀ cc dc
        (fun heq ↦ hcd_ne (congrArg Subtype.val heq))).trans hz₀_cd)
  have hw₁_eq : aKlein z₁.val = w₀ :=
    hw₀_uniq (aKlein z₁.val) ⟨aKlein_norm_lt z₁,
      (crossPhi_eq_quarter_iff ha hb hab_ne).mp hz₁_ab,
      (crossPhi_eq_quarter_iff hc hd hcd_ne).mp hz₁_cd⟩
  have hz₁_eq : z₁ = z₀ := Subtype.ext <|
    aKlein_injective z₁.property z₀.property (hw₁_eq.trans (aKlein_aFromKlein hw₀_lt).symm)
  have hfix : γ • e.symm z₀ = e.symm z₀ :=
    e.injective (hz₁_eq.trans (e.apply_symm_apply z₀).symm)
  have hcov := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have _ := hcov.isCancelSMul
  exact IsCancelSMul.right_cancel γ 1 (e.symm z₀) (hfix.trans (one_smul _ _).symm)

/-- A universal cover homeomorphic to the unit disk has countable fundamental group. -/
lemma countable_fundamentalGroup
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [ConnectedSpace M]
    (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk) :
    Countable (FundamentalGroup M o) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : SecondCountableTopology (UniversalCover o) := e.secondCountableTopology
  have hcov := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have _ := hcov.isCancelSMul
  obtain ⟨x₀, _⟩ := hcov.surjective o
  let fiber := UniversalCover.proj (x₀ := o) ⁻¹' {UniversalCover.proj (x₀ := o) x₀}
  have hcm : IsCoveringMap (UniversalCover.proj (x₀ := o)) := UniversalCover.isCoveringMap o
  let _ : DiscreteTopology fiber :=
    (hcm (UniversalCover.proj (x₀ := o) x₀)).discreteTopology_fiber
  let _ : Countable fiber := countable_of_Lindelof_of_discrete
  let point (δ : FundamentalGroup M o) : fiber := ⟨δ • x₀, hcov.map_smul δ⟩
  exact (show Injective point from fun a b he ↦
    IsCancelSMul.right_cancel a b x₀ (congrArg Subtype.val he)).countable

end GrassmannianYangyang.Library.LinkedDeck
