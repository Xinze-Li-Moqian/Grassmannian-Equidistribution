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
# Freeness of the diagonal deck action on linked endpoint pairs

Provides the disk deck homomorphism `deckDisk`, countability of the fundamental group of a
second-countable universal cover, and freeness of the diagonal boundary action on linked
endpoint pairs via uniqueness of the Klein-model chord intersection.
-/

@[expose] public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti
open scoped ComplexConjugate ContDiff ENNReal Manifold Topology

namespace GrassmannianYangyang.Provider.MixedIntersectionBound

/-- The open unit disk in `ℂ`. -/
abbrev Disk := Metric.ball (0 : ℂ) 1
/-- The closed unit disk in `ℂ`. -/
abbrev ClosedDisk := Metric.closedBall (0 : ℂ) 1
/-- The unit circle in `ℂ`. -/
abbrev Circle := Metric.sphere (0 : ℂ) 1
/-- The space of unordered distinct boundary endpoint pairs on the unit circle. -/
abbrev Ends := {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

private def chordDet (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re
private def diskGap (z : ℂ) : ℝ := 1 - Complex.normSq z
private def toKlein (z : ℂ) : ℂ := (2 / (1 + Complex.normSq z) : ℝ) • z
private def fromKlein (w : ℂ) : ℂ := (1 / (1 + Real.sqrt (diskGap w)) : ℝ) • w
private def diskRatio (z w : ℂ) : ℝ := Complex.normSq (z - w) / (diskGap z * diskGap w)

private theorem diskGap_pos (z : Disk) : 0 < diskGap z.val := by
  have hz : ‖z.val‖ < 1 := by rw [← dist_zero_right]; exact Metric.mem_ball.mp z.property
  rw [diskGap, Complex.normSq_eq_norm_sq]
  nlinarith [norm_nonneg z.val]

private theorem circle_conj_mul {a : ℂ} (ha : ‖a‖ = 1) : conj a * a = 1 := by
  rw [mul_comm, Complex.mul_conj', ha]
  norm_num

private theorem chordEquation_iff_det {a b w : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) :
    w + conj w * (a * b) = a + b ↔ chordDet (b - a) (w - a) = 0 := by
  have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
  have hconj_ba : conj (b - a) * (a * b) = -(b - a) := by
    rw [map_sub, sub_mul]
    linear_combination a * circle_conj_mul hb - b * circle_conj_mul ha
  have hb_conj : b * conj (b - a) = -conj a * (b - a) := by
    rw [map_sub, mul_sub]
    linear_combination circle_conj_mul hb - circle_conj_mul ha
  have hprod : (w + conj w * (a * b) - (a + b)) * conj (b - a) =
      (w - a) * conj (b - a) - conj (w - a) * (b - a) := by
    have hwa : conj (w - a) = conj w - conj a := map_sub (starRingEnd ℂ) w a
    rw [hwa]
    linear_combination conj w * hconj_ba - hb_conj
  have hcne : conj (b - a) ≠ 0 := by
    intro h
    exact hba (by simpa using congrArg (starRingEnd ℂ) h)
  rw [← sub_eq_zero, ← mul_eq_zero_iff_right hcne, hprod, sub_eq_zero]
  constructor
  · intro h
    have hi := congrArg Complex.im h
    simp only [chordDet, Complex.mul_im, Complex.conj_re, Complex.conj_im] at hi ⊢
    linarith
  · intro h
    apply Complex.ext <;>
      simp only [Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im]
    · ring
    · unfold chordDet at h
      linarith

private theorem chord_det_affine (u a c d : ℂ) (t : ℝ) :
    chordDet u ((1 - t) • c + t • d - a) =
      (1 - t) * chordDet u (c - a) + t * chordDet u (d - a) := by
  simp only [chordDet, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
    Complex.smul_re, Complex.smul_im, smul_eq_mul]
  ring

private theorem chord_normSq_affine {c d : ℂ} (hc : ‖c‖ = 1) (hd : ‖d‖ = 1) (t : ℝ) :
    Complex.normSq ((1 - t) • c + t • d) = 1 - t * (1 - t) * Complex.normSq (c - d) := by
  have hc' : Complex.normSq c = 1 := by simp [Complex.normSq_eq_norm_sq, hc]
  have hd' : Complex.normSq d = 1 := by simp [Complex.normSq_eq_norm_sq, hd]
  simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
    Complex.sub_im, Complex.smul_re, Complex.smul_im, smul_eq_mul] at hc' hd' ⊢
  linear_combination (1 - t) * hc' + t * hd'

private theorem oppositeSigns_interpolate {r s : ℝ} (h : r * s < 0) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ (1 - t) * r + t * s = 0 := by
  have hn : r - s ≠ 0 := by
    intro h0
    have he := sub_eq_zero.mp h0
    rw [he] at h
    nlinarith
  refine ⟨r / (r - s), ?_, ?_, by field_simp [hn]; ring⟩
  · rcases mul_neg_iff.mp h with ⟨hr, hs⟩ | ⟨hr, hs⟩
    · exact div_pos hr (by linarith)
    · exact div_pos_of_neg_of_neg hr (by linarith)
  · rcases mul_neg_iff.mp h with ⟨hr, hs⟩ | ⟨hr, hs⟩
    · exact (div_lt_iff₀ (by linarith)).mpr (by linarith)
    · exact (div_lt_iff_of_neg (by linarith)).mpr (by linarith)

private theorem linked_has_kleinCrossing {Γ : Type*} [Group Γ]
    (action : Γ →* (Ends ≃ₜ Ends)) {q : Ends × Ends}
    (hq : q ∈ (currentIntersection action).1) :
    q.1.val.2 ≠ q.2.val.2 ∧
      ∃ w : ℂ, ‖w‖ < 1 ∧ w + conj w * q.1.val.2 = q.1.val.1 ∧
        w + conj w * q.2.val.2 = q.2.val.1 := by
  obtain ⟨a, b, c, d, ha, hb, hc, hd, hab, hcd, hsign⟩ := hq
  have hsign' : chordDet (b - a) (c - a) * chordDet (b - a) (d - a) < 0 := hsign
  have hab_ne : a ≠ b := by rintro rfl; simp [chordDet] at hsign'
  have hcd_ne : c ≠ d := by rintro rfl; exact (not_lt_of_ge (mul_self_nonneg _)) hsign'
  obtain ⟨t, ht₀, ht₁, ht⟩ := oppositeSigns_interpolate hsign'
  let w := (1 - t) • c + t • d
  have hw₂ : w + conj w * (c * d) = c + d := by
    apply (chordEquation_iff_det hc hd hcd_ne).mpr
    rw [show w = (1 - t) • c + t • d from rfl, chord_det_affine]
    simp [chordDet, mul_comm]
  have hw₁ : w + conj w * (a * b) = a + b :=
    (chordEquation_iff_det ha hb hab_ne).mpr ((chord_det_affine _ _ _ _ _).trans ht)
  have hnorm : ‖w‖ < 1 := by
    have hpos : 0 < Complex.normSq (c - d) := Complex.normSq_pos.mpr (sub_ne_zero.mpr hcd_ne)
    have hlt : Complex.normSq w < 1 := by
      rw [chord_normSq_affine hc hd]
      exact sub_lt_self _ (mul_pos (mul_pos ht₀ (by linarith)) hpos)
    rw [Complex.normSq_eq_norm_sq] at hlt
    nlinarith [norm_nonneg w]
  have hp : a * b ≠ c * d := by
    intro hp
    have hs : a + b = c + d := hw₁.symm.trans (hp ▸ hw₂)
    have hce : c + conj c * (a * b) = a + b := by
      rw [hp, hs, ← mul_assoc, circle_conj_mul hc, one_mul]
    have hz : chordDet (b - a) (c - a) = 0 := (chordEquation_iff_det ha hb hab_ne).mp hce
    rw [hz, zero_mul] at hsign'
    exact lt_irrefl 0 hsign'
  have hp1 := congrArg Prod.fst hab
  have hp2 := congrArg Prod.snd hab
  have hq1 := congrArg Prod.fst hcd
  have hq2 := congrArg Prod.snd hcd
  exact ⟨by rwa [← hp2, ← hq2], w, hnorm, by rwa [← hp1, ← hp2], by rwa [← hq1, ← hq2]⟩

private theorem klein_meeting_unique {p₁ p₂ s₁ s₂ w₁ w₂ : ℂ} (hp : p₁ ≠ p₂)
    (h11 : w₁ + conj w₁ * p₁ = s₁) (h12 : w₁ + conj w₁ * p₂ = s₂)
    (h21 : w₂ + conj w₂ * p₁ = s₁) (h22 : w₂ + conj w₂ * p₂ = s₂) : w₁ = w₂ := by
  have hconj : conj (w₁ - w₂) * (p₁ - p₂) = 0 := by
    rw [map_sub]
    linear_combination (h11 - h21) - (h12 - h22)
  have hcw : conj (w₁ - w₂) = 0 :=
    (mul_eq_zero.mp hconj).resolve_right (sub_ne_zero.mpr hp)
  exact sub_eq_zero.mp (by simpa using congrArg (starRingEnd ℂ) hcw)

private theorem toKlein_fromKlein_eq {w : ℂ} (hw : ‖w‖ < 1) :
    ‖fromKlein w‖ < 1 ∧ toKlein (fromKlein w) = w := by
  have hgap : 0 ≤ diskGap w := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg w]
  let r := Real.sqrt (diskGap w)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hnorm : ‖fromKlein w‖ < 1 := by
    unfold fromKlein
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    calc 1 / (1 + r) * ‖w‖ ≤ 1 * ‖w‖ := by
          gcongr; exact (div_le_one (by positivity)).mpr (by linarith)
      _ < 1 := by simpa using hw
  have hrsq : r ^ 2 + Complex.normSq w = 1 := by
    have h := Real.sq_sqrt hgap
    unfold diskGap at h
    change r ^ 2 = _ at h
    linarith
  have hsmul (t : ℝ) (z : ℂ) : Complex.normSq (t • z) = t ^ 2 * Complex.normSq z := by
    rw [Complex.real_smul, map_mul, Complex.normSq_ofReal, sq]
  refine ⟨hnorm, ?_⟩
  unfold toKlein fromKlein
  change (2 / (1 + Complex.normSq ((1 / (1 + r) : ℝ) • w)) : ℝ) •
    ((1 / (1 + r) : ℝ) • w) = w
  rw [hsmul, smul_smul]
  have hden : 1 + (1 / (1 + r)) ^ 2 * Complex.normSq w = 2 / (1 + r) := by
    field_simp; nlinarith only [hrsq]
  rw [hden]
  have heq : 2 / (2 / (1 + r)) * (1 / (1 + r)) = 1 := by field_simp
  rw [heq, one_smul]

private theorem toKlein_injective_on_disk {z₁ z₂ : Disk}
    (h : toKlein z₁.val = toKlein z₂.val) : z₁ = z₂ := by
  have hfrom (z : Disk) : fromKlein (toKlein z.val) = z.val := by
    have hsmul (t : ℝ) (w : ℂ) : Complex.normSq (t • w) = t ^ 2 * Complex.normSq w := by
      rw [Complex.real_smul, map_mul, Complex.normSq_ofReal, sq]
    have hp : 0 < 1 + Complex.normSq z.val := by linarith [Complex.normSq_nonneg z.val]
    have hgap_eq : diskGap (toKlein z.val) = (diskGap z.val / (1 + Complex.normSq z.val)) ^ 2 := by
      unfold diskGap toKlein; rw [hsmul]; field_simp [hp.ne']; ring
    have hr : 0 ≤ diskGap z.val / (1 + Complex.normSq z.val) :=
      div_nonneg (diskGap_pos z).le hp.le
    unfold fromKlein; rw [hgap_eq, Real.sqrt_sq hr]; unfold toKlein; rw [smul_smul]
    have hne : 1 + diskGap z.val / (1 + Complex.normSq z.val) ≠ 0 := by linarith
    have heq : 1 / (1 + diskGap z.val / (1 + Complex.normSq z.val)) *
        (2 / (1 + Complex.normSq z.val)) = 1 := by
      unfold diskGap at hne ⊢; field_simp [hp.ne', hne]; ring
    rw [heq, one_smul]
  exact Subtype.ext (by rw [← hfrom z₁, ← hfrom z₂, h])

private theorem ideal_chord_distance_identity (z : ℂ) {a b : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    toKlein z + conj (toKlein z) * (a * b) = a + b ↔
      Complex.normSq (a - b) * diskGap z ^ 2 =
        4 * (Complex.normSq (a - z) * Complex.normSq (b - z)) := by
  have hden (c : ℂ) (hc : ‖c‖ = 1) : Complex.normSq (1 - conj z * c) = Complex.normSq (c - z) := by
    have h : conj (c - z) * c = 1 - conj z * c := by rw [map_sub, sub_mul, circle_conj_mul hc]
    rw [← h, map_mul, Complex.normSq_conj, Complex.normSq_eq_norm_sq c, hc]; norm_num
  let u := (a - z) * (1 - conj z * b)
  let v := (b - z) * (1 - conj z * a)
  let p := Complex.normSq (a - z) * Complex.normSq (b - z)
  have hz : z * conj z = (Complex.normSq z : ℂ) := Complex.mul_conj z
  have hu : Complex.normSq u = p := by simp only [u, p, map_mul, hden b hb]
  have hv : Complex.normSq v = p := by simp only [v, p, map_mul, hden a ha]; ring
  have hsub : u - v = (a - b) * (diskGap z : ℂ) := by
    simp only [u, v, diskGap, Complex.ofReal_sub, Complex.ofReal_one]
    linear_combination (b - a) * hz
  have hnorm : Complex.normSq (u + v) = 4 * p - Complex.normSq (a - b) * diskGap z ^ 2 := by
    have hp : Complex.normSq (u + v) + Complex.normSq (u - v) =
        2 * (Complex.normSq u + Complex.normSq v) := by
      simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im]; ring
    rw [hu, hv, hsub, map_mul, Complex.normSq_ofReal] at hp; linarith
  have hadd : u + v = ((1 + Complex.normSq z : ℝ) : ℂ) * (a + b) -
      2 * (z + conj z * (a * b)) := by
    simp only [u, v, Complex.ofReal_add, Complex.ofReal_one]
    linear_combination (a + b) * hz
  have hd : (1 + (Complex.normSq z : ℂ)) ≠ 0 := by
    rw [← Complex.ofReal_one, ← Complex.ofReal_add, Complex.ofReal_ne_zero]
    linarith [Complex.normSq_nonneg z]
  have hline : toKlein z + conj (toKlein z) * (a * b) = a + b ↔ u + v = 0 := by
    simp only [toKlein, Complex.real_smul, Complex.ofReal_div, Complex.ofReal_ofNat,
      Complex.ofReal_add, Complex.ofReal_one, map_mul, map_div₀, Complex.conj_ofReal,
      map_add, map_one, map_ofNat, hadd]
    constructor
    · intro h
      field_simp [hd] at h
      linear_combination -h
    · intro h
      field_simp [hd]
      linear_combination -h
  rw [hline, ← Complex.normSq_eq_zero, hnorm, sub_eq_zero, eq_comm]

private theorem ideal_chord_transport
    (F : ClosedDisk ≃ₜ ClosedDisk) (f : Disk → Disk) (bnd : Circle → Circle)
    (hf : ∀ z : Disk, (F ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (f z).val)
    (hB : ∀ a : Circle, (F ⟨a.val, Metric.sphere_subset_closedBall a.property⟩).val = (bnd a).val)
    (hRatio : ∀ a b : Disk, diskRatio (f a).val (f b).val = diskRatio a.val b.val)
    (z : Disk) (a b : Circle)
    (hm : toKlein z.val + conj (toKlein z.val) * (a.val * b.val) = a.val + b.val) :
    toKlein (f z).val + conj (toKlein (f z).val) * ((bnd a).val * (bnd b).val) =
      (bnd a).val + (bnd b).val := by
  have hc (u : Circle) : ‖u.val‖ = 1 := by
    rw [← dist_zero_right]; exact Metric.mem_sphere.mp u.property
  have hmul (x y : Disk) : diskRatio x.val y.val * (diskGap x.val * diskGap y.val) =
      Complex.normSq (x.val - y.val) :=
    div_mul_cancel₀ _ (mul_pos (diskGap_pos x) (diskGap_pos y)).ne'
  let rad (u : Circle) (n : ℕ) : Disk :=
    ⟨(1 - 1 / ((n : ℝ) + 1) : ℝ) • u.val, by
      have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have ht : 0 ≤ 1 - 1 / ((n : ℝ) + 1) :=
        sub_nonneg.mpr ((div_le_one hn).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n]))
      rw [Metric.mem_ball, dist_zero_right, norm_smul, Real.norm_eq_abs, abs_of_nonneg ht,
        hc u, mul_one]
      exact sub_lt_self _ (one_div_pos.mpr hn)⟩
  have hrad (u : Circle) : Tendsto (fun n ↦ (rad u n).val) atTop (𝓝 u.val) := by
    have h : Tendsto (fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 1)) atTop (𝓝 (1 - 0 : ℝ)) :=
      tendsto_const_nhds.sub tendsto_one_div_add_atTop_nhds_zero_nat
    simpa only [rad, sub_zero, one_smul] using h.smul (tendsto_const_nhds (x := u.val))
  have hfrad (u : Circle) : Tendsto (fun n ↦ (f (rad u n)).val) atTop (𝓝 (bnd u).val) := by
    have h1 : Tendsto (fun n ↦ (⟨(rad u n).val, Metric.ball_subset_closedBall (rad u n).property⟩ :
        ClosedDisk)) atTop (𝓝 ⟨u.val, Metric.sphere_subset_closedBall u.property⟩) :=
      tendsto_subtype_rng.mpr (hrad u)
    simpa only [Function.comp_def, hf, hB] using
      (continuous_subtypeVal.comp F.continuous).continuousAt.tendsto.comp h1
  have hcross : Complex.normSq ((bnd a).val - (bnd b).val) * diskGap (f z).val ^ 2 *
        (Complex.normSq (a.val - z.val) * Complex.normSq (b.val - z.val)) =
      Complex.normSq (a.val - b.val) * diskGap z.val ^ 2 *
        (Complex.normSq ((bnd a).val - (f z).val) * Complex.normSq ((bnd b).val - (f z).val)) := by
    have hz : Tendsto (fun _ : ℕ ↦ z.val) atTop (𝓝 z.val) := tendsto_const_nhds
    have hfz : Tendsto (fun _ : ℕ ↦ (f z).val) atTop (𝓝 (f z).val) := tendsto_const_nhds
    have hL := ((Complex.continuous_normSq.continuousAt.tendsto.comp
        ((hfrad a).sub (hfrad b))).mul (tendsto_const_nhds (x := diskGap (f z).val ^ 2))).mul
      ((Complex.continuous_normSq.continuousAt.tendsto.comp ((hrad a).sub hz)).mul
        (Complex.continuous_normSq.continuousAt.tendsto.comp ((hrad b).sub hz)))
    have hR := ((Complex.continuous_normSq.continuousAt.tendsto.comp
        ((hrad a).sub (hrad b))).mul (tendsto_const_nhds (x := diskGap z.val ^ 2))).mul
      ((Complex.continuous_normSq.continuousAt.tendsto.comp ((hfrad a).sub hfz)).mul
        (Complex.continuous_normSq.continuousAt.tendsto.comp ((hfrad b).sub hfz)))
    refine tendsto_nhds_unique hL (hR.congr fun n ↦ ?_)
    simp only [Function.comp_apply]
    rw [← hmul (f (rad a n)) (f (rad b n)), ← hmul (rad a n) z, ← hmul (rad b n) z,
      ← hmul (rad a n) (rad b n), ← hmul (f (rad a n)) (f z), ← hmul (f (rad b n)) (f z),
      hRatio (rad a n) (rad b n), hRatio (rad a n) z, hRatio (rad b n) z]
    ring
  have hnz (u : Circle) : Complex.normSq (u.val - z.val) ≠ 0 := by
    intro h0
    have h := sub_eq_zero.mp (Complex.normSq_eq_zero.mp h0)
    have hz : ‖z.val‖ < 1 := by rw [← dist_zero_right]; exact z.property
    rw [← h, hc u] at hz; exact lt_irrefl 1 hz
  rw [(ideal_chord_distance_identity z.val (hc a) (hc b)).mp hm] at hcross
  apply (ideal_chord_distance_identity (f z).val (hc (bnd a)) (hc (bnd b))).mpr
  apply mul_right_cancel₀ (mul_ne_zero (hnz a) (hnz b))
  linear_combination hcross

/-- Countability of the deck group from a covering map with second-countable total space. -/
theorem countable_deck_of_cover {U M Γ : Type*} [TopologicalSpace U]
    [SecondCountableTopology U] [TopologicalSpace M] [Group Γ] [MulAction Γ U] [IsCancelSMul Γ U]
    {p : U → M} (hp : IsCoveringMap p) (hproj : ∀ (γ : Γ) (z : U), p (γ • z) = p z)
    (z₀ : U) :
    Countable Γ := by
  let fiber := p ⁻¹' {p z₀}
  let : DiscreteTopology fiber := (hp (p z₀)).discreteTopology_fiber
  let : Countable fiber := countable_of_Lindelof_of_discrete
  let point (γ : Γ) : fiber := ⟨γ • z₀, hproj γ z₀⟩
  exact (show Injective point from fun a b he ↦
    IsCancelSMul.right_cancel a b z₀ (congrArg Subtype.val he)).countable

/-- The deck action on the Poincaré open disk induced by `e : UniversalCover o ≃ₜ Disk`. -/
def deckDisk
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (o : M)
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (e : UniversalCover o ≃ₜ Disk) :
    FundamentalGroup M o →* (Disk ≃ₜ Disk) where
  toFun δ := e.symm.trans ((Homeomorph.smul δ).trans e)
  map_one' := by ext z; simp
  map_mul' δ₁ δ₂ := by ext z; simp [mul_smul]

private theorem diskRatio_of_edist_eq {a b fa fb : Disk}
    (heq : ENNReal.ofReal (2 * Real.arsinh (‖fa.val - fb.val‖ /
        Real.sqrt ((1 - ‖fa.val‖ ^ 2) * (1 - ‖fb.val‖ ^ 2)))) =
      ENNReal.ofReal (2 * Real.arsinh (‖a.val - b.val‖ /
        Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2))))) :
    diskRatio fa.val fb.val = diskRatio a.val b.val := by
  have hnn (x y : Disk) : 0 ≤ 2 * Real.arsinh (‖x.val - y.val‖ /
      Real.sqrt ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))) :=
    mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr (by positivity))
  have hreal := (ENNReal.ofReal_eq_ofReal_iff (hnn fa fb) (hnn a b)).mp heq
  have harg : ‖fa.val - fb.val‖ / Real.sqrt ((1 - ‖fa.val‖ ^ 2) * (1 - ‖fb.val‖ ^ 2)) =
      ‖a.val - b.val‖ / Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2)) :=
    Real.arsinh_injective (by linarith only [hreal])
  have hsq := congrArg (fun r : ℝ ↦ r ^ 2) harg
  have hg (x y : Disk) : 0 ≤ (1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2) := by
    simpa only [diskGap, Complex.normSq_eq_norm_sq] using
      (mul_pos (diskGap_pos x) (diskGap_pos y)).le
  rw [div_pow, div_pow, Real.sq_sqrt (hg fa fb), Real.sq_sqrt (hg a b),
    ← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq,
    ← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq,
    ← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq] at hsq
  exact hsq

/-- The diagonal deck action on ordered linked endpoint pairs is free. -/
theorem action_free_on_linked
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (k : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk),
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
        (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
        (action : FundamentalGroup M o →* (Ends ≃ₜ Ends)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : Circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Ends),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val,
                (boundary δ a).val * (boundary δ b).val)) →
        ∀ (q : Ends × Ends), q ∈ (currentIntersection action).1 →
          ∀ (γ δ : FundamentalGroup M o),
            (action γ q.1, action γ q.2) = (action δ q.1, action δ q.2) → γ = δ := by
  dsimp only
  let I := 𝓘(ℝ, B)
  let : LocallyPathConnectedSpace M := I.locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := I.semilocallySimplyConnectedSpace M
  let : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace I x) :=
    ⟨(k.universalCover o).toRiemannianMetric⟩
  let : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨k.toRiemannianMetric⟩
  intro e hdist deck boundary action hdeck hbdry hact q hq γ δ hgd
  let η : FundamentalGroup M o := δ⁻¹ * γ
  have hcancel (r : Ends) : action δ⁻¹ (action δ r) = r := by
    rw [← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel, map_one]; rfl
  have hfix₁ : action η q.1 = q.1 := by
    have h1 := congrArg (fun p : Ends × Ends ↦ action δ⁻¹ p.1) hgd
    simpa only [η, map_mul, Homeomorph.mul_apply, hcancel] using h1
  have hfix₂ : action η q.2 = q.2 := by
    have h2 := congrArg (fun p : Ends × Ends ↦ action δ⁻¹ p.2) hgd
    simpa only [η, map_mul, Homeomorph.mul_apply, hcancel] using h2
  obtain ⟨hp_ne, w, hw_lt, hw₁, hw₂⟩ := linked_has_kleinCrossing action hq
  obtain ⟨hz₀_lt, hz₀_klein⟩ := toKlein_fromKlein_eq hw_lt
  let z₀ : Disk := ⟨fromKlein w, Metric.mem_ball.mpr (by rwa [dist_zero_right])⟩
  let f : Disk → Disk := fun z ↦ e (η • e.symm z)
  have hf_deck (z : Disk) :
      (deck η ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (f z).val := by
    simpa only [f, Homeomorph.apply_symm_apply] using hdeck η (e.symm z)
  have hratio (a b : Disk) : diskRatio (f a).val (f b).val = diskRatio a.val b.val := by
    have hp : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
      UniversalCover.isQuotientCoveringMap
    have hloc : IsLocalRiemannianIsometry I I (UniversalCover.proj (x₀ := o)) :=
      k.isLocalRiemannianIsometry_universalCoverProj o
    have heq : Manifold.riemannianEDist I (η • e.symm a) (η • e.symm b) =
        Manifold.riemannianEDist I (e.symm a) (e.symm b) := by
      simpa using (hp.deckIsometry hloc η).riemannianEDist_eq (e.symm a) (e.symm b)
    rw [hdist (η • e.symm a) (η • e.symm b), hdist (e.symm a) (e.symm b)] at heq
    simp only [Homeomorph.apply_symm_apply] at heq
    exact diskRatio_of_edist_eq heq
  have htr (r : Ends) (hr : toKlein z₀.val + conj (toKlein z₀.val) * r.val.2 = r.val.1) :
      toKlein (f z₀).val + conj (toKlein (f z₀).val) * (action η r).val.2 = (action η r).val.1 := by
    obtain ⟨a, b, ha, hb, _, hab⟩ := r.property
    let ac : Circle := ⟨a, by rw [Metric.mem_sphere, dist_zero_right]; exact ha⟩
    let bc : Circle := ⟨b, by rw [Metric.mem_sphere, dist_zero_right]; exact hb⟩
    have hm : toKlein z₀.val + conj (toKlein z₀.val) * (ac.val * bc.val) = ac.val + bc.val := by
      simpa only [ac, bc, ← (Prod.mk.inj hab).1, ← (Prod.mk.inj hab).2] using hr
    have hact_r := hact η ac bc r hab.symm
    have ht := ideal_chord_transport (deck η) f (boundary η) hf_deck (hbdry η) hratio z₀ ac bc hm
    rw [hact_r]; exact ht
  have hf1 : toKlein (f z₀).val + conj (toKlein (f z₀).val) * q.1.val.2 = q.1.val.1 := by
    rw [← hfix₁]; exact htr q.1 (by rwa [hz₀_klein])
  have hf2 : toKlein (f z₀).val + conj (toKlein (f z₀).val) * q.2.val.2 = q.2.val.1 := by
    rw [← hfix₂]; exact htr q.2 (by rwa [hz₀_klein])
  have hfz_klein : toKlein (f z₀).val = toKlein z₀.val :=
    (klein_meeting_unique hp_ne hf1 hf2 hw₁ hw₂).trans hz₀_klein.symm
  have hfz : f z₀ = z₀ := toKlein_injective_on_disk hfz_klein
  have hsmul : η • e.symm z₀ = (1 : FundamentalGroup M o) • e.symm z₀ := by
    rw [one_smul]
    exact e.injective (by simpa only [f, Homeomorph.apply_symm_apply] using hfz)
  have hη1 : η = 1 := IsCancelSMul.right_cancel η 1 (e.symm z₀) hsmul
  exact (inv_mul_eq_one.mp hη1).symm

end GrassmannianYangyang.Provider.MixedIntersectionBound
