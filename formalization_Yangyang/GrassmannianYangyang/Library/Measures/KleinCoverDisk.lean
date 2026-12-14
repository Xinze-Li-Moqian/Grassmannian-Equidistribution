module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Library.Measures.KleinCover
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# Hyperbolic Klein-disk geometry, Möbius classification, and ideal lines

Shared library lemmas for the Klein–Poincaré disk conjugacy, Möbius isometry classification,
area preservation, Bonahon line coordinates, chord crossing, and limit-set density.
-/

public noncomputable section

open Bundle Filter Function Manifold Module Set TauCeti TauCeti.Manifold
open TauCeti.Manifold.Orientation
open scoped ComplexConjugate ContDiff ENNReal Manifold NNReal Topology

namespace GrassmannianYangyang.Library.KleinCover

/-- The closed unit disk in `ℂ`. -/
abbrev ClosedDisk : Type := Metric.closedBall (0 : ℂ) 1

/-- The unit circle in `ℂ`. -/
abbrev Circle : Type := Metric.sphere (0 : ℂ) 1

/-- Unordered pairs of distinct ideal endpoints encoded by sum and product. -/
abbrev Ends : Type :=
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

/-- Bonahon's space of geodesic lines `(foot, direction²)` in the Klein disk. -/
abbrev Line : Type :=
  {l : ℂ × ℂ // ‖l.1‖ < 1 ∧ ‖l.2‖ = 1 ∧ l.2 * conj l.1 = -l.1}

/-- Bonahon's line incidence predicate in the Klein disk. -/
@[expose] def onLine (l : Line) (z : Disk) : Prop :=
  l.val.2 * conj (z.val - l.val.1) = z.val - l.val.1

/-- Signed 2D area determinant on `ℂ`. -/
@[expose] def area (z w : ℂ) : ℝ := z.re * w.im - z.im * w.re

/-- Bonahon's squared hyperbolic cosine in Klein coordinates. -/
@[expose] def coshSq (x y : Disk) : ℝ :=
  (1 - (x.val * conj y.val).re) ^ 2 / ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))

/-- The Euclidean gap `1 - ‖z‖²` in the unit disk. -/
@[expose] def diskGap (z : ℂ) : ℝ := 1 - Complex.normSq z

/-- Every point of `Disk` has complex norm strictly less than `1`. -/
theorem disk_norm_lt_one (z : Disk) : ‖z.val‖ < 1 := by
  rw [← dist_zero_right]
  exact Metric.mem_ball.mp z.property

/-- `diskGap` is strictly positive on the open unit disk. -/
theorem diskGap_pos (z : Disk) : 0 < diskGap z.val := by
  have hz : ‖z.val‖ < 1 := disk_norm_lt_one z
  dsimp only [diskGap]
  rw [Complex.normSq_eq_norm_sq]
  nlinarith [norm_nonneg z.val]

/-- The squared Poincaré ratio `‖z - w‖² / ((1 - ‖z‖²)(1 - ‖w‖²))`. -/
def diskRatio (z w : ℂ) : ℝ := Complex.normSq (z - w) / (diskGap z * diskGap w)

/-- Clearing the denominator in `diskRatio`. -/
theorem diskRatio_mul_gaps (z w : Disk) :
    diskRatio z.val w.val * (diskGap z.val * diskGap w.val) = Complex.normSq (z.val - w.val) :=
  div_mul_cancel₀ _ (mul_pos (diskGap_pos z) (diskGap_pos w)).ne'

/-- Equal Poincaré distances imply equal `diskRatio`. -/
theorem diskRatio_eq_of_dist_eq {a b c d : Disk}
    (h : 2 * Real.arsinh (‖a.val - b.val‖ /
        Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2))) =
      2 * Real.arsinh (‖c.val - d.val‖ /
        Real.sqrt ((1 - ‖c.val‖ ^ 2) * (1 - ‖d.val‖ ^ 2)))) :
    diskRatio a.val b.val = diskRatio c.val d.val := by
  have hg (x y : Disk) : 0 ≤ (1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2) := by
    simpa only [diskGap, Complex.normSq_eq_norm_sq] using
      (mul_pos (diskGap_pos x) (diskGap_pos y)).le
  have hr : ‖a.val - b.val‖ / Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2)) =
      ‖c.val - d.val‖ / Real.sqrt ((1 - ‖c.val‖ ^ 2) * (1 - ‖d.val‖ ^ 2)) :=
    Real.arsinh_injective (by linarith only [h])
  have hs := congrArg (fun t : ℝ ↦ t ^ 2) hr
  rwa [div_pow, div_pow, Real.sq_sqrt (hg a b), Real.sq_sqrt (hg c d),
    ← Complex.normSq_eq_norm_sq (a.val - b.val), ← Complex.normSq_eq_norm_sq (c.val - d.val),
    ← Complex.normSq_eq_norm_sq a.val, ← Complex.normSq_eq_norm_sq b.val,
    ← Complex.normSq_eq_norm_sq c.val, ← Complex.normSq_eq_norm_sq d.val] at hs

/-- Poincaré-to-Klein coordinate map `z ↦ 2z / (1 + ‖z‖²)`. -/
@[expose] def toKlein (z : ℂ) : ℂ := (2 / (1 + Complex.normSq z) : ℝ) • z

/-- Klein-to-Poincaré inverse `w ↦ w / (1 + √(1 - ‖w‖²))`. -/
@[expose] def fromKlein (w : ℂ) : ℂ := (1 / (1 + Real.sqrt (diskGap w)) : ℝ) • w

private theorem real_smul_normSq (r : ℝ) (z : ℂ) :
    Complex.normSq (r • z) = r ^ 2 * Complex.normSq z := by
  rw [Complex.normSq_eq_norm_sq, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
    ← Complex.normSq_eq_norm_sq]

/-- `diskGap` transforms quadratically under `toKlein`. -/
theorem toKlein_gap (z : ℂ) :
    diskGap (toKlein z) = (diskGap z / (1 + Complex.normSq z)) ^ 2 := by
  unfold diskGap toKlein
  rw [real_smul_normSq]
  have h : 1 + Complex.normSq z ≠ 0 := by linarith [Complex.normSq_nonneg z]
  field_simp [h]
  ring

/-- `toKlein` preserves the open unit disk. -/
theorem toKlein_norm_lt (z : Disk) : ‖toKlein z.val‖ < 1 := by
  have h : 0 < diskGap (toKlein z.val) := by
    rw [toKlein_gap]
    exact pow_pos (div_pos (diskGap_pos z) (by linarith [Complex.normSq_nonneg z.val])) _
  rw [diskGap, Complex.normSq_eq_norm_sq] at h
  nlinarith [norm_nonneg (toKlein z.val)]

/-- `fromKlein` preserves the open unit disk. -/
theorem fromKlein_norm_lt {w : ℂ} (hw : ‖w‖ < 1) : ‖fromKlein w‖ < 1 := by
  have hd : 1 ≤ 1 + Real.sqrt (diskGap w) := le_add_of_nonneg_right (Real.sqrt_nonneg _)
  unfold fromKlein
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  calc 1 / (1 + Real.sqrt (diskGap w)) * ‖w‖ ≤ 1 * ‖w‖ := by
        gcongr
        exact (div_le_one (by positivity)).mpr hd
    _ < 1 := by simpa using hw

/-- `toKlein` cancels `fromKlein` on the open unit disk. -/
theorem toKlein_fromKlein {w : ℂ} (hw : ‖w‖ < 1) : toKlein (fromKlein w) = w := by
  let r := Real.sqrt (diskGap w)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hgap : 0 ≤ diskGap w := by
    rw [diskGap, Complex.normSq_eq_norm_sq]
    nlinarith [norm_nonneg w]
  have hrsq : r ^ 2 + Complex.normSq w = 1 := by
    have h := Real.sq_sqrt hgap
    unfold diskGap at h
    change r ^ 2 = _ at h
    linarith
  unfold toKlein fromKlein
  change (2 / (1 + Complex.normSq ((1 / (1 + r) : ℝ) • w)) : ℝ) •
    ((1 / (1 + r) : ℝ) • w) = w
  rw [real_smul_normSq, smul_smul]
  have hden : 1 + (1 / (1 + r)) ^ 2 * Complex.normSq w = 2 / (1 + r) := by
    field_simp
    nlinarith only [hrsq]
  rw [hden]
  have heq : 2 / (2 / (1 + r)) * (1 / (1 + r)) = 1 := by field_simp
  rw [heq, one_smul]

/-- `fromKlein` cancels `toKlein` on the open unit disk. -/
theorem fromKlein_toKlein (z : Disk) : fromKlein (toKlein z.val) = z.val := by
  have hp : 0 < 1 + Complex.normSq z.val := by linarith [Complex.normSq_nonneg z.val]
  have hr : 0 ≤ diskGap z.val / (1 + Complex.normSq z.val) :=
    div_nonneg (diskGap_pos z).le hp.le
  unfold fromKlein
  rw [toKlein_gap, Real.sqrt_sq hr]
  unfold toKlein
  rw [smul_smul]
  have hne : 1 + diskGap z.val / (1 + Complex.normSq z.val) ≠ 0 := by linarith
  have heq : 1 / (1 + diskGap z.val / (1 + Complex.normSq z.val)) *
      (2 / (1 + Complex.normSq z.val)) = 1 := by
    unfold diskGap at hne ⊢
    field_simp [hp.ne', hne]
    ring
  rw [heq, one_smul]

/-- The Poincaré-to-Klein homeomorphism of the open unit disk. -/
@[expose] def toKleinEquiv : Disk ≃ₜ Disk where
  toFun z := ⟨toKlein z.val, Metric.mem_ball.mpr (by rw [dist_zero_right]; exact toKlein_norm_lt z)⟩
  invFun w := ⟨fromKlein w.val, Metric.mem_ball.mpr (by
    rw [dist_zero_right]; exact fromKlein_norm_lt (disk_norm_lt_one w))⟩
  left_inv z := Subtype.ext (fromKlein_toKlein z)
  right_inv w := Subtype.ext (toKlein_fromKlein (disk_norm_lt_one w))
  continuous_toFun := by
    apply Continuous.subtype_mk
    unfold toKlein
    have hc : Continuous (fun z : Disk ↦ (2 / (1 + Complex.normSq z.val) : ℝ)) :=
      continuous_const.div (continuous_const.add (Complex.continuous_normSq.comp
        continuous_subtypeVal)) (fun z ↦ by linarith [Complex.normSq_nonneg z.val])
    exact hc.smul continuous_subtypeVal
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold fromKlein diskGap
    have hc : Continuous (fun w : Disk ↦ (1 / (1 + Real.sqrt (1 - Complex.normSq w.val)) : ℝ)) :=
      continuous_const.div (continuous_const.add (Real.continuous_sqrt.comp
        (continuous_const.sub (Complex.continuous_normSq.comp continuous_subtypeVal))))
        (fun w ↦ by linarith [Real.sqrt_nonneg (1 - Complex.normSq w.val)])
    exact hc.smul continuous_subtypeVal

/-- `coshSq` in Klein coordinates equals `(1 + 2 * diskRatio)²` in Poincaré coordinates. -/
theorem coshSq_toKlein (z w : Disk) :
    coshSq (toKleinEquiv z) (toKleinEquiv w) = (1 + 2 * diskRatio z.val w.val) ^ 2 := by
  have hz : 0 < 1 + Complex.normSq z.val := by linarith [Complex.normSq_nonneg z.val]
  have hw : 0 < 1 + Complex.normSq w.val := by linarith [Complex.normSq_nonneg w.val]
  have hgz : 0 < diskGap z.val := diskGap_pos z
  have hgw : 0 < diskGap w.val := diskGap_pos w
  have hden : (1 - ‖(toKleinEquiv z).val‖ ^ 2) * (1 - ‖(toKleinEquiv w).val‖ ^ 2) =
      (diskGap z.val / (1 + Complex.normSq z.val)) ^ 2 *
        (diskGap w.val / (1 + Complex.normSq w.val)) ^ 2 := by
    rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq]
    exact congrArg₂ (· * ·) (toKlein_gap z.val) (toKlein_gap w.val)
  have hre : ((toKleinEquiv z).val * conj (toKleinEquiv w).val).re =
      (4 / ((1 + Complex.normSq z.val) * (1 + Complex.normSq w.val))) *
        (z.val * conj w.val).re := by
    change (toKlein z.val * conj (toKlein w.val)).re = _
    unfold toKlein
    simp only [Complex.real_smul, map_mul, Complex.conj_ofReal, Complex.mul_re, Complex.mul_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.conj_re, Complex.conj_im]
    field_simp [hz.ne', hw.ne']
    ring
  have hnum : 1 - ((toKleinEquiv z).val * conj (toKleinEquiv w).val).re =
      (diskGap z.val * diskGap w.val + 2 * Complex.normSq (z.val - w.val)) /
        ((1 + Complex.normSq z.val) * (1 + Complex.normSq w.val)) := by
    rw [hre]
    unfold diskGap
    have hns : Complex.normSq (z.val - w.val) =
        Complex.normSq z.val + Complex.normSq w.val - 2 * (z.val * conj w.val).re := by
      simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
        Complex.conj_re, Complex.conj_im]
      ring
    rw [hns]
    field_simp [hz.ne', hw.ne']
    ring
  unfold coshSq diskRatio
  rw [hden, hnum]
  field_simp [hz.ne', hw.ne', hgz.ne', hgw.ne']

/-! ### Möbius classification of Poincaré disk isometries -/

/-- The standard hyperbolic translation `z ↦ (z - a) / (1 - conj a * z)` of the Poincaré disk. -/
def mobius (a z : ℂ) : ℂ := (z - a) / (1 - conj a * z)

/-- Explicit formula for `mobius a z`. -/
theorem mobius_apply (a z : ℂ) : mobius a z = (z - a) / (1 - conj a * z) := by
  rfl

/-- Algebraic identity for `1 - ‖mobius a z‖²`. -/
theorem mobius_denom_sub_num (a z : ℂ) :
    Complex.normSq (1 - conj a * z) - Complex.normSq (z - a) = diskGap a * diskGap z := by
  unfold diskGap
  simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im,
    Complex.one_re, Complex.one_im, Complex.conj_re, Complex.conj_im]
  ring

/-- `mobius a` has nonzero denominator on the open unit disk when `‖a‖ < 1`. -/
theorem mobius_denom_ne_zero {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    1 - conj a * z ≠ 0 := by
  have hga : 0 < diskGap a := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg a]
  have hgz : 0 < diskGap z := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg z]
  have hpos : 0 < Complex.normSq (1 - conj a * z) := by
    linarith [mobius_denom_sub_num a z, Complex.normSq_nonneg (z - a), mul_pos hga hgz]
  exact Complex.normSq_pos.mp hpos

/-- `mobius a` maps the open unit disk into itself when `‖a‖ < 1`. -/
theorem mobius_norm_lt_one {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) : ‖mobius a z‖ < 1 := by
  have hga : 0 < diskGap a := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg a]
  have hgz : 0 < diskGap z := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg z]
  have hpos : 0 < Complex.normSq (1 - conj a * z) :=
    Complex.normSq_pos.mpr (mobius_denom_ne_zero ha hz)
  have hlt : Complex.normSq (z - a) < Complex.normSq (1 - conj a * z) := by
    linarith [mobius_denom_sub_num a z, mul_pos hga hgz]
  have hsq : ‖mobius a z‖ ^ 2 < 1 := by
    rw [← Complex.normSq_eq_norm_sq, mobius, map_div₀]
    exact (div_lt_one hpos).mpr hlt
  nlinarith [norm_nonneg (mobius a z)]

/-- `mobius (-a)` is the inverse of `mobius a` on the open unit disk. -/
theorem mobius_neg_left_inv {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    mobius (-a) (mobius a z) = z := by
  have h1 : 1 - conj a * z ≠ 0 := mobius_denom_ne_zero ha hz
  have h2 : 1 - conj (-a) * mobius a z ≠ 0 :=
    mobius_denom_ne_zero (by simpa using ha) (mobius_norm_lt_one ha hz)
  unfold mobius at h2 ⊢
  simp only [map_neg, sub_neg_eq_add, neg_mul] at h2 ⊢
  rw [div_eq_iff h2]
  have hnum : (z - a) / (1 - conj a * z) + a = z * (1 - conj a * a) / (1 - conj a * z) := by
    rw [div_add' _ _ _ h1]
    congr 1; ring
  have hden : 1 + conj a * ((z - a) / (1 - conj a * z)) = (1 - conj a * a) / (1 - conj a * z) := by
    rw [mul_div_assoc', one_add_div h1]
    congr 1; ring
  rw [hnum, hden]
  ring

/-- `mobius a` preserves `diskRatio`. -/
theorem mobius_diskRatio {a z w : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) (hw : ‖w‖ < 1) :
    diskRatio (mobius a z) (mobius a w) = diskRatio z w := by
  have h1 : 1 - conj a * z ≠ 0 := mobius_denom_ne_zero ha hz
  have h2 : 1 - conj a * w ≠ 0 := mobius_denom_ne_zero ha hw
  have hga : 0 < diskGap a := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg a]
  have hgz : 0 < diskGap z := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg z]
  have hgw : 0 < diskGap w := by
    rw [diskGap, Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg w]
  have hdiff : mobius a z - mobius a w =
      ((diskGap a : ℝ) : ℂ) * (z - w) / ((1 - conj a * z) * (1 - conj a * w)) := by
    unfold mobius diskGap
    have haa : (Complex.normSq a : ℂ) = a * conj a := (Complex.mul_conj a).symm
    rw [Complex.ofReal_sub, Complex.ofReal_one, haa, div_sub_div _ _ h1 h2]
    congr 1; ring
  have hgap_m (x : ℂ) (hx : ‖x‖ < 1) :
      diskGap (mobius a x) = diskGap a * diskGap x / Complex.normSq (1 - conj a * x) := by
    have hnx : 1 - conj a * x ≠ 0 := mobius_denom_ne_zero ha hx
    have hpos : Complex.normSq (1 - conj a * x) ≠ 0 := (Complex.normSq_pos.mpr hnx).ne'
    unfold diskGap mobius
    rw [map_div₀, one_sub_div hpos]
    exact congrArg (· / Complex.normSq (1 - conj a * x)) (mobius_denom_sub_num a x)
  unfold diskRatio
  rw [hdiff, map_div₀, map_mul, map_mul, Complex.normSq_ofReal, hgap_m z hz, hgap_m w hw]
  have hns1 : Complex.normSq (1 - conj a * z) ≠ 0 := (Complex.normSq_pos.mpr h1).ne'
  have hns2 : Complex.normSq (1 - conj a * w) ≠ 0 := (Complex.normSq_pos.mpr h2).ne'
  have hns1' : Complex.normSq (1 - z * conj a) ≠ 0 := by rwa [mul_comm]
  have hns2' : Complex.normSq (1 - w * conj a) ≠ 0 := by rwa [mul_comm]
  field_simp [hga.ne', hgz.ne', hgw.ne', hns1, hns2, hns1', hns2']

private lemma disk_isometry_fixing_zero_dot (Q : Disk → Disk)
    (hQ0 : (Q ⟨0, Metric.mem_ball_self zero_lt_one⟩).val = 0)
    (hQr : ∀ z w : Disk, diskRatio (Q z).val (Q w).val = diskRatio z.val w.val) :
    (∀ z : Disk, Complex.normSq (Q z).val = Complex.normSq z.val) ∧
      ∀ z w : Disk, (Q z).val.re * (Q w).val.re + (Q z).val.im * (Q w).val.im =
        z.val.re * w.val.re + z.val.im * w.val.im := by
  let z0 : Disk := ⟨0, Metric.mem_ball_self zero_lt_one⟩
  have hns (z : Disk) : Complex.normSq (Q z).val = Complex.normSq z.val := by
    have h := hQr z z0
    simp only [diskRatio, hQ0, z0, sub_zero, diskGap, map_zero, sub_zero, mul_one] at h
    have h1 : 1 - Complex.normSq (Q z).val ≠ 0 := (diskGap_pos (Q z)).ne'
    have h2 : 1 - Complex.normSq z.val ≠ 0 := (diskGap_pos z).ne'
    rw [div_eq_div_iff h1 h2] at h
    linarith
  refine ⟨hns, fun z w ↦ ?_⟩
  have h := hQr z w
  unfold diskRatio diskGap at h
  rw [hns z, hns w] at h
  have hd : (1 - Complex.normSq z.val) * (1 - Complex.normSq w.val) ≠ 0 :=
    (mul_pos (diskGap_pos z) (diskGap_pos w)).ne'
  have hsub := (div_eq_div_iff hd hd).mp h
  have heq : Complex.normSq ((Q z).val - (Q w).val) = Complex.normSq (z.val - w.val) :=
    mul_right_cancel₀ hd hsub
  have hz := hns z
  have hw := hns w
  simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im] at heq hz hw
  linarith

/-- A `diskRatio`-preserving self-map of `Disk` fixing `0` is a rotation or reflection. -/
theorem classify_disk_isometry_fixing_zero (Q : Disk → Disk)
    (hQ0 : (Q ⟨0, Metric.mem_ball_self zero_lt_one⟩).val = 0)
    (hQr : ∀ z w : Disk, diskRatio (Q z).val (Q w).val = diskRatio z.val w.val) :
    ∃ u : ℂ, ‖u‖ = 1 ∧
      ((∀ z : Disk, (Q z).val = u * z.val) ∨ (∀ z : Disk, (Q z).val = u * conj z.val)) := by
  obtain ⟨hns, hdot⟩ := disk_isometry_fixing_zero_dot Q hQ0 hQr
  let e1 : Disk := ⟨(1 / 2 : ℂ), by
    rw [Metric.mem_ball, dist_zero_right, norm_div, norm_one, Complex.norm_ofNat]; norm_num⟩
  let e2 : Disk := ⟨(Complex.I / 2 : ℂ), by
    rw [Metric.mem_ball, dist_zero_right, norm_div, Complex.norm_I, Complex.norm_ofNat]; norm_num⟩
  let u : ℂ := 2 * (Q e1).val
  let v : ℂ := 2 * (Q e2).val
  have hu : Complex.normSq u = 1 := by
    have h := hns e1
    simp only [u, map_mul, h, e1, Complex.normSq_ofNat, map_div₀, map_one]
    norm_num
  have hv : Complex.normSq v = 1 := by
    have h := hns e2
    simp only [v, map_mul, h, e2, Complex.normSq_ofNat, map_div₀, Complex.normSq_I]
    norm_num
  have huv : u.re * v.re + u.im * v.im = 0 := by
    have h := hdot e1 e2
    simp only [u, v, e1, e2, Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat,
      Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.one_re, Complex.one_im, Complex.I_re,
      Complex.I_im] at h ⊢
    linarith
  have hdet_sq : (u.re * v.im - u.im * v.re) ^ 2 = 1 := by
    have hid : (u.re * v.re + u.im * v.im) ^ 2 + (u.re * v.im - u.im * v.re) ^ 2 =
        Complex.normSq u * Complex.normSq v := by
      simp only [Complex.normSq_apply]; ring
    rw [huv, hu, hv] at hid
    linarith
  have hQz_u (z : Disk) : ((Q z).val * conj u).re = z.val.re := by
    have h := hdot z e1
    simp only [u, e1, Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
      Complex.re_ofNat, Complex.im_ofNat, Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.one_re, Complex.one_im] at h ⊢
    linarith
  have hQz_v (z : Disk) : ((Q z).val * conj v).re = z.val.im := by
    have h := hdot z e2
    simp only [v, e2, Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
      Complex.re_ofNat, Complex.im_ofNat, Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.I_re, Complex.I_im] at h ⊢
    linarith
  have hunorm : ‖u‖ = 1 := by
    rw [Complex.normSq_eq_norm_sq] at hu
    nlinarith [norm_nonneg u]
  have huc : u * conj u = 1 := by rw [Complex.mul_conj, hu]; simp
  refine ⟨u, hunorm, ?_⟩
  rcases sq_eq_one_iff.mp hdet_sq with hpos | hneg
  · left
    have hvu : v = Complex.I * u := by
      have h1 : v * conj u = Complex.I := by
        apply Complex.ext <;>
          simp only [Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
            Complex.I_re, Complex.I_im] <;> linarith
      calc v = v * (conj u * u) := by rw [mul_comm (conj u) u, huc, mul_one]
        _ = (v * conj u) * u := by ring
        _ = Complex.I * u := by rw [h1]
    intro z
    have him : ((Q z).val * conj u).im = z.val.im := by
      have h := hQz_v z
      rw [hvu, map_mul, Complex.conj_I] at h
      simp only [Complex.mul_re, Complex.mul_im, Complex.neg_re, Complex.neg_im,
        Complex.I_re, Complex.I_im] at h ⊢
      linarith
    have hq : (Q z).val * conj u = z.val := Complex.ext (hQz_u z) him
    calc (Q z).val = ((Q z).val * conj u) * u := by
          rw [mul_assoc, mul_comm (conj u) u, huc, mul_one]
      _ = u * z.val := by rw [hq, mul_comm]
  · right
    have hvu : v = -Complex.I * u := by
      have h1 : v * conj u = -Complex.I := by
        apply Complex.ext <;>
          simp only [Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
            Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im] <;> linarith
      calc v = v * (conj u * u) := by rw [mul_comm (conj u) u, huc, mul_one]
        _ = (v * conj u) * u := by ring
        _ = -Complex.I * u := by rw [h1]
    intro z
    have him : ((Q z).val * conj u).im = -z.val.im := by
      have h := hQz_v z
      rw [hvu, map_mul, map_neg, Complex.conj_I, neg_neg] at h
      simp only [Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im] at h ⊢
      linarith
    have hq : (Q z).val * conj u = conj z.val :=
      Complex.ext (by simpa using hQz_u z) (by simpa using him)
    calc (Q z).val = ((Q z).val * conj u) * u := by
          rw [mul_assoc, mul_comm (conj u) u, huc, mul_one]
      _ = u * conj z.val := by rw [hq, mul_comm]

/-- Any `diskRatio`-preserving self-map of `Disk` is holomorphic or antiholomorphic Möbius. -/
theorem classify_disk_isometry (P : Disk → Disk)
    (hPr : ∀ z w : Disk, diskRatio (P z).val (P w).val = diskRatio z.val w.val) :
    let a := (P ⟨0, Metric.mem_ball_self zero_lt_one⟩).val
    ∃ u : ℂ, ‖u‖ = 1 ∧
      ((∀ z : Disk, (P z).val = mobius (-a) (u * z.val)) ∨
        (∀ z : Disk, (P z).val = mobius (-a) (u * conj z.val))) := by
  let a0 := P ⟨0, Metric.mem_ball_self zero_lt_one⟩
  have ha : ‖a0.val‖ < 1 := disk_norm_lt_one a0
  let Q : Disk → Disk := fun z ↦
    ⟨mobius a0.val (P z).val, Metric.mem_ball.mpr (by
      rw [dist_zero_right]
      exact mobius_norm_lt_one ha (disk_norm_lt_one (P z)))⟩
  have hQ0 : (Q ⟨0, Metric.mem_ball_self zero_lt_one⟩).val = 0 := by
    simp [Q, a0, mobius]
  have hQr : ∀ z w : Disk, diskRatio (Q z).val (Q w).val = diskRatio z.val w.val := fun z w ↦ by
    change diskRatio (mobius a0.val (P z).val) (mobius a0.val (P w).val) = diskRatio z.val w.val
    rw [mobius_diskRatio ha (disk_norm_lt_one (P z)) (disk_norm_lt_one (P w))]
    exact hPr z w
  obtain ⟨u, hu, hQ | hQ⟩ := classify_disk_isometry_fixing_zero Q hQ0 hQr
  · refine ⟨u, hu, Or.inl fun z ↦ ?_⟩
    have hz := hQ z
    change mobius a0.val (P z).val = u * z.val at hz
    rw [← hz, mobius_neg_left_inv ha (disk_norm_lt_one (P z))]
  · refine ⟨u, hu, Or.inr fun z ↦ ?_⟩
    have hz := hQ z
    change mobius a0.val (P z).val = u * conj z.val at hz
    rw [← hz, mobius_neg_left_inv ha (disk_norm_lt_one (P z))]

/-- Real continuous linear map of multiplication by a complex constant. -/
def complexMulCLM (c : ℂ) : ℂ →L[ℝ] ℂ :=
  ((1 : ℂ →L[ℂ] ℂ).smulRight c).restrictScalars ℝ

/-- Real determinant of complex multiplication is `Complex.normSq`. -/
theorem det_complexMulCLM (c : ℂ) : (complexMulCLM c).det = Complex.normSq c := by
  rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix Complex.basisOneI, Matrix.det_fin_two]
  simp [LinearMap.toMatrix_apply, Complex.basisOneI, complexMulCLM, Complex.normSq_apply]

/-- Real determinant of complex conjugation is `-1`. -/
theorem det_conjCLE : (Complex.conjCLE : ℂ →L[ℝ] ℂ).det = -1 := by
  rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix Complex.basisOneI, Matrix.det_fin_two]
  simp [LinearMap.toMatrix_apply, Complex.basisOneI]

/-- An antiholomorphic Möbius map conjugated by the Cayley transform has negative real Jacobian
determinant at `i`. -/
theorem hasFDerivAt_antiMobius_cayley {a u : ℂ} (ha : ‖a‖ < 1) (hu : ‖u‖ = 1) :
    ∃ L : ℂ →L[ℝ] ℂ,
      HasFDerivAt (fun w : ℂ ↦ cayleyFun (mobius (-a) (u * conj (invCayleyFun w)))) L Complex.I ∧
        L.det < 0 := by
  have h2i : (2 : ℂ) * Complex.I ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
  have hwi : Complex.I + Complex.I ≠ 0 := by
    have : Complex.I + Complex.I = 2 * Complex.I := by ring
    rw [this]; exact h2i
  have hinv : HasDerivAt invCayleyFun (1 / (2 * Complex.I)) Complex.I := by
    have hfun : invCayleyFun = fun w ↦ (w - Complex.I) / (w + Complex.I) :=
      funext invCayleyFun_def
    rw [hfun]
    have hd := ((hasDerivAt_id' Complex.I).sub_const Complex.I).div
      ((hasDerivAt_id' Complex.I).add_const Complex.I) hwi
    convert hd using 1
    rw [div_eq_div_iff h2i (pow_ne_zero 2 hwi)]
    ring
  have hinv0 : invCayleyFun Complex.I = 0 := by rw [invCayleyFun_def]; simp
  have hden0 : 1 - conj (-a) * (u * 0) ≠ 0 := by simp
  have hmob : HasDerivAt (fun ζ : ℂ ↦ mobius (-a) (u * ζ))
      (u * (1 - Complex.normSq a)) 0 := by
    have hnum : HasDerivAt (fun ζ : ℂ ↦ u * ζ - -a) u 0 := by
      simpa using ((hasDerivAt_id (0 : ℂ)).const_mul u).sub_const (-a)
    have hden : HasDerivAt (fun ζ : ℂ ↦ 1 - conj (-a) * (u * ζ))
        (-(conj (-a) * u)) 0 := by
      have h1 : HasDerivAt (fun ζ : ℂ ↦ conj (-a) * (u * ζ)) (conj (-a) * u) 0 := by
        simpa using ((hasDerivAt_id (0 : ℂ)).const_mul u).const_mul (conj (-a))
      simpa using h1.const_sub 1
    have hd := hnum.div hden hden0
    have hfun : (fun ζ : ℂ ↦ mobius (-a) (u * ζ)) =
        (fun ζ : ℂ ↦ (u * ζ - -a) / (1 - conj (-a) * (u * ζ))) := rfl
    rw [hfun]
    convert hd using 1
    have haa : (Complex.normSq a : ℂ) = a * conj a := (Complex.mul_conj a).symm
    rw [haa]
    simp only [mul_zero, sub_zero, map_neg, neg_mul, sub_neg_eq_add, neg_neg, zero_add, one_pow,
      div_one]
    ring
  have hmob0 : mobius (-a) (u * 0) = a := by simp [mobius]
  have h1a : 1 - a ≠ 0 := one_sub_ne_zero_of_norm_lt_one ha
  have hcay : HasDerivAt cayleyFun (2 * Complex.I / (1 - a) ^ 2) a := by
    have hfun : cayleyFun = fun z ↦ Complex.I * (1 + z) / (1 - z) := funext cayleyFun_def
    rw [hfun]
    have hnum : HasDerivAt (fun z : ℂ ↦ Complex.I * (1 + z)) Complex.I a := by
      simpa using ((hasDerivAt_id a).const_add 1).const_mul Complex.I
    have hden : HasDerivAt (fun z : ℂ ↦ 1 - z) (-1) a := by
      simpa using (hasDerivAt_id a).const_sub 1
    have hd := hnum.div hden h1a
    convert hd using 1
    congr 1; ring
  let c₁ : ℂ := 1 / (2 * Complex.I)
  let c₂ : ℂ := u * (1 - Complex.normSq a)
  let c₃ : ℂ := 2 * Complex.I / (1 - a) ^ 2
  have h1 : HasFDerivAt invCayleyFun (complexMulCLM c₁) Complex.I :=
    hinv.hasFDerivAt.restrictScalars ℝ
  have h2 : HasFDerivAt (fun w ↦ conj (invCayleyFun w))
      ((Complex.conjCLE : ℂ →L[ℝ] ℂ).comp (complexMulCLM c₁)) Complex.I :=
    Complex.conjCLE.hasFDerivAt.comp Complex.I h1
  have h3 : HasFDerivAt (fun w ↦ mobius (-a) (u * conj (invCayleyFun w)))
      ((complexMulCLM c₂).comp
        ((Complex.conjCLE : ℂ →L[ℝ] ℂ).comp (complexMulCLM c₁))) Complex.I := by
    have h0 : conj (invCayleyFun Complex.I) = 0 := by simp [hinv0]
    have hmob' : HasFDerivAt (fun ζ : ℂ ↦ mobius (-a) (u * ζ))
        (complexMulCLM c₂) (conj (invCayleyFun Complex.I)) := by
      rw [h0]; exact hmob.hasFDerivAt.restrictScalars ℝ
    exact hmob'.comp Complex.I h2
  have h4 : HasFDerivAt (fun w ↦ cayleyFun (mobius (-a) (u * conj (invCayleyFun w))))
      ((complexMulCLM c₃).comp
        ((complexMulCLM c₂).comp
          ((Complex.conjCLE : ℂ →L[ℝ] ℂ).comp (complexMulCLM c₁)))) Complex.I := by
    have h0 : mobius (-a) (u * conj (invCayleyFun Complex.I)) = a := by
      rw [hinv0, map_zero, hmob0]
    have hcay' : HasFDerivAt cayleyFun (complexMulCLM c₃)
        (mobius (-a) (u * conj (invCayleyFun Complex.I))) := by
      rw [h0]; exact hcay.hasFDerivAt.restrictScalars ℝ
    exact hcay'.comp Complex.I h3
  refine ⟨_, h4, ?_⟩
  simp only [ContinuousLinearMap.det, ContinuousLinearMap.toLinearMap_comp, LinearMap.det_comp]
  change (complexMulCLM c₃).det * ((complexMulCLM c₂).det *
    ((Complex.conjCLE : ℂ →L[ℝ] ℂ).det * (complexMulCLM c₁).det)) < 0
  rw [det_complexMulCLM, det_complexMulCLM, det_complexMulCLM, det_conjCLE]
  have hc1 : 0 < Complex.normSq c₁ := Complex.normSq_pos.mpr (div_ne_zero one_ne_zero h2i)
  have hc2 : 0 < Complex.normSq c₂ := by
    apply Complex.normSq_pos.mpr
    refine mul_ne_zero (fun h ↦ by simp [h] at hu) ?_
    have hpos : (0 : ℝ) < 1 - Complex.normSq a := by
      rw [Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg a]
    exact_mod_cast hpos.ne'
  have hc3 : 0 < Complex.normSq c₃ :=
    Complex.normSq_pos.mpr (div_ne_zero h2i (pow_ne_zero 2 h1a))
  nlinarith [mul_pos hc3 hc2, mul_pos hc1 (mul_pos hc3 hc2)]

/-- An orientation-preserving Poincaré disk isometry is a holomorphic Möbius map. -/
theorem disk_isometry_holomorphic (P : Disk → Disk)
    (hPr : ∀ z w : Disk, diskRatio (P z).val (P w).val = diskRatio z.val w.val)
    (hH_diff : MDifferentiable 𝓘(ℝ, HalfModel) 𝓘(ℝ, HalfModel)
      (fun p ↦ cayleyHomeo (P (cayleyHomeo.symm p))))
    (hH_pres : ∀ p : UpperHalfSpace ℝ,
      IsOrientationPreservingAt halfSpaceOrient halfSpaceOrient
        (fun q ↦ cayleyHomeo (P (cayleyHomeo.symm q))) p) :
    let a := (P ⟨0, Metric.mem_ball_self zero_lt_one⟩).val
    ∃ u : ℂ, ‖u‖ = 1 ∧ ∀ z : Disk, (P z).val = mobius (-a) (u * z.val) := by
  let a := (P ⟨0, Metric.mem_ball_self zero_lt_one⟩).val
  have ha : ‖a‖ < 1 := disk_norm_lt_one (P ⟨0, Metric.mem_ball_self zero_lt_one⟩)
  obtain ⟨u, hu, hhol | hanti⟩ := classify_disk_isometry P hPr
  · exact ⟨u, hu, hhol⟩
  · exfalso
    let f : UpperHalfSpace ℝ → UpperHalfSpace ℝ := fun q ↦ cayleyHomeo (P (cayleyHomeo.symm q))
    let p0 : UpperHalfSpace ℝ := cayleyHomeo ⟨0, Metric.mem_ball_self zero_lt_one⟩
    have hp0 : complexToHalfModel.symm (p0 : HalfModel) = Complex.I := by
      rw [show (p0 : HalfModel) = complexToHalfModel (cayleyFun 0) from cayleyHomeo_coe _,
        ContinuousLinearEquiv.symm_apply_apply, cayleyFun_def]
      simp
    obtain ⟨L, hL, hdet⟩ := hasFDerivAt_antiMobius_cayley ha hu
    have hf_eq : ∀ p : UpperHalfSpace ℝ,
        (f p : HalfModel) = complexToHalfModel
          (cayleyFun (mobius (-a) (u * conj (invCayleyFun
            (complexToHalfModel.symm (p : HalfModel)))))) := by
      intro p
      dsimp only [f]
      rw [cayleyHomeo_coe, hanti (cayleyHomeo.symm p), cayleyHomeo_symm_val]
    have hrev : IsOrientationReversingAt halfSpaceOrient halfSpaceOrient f p0 :=
      halfSpace_reversing_of_det_neg (hH_diff p0) hf_eq (by rwa [hp0]) hdet
    exact not_isOrientationPreservingAt_and_isOrientationReversingAt
      halfSpaceOrient halfSpaceOrient f p0 ⟨hH_pres p0, hrev⟩

/-! ### Klein-disk positive triangle area preservation -/

/-- A real Klein boost corresponding to the hyperbolic translation `z ↦ (z + r) / (1 + r * z)`. -/
def kleinBoost (r : ℝ) (w : ℂ) : ℂ :=
  let t : ℝ := 2 * r / (1 + r ^ 2)
  let s : ℝ := (1 - r ^ 2) / (1 + r ^ 2)
  ⟨(w.re + t) / (1 + t * w.re), s * w.im / (1 + t * w.re)⟩

/-- `toKlein` commutes with unit rotations. -/
theorem toKlein_rot {v : ℂ} (hv : ‖v‖ = 1) (z : ℂ) : toKlein (v * z) = v * toKlein z := by
  unfold toKlein
  have hns : Complex.normSq (v * z) = Complex.normSq z := by
    rw [map_mul, Complex.normSq_eq_norm_sq v, hv]; ring
  rw [hns, Complex.real_smul, Complex.real_smul]
  ring

/-- Unit rotations preserve signed triangle area. -/
theorem area_rot {v : ℂ} (hv : ‖v‖ = 1) (x y z : ℂ) :
    area (v * y - v * x) (v * z - v * x) = area (y - x) (z - x) := by
  have hns : Complex.normSq v = 1 := by rw [Complex.normSq_eq_norm_sq, hv]; norm_num
  unfold area
  simp only [Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im]
  simp only [Complex.normSq_apply] at hns
  linear_combination ((y.re - x.re) * (z.im - x.im) - (y.im - x.im) * (z.re - x.re)) * hns

/-- Conjugating the real Poincaré boost `z ↦ (z + r) / (1 + r * z)` by `toKlein` gives
`kleinBoost r`. -/
theorem toKlein_realBoost {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) {z : ℂ} (hz : ‖z‖ < 1) :
    toKlein ((z + (r : ℂ)) / (1 + (r : ℂ) * z)) = kleinBoost r (toKlein z) := by
  have h1r : 0 < 1 + r ^ 2 := by positivity
  have h1z : 0 < 1 + Complex.normSq z := by linarith [Complex.normSq_nonneg z]
  have hr_lt : ‖(-r : ℂ)‖ < 1 := by
    rw [norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr0]; exact hr1
  have hden1 : 1 + (r : ℂ) * z ≠ 0 := by
    have h := mobius_denom_ne_zero hr_lt hz
    simpa [map_neg, Complex.conj_ofReal] using h
  have hden1_ns : Complex.normSq (1 + (r : ℂ) * z) ≠ 0 := (Complex.normSq_pos.mpr hden1).ne'
  have hden2 : 0 < (1 + r ^ 2) * (1 + Complex.normSq z) + 4 * r * z.re := by
    have hre_ge : -‖z‖ ≤ z.re := (abs_le.mp (Complex.abs_re_le_norm z)).1
    have hns : Complex.normSq z = ‖z‖ ^ 2 := Complex.normSq_eq_norm_sq z
    have hsq : 0 < (1 - r * ‖z‖) ^ 2 + (r - ‖z‖) ^ 2 := by
      have h1 : 0 < 1 - r * ‖z‖ := by nlinarith [norm_nonneg z]
      positivity
    rw [hns]
    nlinarith [mul_le_mul_of_nonneg_left hre_ge (by positivity : 0 ≤ 4 * r)]
  let q := (z + (r : ℂ)) / (1 + (r : ℂ) * z)
  have h1q : 1 + Complex.normSq q =
      ((1 + r ^ 2) * (1 + Complex.normSq z) + 4 * r * z.re) /
        Complex.normSq (1 + (r : ℂ) * z) := by
    dsimp only [q]
    rw [map_div₀, one_add_div hden1_ns]
    congr 1
    simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im]
    ring
  have hqre : q.re = ((1 + r ^ 2) * z.re + r * (1 + Complex.normSq z)) /
      Complex.normSq (1 + (r : ℂ) * z) := by
    dsimp only [q]
    rw [Complex.div_re]
    simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im]
    ring
  have hqim : q.im = (1 - r ^ 2) * z.im / Complex.normSq (1 + (r : ℂ) * z) := by
    dsimp only [q]
    rw [Complex.div_im]
    simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im]
    ring
  have h1t : 1 + 2 * r / (1 + r ^ 2) * (toKlein z).re =
      ((1 + r ^ 2) * (1 + Complex.normSq z) + 4 * r * z.re) /
        ((1 + r ^ 2) * (1 + Complex.normSq z)) := by
    simp only [toKlein, Complex.smul_re, smul_eq_mul]
    field_simp [h1r.ne', h1z.ne']
    ring
  apply Complex.ext
  · rw [show (z + (r : ℂ)) / (1 + (r : ℂ) * z) = q from rfl]
    change (toKlein q).re = ((toKlein z).re + 2 * r / (1 + r ^ 2)) /
      (1 + 2 * r / (1 + r ^ 2) * (toKlein z).re)
    rw [h1t]
    simp only [toKlein, Complex.smul_re, smul_eq_mul]
    rw [h1q, hqre]
    field_simp [h1r.ne', h1z.ne', hden1_ns, hden2.ne']
  · rw [show (z + (r : ℂ)) / (1 + (r : ℂ) * z) = q from rfl]
    change (toKlein q).im = ((1 - r ^ 2) / (1 + r ^ 2) * (toKlein z).im) /
      (1 + 2 * r / (1 + r ^ 2) * (toKlein z).re)
    rw [h1t]
    simp only [toKlein, Complex.smul_im, smul_eq_mul]
    rw [h1q, hqim]
    field_simp [h1r.ne', h1z.ne', hden1_ns, hden2.ne']

/-- Algebraic determinant identity for a projective boost
`(u, v) ↦ ((u + t)/(1 + t u), s v/(1 + t u))`. -/
private theorem area_projective_boost (t s : ℝ) (x y z : ℂ)
    (hx : 1 + t * x.re ≠ 0) (hy : 1 + t * y.re ≠ 0) (hz : 1 + t * z.re ≠ 0) :
    let f : ℂ → ℂ := fun w ↦ ⟨(w.re + t) / (1 + t * w.re), s * w.im / (1 + t * w.re)⟩
    area (f y - f x) (f z - f x) =
      (s * (1 - t ^ 2) / ((1 + t * x.re) * (1 + t * y.re) * (1 + t * z.re))) *
        area (y - x) (z - x) := by
  have hx' : 1 + x.re * t ≠ 0 := by rwa [mul_comm]
  have hy' : 1 + y.re * t ≠ 0 := by rwa [mul_comm]
  have hz' : 1 + z.re * t ≠ 0 := by rwa [mul_comm]
  dsimp only [area]
  simp only [Complex.sub_re, Complex.sub_im]
  field_simp [hx, hy, hz, hx', hy', hz']
  ring

/-- `kleinBoost r` preserves positive signed triangle area on the open unit disk. -/
theorem area_kleinBoost {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) {x y z : Disk}
    (h : 0 < area (y.val - x.val) (z.val - x.val)) :
    0 < area (kleinBoost r y.val - kleinBoost r x.val)
      (kleinBoost r z.val - kleinBoost r x.val) := by
  let t : ℝ := 2 * r / (1 + r ^ 2)
  let s : ℝ := (1 - r ^ 2) / (1 + r ^ 2)
  have h1r : 0 < 1 + r ^ 2 := by positivity
  have ht0 : 0 ≤ t := by positivity
  have ht1 : t < 1 := by
    rw [div_lt_one h1r]
    nlinarith [sq_nonneg (1 - r)]
  have hs : 0 < s := div_pos (by nlinarith) h1r
  have h1t2 : 0 < 1 - t ^ 2 := by nlinarith
  have hden (w : Disk) : 0 < 1 + t * w.val.re := by
    have hw : ‖w.val‖ < 1 := disk_norm_lt_one w
    have hre : -1 < w.val.re := by
      have := (abs_le.mp (Complex.abs_re_le_norm w.val)).1
      linarith
    nlinarith
  have hid := area_projective_boost t s x.val y.val z.val
    (hden x).ne' (hden y).ne' (hden z).ne'
  change 0 < area (kleinBoost r y.val - kleinBoost r x.val)
    (kleinBoost r z.val - kleinBoost r x.val)
  rw [show kleinBoost r x.val = ⟨(x.val.re + t) / (1 + t * x.val.re),
      s * x.val.im / (1 + t * x.val.re)⟩ from rfl,
    show kleinBoost r y.val = ⟨(y.val.re + t) / (1 + t * y.val.re),
      s * y.val.im / (1 + t * y.val.re)⟩ from rfl,
    show kleinBoost r z.val = ⟨(z.val.re + t) / (1 + t * z.val.re),
      s * z.val.im / (1 + t * z.val.re)⟩ from rfl, hid]
  exact mul_pos (div_pos (mul_pos hs h1t2) (mul_pos (mul_pos (hden x) (hden y)) (hden z))) h

/-- Every holomorphic Möbius map conjugated to the Klein disk preserves positive triangle area. -/
theorem klein_preserves_area_of_holomorphic {a u : ℂ} (ha : ‖a‖ < 1) (hu : ‖u‖ = 1)
    {P : Disk → Disk} (hP : ∀ z : Disk, (P z).val = mobius (-a) (u * z.val))
    {x y z : Disk} (h : 0 < area (y.val - x.val) (z.val - x.val)) :
    0 < area ((toKleinEquiv (P (toKleinEquiv.symm y))).val -
        (toKleinEquiv (P (toKleinEquiv.symm x))).val)
      ((toKleinEquiv (P (toKleinEquiv.symm z))).val -
        (toKleinEquiv (P (toKleinEquiv.symm x))).val) := by
  let r : ℝ := ‖a‖
  have hr0 : 0 ≤ r := norm_nonneg a
  have hr1 : r < 1 := ha
  let v : ℂ := if a = 0 then 1 else a / (r : ℂ)
  have hv : ‖v‖ = 1 := by
    dsimp only [v]
    split_ifs with h0
    · simp
    · have hrpos : 0 < r := norm_pos_iff.mpr h0
      rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hrpos, div_self hrpos.ne']
  have hav : a = v * (r : ℂ) := by
    dsimp only [v]
    split_ifs with h0
    · simp [h0, r]
    · have hrne : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (norm_pos_iff.mpr h0).ne'
      exact (div_mul_cancel₀ a hrne).symm
  let w : ℂ := conj v * u
  have hw : ‖w‖ = 1 := by simp [w, hv, hu]
  have hvc : v * conj v = 1 := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hv]; norm_num
  have hfactor (p : Disk) :
      (toKleinEquiv (P (toKleinEquiv.symm p))).val = v * kleinBoost r (w * p.val) := by
    change toKlein (P (toKleinEquiv.symm p)).val = _
    rw [hP (toKleinEquiv.symm p)]
    let ζ := (toKleinEquiv.symm p).val
    have hζ : ‖ζ‖ < 1 := disk_norm_lt_one (toKleinEquiv.symm p)
    have hwζ : ‖w * ζ‖ < 1 := by rw [norm_mul, hw, one_mul]; exact hζ
    have hmob : mobius (-a) (u * ζ) = v * ((w * ζ + (r : ℂ)) / (1 + (r : ℂ) * (w * ζ))) := by
      unfold mobius
      have hvw : v * w = u := by
        dsimp only [w]; rw [← mul_assoc, hvc, one_mul]
      have hca : conj (-a) = -(conj v * (r : ℂ)) := by
        rw [hav, map_neg, map_mul, Complex.conj_ofReal]
      rw [hca, hav, ← hvw]
      have hd : 1 + (r : ℂ) * (w * ζ) ≠ 0 := by
        have h1 : 1 - conj (-a) * (u * ζ) ≠ 0 :=
          mobius_denom_ne_zero (by simpa using ha) (by rw [norm_mul, hu, one_mul]; exact hζ)
        rw [hca, ← hvw] at h1
        convert h1 using 1
        have hcv : conj v * v = 1 := by rw [mul_comm]; exact hvc
        linear_combination -(r : ℂ) * w * ζ * hcv
      have hd' : 1 - -(conj v * (r : ℂ)) * (v * w * ζ) = 1 + (r : ℂ) * (w * ζ) := by
        have hcv : conj v * v = 1 := by rw [mul_comm]; exact hvc
        linear_combination (r : ℂ) * w * ζ * hcv
      rw [hd']
      field_simp [hd]
      ring
    rw [hmob, toKlein_rot hv, toKlein_realBoost hr0 hr1 hwζ, toKlein_rot hw]
    have htk : toKlein ζ = p.val := toKlein_fromKlein (disk_norm_lt_one p)
    rw [htk]
  rw [hfactor x, hfactor y, hfactor z, area_rot hv]
  let wx : Disk := ⟨w * x.val, Metric.mem_ball.mpr (by
    rw [dist_zero_right, norm_mul, hw, one_mul]; exact disk_norm_lt_one x)⟩
  let wy : Disk := ⟨w * y.val, Metric.mem_ball.mpr (by
    rw [dist_zero_right, norm_mul, hw, one_mul]; exact disk_norm_lt_one y)⟩
  let wz : Disk := ⟨w * z.val, Metric.mem_ball.mpr (by
    rw [dist_zero_right, norm_mul, hw, one_mul]; exact disk_norm_lt_one z)⟩
  have hrot : 0 < area (wy.val - wx.val) (wz.val - wx.val) := by
    simpa [wx, wy, wz, area_rot hw] using h
  exact area_kleinBoost hr0 hr1 hrot

/-! ### Ideal chords, Bonahon's line space `L`, and equivariance -/

private theorem circle_conj_mul {a : ℂ} (ha : ‖a‖ = 1) : conj a * a = 1 := by
  rw [mul_comm, Complex.mul_conj', ha]; norm_num

private theorem end_coeff_conj (q : Ends) :
    conj q.val.1 * q.val.2 = q.val.1 ∧ conj q.val.2 * q.val.2 = 1 := by
  obtain ⟨a, b, ha, hb, _, hq⟩ := q.property
  rw [← hq]
  constructor
  · simp only [map_add]
    linear_combination b * circle_conj_mul ha + a * circle_conj_mul hb
  · simp only [map_mul]
    calc conj a * conj b * (a * b) = (conj a * a) * (conj b * b) := by ring
      _ = 1 := by rw [circle_conj_mul ha, circle_conj_mul hb, one_mul]

/-- The midpoint of two distinct unit complex numbers lies in the open unit disk. -/
private theorem midpoint_norm_lt_one {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) :
    ‖(a + b) / 2‖ < 1 := by
  have hpar : Complex.normSq (a + b) + Complex.normSq (a - b) =
      2 * (Complex.normSq a + Complex.normSq b) := by
    simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im]
    ring
  have hna : Complex.normSq a = 1 := by rw [Complex.normSq_eq_norm_sq, ha]; norm_num
  have hnb : Complex.normSq b = 1 := by rw [Complex.normSq_eq_norm_sq, hb]; norm_num
  have hpos : 0 < Complex.normSq (a - b) := Complex.normSq_pos.mpr (sub_ne_zero.mpr hab)
  have hlt : Complex.normSq ((a + b) / 2) < 1 := by
    rw [map_div₀, Complex.normSq_ofNat]
    linarith
  rw [Complex.normSq_eq_norm_sq] at hlt
  nlinarith [norm_nonneg ((a + b) / 2)]

/-- Every point of Bonahon's line space `Line` gives two distinct unit endpoints. -/
private theorem line_to_ends (l : Line) :
    ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = (2 * l.val.1, -l.val.2) := by
  obtain ⟨hx, hq, horth⟩ := l.property
  let x := l.val.1
  let q := l.val.2
  let t : ℂ := Complex.exp (Complex.I * ((q.arg / 2 : ℝ) : ℂ))
  have ht_norm : ‖t‖ = 1 := by
    dsimp only [t]
    rw [mul_comm]
    exact Complex.norm_exp_ofReal_mul_I (q.arg / 2)
  have ht_sq : t ^ 2 = q := by
    have hpolar := Complex.norm_mul_exp_arg_mul_I q
    rw [hq, Complex.ofReal_one, one_mul] at hpolar
    dsimp only [t]
    rw [sq, ← Complex.exp_add]
    convert hpolar using 2
    push_cast
    ring
  have htc : conj t * t = 1 := circle_conj_mul ht_norm
  have hxt_re : (x * conj t).re = 0 := by
    have h1 : t * (t * conj x) = -x := by
      rw [← mul_assoc, ← sq, ht_sq]; exact horth
    have h2 : conj (x * conj t) = -(x * conj t) := by
      rw [map_mul, Complex.conj_conj]
      apply mul_left_cancel₀ (fun h ↦ by simp [h] at ht_norm : t ≠ 0)
      calc t * (conj x * t) = t * (t * conj x) := by ring
        _ = -x := h1
        _ = -(x * (conj t * t)) := by rw [htc, mul_one]
        _ = t * -(x * conj t) := by ring
    have hre := congrArg Complex.re h2
    simp only [Complex.conj_re, Complex.neg_re] at hre
    linarith
  let r : ℝ := Real.sqrt (1 - Complex.normSq x)
  have hgap : 0 < 1 - Complex.normSq x := by
    rw [Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg x]
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hgap
  have hr_sq : r ^ 2 = 1 - Complex.normSq x := Real.sq_sqrt hgap.le
  let a : ℂ := x + (r : ℂ) * t
  let b : ℂ := x - (r : ℂ) * t
  have hnorm_pm (σ : ℝ) (hσ : σ ^ 2 = 1) : ‖x + ((σ * r : ℝ) : ℂ) * t‖ = 1 := by
    have hns_t : Complex.normSq t = 1 := by rw [Complex.normSq_eq_norm_sq, ht_norm]; norm_num
    have hns : Complex.normSq (x + ((σ * r : ℝ) : ℂ) * t) = 1 := by
      have hid : Complex.normSq (x + ((σ * r : ℝ) : ℂ) * t) =
          Complex.normSq x + (σ * r) ^ 2 * Complex.normSq t +
            2 * (σ * r) * (x * conj t).re := by
        simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
          Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.conj_re, Complex.conj_im]
        ring
      rw [hid, hns_t, hxt_re, mul_zero, add_zero, mul_pow, hσ, one_mul, hr_sq]
      ring
    rw [Complex.normSq_eq_norm_sq] at hns
    nlinarith [norm_nonneg (x + ((σ * r : ℝ) : ℂ) * t)]
  refine ⟨a, b, ?_, ?_, ?_, ?_⟩
  · simpa [a] using hnorm_pm 1 (by norm_num)
  · simpa [b, sub_eq_add_neg, neg_mul] using hnorm_pm (-1) (by norm_num)
  · intro hab
    have h0 : (2 : ℂ) * (r : ℂ) * t = 0 := by linear_combination hab
    have hr0 : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr_pos.ne'
    have ht0 : t ≠ 0 := fun h ↦ by simp [h] at ht_norm
    exact mul_ne_zero (mul_ne_zero two_ne_zero hr0) ht0 h0
  · apply Prod.ext
    · dsimp only [a, b]; ring
    · dsimp only [a, b]
      have hxx : (Complex.normSq x : ℂ) = x * conj x := (Complex.mul_conj x).symm
      have hrr : ((r : ℂ) ^ 2) = 1 - x * conj x := by
        rw [← Complex.ofReal_pow, hr_sq, Complex.ofReal_sub, Complex.ofReal_one, hxx]
      calc (x + (r : ℂ) * t) * (x - (r : ℂ) * t) = x ^ 2 - (r : ℂ) ^ 2 * t ^ 2 := by ring
        _ = x ^ 2 - (1 - x * conj x) * q := by rw [hrr, ht_sq]
        _ = x ^ 2 - q + x * (q * conj x) := by ring
        _ = -q := by rw [horth]; ring

/-- Homeomorphism `Ψ : Ends ≃ₜ Line`, `(s, p) ↦ (s / 2, -p)`. -/
def lineEquiv : Ends ≃ₜ Line where
  toFun e := ⟨(e.val.1 / 2, -e.val.2), by
    obtain ⟨a, b, ha, hb, hab, heq⟩ := e.property
    have h1 := (Prod.mk.inj heq).1
    have h2 := (Prod.mk.inj heq).2
    refine ⟨?_, ?_, ?_⟩
    · rw [← h1]; exact midpoint_norm_lt_one ha hb hab
    · rw [norm_neg, ← h2, norm_mul, ha, hb, mul_one]
    · obtain ⟨hsp, _⟩ := end_coeff_conj e
      rw [map_div₀, map_ofNat]
      linear_combination -(1 / 2 : ℂ) * hsp⟩
  invFun l := ⟨(2 * l.val.1, -l.val.2), line_to_ends l⟩
  left_inv e := Subtype.ext (Prod.ext (by ring) (by ring))
  right_inv l := Subtype.ext (Prod.ext (by ring) (by ring))
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact ((continuous_fst.comp continuous_subtypeVal).div_const 2).prodMk
      (continuous_snd.comp continuous_subtypeVal).neg
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact (continuous_const.mul (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_snd.comp continuous_subtypeVal).neg

/-- Chord incidence in `Ends`: `w + conj w * p = s`. -/
@[expose] def MeetsChord (w : ℂ) (q : Ends) : Prop := w + conj w * q.val.2 = q.val.1

/-- `onLine (lineEquiv e) w` is equivalent to `MeetsChord w.val e`. -/
theorem onLine_lineEquiv_iff (e : Ends) (w : Disk) :
    onLine (lineEquiv e) w ↔ MeetsChord w.val e := by
  obtain ⟨hsp, _⟩ := end_coeff_conj e
  unfold onLine MeetsChord
  change -e.val.2 * conj (w.val - e.val.1 / 2) = w.val - e.val.1 / 2 ↔
    w.val + conj w.val * e.val.2 = e.val.1
  rw [map_sub, map_div₀, map_ofNat]
  constructor <;> intro h
  · linear_combination -h + (1 / 2 : ℂ) * hsp
  · linear_combination -h + (1 / 2 : ℂ) * hsp

private theorem chord_direction {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    conj (b - a) * (a * b) = -(b - a) := by
  rw [map_sub]
  linear_combination a * circle_conj_mul hb - b * circle_conj_mul ha

private theorem chordEquation_iff_area {a b w : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1)
    (hab : a ≠ b) :
    w + conj w * (a * b) = a + b ↔ area (b - a) (w - a) = 0 := by
  let u := b - a
  let v := w - a
  have hu : conj u ≠ 0 := fun h ↦ sub_ne_zero.mpr hab.symm
    (by simpa using congrArg (starRingEnd ℂ) h)
  have hva : conj a * (a * b) = b := by rw [← mul_assoc, circle_conj_mul ha, one_mul]
  have h₁ : w + conj w * (a * b) = a + b ↔ v + conj v * (a * b) = 0 := by
    simp only [v, map_sub]
    constructor <;> intro h
    · linear_combination h - hva
    · linear_combination h + hva
  have h₂ : (v + conj v * (a * b)) * conj u = v * conj u - conj v * u := by
    rw [add_mul, mul_assoc (conj v), mul_comm (a * b),
      show conj u * (a * b) = -u from chord_direction ha hb]
    ring
  rw [h₁, ← mul_eq_zero_iff_right hu, h₂, sub_eq_zero]
  constructor
  · intro h
    have hi := congrArg Complex.im h
    simp only [area, Complex.mul_im, Complex.conj_re, Complex.conj_im] at hi ⊢
    linarith
  · intro h
    apply Complex.ext <;>
      simp only [Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im]
    · ring
    · unfold area at h; linarith

private theorem chord_area_affine (u a c d : ℂ) (t : ℝ) :
    area u ((1 - t) • c + t • d - a) =
      (1 - t) * area u (c - a) + t * area u (d - a) := by
  simp only [area, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
    Complex.smul_re, Complex.smul_im, smul_eq_mul]
  ring

private theorem chord_normSq_affine {c d : ℂ} (hc : ‖c‖ = 1) (hd : ‖d‖ = 1) (t : ℝ) :
    Complex.normSq ((1 - t) • c + t • d) = 1 - t * (1 - t) * Complex.normSq (c - d) := by
  have hc' : Complex.normSq c = 1 := by simp [Complex.normSq_eq_norm_sq, hc]
  have hd' : Complex.normSq d = 1 := by simp [Complex.normSq_eq_norm_sq, hd]
  simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
    Complex.sub_im, Complex.smul_re, Complex.smul_im, smul_eq_mul] at hc' hd' ⊢
  linear_combination (1 - t) * hc' + t * hd'

private theorem chord_affine_interior {a b w : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1)
    (hab : a ≠ b) (hw : ‖w‖ < 1) (h : area (b - a) (w - a) = 0) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ w = (1 - t) • a + t • b := by
  have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
  let q := (w - a) / (b - a)
  have hq : q.im = 0 := by
    dsimp only [q]
    rw [Complex.div_im, ← sub_div, div_eq_zero_iff]
    exact Or.inl (by simpa [area, mul_comm] using h)
  have ht : w = (1 - q.re) • a + q.re • b := by
    have hreal : (q.re : ℂ) = q := Complex.ext (by simp) (by simp [hq])
    have hmul : q * (b - a) = w - a := div_mul_cancel₀ _ hba
    rw [← hreal] at hmul
    simp only [Complex.real_smul, Complex.ofReal_sub, Complex.ofReal_one]
    linear_combination -hmul
  have hsq : Complex.normSq w < 1 := by
    rw [Complex.normSq_eq_norm_sq]; nlinarith [norm_nonneg w]
  rw [ht, chord_normSq_affine ha hb] at hsq
  have hprod : 0 < q.re * (1 - q.re) :=
    pos_of_mul_pos_left (by linarith : 0 < q.re * (1 - q.re) * Complex.normSq (a - b))
      (Complex.normSq_nonneg _)
  rcases mul_pos_iff.mp hprod with ⟨ht₀, ht₁⟩ | ⟨ht₀, ht₁⟩
  · exact ⟨q.re, ht₀, by linarith, ht⟩
  · linarith

private theorem circle_point_chord {a b c : ℂ} (hc : ‖c‖ = 1)
    (h : c + conj c * (a * b) = a + b) : c = a ∨ c = b := by
  have hprod : (c - a) * (c - b) = 0 := by
    linear_combination c * h - (a * b) * circle_conj_mul hc
  simpa only [mul_eq_zero, sub_eq_zero] using hprod

/-- Two chords in `Ends` are linked iff they are distinct and share an interior Klein point. -/
theorem linked_iff_chords_cross {Γ : Type*} [Group Γ]
    (action : Γ →* (Ends ≃ₜ Ends)) (q : Ends × Ends) :
    q ∈ (currentIntersection action).1 ↔
      q.1 ≠ q.2 ∧ ∃ w : Disk, MeetsChord w.val q.1 ∧ MeetsChord w.val q.2 := by
  constructor
  · rintro ⟨a, b, c, d, ha, hb, hc, hd, hab, hcd, hsign⟩
    have hsign' : area (b - a) (c - a) * area (b - a) (d - a) < 0 := hsign
    have ha_ne_b : a ≠ b := by rintro rfl; simp [area] at hsign'
    have hc_ne_d : c ≠ d := by
      rintro rfl; exact (not_lt_of_ge (mul_self_nonneg _)) hsign'
    let r := area (b - a) (c - a)
    let s := area (b - a) (d - a)
    have hrs : r - s ≠ 0 := by
      intro h
      have he := sub_eq_zero.mp h
      change r * s < 0 at hsign'
      rw [he] at hsign'
      nlinarith
    let t := r / (r - s)
    have ht₀ : 0 < t := by
      rcases mul_neg_iff.mp hsign' with ⟨hr, hs⟩ | ⟨hr, hs⟩
      · exact div_pos hr (by linarith)
      · exact div_pos_of_neg_of_neg hr (by linarith)
    have ht₁ : t < 1 := by
      rcases mul_neg_iff.mp hsign' with ⟨hr, hs⟩ | ⟨hr, hs⟩
      · exact (div_lt_iff₀ (by linarith)).mpr (by linarith)
      · exact (div_lt_iff_of_neg (by linarith)).mpr (by linarith)
    have ht : (1 - t) * r + t * s = 0 := by dsimp only [t]; field_simp [hrs]; ring
    let w := (1 - t) • c + t • d
    have hw₁ : w + conj w * (a * b) = a + b :=
      (chordEquation_iff_area ha hb ha_ne_b).mpr ((chord_area_affine _ _ _ _ _).trans ht)
    have hw₂ : w + conj w * (c * d) = c + d := by
      apply (chordEquation_iff_area hc hd hc_ne_d).mpr
      rw [show w = (1 - t) • c + t • d from rfl, chord_area_affine]
      simp [area, mul_comm]
    have hnorm : ‖w‖ < 1 := by
      have hpos : 0 < Complex.normSq (c - d) := Complex.normSq_pos.mpr (sub_ne_zero.mpr hc_ne_d)
      have hlt : Complex.normSq w < 1 := by
        rw [chord_normSq_affine hc hd]
        exact sub_lt_self _ (mul_pos (mul_pos ht₀ (by linarith)) hpos)
      rw [Complex.normSq_eq_norm_sq] at hlt
      nlinarith [norm_nonneg w]
    have hne : q.1 ≠ q.2 := by
      intro heq
      have h12 : (a + b, a * b) = (c + d, c * d) :=
        hab.trans ((congrArg Subtype.val heq).trans hcd.symm)
      have hc_on : c + conj c * (a * b) = a + b := by
        rw [(Prod.mk.inj h12).1, (Prod.mk.inj h12).2, ← mul_assoc, circle_conj_mul hc, one_mul]
      have hz : area (b - a) (c - a) = 0 := (chordEquation_iff_area ha hb ha_ne_b).mp hc_on
      rw [hz, zero_mul] at hsign'
      exact lt_irrefl 0 hsign'
    refine ⟨hne, ⟨w, Metric.mem_ball.mpr (by rwa [dist_zero_right])⟩, ?_, ?_⟩
    · simpa only [MeetsChord, ← (Prod.mk.inj hab).1, ← (Prod.mk.inj hab).2] using hw₁
    · simpa only [MeetsChord, ← (Prod.mk.inj hcd).1, ← (Prod.mk.inj hcd).2] using hw₂
  · rintro ⟨hne, w, h₁, h₂⟩
    obtain ⟨a, b, ha, hb, hane, hab⟩ := q.1.property
    obtain ⟨c, d, hc, hd, hcne, hcd⟩ := q.2.property
    have h₁' : w.val + conj w.val * (a * b) = a + b := by
      simpa only [MeetsChord, ← (Prod.mk.inj hab).1, ← (Prod.mk.inj hab).2] using h₁
    have h₂' : w.val + conj w.val * (c * d) = c + d := by
      simpa only [MeetsChord, ← (Prod.mk.inj hcd).1, ← (Prod.mk.inj hcd).2] using h₂
    have hw : ‖w.val‖ < 1 := disk_norm_lt_one w
    have hdet₁ := (chordEquation_iff_area ha hb hane).mp h₁'
    have hdet₂ := (chordEquation_iff_area hc hd hcne).mp h₂'
    obtain ⟨t, ht₀, ht₁, hwt⟩ := chord_affine_interior hc hd hcne hw hdet₂
    let r := area (b - a) (c - a)
    let s := area (b - a) (d - a)
    have hzero : (1 - t) * r + t * s = 0 := by
      rw [← chord_area_affine, ← hwt]; exact hdet₁
    have hr : r ≠ 0 := by
      intro hr
      have hs : s = 0 := (mul_eq_zero.mp (by simpa [hr] using hzero)).resolve_left ht₀.ne'
      have hc' := circle_point_chord hc ((chordEquation_iff_area ha hb hane).mpr hr)
      have hd' := circle_point_chord hd ((chordEquation_iff_area ha hb hane).mpr hs)
      apply hne
      apply Subtype.ext
      rw [← hab, ← hcd]
      rcases hc' with rfl | rfl <;> rcases hd' with rfl | rfl
      · exact (hcne rfl).elim
      · rfl
      · exact Prod.ext (add_comm _ _) (mul_comm _ _)
      · exact (hcne rfl).elim
    refine ⟨a, b, c, d, ha, hb, hc, hd, hab, hcd, ?_⟩
    change r * s < 0
    rcases lt_or_gt_of_ne hr with hr' | hr'
    · refine mul_neg_iff.mpr (Or.inr ⟨hr', ?_⟩)
      by_contra! hs
      linarith only [hzero, mul_neg_of_pos_of_neg (sub_pos.mpr ht₁) hr',
        mul_nonpos_of_nonneg_of_nonpos ht₀.le hs]
    · refine mul_neg_iff.mpr (Or.inl ⟨hr', ?_⟩)
      by_contra! hs
      linarith only [hzero, mul_pos (sub_pos.mpr ht₁) hr', mul_nonneg ht₀.le hs]

/-- Uniqueness of the Klein crossing point of two distinct chords. -/
theorem meetsChord_unique {q₁ q₂ : Ends} (hne : q₁ ≠ q₂) {w₁ w₂ : Disk}
    (h₁₁ : MeetsChord w₁.val q₁) (h₁₂ : MeetsChord w₁.val q₂)
    (h₂₁ : MeetsChord w₂.val q₁) (h₂₂ : MeetsChord w₂.val q₂) : w₁ = w₂ := by
  by_cases hp : q₁.val.2 = q₂.val.2
  · exfalso
    have hs : q₁.val.1 = q₂.val.1 := by
      dsimp only [MeetsChord] at h₁₁ h₁₂
      rw [← h₁₁, ← h₁₂, hp]
    exact hne (Subtype.ext (Prod.ext hs hp))
  · have hsolve (w : Disk) (h1 : MeetsChord w.val q₁) (h2 : MeetsChord w.val q₂) :
        conj w.val = (q₁.val.1 - q₂.val.1) / (q₁.val.2 - q₂.val.2) :=
      (eq_div_iff (sub_ne_zero.mpr hp)).mpr
        (by dsimp only [MeetsChord] at h1 h2; linear_combination h1 - h2)
    apply Subtype.ext
    have hc : conj w₁.val = conj w₂.val := (hsolve w₁ h₁₁ h₁₂).trans (hsolve w₂ h₂₁ h₂₂).symm
    simpa using congrArg (starRingEnd ℂ) hc

/-- A point lies on the Klein chord of `(a, b)` iff its boundary distance ratio equals `4`. -/
theorem ideal_chord_distance_identity (z : ℂ) {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    toKlein z + conj (toKlein z) * (a * b) = a + b ↔
      Complex.normSq (a - b) * diskGap z ^ 2 =
        4 * (Complex.normSq (a - z) * Complex.normSq (b - z)) := by
  let u := (a - z) * (1 - conj z * b)
  let v := (b - z) * (1 - conj z * a)
  let p := Complex.normSq (a - z) * Complex.normSq (b - z)
  have hz : z * conj z = (Complex.normSq z : ℂ) := Complex.mul_conj z
  have hden_ns {c : ℂ} (hc : ‖c‖ = 1) :
      Complex.normSq (1 - conj z * c) = Complex.normSq (c - z) := by
    have h : conj (c - z) * c = 1 - conj z * c := by rw [map_sub, sub_mul, circle_conj_mul hc]
    rw [← h, map_mul, Complex.normSq_conj, Complex.normSq_eq_norm_sq c, hc]; norm_num
  have hu : Complex.normSq u = p := by simp only [u, p, map_mul, hden_ns hb]
  have hv : Complex.normSq v = p := by simp only [v, p, map_mul, hden_ns ha]; ring
  have hsub : u - v = (a - b) * (diskGap z : ℂ) := by
    simp only [u, v, diskGap, Complex.ofReal_sub, Complex.ofReal_one]
    linear_combination (b - a) * hz
  have hnorm : Complex.normSq (u + v) = 4 * p - Complex.normSq (a - b) * diskGap z ^ 2 := by
    have hpar : Complex.normSq (u + v) + Complex.normSq (u - v) =
        2 * (Complex.normSq u + Complex.normSq v) := by
      simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im]
      ring
    rw [hu, hv, hsub, map_mul, Complex.normSq_ofReal] at hpar
    linarith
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
    constructor <;> intro h
    · field_simp [hd] at h; linear_combination -h
    · field_simp [hd]; linear_combination -h
  rw [hline, ← Complex.normSq_eq_zero, hnorm, sub_eq_zero, eq_comm]

/-- A Poincaré disk isometry extending continuously to the closed disk transports Klein chords. -/
theorem ideal_chord_transport
    (F : ClosedDisk ≃ₜ ClosedDisk) (f : Disk → Disk) (bnd : Circle → Circle)
    (hf : ∀ z : Disk, (F ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (f z).val)
    (hB : ∀ a : Circle, (F ⟨a.val, Metric.sphere_subset_closedBall a.property⟩).val = (bnd a).val)
    (hRatio : ∀ z w : Disk, diskRatio (f z).val (f w).val = diskRatio z.val w.val)
    (z : Disk) (a b : Circle) :
    toKlein z.val + conj (toKlein z.val) * (a.val * b.val) = a.val + b.val →
      toKlein (f z).val + conj (toKlein (f z).val) * ((bnd a).val * (bnd b).val) =
        (bnd a).val + (bnd b).val := by
  have ha : ‖a.val‖ = 1 := by rw [← dist_zero_right]; exact a.property
  have hb : ‖b.val‖ = 1 := by rw [← dist_zero_right]; exact b.property
  have hba : ‖(bnd a).val‖ = 1 := by rw [← dist_zero_right]; exact (bnd a).property
  have hbb : ‖(bnd b).val‖ = 1 := by rw [← dist_zero_right]; exact (bnd b).property
  let rad (c : Circle) (n : ℕ) : Disk :=
    ⟨(1 - 1 / ((n : ℝ) + 1) : ℝ) • c.val, by
      have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have ht : 0 ≤ 1 - 1 / ((n : ℝ) + 1) := sub_nonneg.mpr
        ((div_le_one hn).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n]))
      have hc : ‖c.val‖ = 1 := by rw [← dist_zero_right]; exact c.property
      rw [Metric.mem_ball, dist_zero_right, norm_smul, Real.norm_eq_abs, abs_of_nonneg ht, hc,
        mul_one]
      exact sub_lt_self _ (one_div_pos.mpr hn)⟩
  have hrad (c : Circle) : Tendsto (fun n ↦ (rad c n).val) atTop (𝓝 c.val) := by
    have h : Tendsto (fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 1)) atTop (𝓝 (1 - 0 : ℝ)) :=
      tendsto_const_nhds.sub tendsto_one_div_add_atTop_nhds_zero_nat
    simpa only [rad, sub_zero, one_smul] using h.smul (tendsto_const_nhds (x := c.val))
  have hfrad (c : Circle) : Tendsto (fun n ↦ (f (rad c n)).val) atTop (𝓝 (bnd c).val) := by
    have h : Tendsto (fun n ↦ (⟨(rad c n).val, Metric.ball_subset_closedBall (rad c n).property⟩ :
        ClosedDisk)) atTop (𝓝 ⟨c.val, Metric.sphere_subset_closedBall c.property⟩) :=
      tendsto_subtype_rng.mpr (hrad c)
    simpa only [Function.comp_def, hf, hB] using
      (continuous_subtypeVal.comp F.continuous).continuousAt.tendsto.comp h
  have hcross (n : ℕ) :
      Complex.normSq ((f (rad a n)).val - (f (rad b n)).val) * diskGap (f z).val ^ 2 *
        (Complex.normSq ((rad a n).val - z.val) * Complex.normSq ((rad b n).val - z.val)) =
      Complex.normSq ((rad a n).val - (rad b n).val) * diskGap z.val ^ 2 *
        (Complex.normSq ((f (rad a n)).val - (f z).val) *
          Complex.normSq ((f (rad b n)).val - (f z).val)) := by
    rw [← diskRatio_mul_gaps (f (rad a n)) (f (rad b n)),
      ← diskRatio_mul_gaps (rad a n) z, ← diskRatio_mul_gaps (rad b n) z,
      ← diskRatio_mul_gaps (rad a n) (rad b n), ← diskRatio_mul_gaps (f (rad a n)) (f z),
      ← diskRatio_mul_gaps (f (rad b n)) (f z), hRatio, hRatio, hRatio]
    ring
  have hlhs : Tendsto (fun n ↦ Complex.normSq ((f (rad a n)).val - (f (rad b n)).val) *
      diskGap (f z).val ^ 2 *
        (Complex.normSq ((rad a n).val - z.val) * Complex.normSq ((rad b n).val - z.val)))
      atTop (𝓝 (Complex.normSq ((bnd a).val - (bnd b).val) * diskGap (f z).val ^ 2 *
        (Complex.normSq (a.val - z.val) * Complex.normSq (b.val - z.val)))) :=
    (((Complex.continuous_normSq.tendsto _).comp ((hfrad a).sub (hfrad b))).mul_const _).mul
      (((Complex.continuous_normSq.tendsto _).comp ((hrad a).sub tendsto_const_nhds)).mul
        ((Complex.continuous_normSq.tendsto _).comp ((hrad b).sub tendsto_const_nhds)))
  have hrhs : Tendsto (fun n ↦ Complex.normSq ((rad a n).val - (rad b n).val) *
      diskGap z.val ^ 2 *
        (Complex.normSq ((f (rad a n)).val - (f z).val) *
          Complex.normSq ((f (rad b n)).val - (f z).val)))
      atTop (𝓝 (Complex.normSq (a.val - b.val) * diskGap z.val ^ 2 *
        (Complex.normSq ((bnd a).val - (f z).val) *
          Complex.normSq ((bnd b).val - (f z).val)))) :=
    (((Complex.continuous_normSq.tendsto _).comp ((hrad a).sub (hrad b))).mul_const _).mul
      (((Complex.continuous_normSq.tendsto _).comp ((hfrad a).sub tendsto_const_nhds)).mul
        ((Complex.continuous_normSq.tendsto _).comp ((hfrad b).sub tendsto_const_nhds)))
  have hlim := tendsto_nhds_unique (hlhs.congr hcross) hrhs
  intro hmeet
  rw [ideal_chord_distance_identity z.val ha hb] at hmeet
  rw [ideal_chord_distance_identity (f z).val hba hbb]
  have hnz : Complex.normSq (a.val - z.val) * Complex.normSq (b.val - z.val) ≠ 0 := by
    have hz : ‖z.val‖ < 1 := disk_norm_lt_one z
    refine mul_ne_zero (Complex.normSq_pos.mpr (sub_ne_zero.mpr fun h ↦ by linarith [h ▸ ha])).ne'
      (Complex.normSq_pos.mpr (sub_ne_zero.mpr fun h ↦ by linarith [h ▸ hb])).ne'
  rw [hmeet] at hlim
  exact mul_right_cancel₀ hnz (by linear_combination hlim)

/-- A Klein disk action with a compact fundamental set has limit set the entire unit circle. -/
theorem limitSet_eq_circle {Γ : Type*} [Group Γ] (d : Γ →* (Disk ≃ₜ Disk))
    (hcosh : ∀ (b : Γ) (x y : Disk), coshSq (d b x) (d b y) = coshSq x y)
    {K : Set Disk} (hK : IsCompact K) (hcover : ∀ x : Disk, ∃ b : Γ, d b x ∈ K) :
    let o : Disk := ⟨0, Metric.mem_ball_self zero_lt_one⟩
    Metric.sphere (0 : ℂ) 1 ∩ closure (range (fun b : Γ ↦ (d b o).val)) =
      Metric.sphere (0 : ℂ) 1 := by
  intro o
  refine inter_eq_left.mpr fun ξ hξ ↦ ?_
  have hξn : ‖ξ‖ = 1 := by simpa [Metric.mem_sphere, dist_zero_right] using hξ
  -- Bound `coshSq k o` on the compact set `K`.
  have hcont : Continuous (fun k : Disk ↦ coshSq k o) := by
    unfold coshSq
    have hre : Continuous (fun k : Disk ↦ (k.val * conj o.val).re) :=
      Complex.continuous_re.comp (continuous_subtypeVal.mul continuous_const)
    have hden : ∀ k : Disk, (1 - ‖k.val‖ ^ 2) * (1 - ‖o.val‖ ^ 2) ≠ 0 := fun k ↦ by
      have hk : 0 < 1 - ‖k.val‖ ^ 2 := by
        simpa [diskGap, Complex.normSq_eq_norm_sq] using diskGap_pos k
      have ho : 0 < 1 - ‖o.val‖ ^ 2 := by simp [o]
      exact (mul_pos hk ho).ne'
    exact ((continuous_const.sub hre).pow 2).div
      ((continuous_const.sub (continuous_subtypeVal.norm.pow 2)).mul continuous_const) hden
  obtain ⟨M, hM⟩ := (hK.image hcont).isBounded.subset_closedBall 0
  let C : ℝ := max M 1
  have hC : 0 < C := lt_of_lt_of_le zero_lt_one (le_max_right M 1)
  have hbound : ∀ k ∈ K, coshSq k o ≤ C := fun k hk ↦ by
    have hmem := hM ⟨k, hk, rfl⟩
    rw [Metric.mem_closedBall, Real.dist_eq, sub_zero] at hmem
    exact (le_abs_self _).trans (hmem.trans (le_max_left M 1))
  -- Approach `ξ` radially and pick orbit points `d (b_n) o` at bounded `coshSq`.
  rw [Metric.mem_closure_iff]
  intro ε hε
  let δ : ℝ := min (1 / 2) (min (ε ^ 2 / 8) (ε ^ 4 / (64 * C)))
  have hδ0 : 0 < δ := lt_min (by norm_num)
    (lt_min (div_pos (sq_pos_of_pos hε) (by norm_num)) (div_pos (pow_pos hε 4) (by positivity)))
  have hδ1 : δ < 1 := lt_of_le_of_lt (min_le_left _ _) (by norm_num)
  have hδ_a : δ ≤ ε ^ 2 / 8 := (min_le_right _ _).trans (min_le_left _ _)
  have hδ_b : δ ≤ ε ^ 4 / (64 * C) := (min_le_right _ _).trans (min_le_right _ _)
  let r : ℝ := 1 - δ
  have hr0 : 0 < r := by linarith
  have hr1 : r < 1 := by linarith
  let x : Disk := ⟨(r : ℂ) * ξ, Metric.mem_ball.mpr (by
    rw [dist_zero_right, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr0, hξn,
      mul_one]; exact hr1)⟩
  obtain ⟨b, hbK⟩ := hcover x
  refine ⟨(d b⁻¹ o).val, ⟨b⁻¹, rfl⟩, ?_⟩
  have hcs : coshSq x (d b⁻¹ o) ≤ C := by
    have heq : coshSq (d b x) o = coshSq x (d b⁻¹ o) := by
      have h1 := hcosh b x (d b⁻¹ o)
      have h2 : d b (d b⁻¹ o) = o := by
        rw [← Homeomorph.mul_apply, ← map_mul, mul_inv_cancel, map_one]; rfl
      rwa [h2] at h1
    rw [← heq]
    exact hbound (d b x) hbK
  let y : ℂ := (d b⁻¹ o).val
  have hy : ‖y‖ < 1 := disk_norm_lt_one (d b⁻¹ o)
  have hnorm_x : ‖x.val‖ = r := by
    simp [x, Complex.norm_real, abs_of_pos hr0, hξn]
  have h1x : 0 < 1 - ‖x.val‖ ^ 2 := by rw [hnorm_x]; nlinarith
  have h1y : 0 < 1 - ‖y‖ ^ 2 := by nlinarith [norm_nonneg y]
  have hsq_le : (1 - (x.val * conj y).re) ^ 2 ≤ C * (1 - ‖x.val‖ ^ 2) := by
    have hmul : (1 - (x.val * conj y).re) ^ 2 ≤ C * ((1 - ‖x.val‖ ^ 2) * (1 - ‖y‖ ^ 2)) :=
      (div_le_iff₀ (mul_pos h1x h1y)).mp hcs
    have h1y_le : 1 - ‖y‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg y]
    nlinarith [mul_nonneg hC.le h1x.le]
  have h1x_le : 1 - ‖x.val‖ ^ 2 ≤ 2 * δ := by rw [hnorm_x]; dsimp only [r]; nlinarith
  have hterm1 : 1 - (x.val * conj y).re ≤ ε ^ 2 / 4 := by
    have hsq2 : (1 - (x.val * conj y).re) ^ 2 ≤ (ε ^ 2 / 4) ^ 2 := by
      calc (1 - (x.val * conj y).re) ^ 2 ≤ C * (2 * δ) :=
            hsq_le.trans (mul_le_mul_of_nonneg_left h1x_le hC.le)
        _ ≤ C * (2 * (ε ^ 4 / (64 * C))) := by gcongr
        _ = ε ^ 4 / 32 := by field_simp [hC.ne']; ring
        _ ≤ (ε ^ 2 / 4) ^ 2 := by nlinarith [sq_nonneg (ε ^ 2)]
    nlinarith [sq_nonneg (ε ^ 2 / 4)]
  have hdist_sq : ‖ξ - y‖ ^ 2 < ε ^ 2 := by
    have hre_eq : (x.val * conj y).re = r * (ξ * conj y).re := by
      simp only [x, mul_assoc, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im]; ring
    have hre_ge : -1 ≤ (ξ * conj y).re := by
      have := (abs_le.mp (Complex.abs_re_le_norm (ξ * conj y))).1
      rw [norm_mul, hξn, one_mul, Complex.norm_conj] at this
      linarith
    have h1ξy : 1 - (ξ * conj y).re ≤ 1 - (x.val * conj y).re + δ := by
      rw [hre_eq]; dsimp only [r]; nlinarith
    have hns_sub : ‖ξ - y‖ ^ 2 ≤ 2 * (1 - (ξ * conj y).re) := by
      rw [← Complex.normSq_eq_norm_sq]
      have hid : Complex.normSq (ξ - y) =
          Complex.normSq ξ + Complex.normSq y - 2 * (ξ * conj y).re := by
        simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
          Complex.conj_re, Complex.conj_im]
        ring
      rw [hid, Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq, hξn]
      nlinarith [norm_nonneg y]
    nlinarith [sq_pos_of_pos hε]
  rw [dist_eq_norm]
  nlinarith [norm_nonneg (ξ - y)]

/-- Every point of the open unit disk lies in the convex hull of the unit circle. -/
theorem disk_subset_convexHull_circle (x : Disk) :
    x.val ∈ convexHull ℝ (Metric.sphere (0 : ℂ) 1) := by
  by_cases hx : x.val = 0
  · have h1 : (1 : ℂ) ∈ Metric.sphere (0 : ℂ) 1 := by simp
    have hm1 : (-1 : ℂ) ∈ Metric.sphere (0 : ℂ) 1 := by simp
    have h0 : (1 / 2 : ℝ) • (1 : ℂ) + (1 / 2 : ℝ) • (-1 : ℂ) = 0 := by norm_num
    have hmem : (1 / 2 : ℝ) • (1 : ℂ) + (1 / 2 : ℝ) • (-1 : ℂ) ∈
        convexHull ℝ (Metric.sphere (0 : ℂ) 1) :=
      (convex_convexHull ℝ _) (subset_convexHull ℝ _ h1)
        (subset_convexHull ℝ _ hm1) (a := 1 / 2) (b := 1 / 2)
        (by norm_num) (by norm_num) (by norm_num)
    rw [hx]
    rwa [h0] at hmem
  · have hpos : 0 < ‖x.val‖ := norm_pos_iff.mpr hx
    have hlt : ‖x.val‖ < 1 := disk_norm_lt_one x
    let u : ℂ := (‖x.val‖⁻¹ : ℝ) • x.val
    have hu : u ∈ Metric.sphere (0 : ℂ) 1 := by
      rw [Metric.mem_sphere, dist_zero_right, norm_smul, Real.norm_eq_abs,
        abs_of_pos (inv_pos.mpr hpos), inv_mul_cancel₀ hpos.ne']
    have hmu : -u ∈ Metric.sphere (0 : ℂ) 1 := by
      simpa [Metric.mem_sphere, dist_zero_right] using hu
    let t : ℝ := (1 + ‖x.val‖) / 2
    have ht0 : 0 ≤ t := by dsimp only [t]; linarith
    have ht1 : 0 ≤ 1 - t := by dsimp only [t]; linarith
    have hcomb : x.val = t • u + (1 - t) • (-u) := by
      dsimp only [t, u]
      rw [smul_neg, ← sub_eq_add_neg, ← sub_smul, smul_smul]
      have hcoef : ((1 + ‖x.val‖) / 2 - (1 - (1 + ‖x.val‖) / 2)) * ‖x.val‖⁻¹ = 1 := by
        field_simp [hpos.ne']; ring
      rw [hcoef, one_smul]
    rw [hcomb]
    exact (convex_convexHull ℝ _) (subset_convexHull ℝ _ hu)
      (subset_convexHull ℝ _ hmu) ht0 ht1 (by ring)

end GrassmannianYangyang.Library.KleinCover
