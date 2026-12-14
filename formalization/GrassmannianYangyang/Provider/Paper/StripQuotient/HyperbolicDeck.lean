module

public import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Topology.ContinuousMap.Basic

import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public noncomputable section

open Complex Filter Function Matrix Set
open scoped ComplexConjugate MatrixGroups Topology UpperHalfPlane

namespace GrassmannianYangyang.Provider.StripQuotient

local notation "OpenDisk" => Metric.ball (0 : ℂ) 1

/-- Poincaré hyperbolic distance on the open unit disk `Metric.ball (0 : ℂ) 1`. -/
def diskDist (z w : Metric.ball (0 : ℂ) 1) : ℝ :=
  2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))

/-! ### Cayley transform between `OpenDisk` and `ℍ` -/

private def cayley (z : ℂ) : ℂ := Complex.I * (1 + z) / (1 - z)

private def uncayley (w : ℂ) : ℂ := (w - Complex.I) / (w + Complex.I)

private theorem disk_norm_lt (z : OpenDisk) : ‖z.val‖ < 1 := by
  simpa only [Metric.mem_ball, dist_zero_right] using z.property

private theorem disk_gap_pos (z : OpenDisk) : 0 < 1 - ‖z.val‖ ^ 2 := by
  nlinarith [disk_norm_lt z, norm_nonneg z.val]

private theorem cayley_den_ne (z : OpenDisk) : 1 - z.val ≠ 0 := by
  intro hz
  have h := disk_norm_lt z
  rw [← eq_of_sub_eq_zero hz, norm_one] at h
  exact lt_irrefl 1 h

private theorem uncayley_den_ne (w : ℍ) : (w : ℂ) + Complex.I ≠ 0 := by
  intro hw
  have him := congrArg Complex.im hw
  simp only [Complex.add_im, Complex.I_im, Complex.zero_im] at him
  exact not_lt_of_ge w.im_pos.le (by change (w : ℂ).im < 0; linarith)

private theorem cayley_im (z : OpenDisk) :
    (cayley z.val).im = (1 - ‖z.val‖ ^ 2) / ‖1 - z.val‖ ^ 2 := by
  simp only [cayley, Complex.div_im, Complex.mul_re, Complex.mul_im, Complex.I_re,
    Complex.I_im, Complex.add_re, Complex.add_im, Complex.one_re, Complex.one_im,
    Complex.sub_re, Complex.sub_im, Complex.sq_norm]
  rw [Complex.normSq_apply z.val]
  ring

private theorem uncayley_norm_lt (w : ℍ) : ‖uncayley w‖ < 1 := by
  have hw : (0 : ℝ) < (w : ℂ).im := w.im_pos
  rw [uncayley, norm_div, div_lt_one (norm_pos_iff.mpr (uncayley_den_ne w)),
    ← sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)]
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
    Complex.add_re, Complex.add_im, Complex.I_re, Complex.I_im]
  nlinarith

private theorem uncayley_cayley (z : OpenDisk) : uncayley (cayley z.val) = z.val := by
  have hz := cayley_den_ne z
  have hI : Complex.I ≠ 0 := Complex.I_ne_zero
  have hden : cayley z.val + Complex.I ≠ 0 := by
    rw [cayley, div_add' _ _ _ hz]
    convert div_ne_zero (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hI) hz using 2; ring
  apply (div_eq_iff hden).mpr
  change cayley z.val - Complex.I = z.val * (cayley z.val + Complex.I)
  unfold cayley
  field_simp
  ring

private theorem cayley_uncayley (w : ℍ) : cayley (uncayley w) = w := by
  have hw := uncayley_den_ne w
  have hI : Complex.I ≠ 0 := Complex.I_ne_zero
  have hden : 1 - uncayley w ≠ 0 := by
    rw [uncayley, sub_div' hw]
    convert div_ne_zero (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hI) hw using 2; ring
  apply (div_eq_iff hden).mpr
  change Complex.I * (1 + uncayley w) = (w : ℂ) * (1 - uncayley w)
  unfold uncayley
  field_simp
  ring

private def cayleyHomeomorph : OpenDisk ≃ₜ ℍ where
  toFun z := ⟨cayley z.val, by
    rw [cayley_im]
    exact div_pos (disk_gap_pos z) (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr (cayley_den_ne z)))⟩
  invFun w := ⟨uncayley w, by
    simpa [Metric.mem_ball, dist_zero_right] using uncayley_norm_lt w⟩
  left_inv z := Subtype.ext (uncayley_cayley z)
  right_inv w := UpperHalfPlane.ext (cayley_uncayley w)
  continuous_toFun := by
    apply UpperHalfPlane.isEmbedding_coe.continuous_iff.mpr
    change Continuous (fun z : OpenDisk => cayley z.val)
    have hv : Continuous (fun z : OpenDisk => z.val) := continuous_subtypeVal
    exact (continuous_const.mul (continuous_const.add hv)).div
      (continuous_const.sub hv) cayley_den_ne
  continuous_invFun := by
    have hu : Continuous (fun w : ℍ => uncayley w) :=
      (UpperHalfPlane.continuous_coe.sub continuous_const).div
        (UpperHalfPlane.continuous_coe.add continuous_const) uncayley_den_ne
    exact hu.subtype_mk _

private theorem cayley_norm_sub (z w : OpenDisk) :
    ‖cayley z.val - cayley w.val‖ = 2 * ‖z.val - w.val‖ / (‖1 - z.val‖ * ‖1 - w.val‖) := by
  have h : cayley z.val - cayley w.val =
      2 * Complex.I * (z.val - w.val) / ((1 - z.val) * (1 - w.val)) := by
    unfold cayley
    field_simp [cayley_den_ne z, cayley_den_ne w]
    ring
  rw [h, norm_div, norm_mul (2 * Complex.I), norm_mul (2 : ℂ), norm_mul (1 - z.val)]
  norm_num [Complex.norm_I]

private theorem cayley_dist (z w : OpenDisk) :
    dist (cayleyHomeomorph z) (cayleyHomeomorph w) = diskDist z w := by
  rw [UpperHalfPlane.dist_eq, dist_eq_norm]
  change 2 * Real.arsinh (‖cayley z.val - cayley w.val‖ /
    (2 * Real.sqrt ((cayley z.val).im * (cayley w.val).im))) = diskDist z w
  rw [cayley_norm_sub, cayley_im, cayley_im, div_mul_div_comm,
    Real.sqrt_div (mul_nonneg (disk_gap_pos z).le (disk_gap_pos w).le)]
  rw [← mul_pow, Real.sqrt_sq (by positivity)]
  have hz : ‖1 - z.val‖ ≠ 0 := norm_ne_zero_iff.mpr (cayley_den_ne z)
  have hw : ‖1 - w.val‖ ≠ 0 := norm_ne_zero_iff.mpr (cayley_den_ne w)
  have hgap : Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) ≠ 0 :=
    (Real.sqrt_pos.2 (mul_pos (disk_gap_pos z) (disk_gap_pos w))).ne'
  unfold diskDist
  congr 2
  field_simp

/-! ### Classification of `diskDist`-isometries of `OpenDisk` -/

private def diskZero : OpenDisk := ⟨0, Metric.mem_ball_self zero_lt_one⟩

private def diskAutomorphism (a z : ℂ) : ℂ := (z - a) / (1 - conj a * z)

private theorem diskDenominator_ne_zero {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    1 - conj a * z ≠ 0 := by
  have hprod : ‖conj a * z‖ < 1 := by
    rw [norm_mul, Complex.norm_conj]
    exact (mul_le_of_le_one_right (norm_nonneg a) hz.le).trans_lt ha
  intro heq
  have h : conj a * z = 1 := (sub_eq_zero.mp heq).symm
  simp [h] at hprod

private theorem diskAutomorphism_norm_identity {a z : ℂ} (hdenom : 1 - conj a * z ≠ 0) :
    1 - ‖diskAutomorphism a z‖ ^ 2 =
      ((1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2)) / ‖1 - conj a * z‖ ^ 2 := by
  have hnorm : ‖1 - conj a * z‖ ≠ 0 := norm_ne_zero_iff.mpr hdenom
  rw [diskAutomorphism, norm_div, div_pow]
  apply (eq_div_iff (pow_ne_zero 2 hnorm)).2
  rw [sub_mul, one_mul, div_mul_cancel₀ _ (pow_ne_zero 2 hnorm)]
  simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, one_re, one_im,
    mul_re, mul_im, conj_re, conj_im]
  ring

private theorem diskAutomorphism_norm_lt_one {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    ‖diskAutomorphism a z‖ < 1 := by
  have hden := diskDenominator_ne_zero ha hz
  have h := diskAutomorphism_norm_identity hden
  have hpos : 0 < (1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2) / ‖1 - conj a * z‖ ^ 2 :=
    div_pos (mul_pos (by nlinarith [norm_nonneg a]) (by nlinarith [norm_nonneg z]))
      (sq_pos_of_pos (norm_pos_iff.mpr hden))
  rw [← h] at hpos
  nlinarith [norm_nonneg (diskAutomorphism a z)]

private theorem diskAutomorphism_inverse {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    diskAutomorphism (-a) (diskAutomorphism a z) = z := by
  have hden := diskDenominator_ne_zero ha hz
  have hinv := diskDenominator_ne_zero (a := -a) (z := diskAutomorphism a z)
    (by simpa using ha) (diskAutomorphism_norm_lt_one ha hz)
  unfold diskAutomorphism at hinv ⊢
  apply (div_eq_iff hinv).2
  rw [map_neg]
  have hden' : 1 - z * conj a ≠ 0 := by rwa [mul_comm z]
  field_simp [hden, hden']
  ring

private def openDiskAutomorphism (a : ℂ) (ha : ‖a‖ < 1) : Equiv.Perm OpenDisk where
  toFun z := ⟨diskAutomorphism a z, by
    simpa only [Metric.mem_ball, dist_zero_right] using
      diskAutomorphism_norm_lt_one ha (disk_norm_lt z)⟩
  invFun z := ⟨diskAutomorphism (-a) z, by
    simpa only [Metric.mem_ball, dist_zero_right] using
      diskAutomorphism_norm_lt_one (by simpa using ha) (disk_norm_lt z)⟩
  left_inv z := Subtype.ext (diskAutomorphism_inverse ha (disk_norm_lt z))
  right_inv z := Subtype.ext (by
    simpa using diskAutomorphism_inverse (a := -a) (by simpa using ha) (disk_norm_lt z))

private theorem diskAutomorphism_sub {a z w : ℂ}
    (hz : 1 - conj a * z ≠ 0) (hw : 1 - conj a * w ≠ 0) :
    diskAutomorphism a z - diskAutomorphism a w =
      (1 - conj a * a) * (z - w) / ((1 - conj a * z) * (1 - conj a * w)) := by
  unfold diskAutomorphism
  rw [div_sub_div (z - a) (w - a) hz hw]
  congr 1
  ring

private theorem diskAutomorphism_distance {a : ℂ} (ha : ‖a‖ < 1) (z w : OpenDisk) :
    diskDist (openDiskAutomorphism a ha z) (openDiskAutomorphism a ha w) = diskDist z w := by
  have hz := diskDenominator_ne_zero ha (disk_norm_lt z)
  have hw := diskDenominator_ne_zero ha (disk_norm_lt w)
  have ha' : 0 < 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  have hz' : 0 < 1 - ‖z.val‖ ^ 2 := disk_gap_pos z
  have hw' : 0 < 1 - ‖w.val‖ ^ 2 := disk_gap_pos w
  have hnorm : ‖1 - conj a * a‖ = 1 - ‖a‖ ^ 2 := by
    rw [Complex.conj_mul', ← Complex.ofReal_pow, ← Complex.ofReal_one, ← Complex.ofReal_sub,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos ha']
  unfold diskDist
  congr 2
  change ‖diskAutomorphism a z - diskAutomorphism a w‖ /
      Real.sqrt ((1 - ‖diskAutomorphism a z‖ ^ 2) * (1 - ‖diskAutomorphism a w‖ ^ 2)) = _
  rw [diskAutomorphism_sub hz hw, norm_div, norm_mul, hnorm, norm_mul,
    diskAutomorphism_norm_identity hz, diskAutomorphism_norm_identity hw, div_mul_div_comm]
  rw [show (1 - ‖a‖ ^ 2) * (1 - ‖z.val‖ ^ 2) * ((1 - ‖a‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) =
      (1 - ‖a‖ ^ 2) ^ 2 * ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) by ring,
    ← mul_pow, Real.sqrt_div (by positivity), Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq ha'.le, Real.sqrt_sq (mul_nonneg (norm_nonneg _) (norm_nonneg _))]
  have hscale : 0 < ‖1 - conj a * z.val‖ * ‖1 - conj a * w.val‖ :=
    mul_pos (norm_pos_iff.mpr hz) (norm_pos_iff.mpr hw)
  have hz'' : ‖1 - z.val * conj a‖ ≠ 0 := by rw [mul_comm z.val]; exact norm_ne_zero_iff.mpr hz
  have hw'' : ‖1 - w.val * conj a‖ ≠ 0 := by rw [mul_comm w.val]; exact norm_ne_zero_iff.mpr hw
  field_simp [ha'.ne', hscale.ne', hz'', hw'', (Real.sqrt_pos_of_pos (mul_pos hz' hw')).ne']

private theorem diskDistance_zero (z : OpenDisk) :
    diskDist z diskZero = 2 * Real.arsinh (‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2)) := by
  simp [diskDist, diskZero]

private theorem diskRadius_of_fixing_zero {G : Equiv.Perm OpenDisk}
    (hG : ∀ z w : OpenDisk, diskDist (G z) (G w) = diskDist z w)
    (hzero : G diskZero = diskZero) (z : OpenDisk) : ‖(G z).val‖ = ‖z.val‖ := by
  have h := hG z diskZero
  rw [hzero, diskDistance_zero, diskDistance_zero] at h
  have hquot : ‖(G z).val‖ / Real.sqrt (1 - ‖(G z).val‖ ^ 2) =
      ‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2) := Real.arsinh_injective (by linarith only [h])
  have hp : 0 < 1 - ‖(G z).val‖ ^ 2 := disk_gap_pos (G z)
  have hq : 0 < 1 - ‖z.val‖ ^ 2 := disk_gap_pos z
  have hsq := congrArg (fun x : ℝ ↦ x ^ 2) hquot
  rw [div_pow, div_pow, Real.sq_sqrt hp.le, Real.sq_sqrt hq.le] at hsq
  have hcross := (div_eq_div_iff hp.ne' hq.ne').mp hsq
  nlinarith [norm_nonneg (G z).val, norm_nonneg z.val]

private theorem diskNormSub_of_fixing_zero {G : Equiv.Perm OpenDisk}
    (hG : ∀ z w : OpenDisk, diskDist (G z) (G w) = diskDist z w)
    (hr : ∀ z : OpenDisk, ‖(G z).val‖ = ‖z.val‖) (z w : OpenDisk) :
    ‖(G z).val - (G w).val‖ = ‖z.val - w.val‖ := by
  have h := hG z w
  unfold diskDist at h
  rw [hr z, hr w] at h
  have he := Real.arsinh_injective (by linarith only [h] :
    Real.arsinh (‖(G z).val - (G w).val‖ /
      Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))) =
    Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))))
  exact (div_left_inj₀ (Real.sqrt_pos_of_pos (mul_pos (disk_gap_pos z) (disk_gap_pos w))).ne').mp he

private theorem eq_of_dist_zero_half_I {ζ z : ℂ} (h0 : ‖ζ‖ = ‖z‖)
    (h1 : ‖ζ - 1 / 2‖ = ‖z - 1 / 2‖) (h2 : ‖ζ - Complex.I / 2‖ = ‖z - Complex.I / 2‖) :
    ζ = z := by
  have hnorm_sq : ζ.re ^ 2 + ζ.im ^ 2 = z.re ^ 2 + z.im ^ 2 := by
    have := congrArg (· ^ 2) h0
    simp only [Complex.sq_norm, Complex.normSq_apply] at this; nlinarith
  have hre : ζ.re = z.re := by
    have hs := congrArg (· ^ 2) h1
    simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im,
      div_ofNat_re, div_ofNat_im, one_re, one_im] at hs
    linarith
  have him : ζ.im = z.im := by
    have hs := congrArg (· ^ 2) h2
    simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im,
      div_ofNat_re, div_ofNat_im, I_re, I_im] at hs
    linarith
  exact Complex.ext hre him

private theorem classify_fixing_zero {G : Equiv.Perm OpenDisk}
    (hG : ∀ z w : OpenDisk, diskDist (G z) (G w) = diskDist z w)
    (hzero : G diskZero = diskZero) :
    ∃ u : ℂ, ‖u‖ = 1 ∧
      ((∀ z : OpenDisk, (G z).val = u * z.val) ∨
       (∀ z : OpenDisk, (G z).val = u * conj z.val)) := by
  have hr := diskRadius_of_fixing_zero hG hzero
  have hd := diskNormSub_of_fixing_zero hG hr
  let p₁ : OpenDisk := ⟨(1 / 2 : ℂ), by
    simp only [Metric.mem_ball, dist_zero_right, norm_div, norm_one, norm_ofNat]; norm_num⟩
  let p₂ : OpenDisk := ⟨(Complex.I / 2 : ℂ), by
    simp only [Metric.mem_ball, dist_zero_right, norm_div, Complex.norm_I, norm_ofNat]; norm_num⟩
  let u : ℂ := 2 * (G p₁).val
  have hu : ‖u‖ = 1 := by
    change ‖(2 : ℂ) * (G p₁).val‖ = 1
    rw [norm_mul, hr p₁]; simp [p₁]
  have hcu : conj u * u = 1 := by
    rw [Complex.conj_mul', ← Complex.ofReal_pow, hu]; simp
  have hcu' : u * conj u = 1 := by rw [mul_comm]; exact hcu
  have hGp₁ : (G p₁).val = u * (1 / 2 : ℂ) := by
    change (G p₁).val = (2 * (G p₁).val) * (1 / 2 : ℂ); ring
  let w : ℂ := conj u * (2 * (G p₂).val)
  have hw_norm : ‖w‖ = 1 := by
    change ‖conj u * ((2 : ℂ) * (G p₂).val)‖ = 1
    rw [norm_mul, norm_mul, Complex.norm_conj, hu, hr p₂]; simp [p₂]
  have hw_sub : ‖w - 1‖ ^ 2 = 2 := by
    have hmul : w - 1 = conj u * (2 * ((G p₂).val - (G p₁).val)) := by
      simp only [w, hGp₁]; linear_combination hcu
    rw [hmul, norm_mul, norm_mul, Complex.norm_conj, hu, one_mul, hd p₂ p₁]
    simp only [p₁, p₂, norm_ofNat, mul_pow, Complex.sq_norm, Complex.normSq_apply,
      sub_re, sub_im, div_ofNat_re, div_ofNat_im, one_re, one_im, I_re, I_im]
    norm_num
  have hw_re : w.re = 0 := by
    have h1 : w.re ^ 2 + w.im ^ 2 = 1 := by
      have := Complex.sq_norm w; rw [hw_norm, Complex.normSq_apply] at this; nlinarith
    have h2 : (w.re - 1) ^ 2 + w.im ^ 2 = 2 := by
      rw [Complex.sq_norm, Complex.normSq_apply] at hw_sub
      simp only [sub_re, sub_im, one_re, one_im] at hw_sub; nlinarith
    linarith
  have hw_im_sq : w.im ^ 2 = 1 := by
    have := Complex.sq_norm w; rw [hw_norm, Complex.normSq_apply, hw_re] at this; nlinarith
  have hcases : w = Complex.I ∨ w = -Complex.I := by
    rcases sq_eq_one_iff.mp hw_im_sq with h | h
    · left; exact Complex.ext (by simp [hw_re]) (by simp [h])
    · right; exact Complex.ext (by simp [hw_re]) (by simp [h])
  refine ⟨u, hu, ?_⟩
  rcases hcases with hwI | hwmI
  · left; intro z
    have hGp₂ : (G p₂).val = u * (Complex.I / 2) := by
      have h1 : u * w = 2 * (G p₂).val := by
        simp only [w]; linear_combination (2 * (G p₂).val) * hcu'
      rw [hwI] at h1; linear_combination -(1 / 2 : ℂ) * h1
    have hζ_eq : conj u * (G z).val = z.val := eq_of_dist_zero_half_I
      (by simp [hu, hr z])
      (by
        have heq : conj u * (G z).val - 1 / 2 = conj u * ((G z).val - (G p₁).val) := by
          rw [hGp₁]; linear_combination (1 / 2 : ℂ) * hcu
        rw [heq, norm_mul, Complex.norm_conj, hu, one_mul, hd z p₁])
      (by
        have heq : conj u * (G z).val - Complex.I / 2 = conj u * ((G z).val - (G p₂).val) := by
          rw [hGp₂]; linear_combination (Complex.I / 2) * hcu
        rw [heq, norm_mul, Complex.norm_conj, hu, one_mul, hd z p₂])
    calc (G z).val = (u * conj u) * (G z).val := by rw [hcu', one_mul]
      _ = u * (conj u * (G z).val) := by ring
      _ = u * z.val := by rw [hζ_eq]
  · right; intro z
    have hGp₂ : (G p₂).val = u * (-Complex.I / 2) := by
      have h1 : u * w = 2 * (G p₂).val := by
        simp only [w]; linear_combination (2 * (G p₂).val) * hcu'
      rw [hwmI] at h1; linear_combination -(1 / 2 : ℂ) * h1
    have hζ_eq : conj (conj u * (G z).val) = z.val := eq_of_dist_zero_half_I
      (by simp [hu, hr z])
      (by
        have heq : conj (conj u * (G z).val) - 1 / 2 =
            conj (conj u * ((G z).val - (G p₁).val)) := by
          have h1 : conj u * ((G z).val - (G p₁).val) = conj u * (G z).val - 1 / 2 := by
            rw [hGp₁]; linear_combination -(1 / 2 : ℂ) * hcu
          rw [h1, map_sub, map_div₀, map_one, map_ofNat]
        rw [heq, Complex.norm_conj, norm_mul, Complex.norm_conj, hu, one_mul, hd z p₁])
      (by
        have heq : conj (conj u * (G z).val) - Complex.I / 2 =
            conj (conj u * ((G z).val - (G p₂).val)) := by
          have h1 : conj u * ((G z).val - (G p₂).val) =
              conj u * (G z).val + Complex.I / 2 := by
            rw [hGp₂]; linear_combination (Complex.I / 2) * hcu
          rw [h1, map_add, map_div₀, Complex.conj_I, map_ofNat]; ring
        rw [heq, Complex.norm_conj, norm_mul, Complex.norm_conj, hu, one_mul, hd z p₂])
    have hζ_eq' : conj u * (G z).val = conj z.val := by
      rw [← hζ_eq, Complex.conj_conj]
    calc (G z).val = (u * conj u) * (G z).val := by rw [hcu', one_mul]
      _ = u * (conj u * (G z).val) := by ring
      _ = u * conj z.val := by rw [hζ_eq']

private theorem exists_unit_sqrt (u : ℂ) (hu : ‖u‖ = 1) :
    ∃ v : ℂ, ‖v‖ = 1 ∧ v * v = u := by
  by_cases h : u = -1
  · exact ⟨Complex.I, Complex.norm_I, by rw [h]; exact Complex.I_mul_I⟩
  · have hne : 1 + u ≠ 0 := by
      intro h0; exact h (eq_neg_of_add_eq_zero_right h0)
    let r : ℝ := ‖1 + u‖
    have hr : 0 < r := norm_pos_iff.mpr hne
    refine ⟨(1 + u) / (r : ℂ), ?_, ?_⟩
    · rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr]
      exact div_self hr.ne'
    · have hu_sq : u.re ^ 2 + u.im ^ 2 = 1 := by
        have := Complex.sq_norm u; rw [hu, Complex.normSq_apply] at this; nlinarith
      have hr_sq : r ^ 2 = 2 * (1 + u.re) := by
        change ‖1 + u‖ ^ 2 = 2 * (1 + u.re)
        rw [Complex.sq_norm, Complex.normSq_apply]
        simp only [add_re, add_im, one_re, one_im]; nlinarith
      have hrc : ((r : ℂ) * (r : ℂ)) = ((2 * (1 + u.re) : ℝ) : ℂ) := by
        rw [← Complex.ofReal_mul, ← sq, hr_sq]
      rw [div_mul_div_comm, div_eq_iff (mul_ne_zero (Complex.ofReal_ne_zero.mpr hr.ne')
        (Complex.ofReal_ne_zero.mpr hr.ne')), hrc]
      apply Complex.ext
      · simp only [mul_re, add_re, add_im, one_re, one_im, ofReal_re, ofReal_im]
        nlinarith
      · simp only [mul_im, add_re, add_im, one_re, one_im, ofReal_re, ofReal_im]
        nlinarith

/-! ### Converting disk isometries to `SL(2, ℝ)` (and reflection) on `ℍ` -/

private def reflectH (w : ℍ) : ℍ :=
  ⟨-conj (w : ℂ), by simp [w.im_pos]⟩

private theorem uncayley_reflectH (w : ℍ) : uncayley (reflectH w) = conj (uncayley w) := by
  change (-conj (w : ℂ) - Complex.I) / (-conj (w : ℂ) + Complex.I) =
    conj (((w : ℂ) - Complex.I) / ((w : ℂ) + Complex.I))
  rw [map_div₀, map_sub, map_add, Complex.conj_I]
  have h1 : -conj (w : ℂ) + Complex.I ≠ 0 := uncayley_den_ne (reflectH w)
  have h2 : conj (w : ℂ) + -Complex.I ≠ 0 := by
    intro h; exact h1 (by linear_combination -h)
  rw [div_eq_div_iff h1 h2]
  ring

private theorem cayley_num_den_id (α β w : ℂ) :
    2 * Complex.I * (((α + β).re : ℂ) * w + ((α - β).im : ℂ)) =
      Complex.I * ((α + conj β) * (w - Complex.I) + (β + conj α) * (w + Complex.I)) ∧
    2 * Complex.I * (((-(α + β).im : ℝ) : ℂ) * w + ((α - β).re : ℂ)) =
      (conj β - α) * (w - Complex.I) + (conj α - β) * (w + Complex.I) := by
  have hre1 : ((α + β).re : ℂ) = ((α + β) + conj (α + β)) / 2 := by
    rw [Complex.add_conj]; push_cast; ring
  have him2 : ((α - β).im : ℂ) = ((α - β) - conj (α - β)) / (2 * Complex.I) := by
    rw [Complex.sub_conj]; push_cast; field_simp [Complex.I_ne_zero]
  have him1 : ((-(α + β).im : ℝ) : ℂ) = -(((α + β) - conj (α + β)) / (2 * Complex.I)) := by
    rw [Complex.ofReal_neg, Complex.sub_conj]; push_cast; field_simp [Complex.I_ne_zero]
  have hre2 : ((α - β).re : ℂ) = ((α - β) + conj (α - β)) / 2 := by
    rw [Complex.add_conj]; push_cast; ring
  constructor
  · rw [hre1, him2, map_add, map_sub]
    field_simp [Complex.I_ne_zero]
    linear_combination (α - β - conj α + conj β) * Complex.I_sq
  · rw [him1, hre2, map_add, map_sub]
    field_simp [Complex.I_ne_zero]
    ring

private theorem cayley_conj_of_mobius_disk (a u : ℂ) (ha : ‖a‖ < 1) (hu : ‖u‖ = 1) :
    ∃ M : SL(2, ℝ), ∀ w : ℍ,
      ((M • w : ℍ) : ℂ) = cayley (diskAutomorphism (-a) (u * uncayley w)) := by
  obtain ⟨v, hv, hvv⟩ := exists_unit_sqrt u hu
  have hgap : 0 < 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  let s : ℝ := Real.sqrt (1 - ‖a‖ ^ 2)
  have hs : 0 < s := Real.sqrt_pos.mpr hgap
  have hs2 : s ^ 2 = 1 - ‖a‖ ^ 2 := Real.sq_sqrt hgap.le
  let α : ℂ := v / (s : ℂ)
  let β : ℂ := a * conj v / (s : ℂ)
  have hαβ : ‖α‖ ^ 2 - ‖β‖ ^ 2 = 1 := by
    simp only [α, β, norm_div, norm_mul, Complex.norm_conj, hv, mul_one,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos hs, div_pow]
    field_simp [hs.ne']
    linarith [hs2]
  let a₀ : ℝ := (α + β).re
  let b₀ : ℝ := (α - β).im
  let c₀ : ℝ := -(α + β).im
  let d₀ : ℝ := (α - β).re
  have hdet : a₀ * d₀ - b₀ * c₀ = 1 := by
    have h1 : α.re ^ 2 + α.im ^ 2 - (β.re ^ 2 + β.im ^ 2) = 1 := by
      simp only [Complex.sq_norm, Complex.normSq_apply] at hαβ; nlinarith
    simp only [a₀, b₀, c₀, d₀, add_re, add_im, sub_re, sub_im]
    linarith
  let M : SL(2, ℝ) := ⟨!![a₀, b₀; c₀, d₀], by simp [Matrix.det_fin_two, hdet]⟩
  refine ⟨M, fun w ↦ ?_⟩
  have hcv : v * conj v = 1 := by
    rw [mul_comm, Complex.conj_mul', ← Complex.ofReal_pow, hv]; simp
  have hden1 : 1 - conj (-a) * (u * uncayley w) ≠ 0 :=
    diskDenominator_ne_zero (by simpa using ha) (by
      rw [norm_mul, hu, one_mul]; exact uncayley_norm_lt w)
  have hden2 : 1 - diskAutomorphism (-a) (u * uncayley w) ≠ 0 := by
    have hlt : ‖diskAutomorphism (-a) (u * uncayley w)‖ < 1 :=
      diskAutomorphism_norm_lt_one (by simpa using ha) (by
        rw [norm_mul, hu, one_mul]; exact uncayley_norm_lt w)
    intro h0; rw [← eq_of_sub_eq_zero h0, norm_one] at hlt; exact lt_irrefl 1 hlt
  have hdenM : (c₀ : ℂ) * (w : ℂ) + (d₀ : ℂ) ≠ 0 := by
    have h := UpperHalfPlane.denom_ne_zero (M : GL (Fin 2) ℝ) w
    change (↑(M 1 0) : ℂ) * (w : ℂ) + ↑(M 1 1) ≠ 0 at h
    simpa [M] using h
  have hwI : (w : ℂ) + Complex.I ≠ 0 := uncayley_den_ne w
  have hsc : (s : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hs.ne'
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  change ((a₀ : ℂ) * (w : ℂ) + (b₀ : ℂ)) / ((c₀ : ℂ) * (w : ℂ) + (d₀ : ℂ)) =
    cayley (diskAutomorphism (-a) (u * uncayley w))
  unfold cayley diskAutomorphism uncayley
  rw [map_neg, neg_mul, sub_neg_eq_add, sub_neg_eq_add]
  obtain ⟨hnum_id, hden_id⟩ := cayley_num_den_id α β (w : ℂ)
  have hαc : conj α = conj v / (s : ℂ) := by simp [α, map_div₀]
  have hβc : conj β = conj a * v / (s : ℂ) := by simp [β, map_div₀, map_mul]
  let z : ℂ := ((w : ℂ) - Complex.I) / ((w : ℂ) + Complex.I)
  have hden_scaled :
      (conj β - α) * ((w : ℂ) - Complex.I) + (conj α - β) * ((w : ℂ) + Complex.I) =
        (conj v / (s : ℂ)) * ((1 + conj a * (u * z) - (u * z + a)) * ((w : ℂ) + Complex.I)) := by
    rw [hαc, hβc]; simp only [α, β, z, ← hvv]
    field_simp [hsc, hwI]
    linear_combination ((w : ℂ) - Complex.I) * (v - conj a * v) * hcv
  have hnum_scaled :
      Complex.I * ((α + conj β) * ((w : ℂ) - Complex.I) + (β + conj α) * ((w : ℂ) + Complex.I)) =
        (conj v / (s : ℂ)) *
          (Complex.I * ((1 + conj a * (u * z) + (u * z + a)) * ((w : ℂ) + Complex.I))) := by
    rw [hαc, hβc]; simp only [α, β, z, ← hvv]
    rw [mul_left_comm (conj v / (s : ℂ)) Complex.I]
    congr 1
    field_simp [hsc, hwI]
    linear_combination (-((w : ℂ) - Complex.I) * (v + conj a * v)) * hcv
  have hden1' : 1 + conj a * (u * z) ≠ 0 := by
    simpa only [z, uncayley, map_neg, neg_mul, sub_neg_eq_add] using hden1
  have hden2' : 1 - (u * z + a) / (1 + conj a * (u * z)) ≠ 0 := by
    simpa only [z, diskAutomorphism, uncayley, map_neg, neg_mul, sub_neg_eq_add] using hden2
  rw [div_eq_div_iff hdenM hden2']
  apply mul_left_cancel₀ (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) Complex.I_ne_zero)
  have hL : 2 * Complex.I * (((a₀ : ℂ) * (w : ℂ) + (b₀ : ℂ)) *
      (1 - (u * z + a) / (1 + conj a * (u * z)))) =
      (2 * Complex.I * ((a₀ : ℂ) * (w : ℂ) + (b₀ : ℂ))) *
      (1 - (u * z + a) / (1 + conj a * (u * z))) := by ring
  have hR : 2 * Complex.I * (Complex.I * (1 + (u * z + a) / (1 + conj a * (u * z))) *
      ((c₀ : ℂ) * (w : ℂ) + (d₀ : ℂ))) =
      Complex.I * (1 + (u * z + a) / (1 + conj a * (u * z))) *
      (2 * Complex.I * ((c₀ : ℂ) * (w : ℂ) + (d₀ : ℂ))) := by ring
  change _ = _
  rw [show ((w : ℂ) - Complex.I) / ((w : ℂ) + Complex.I) = z from rfl, hL, hR]
  change (2 * Complex.I * (((α + β).re : ℂ) * (w : ℂ) + ((α - β).im : ℂ))) * _ =
    Complex.I * _ * (2 * Complex.I * (((-(α + β).im : ℝ) : ℂ) * (w : ℂ) + ((α - β).re : ℂ)))
  rw [hnum_id, hden_id, hnum_scaled, hden_scaled]
  have hX : (w : ℂ) + Complex.I + conj a * u * ((w : ℂ) - Complex.I) ≠ 0 := by
    have hmul : (1 + conj a * (u * z)) * ((w : ℂ) + Complex.I) =
        (w : ℂ) + Complex.I + conj a * u * ((w : ℂ) - Complex.I) := by
      simp only [z]; field_simp [hwI]
    rw [← hmul]; exact mul_ne_zero hden1' hwI
  simp only [z]; field_simp [hden1', hsc, hwI, hX]

private theorem classify_upperHalfPlane_isometry (F : Equiv.Perm OpenDisk)
    (hiso : ∀ z w : OpenDisk, diskDist (F z) (F w) = diskDist z w) :
    let T : Equiv.Perm ℍ := cayleyHomeomorph.symm.toEquiv.trans (F.trans cayleyHomeomorph.toEquiv)
    ∃ M : SL(2, ℝ), (∀ w : ℍ, T w = M • w) ∨ (∀ w : ℍ, T w = M • reflectH w) := by
  intro T
  let a : ℂ := (F diskZero).val
  have ha : ‖a‖ < 1 := disk_norm_lt (F diskZero)
  let G : Equiv.Perm OpenDisk := F.trans (openDiskAutomorphism a ha)
  have hG : ∀ z w : OpenDisk, diskDist (G z) (G w) = diskDist z w :=
    fun z w ↦ (diskAutomorphism_distance ha (F z) (F w)).trans (hiso z w)
  have hzero : G diskZero = diskZero := Subtype.ext (by
    change diskAutomorphism a a = 0; simp [diskAutomorphism])
  obtain ⟨u, hu, hcases⟩ := classify_fixing_zero hG hzero
  obtain ⟨M, hM⟩ := cayley_conj_of_mobius_disk a u ha hu
  refine ⟨M, ?_⟩
  rcases hcases with hpos | hneg
  · left
    intro w
    apply UpperHalfPlane.ext
    rw [hM w]
    change cayley (F (cayleyHomeomorph.symm w)).val = _
    congr 1
    have hinv := diskAutomorphism_inverse ha (disk_norm_lt (F (cayleyHomeomorph.symm w)))
    have hGz := hpos (cayleyHomeomorph.symm w)
    change diskAutomorphism a (F (cayleyHomeomorph.symm w)).val = u * uncayley w at hGz
    rw [← hGz, hinv]
  · right
    intro w
    apply UpperHalfPlane.ext
    rw [hM (reflectH w), uncayley_reflectH w]
    change cayley (F (cayleyHomeomorph.symm w)).val = _
    congr 1
    have hinv := diskAutomorphism_inverse ha (disk_norm_lt (F (cayleyHomeomorph.symm w)))
    have hGz := hneg (cayleyHomeomorph.symm w)
    change diskAutomorphism a (F (cayleyHomeomorph.symm w)).val = u * conj (uncayley w) at hGz
    rw [← hGz, hinv]

/-! ### Reducing orientation-reversing isometries to orientation-preserving (`T^2`) -/

private theorem sl2_det_eq (M : SL(2, ℝ)) : M 0 0 * M 1 1 - M 0 1 * M 1 0 = 1 := by
  have h := M.2
  rw [Matrix.det_fin_two] at h
  exact h

private theorem sl2_denom_ne (M : SL(2, ℝ)) (w : ℍ) :
    (M 1 0 : ℂ) * (w : ℂ) + (M 1 1 : ℂ) ≠ 0 := by
  have h := UpperHalfPlane.denom_ne_zero (M : GL (Fin 2) ℝ) w
  simpa [UpperHalfPlane.denom] using h

private theorem sl2_neg_smul (M : SL(2, ℝ)) (w : ℍ) : (-M) • w = M • w := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_specialLinearGroup_apply, UpperHalfPlane.coe_specialLinearGroup_apply]
  simp only [Algebra.algebraMap_self, RingHom.id_apply]
  have h1 : ((-M) 1 0 : ℂ) * (w : ℂ) + ((-M) 1 1 : ℂ) ≠ 0 := sl2_denom_ne (-M) w
  have h2 : (M 1 0 : ℂ) * (w : ℂ) + (M 1 1 : ℂ) ≠ 0 := sl2_denom_ne M w
  rw [div_eq_div_iff h1 h2]
  change ((-(M 0 0) : ℝ) * (w : ℂ) + (-(M 0 1) : ℝ)) * ((M 1 0 : ℂ) * (w : ℂ) + (M 1 1 : ℂ)) =
    ((M 0 0 : ℂ) * (w : ℂ) + (M 0 1 : ℂ)) * ((-(M 1 0) : ℝ) * (w : ℂ) + (-(M 1 1) : ℝ))
  push_cast
  ring

private theorem sl2_conj_zpow (S M : SL(2, ℝ)) (k : ℤ) :
    (S⁻¹ * M * S) ^ k = S⁻¹ * M ^ k * S := by
  induction k using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [zpow_add, zpow_one, zpow_add, zpow_one, ih]
    group
  | pred n ih =>
    rw [zpow_sub, zpow_one, zpow_sub, zpow_one, ih]
    group

private theorem reflectH_smul (M : SL(2, ℝ)) (w : ℍ) :
    let a := M 0 0; let b := M 0 1; let c := M 1 0; let d := M 1 1
    let M' : SL(2, ℝ) := ⟨!![a, -b; -c, d], by
      have hdet := sl2_det_eq M
      simp only [Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_fin_one]
      linarith⟩
    reflectH (M • w) = M' • reflectH w := by
  intro a b c d M'
  apply UpperHalfPlane.ext
  change -conj ((M • w : ℍ) : ℂ) = ((M' • reflectH w : ℍ) : ℂ)
  rw [UpperHalfPlane.coe_specialLinearGroup_apply, UpperHalfPlane.coe_specialLinearGroup_apply]
  change -conj ((↑a * (w : ℂ) + ↑b) / (↑c * (w : ℂ) + ↑d)) =
    (↑a * (-conj (w : ℂ)) + ↑(-b)) / (↑(-c) * (-conj (w : ℂ)) + ↑d)
  rw [map_div₀, map_add, map_add, map_mul, map_mul, Complex.conj_ofReal, Complex.conj_ofReal,
    Complex.conj_ofReal, Complex.conj_ofReal]
  have h1 : (c : ℂ) * conj (w : ℂ) + (d : ℂ) ≠ 0 := by
    have h := sl2_denom_ne M w
    have hc : conj ((c : ℂ) * (w : ℂ) + (d : ℂ)) ≠ 0 := by rwa [ne_eq, map_eq_zero]
    simpa [map_add, map_mul, Complex.conj_ofReal] using hc
  have h2 : (↑(-c) : ℂ) * (-conj (w : ℂ)) + (d : ℂ) ≠ 0 := by
    simpa [M', reflectH] using sl2_denom_ne M' (reflectH w)
  rw [← neg_div, div_eq_div_iff h1 h2]
  push_cast
  ring

private theorem orientation_reversing_sq_hyperbolic (M : SL(2, ℝ))
    (hdisp : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w (M • reflectH w)) :
    let a := M 0 0; let b := M 0 1; let c := M 1 0; let d := M 1 1
    let M' : SL(2, ℝ) := ⟨!![a, -b; -c, d], by
      have hdet := sl2_det_eq M
      simp only [Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_fin_one]
      linarith⟩
    (∀ w : ℍ, M • reflectH (M • reflectH w) = (M * M') • w) ∧
    2 < (M * M') 0 0 + (M * M') 1 1 := by
  intro a b c d M'
  have hdet : a * d - b * c = 1 := sl2_det_eq M
  have hsq : ∀ w : ℍ, M • reflectH (M • reflectH w) = (M * M') • w := fun w ↦ by
    rw [reflectH_smul M (reflectH w), show reflectH (reflectH w) = w from
      UpperHalfPlane.ext (by simp [reflectH]), mul_smul]
  refine ⟨hsq, ?_⟩
  have htr : (M * M') 0 0 + (M * M') 1 1 = (a - d) ^ 2 + 2 := by
    change (M.1 * M'.1) 0 0 + (M.1 * M'.1) 1 1 = (a - d) ^ 2 + 2
    simp only [Matrix.mul_apply, Fin.sum_univ_two, M', a, b, c, d, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
    nlinarith [hdet]
  rw [htr]
  have hne : a - d ≠ 0 := by
    intro h0
    have had : d = a := by linarith
    obtain ⟨δ₀, hδ₀, hdisp⟩ := hdisp
    have hfix : ∃ w : ℍ, M • reflectH w = w := by
      by_cases hc : c = 0
      · have ha2 : a ^ 2 = 1 := by
          have : a * a - b * 0 = 1 := by simpa [had, hc] using hdet
          nlinarith
        have ha0 : a ≠ 0 := by intro h; rw [h] at ha2; norm_num at ha2
        let w : ℍ := ⟨⟨b / (2 * a), 1⟩, zero_lt_one⟩
        refine ⟨w, UpperHalfPlane.ext ?_⟩
        rw [UpperHalfPlane.coe_specialLinearGroup_apply]
        change (↑a * (-conj (w : ℂ)) + ↑b) / (↑c * (-conj (w : ℂ)) + ↑d) = (w : ℂ)
        rw [hc, had]
        have hac : (a : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ha0
        rw [div_eq_iff (by simpa using hac)]
        apply Complex.ext
        · simp only [w, Complex.ofReal_zero, zero_mul, zero_add,
            mul_re, add_re, neg_re, conj_re, ofReal_re, ofReal_im,
            neg_im, conj_im]
          field_simp [ha0]; nlinarith [ha2]
        · simp only [w, Complex.ofReal_zero, zero_mul, zero_add,
            mul_im, add_im, neg_im, conj_im, ofReal_re, ofReal_im]
          ring
      · let w : ℍ := ⟨⟨a / c, 1 / |c|⟩, div_pos zero_lt_one (abs_pos.mpr hc)⟩
        refine ⟨w, UpperHalfPlane.ext ?_⟩
        rw [UpperHalfPlane.coe_specialLinearGroup_apply]
        change (↑a * (-conj (w : ℂ)) + ↑b) / (↑c * (-conj (w : ℂ)) + ↑d) = (w : ℂ)
        have hden : (↑c : ℂ) * (-conj (w : ℂ)) + ↑d ≠ 0 := by
          simpa [reflectH] using sl2_denom_ne M (reflectH w)
        rw [div_eq_iff hden, had]
        have hc2 : |c| ^ 2 = c ^ 2 := sq_abs c
        have hbc : b * c = a ^ 2 - 1 := by
          have : a * a - b * c = 1 := by simpa [had] using hdet
          linarith
        apply Complex.ext
        · simp only [w, mul_re, add_re, neg_re, conj_re,
            ofReal_re, ofReal_im, mul_im, add_im, neg_im, conj_im]
          field_simp [hc, (abs_pos.mpr hc).ne']
          nlinarith [hbc, hc2]
        · simp only [w, mul_im, add_im, neg_im, conj_im,
            ofReal_re, ofReal_im, mul_re, add_re, neg_re, conj_re]
          field_simp [hc, (abs_pos.mpr hc).ne']
          ring
    obtain ⟨w, hw⟩ := hfix
    have := hdisp w
    rw [hw, dist_self] at this
    linarith
  nlinarith [sq_pos_of_ne_zero hne]

/-! ### Classification and diagonalization of `SL(2, ℝ)` elements with positive displacement -/

private theorem not_elliptic_of_pos_displacement (M : SL(2, ℝ))
    (hlo : 0 ≤ M 0 0 + M 1 1) (hlt : M 0 0 + M 1 1 < 2)
    (δ₀ : ℝ) (hδ₀ : 0 < δ₀) (hdisp : ∀ w : ℍ, δ₀ ≤ dist w (M • w)) : False := by
  set a := M 0 0; set b := M 0 1; set c := M 1 0; set d := M 1 1
  have hdet : a * d - b * c = 1 := sl2_det_eq M
  have hc : c ≠ 0 := by
    intro hc0
    have had : a * d = 1 := by rw [hc0, mul_zero, sub_zero] at hdet; exact hdet
    nlinarith [sq_nonneg (a - d)]
  have hΔ : 0 < 4 - (a + d) ^ 2 := by nlinarith
  let y : ℝ := Real.sqrt (4 - (a + d) ^ 2) / (2 * |c|)
  have hy : 0 < y := div_pos (Real.sqrt_pos.mpr hΔ) (mul_pos two_pos (abs_pos.mpr hc))
  let w : ℍ := ⟨⟨(a - d) / (2 * c), y⟩, hy⟩
  have hfix : M • w = w := by
    apply UpperHalfPlane.ext
    rw [UpperHalfPlane.coe_specialLinearGroup_apply]
    change (↑a * (w : ℂ) + ↑b) / (↑c * (w : ℂ) + ↑d) = (w : ℂ)
    rw [div_eq_iff (sl2_denom_ne M w)]
    have hy2 : y ^ 2 = (4 - (a + d) ^ 2) / (4 * c ^ 2) := by
      simp only [y, div_pow, Real.sq_sqrt hΔ.le, mul_pow, sq_abs]; ring
    apply Complex.ext
    · simp only [w, mul_re, add_re, ofReal_re, ofReal_im, mul_im, add_im]
      have h1 :
          c * ((a - d) / (2 * c)) ^ 2 + (d - a) * ((a - d) / (2 * c)) - b - c * y ^ 2 = 0 := by
        rw [hy2]; field_simp [hc]; nlinarith [hdet]
      linarith
    · simp only [w, mul_im, add_im, ofReal_re, ofReal_im, mul_re, add_re]
      field_simp [hc]; ring
  have := hdisp w
  rw [hfix, dist_self] at this
  linarith

private theorem not_parabolic_of_pos_displacement (M : SL(2, ℝ))
    (heq : M 0 0 + M 1 1 = 2)
    (δ₀ : ℝ) (hδ₀ : 0 < δ₀) (hdisp : ∀ w : ℍ, δ₀ ≤ dist w (M • w)) : False := by
  set a := M 0 0; set b := M 0 1; set c := M 1 0; set d := M 1 1
  have hdet : a * d - b * c = 1 := sl2_det_eq M
  have hparab (t : ℝ) (P : SL(2, ℝ)) (hP : ∀ w : ℍ, ((P • w : ℍ) : ℂ) = (w : ℂ) + t)
      (hPd : ∀ w : ℍ, δ₀ ≤ dist w (P • w)) : False := by
    let y : ℝ := max 1 (|t| / δ₀ + 1)
    have hy : 0 < y := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
    let w : ℍ := ⟨⟨0, y⟩, hy⟩
    have h1 := hPd w
    have h2 := UpperHalfPlane.dist_le_dist_coe_div_sqrt w (P • w)
    have hcoe : dist (w : ℂ) ((P • w : ℍ) : ℂ) = |t| := by
      rw [hP w, dist_eq_norm]; simp [Complex.norm_real]
    have him : (P • w).im = y := by have := congrArg Complex.im (hP w); simpa [w] using this
    rw [hcoe, him, show w.im = y from rfl, Real.sqrt_mul_self hy.le] at h2
    have hy2 : |t| / δ₀ < y := lt_of_lt_of_le (lt_add_one _) (le_max_right _ _)
    have h3 : |t| / y < δ₀ := (div_lt_iff₀ hy).mpr (by
      rw [mul_comm]; exact (div_lt_iff₀ hδ₀).mp hy2)
    linarith
  by_cases hc : c = 0
  · have had : a * d = 1 := by rw [hc, mul_zero, sub_zero] at hdet; exact hdet
    have ha1 : a = 1 := by nlinarith [had, heq, sq_nonneg (a - 1)]
    have hd1 : d = 1 := by linarith
    exact hparab b M (fun w ↦ by
      rw [UpperHalfPlane.coe_specialLinearGroup_apply]
      change (↑a * (w : ℂ) + ↑b) / (↑c * (w : ℂ) + ↑d) = (w : ℂ) + ↑b
      simp [ha1, hd1, hc]) hdisp
  · let p : ℝ := (a - 1) / c
    let S : SL(2, ℝ) := ⟨!![p, -1; 1, 0], by simp [Matrix.det_fin_two]⟩
    let Sinv : SL(2, ℝ) := ⟨!![0, 1; -1, p], by simp [Matrix.det_fin_two]⟩
    have hSinv_eq : S⁻¹ = Sinv := by
      apply inv_eq_of_mul_eq_one_right
      apply Subtype.ext
      change S.1 * Sinv.1 = 1
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [S, Sinv, Matrix.mul_apply, Fin.sum_univ_two]
    let P : SL(2, ℝ) := S⁻¹ * M * S
    have hP : ∀ w : ℍ, ((P • w : ℍ) : ℂ) = (w : ℂ) + (-c : ℝ) := by
      intro w
      have hPval : P.1 = !![1, -c; 0, 1] := by
        change (S⁻¹).1 * M.1 * S.1 = !![1, -c; 0, 1]
        rw [hSinv_eq]
        ext i j; fin_cases i <;> fin_cases j <;>
          simp only [S, Sinv, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, p]
        · change (0 * a + 1 * c) * ((a - 1) / c) + (0 * b + 1 * d) * 1 = 1
          field_simp [hc]; linear_combination c * heq
        · change (0 * a + 1 * c) * (-1) + (0 * b + 1 * d) * 0 = -c; ring
        · change (-1 * a + (a - 1) / c * c) * ((a - 1) / c) +
            (-1 * b + (a - 1) / c * d) * 1 = 0
          field_simp [hc]; nlinarith [hdet, heq]
        · change (-1 * a + (a - 1) / c * c) * (-1) + (-1 * b + (a - 1) / c * d) * 0 = 1
          field_simp [hc]; linarith
      rw [UpperHalfPlane.coe_specialLinearGroup_apply]
      have h00 : P 0 0 = 1 := by simpa using congrFun (congrFun hPval 0) 0
      have h01 : P 0 1 = -c := by simpa using congrFun (congrFun hPval 0) 1
      have h10 : P 1 0 = 0 := by simpa using congrFun (congrFun hPval 1) 0
      have h11 : P 1 1 = 1 := by simpa using congrFun (congrFun hPval 1) 1
      simp [h00, h01, h10, h11]
    have hPd : ∀ w : ℍ, δ₀ ≤ dist w (P • w) := fun w ↦ by
      have h := hdisp (S • w)
      have hisoS := dist_smul S w (P • w)
      rw [← mul_smul, show S * P = M * S by simp [P, mul_assoc], mul_smul] at hisoS
      linarith
    exact hparab (-c) P hP hPd

private theorem trace_gt_two_of_pos_displacement (M : SL(2, ℝ)) (htr_nonneg : 0 ≤ M 0 0 + M 1 1)
    (hdisp : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w (M • w)) :
    2 < M 0 0 + M 1 1 := by
  obtain ⟨δ₀, hδ₀, hdisp⟩ := hdisp
  by_contra hle
  push Not at hle
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact not_elliptic_of_pos_displacement M htr_nonneg hlt δ₀ hδ₀ hdisp
  · exact not_parabolic_of_pos_displacement M heq δ₀ hδ₀ hdisp

private theorem exists_conjugate_scaling_of_c_eq_zero (M : SL(2, ℝ))
    (htr : 2 < M 0 0 + M 1 1) (hc : M 1 0 = 0) :
    ∃ (S : SL(2, ℝ)) (lam : ℝ), 1 < lam ∧
      ∀ w : ℍ, (((S⁻¹ * M * S) • w : ℍ) : ℂ) = (lam : ℂ) * (w : ℂ) := by
  set a := M 0 0; set b := M 0 1; set c := M 1 0; set d := M 1 1
  have hdet : a * d - b * c = 1 := sl2_det_eq M
  have had : a * d = 1 := by rw [hc, mul_zero, sub_zero] at hdet; exact hdet
  have ha_pos : 0 < a := by nlinarith
  have hd_pos : 0 < d := by nlinarith
  have hne : d - a ≠ 0 := by
    intro h0; have : a = d := by linarith
    nlinarith [sq_nonneg (a - 1)]
  let p : ℝ := b / (d - a)
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · let S : SL(2, ℝ) := ⟨!![1, p; 0, 1], by simp [Matrix.det_fin_two]⟩
    let Sinv : SL(2, ℝ) := ⟨!![1, -p; 0, 1], by simp [Matrix.det_fin_two]⟩
    have hSinv_eq : S⁻¹ = Sinv := by
      apply inv_eq_of_mul_eq_one_right
      apply Subtype.ext
      change S.1 * Sinv.1 = 1
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [S, Sinv, Matrix.mul_apply, Fin.sum_univ_two]
    refine ⟨S, a / d, (one_lt_div hd_pos).mpr (by linarith), fun w ↦ ?_⟩
    have hP : (S⁻¹ * M * S).1 = !![a, 0; 0, d] := by
      change (S⁻¹).1 * M.1 * S.1 = !![a, 0; 0, d]
      rw [hSinv_eq]
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [S, Sinv, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, p]
      · change (1 * a + -(b / (d - a)) * c) * 1 + (1 * b + -(b / (d - a)) * d) * 0 = a
        rw [hc]; ring
      · change (1 * a + -(b / (d - a)) * c) * (b / (d - a)) +
          (1 * b + -(b / (d - a)) * d) * 1 = 0
        rw [hc]; field_simp [hne]; ring
      · change (0 * a + 1 * c) * 1 + (0 * b + 1 * d) * 0 = 0; rw [hc]; ring
      · change (0 * a + 1 * c) * (b / (d - a)) + (0 * b + 1 * d) * 1 = d; rw [hc]; ring
    rw [UpperHalfPlane.coe_specialLinearGroup_apply]
    have h00 : (S⁻¹ * M * S) 0 0 = a := by simpa using congrFun (congrFun hP 0) 0
    have h01 : (S⁻¹ * M * S) 0 1 = 0 := by simpa using congrFun (congrFun hP 0) 1
    have h10 : (S⁻¹ * M * S) 1 0 = 0 := by simpa using congrFun (congrFun hP 1) 0
    have h11 : (S⁻¹ * M * S) 1 1 = d := by simpa using congrFun (congrFun hP 1) 1
    simp only [h00, h01, h10, h11, Algebra.algebraMap_self, RingHom.id_apply,
      Complex.ofReal_zero, zero_mul, add_zero, zero_add]
    push_cast; ring
  · let S : SL(2, ℝ) := ⟨!![p, -1; 1, 0], by simp [Matrix.det_fin_two]⟩
    let Sinv : SL(2, ℝ) := ⟨!![0, 1; -1, p], by simp [Matrix.det_fin_two]⟩
    have hSinv_eq : S⁻¹ = Sinv := by
      apply inv_eq_of_mul_eq_one_right
      apply Subtype.ext
      change S.1 * Sinv.1 = 1
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [S, Sinv, Matrix.mul_apply, Fin.sum_univ_two]
    refine ⟨S, d / a, (one_lt_div ha_pos).mpr (by linarith), fun w ↦ ?_⟩
    have hP : (S⁻¹ * M * S).1 = !![d, 0; 0, a] := by
      change (S⁻¹).1 * M.1 * S.1 = !![d, 0; 0, a]
      rw [hSinv_eq]
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [S, Sinv, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, p]
      · change (0 * a + 1 * c) * (b / (d - a)) + (0 * b + 1 * d) * 1 = d; rw [hc]; ring
      · change (0 * a + 1 * c) * (-1) + (0 * b + 1 * d) * 0 = 0; rw [hc]; ring
      · change (-1 * a + b / (d - a) * c) * (b / (d - a)) +
          (-1 * b + b / (d - a) * d) * 1 = 0
        rw [hc]; field_simp [hne]; ring
      · change (-1 * a + b / (d - a) * c) * (-1) + (-1 * b + b / (d - a) * d) * 0 = a
        rw [hc]; ring
    rw [UpperHalfPlane.coe_specialLinearGroup_apply]
    have h00 : (S⁻¹ * M * S) 0 0 = d := by simpa using congrFun (congrFun hP 0) 0
    have h01 : (S⁻¹ * M * S) 0 1 = 0 := by simpa using congrFun (congrFun hP 0) 1
    have h10 : (S⁻¹ * M * S) 1 0 = 0 := by simpa using congrFun (congrFun hP 1) 0
    have h11 : (S⁻¹ * M * S) 1 1 = a := by simpa using congrFun (congrFun hP 1) 1
    simp only [h00, h01, h10, h11, Algebra.algebraMap_self, RingHom.id_apply,
      Complex.ofReal_zero, zero_mul, add_zero, zero_add]
    push_cast; ring

private theorem exists_conjugate_scaling_of_c_ne_zero (M : SL(2, ℝ))
    (htr : 2 < M 0 0 + M 1 1) (hc : M 1 0 ≠ 0) :
    ∃ (S : SL(2, ℝ)) (lam : ℝ), 1 < lam ∧
      ∀ w : ℍ, (((S⁻¹ * M * S) • w : ℍ) : ℂ) = (lam : ℂ) * (w : ℂ) := by
  set a := M 0 0; set b := M 0 1; set c := M 1 0; set d := M 1 1
  have hdet : a * d - b * c = 1 := sl2_det_eq M
  have hΔ : 0 < (a + d) ^ 2 - 4 := by nlinarith
  let s : ℝ := Real.sqrt ((a + d) ^ 2 - 4)
  have hs : 0 < s := Real.sqrt_pos.mpr hΔ
  have hs2 : s ^ 2 = (a + d) ^ 2 - 4 := Real.sq_sqrt hΔ.le
  let l₁ : ℝ := (a + d + s) / 2
  let l₂ : ℝ := (a + d - s) / 2
  have hl_sum : l₁ + l₂ = a + d := by simp only [l₁, l₂]; ring
  have hl_diff : l₁ - l₂ = s := by simp only [l₁, l₂]; ring
  have hl_prod : l₁ * l₂ = 1 := by simp only [l₁, l₂]; nlinarith [hs2]
  have hl₁ : 1 < l₁ := by simp only [l₁]; linarith
  have hl₂_pos : 0 < l₂ := by nlinarith [hl_prod, hl₁]
  have hl_gt : l₂ < l₁ := by linarith [hl_diff, hs]
  let σ : ℝ := if 0 < c then 1 else -1
  have hσc : 0 < σ * c := by
    simp only [σ]; split_ifs with h
    · linarith
    · have : c < 0 := lt_of_le_of_ne (not_lt.mp h) hc; linarith
  let r : ℝ := Real.sqrt (s * (σ * c))
  have hr : 0 < r := Real.sqrt_pos.mpr (mul_pos hs hσc)
  have hr2 : r ^ 2 = s * (σ * c) := Real.sq_sqrt (mul_pos hs hσc).le
  let S : SL(2, ℝ) := ⟨!![(l₁ - d) / r, σ * (l₂ - d) / r; c / r, σ * c / r], by
    simp only [Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_fin_one]
    have hnum : (l₁ - d) * (σ * c) - σ * (l₂ - d) * c = s * (σ * c) := by
      linear_combination (σ * c) * hl_diff
    field_simp [hr.ne']
    linarith [hnum, hr2]⟩
  refine ⟨S, l₁ / l₂, (one_lt_div hl₂_pos).mpr hl_gt, fun w ↦ ?_⟩
  have hMS : M.1 * S.1 = S.1 * !![l₁, 0; 0, l₂] := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [S, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
        Fin.zero_eta, Fin.mk_one, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_fin_one]
    · change a * ((l₁ - d) / r) + b * (c / r) = (l₁ - d) / r * l₁ + σ * (l₂ - d) / r * 0
      field_simp [hr.ne']
      have h1 : l₁ ^ 2 - (a + d) * l₁ + 1 = 0 := by nlinarith [hl_sum, hl_prod]
      nlinarith [hdet, h1]
    · change a * (σ * (l₂ - d) / r) + b * (σ * c / r) =
        (l₁ - d) / r * 0 + σ * (l₂ - d) / r * l₂
      field_simp [hr.ne']
      have h2 : l₂ ^ 2 - (a + d) * l₂ + 1 = 0 := by nlinarith [hl_sum, hl_prod]
      linear_combination -σ * hdet - σ * h2
    · change c * ((l₁ - d) / r) + d * (c / r) = c / r * l₁ + σ * c / r * 0; ring
    · change c * (σ * (l₂ - d) / r) + d * (σ * c / r) = c / r * 0 + σ * c / r * l₂; ring
  have hP : (S⁻¹ * M * S).1 = !![l₁, 0; 0, l₂] := by
    change (S⁻¹).1 * M.1 * S.1 = !![l₁, 0; 0, l₂]
    rw [Matrix.mul_assoc, hMS, ← Matrix.mul_assoc]
    have hinv : (S⁻¹).1 * S.1 = 1 := congrArg Subtype.val (inv_mul_cancel S)
    rw [hinv, Matrix.one_mul]
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  have h00 : (S⁻¹ * M * S) 0 0 = l₁ := by simpa using congrFun (congrFun hP 0) 0
  have h01 : (S⁻¹ * M * S) 0 1 = 0 := by simpa using congrFun (congrFun hP 0) 1
  have h10 : (S⁻¹ * M * S) 1 0 = 0 := by simpa using congrFun (congrFun hP 1) 0
  have h11 : (S⁻¹ * M * S) 1 1 = l₂ := by simpa using congrFun (congrFun hP 1) 1
  simp only [h00, h01, h10, h11, Algebra.algebraMap_self, RingHom.id_apply,
    Complex.ofReal_zero, zero_mul, add_zero, zero_add]
  push_cast; ring

private theorem exists_conjugate_scaling_of_trace_gt_two (M : SL(2, ℝ)) (htr : 2 < M 0 0 + M 1 1) :
    ∃ (S : SL(2, ℝ)) (lam : ℝ), 1 < lam ∧
      ∀ w : ℍ, (((S⁻¹ * M * S) • w : ℍ) : ℂ) = (lam : ℂ) * (w : ℂ) := by
  by_cases hc : M 1 0 = 0
  · exact exists_conjugate_scaling_of_c_eq_zero M htr hc
  · exact exists_conjugate_scaling_of_c_ne_zero M htr hc

/-! ### Compact return for hyperbolic scaling `w ↦ lam * w` (`lam > 1`) on `ℍ` -/

private theorem zpow_scaling_apply {D : SL(2, ℝ)} {lam : ℝ} (hlam : 1 < lam)
    (hD : ∀ w : ℍ, ((D • w : ℍ) : ℂ) = (lam : ℂ) * (w : ℂ)) (k : ℤ) (w : ℍ) :
    (((D ^ k) • w : ℍ) : ℂ) = ((lam ^ k : ℝ) : ℂ) * (w : ℂ) := by
  have hlam0 : 0 < lam := zero_lt_one.trans hlam
  have hDinv : ∀ z : ℍ, ((D⁻¹ • z : ℍ) : ℂ) = ((lam⁻¹ : ℝ) : ℂ) * (z : ℂ) := fun z ↦ by
    have h := hD (D⁻¹ • z)
    rw [smul_inv_smul] at h
    have hlc : (lam : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hlam0.ne'
    apply mul_left_cancel₀ hlc
    rw [← h, ← mul_assoc, ← Complex.ofReal_mul, mul_inv_cancel₀ hlam0.ne',
      Complex.ofReal_one, one_mul]
  induction k using Int.induction_on generalizing w with
  | zero => simp
  | succ n ih =>
    rw [zpow_add, zpow_one, mul_smul, ih, hD, zpow_add₀ hlam0.ne', zpow_one, Complex.ofReal_mul]
    ring
  | pred n ih =>
    rw [zpow_sub, zpow_one, mul_smul, ih, hDinv, zpow_sub₀ hlam0.ne', zpow_one, div_eq_mul_inv,
      Complex.ofReal_mul]
    ring

private theorem compact_orbit_return_scaling (D : SL(2, ℝ)) (lam : ℝ) (hlam : 1 < lam)
    (hD : ∀ w : ℍ, ((D • w : ℍ) : ℂ) = (lam : ℂ) * (w : ℂ)) (C : ℝ) :
    ∃ K : Set ℍ, IsCompact K ∧
      ∀ w : ℍ, dist w (D • w) ≤ C → ∃ k : ℤ, (D ^ k) • w ∈ K := by
  have hlam0 : 0 < lam := zero_lt_one.trans hlam
  have hlog : 0 < Real.log lam := Real.log_pos hlam
  let M₀ : ℝ := max 0 (2 * Real.sqrt lam * Real.sinh (C / 2) / (lam - 1))
  have hM₀ : 0 ≤ M₀ := le_max_left _ _
  let embed : (Set.Icc (-(M₀ * lam)) (M₀ * lam) × Set.Icc 1 lam) → ℍ :=
    fun p ↦ ⟨⟨p.1.1, p.2.1⟩, lt_of_lt_of_le zero_lt_one p.2.2.1⟩
  have hembed : Continuous embed := by
    apply UpperHalfPlane.isEmbedding_coe.continuous_iff.mpr
    have h1 : Continuous (fun p : Set.Icc (-(M₀ * lam)) (M₀ * lam) × Set.Icc 1 lam ↦ (p.1.1 : ℂ)) :=
      Complex.continuous_ofReal.comp (continuous_subtypeVal.comp continuous_fst)
    have h2 : Continuous (fun p : Set.Icc (-(M₀ * lam)) (M₀ * lam) × Set.Icc 1 lam ↦ (p.2.1 : ℂ)) :=
      Complex.continuous_ofReal.comp (continuous_subtypeVal.comp continuous_snd)
    have heq : UpperHalfPlane.coe ∘ embed = fun p ↦ (p.1.1 : ℂ) + (p.2.1 : ℂ) * Complex.I := by
      funext p
      apply Complex.ext <;> simp [embed]
    rw [heq]
    exact h1.add (h2.mul continuous_const)
  have : CompactSpace (Set.Icc (-(M₀ * lam)) (M₀ * lam)) :=
    isCompact_iff_compactSpace.mp isCompact_Icc
  have : CompactSpace (Set.Icc 1 lam) := isCompact_iff_compactSpace.mp isCompact_Icc
  refine ⟨Set.range embed, isCompact_range hembed, fun w hw ↦ ?_⟩
  have hsinh : dist (w : ℂ) ((D • w : ℍ) : ℂ) / (2 * Real.sqrt (w.im * (D • w).im)) ≤
      Real.sinh (C / 2) :=
    UpperHalfPlane.dist_le_iff_le_sinh.mp hw
  have hDw_im : (D • w).im = lam * w.im := by
    have := congrArg Complex.im (hD w); simpa using this
  have hDw_dist : dist (w : ℂ) ((D • w : ℍ) : ℂ) = (lam - 1) * ‖(w : ℂ)‖ := by
    rw [hD w, dist_eq_norm, show (w : ℂ) - (lam : ℂ) * (w : ℂ) = -(((lam - 1 : ℝ) : ℂ) * (w : ℂ)) by
      push_cast; ring, norm_neg, norm_mul, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (sub_pos.mpr hlam)]
  have hsqrt : Real.sqrt (w.im * (D • w).im) = Real.sqrt lam * w.im := by
    rw [hDw_im, show w.im * (lam * w.im) = lam * w.im ^ 2 by ring,
      Real.sqrt_mul hlam0.le, Real.sqrt_sq w.im_pos.le]
  rw [hDw_dist, hsqrt] at hsinh
  have hdenom : 0 < 2 * (Real.sqrt lam * w.im) := by positivity
  have hnorm_le : ‖(w : ℂ)‖ ≤ M₀ * w.im := by
    have h1 : (lam - 1) * ‖(w : ℂ)‖ ≤ Real.sinh (C / 2) * (2 * (Real.sqrt lam * w.im)) :=
      (div_le_iff₀ hdenom).mp hsinh
    have h2 : ‖(w : ℂ)‖ ≤ (2 * Real.sqrt lam * Real.sinh (C / 2) / (lam - 1)) * w.im := by
      rw [div_mul_eq_mul_div, le_div_iff₀ (sub_pos.mpr hlam)]
      linarith
    exact h2.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) w.im_pos.le)
  have hre_le : |w.re| ≤ M₀ * w.im := (Complex.abs_re_le_norm (w : ℂ)).trans hnorm_le
  let k : ℤ := -Int.floor (Real.log w.im / Real.log lam)
  refine ⟨k, ?_⟩
  have hzk := zpow_scaling_apply hlam hD k w
  have him_k : ((D ^ k) • w).im = lam ^ k * w.im := by
    have := congrArg Complex.im hzk
    simpa only [UpperHalfPlane.coe_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, add_zero] using this
  have hre_k : ((D ^ k) • w).re = lam ^ k * w.re := by
    have := congrArg Complex.re hzk
    simpa only [UpperHalfPlane.coe_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero] using this
  have hpow_pos : 0 < lam ^ k := zpow_pos hlam0 k
  have hlog_pow : Real.log (lam ^ k * w.im) = (k : ℝ) * Real.log lam + Real.log w.im := by
    rw [Real.log_mul hpow_pos.ne' w.im_pos.ne', Real.log_zpow]
  have hfl_le : (Int.floor (Real.log w.im / Real.log lam) : ℝ) ≤ Real.log w.im / Real.log lam :=
    Int.floor_le _
  have hlt_fl : Real.log w.im / Real.log lam < (Int.floor (Real.log w.im / Real.log lam) : ℝ) + 1 :=
    Int.lt_floor_add_one _
  have h0_le : 0 ≤ (k : ℝ) * Real.log lam + Real.log w.im := by
    have h1 := (le_div_iff₀ hlog).mp hfl_le
    simp only [k, Int.cast_neg]; linarith
  have hlt_log : (k : ℝ) * Real.log lam + Real.log w.im < Real.log lam := by
    have h1 := (div_lt_iff₀ hlog).mp hlt_fl
    simp only [k, Int.cast_neg]; linarith
  have him_ge : 1 ≤ ((D ^ k) • w).im := by
    rw [him_k, ← Real.exp_log (mul_pos hpow_pos w.im_pos), hlog_pow]
    exact Real.one_le_exp h0_le
  have him_le : ((D ^ k) • w).im ≤ lam := by
    calc ((D ^ k) • w).im = Real.exp ((k : ℝ) * Real.log lam + Real.log w.im) := by
          rw [him_k, ← Real.exp_log (mul_pos hpow_pos w.im_pos), hlog_pow]
      _ ≤ Real.exp (Real.log lam) := Real.exp_le_exp.mpr hlt_log.le
      _ = lam := Real.exp_log hlam0
  have hre_bound : |((D ^ k) • w).re| ≤ M₀ * lam := by
    rw [hre_k, abs_mul, abs_of_pos hpow_pos]
    calc lam ^ k * |w.re| ≤ lam ^ k * (M₀ * w.im) :=
          mul_le_mul_of_nonneg_left hre_le hpow_pos.le
      _ = M₀ * (lam ^ k * w.im) := by ring
      _ ≤ M₀ * lam := mul_le_mul_of_nonneg_left (him_k ▸ him_le) hM₀
  refine ⟨(⟨((D ^ k) • w).re, abs_le.mp hre_bound⟩, ⟨((D ^ k) • w).im, him_ge, him_le⟩), ?_⟩
  apply UpperHalfPlane.ext
  apply Complex.ext <;> simp [embed]

/-! ### Main theorem -/

private theorem exists_compact_orbit_return_SL2 (M : SL(2, ℝ))
    (hdisp : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w (M • w)) (C : ℝ) :
    ∃ K : Set ℍ, IsCompact K ∧
      ∀ w : ℍ, dist w (M • w) ≤ C → ∃ k : ℤ, (M ^ k) • w ∈ K := by
  suffices hpos : ∀ M' : SL(2, ℝ), 0 ≤ M' 0 0 + M' 1 1 →
      (∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w (M' • w)) →
      ∃ K : Set ℍ, IsCompact K ∧
        ∀ w : ℍ, dist w (M' • w) ≤ C → ∃ k : ℤ, (M' ^ k) • w ∈ K by
    by_cases htr : 0 ≤ M 0 0 + M 1 1
    · exact hpos M htr hdisp
    · have htr' : 0 ≤ (-M) 0 0 + (-M) 1 1 := by
        change 0 ≤ -(M 0 0) + -(M 1 1); linarith
      have hneg_smul : ∀ (k : ℤ) (w : ℍ), ((-M) ^ k) • w = (M ^ k) • w := by
        intro k w
        induction k using Int.induction_on generalizing w with
        | zero => simp
        | succ n ih =>
          rw [zpow_add, zpow_one, mul_smul, sl2_neg_smul, ih, zpow_add, zpow_one, mul_smul]
        | pred n ih =>
          rw [zpow_sub, zpow_one, mul_smul, inv_neg, sl2_neg_smul, ih, zpow_sub, zpow_one, mul_smul]
      have hdisp' : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w ((-M) • w) := by
        simpa only [sl2_neg_smul] using hdisp
      obtain ⟨K, hK, hret⟩ := hpos (-M) htr' hdisp'
      refine ⟨K, hK, fun w hw ↦ ?_⟩
      have hw' : dist w ((-M) • w) ≤ C := by rwa [sl2_neg_smul]
      obtain ⟨k, hk⟩ := hret w hw'
      exact ⟨k, by rwa [← hneg_smul k w]⟩
  intro M' htr hdisp'
  have htr2 := trace_gt_two_of_pos_displacement M' htr hdisp'
  obtain ⟨S, lam, hlam, hconj⟩ := exists_conjugate_scaling_of_trace_gt_two M' htr2
  let D : SL(2, ℝ) := S⁻¹ * M' * S
  obtain ⟨K₀, hK₀, hret⟩ := compact_orbit_return_scaling D lam hlam hconj C
  have hcontS : Continuous (fun w : ℍ ↦ S • w) := (isometry_smul ℍ S).continuous
  refine ⟨(fun w : ℍ ↦ S • w) '' K₀, hK₀.image hcontS, fun w hw ↦ ?_⟩
  have hdist : dist (S⁻¹ • w) (D • (S⁻¹ • w)) ≤ C := by
    have h1 : D • (S⁻¹ • w) = S⁻¹ • (M' • w) := by
      simp only [D, ← mul_smul, mul_assoc, mul_inv_cancel, mul_one]
    rw [h1, dist_smul]
    exact hw
  obtain ⟨k, hk⟩ := hret (S⁻¹ • w) hdist
  refine ⟨k, (D ^ k) • (S⁻¹ • w), hk, ?_⟩
  have hpow : D ^ k = S⁻¹ * M' ^ k * S := sl2_conj_zpow S M' k
  dsimp only
  rw [hpow, ← mul_smul, ← mul_smul]
  have heq : S * (S⁻¹ * M' ^ k * S) * S⁻¹ = M' ^ k := by group
  rw [heq]

private theorem zpow_conj_apply {α β : Type*} (e : α ≃ β) (F : Equiv.Perm α) (k : ℤ) (z : α) :
    ((e.symm.trans (F.trans e)) ^ k) (e z) = e ((F ^ k) z) := by
  let T : Equiv.Perm β := e.symm.trans (F.trans e)
  have hT : ∀ x : α, T (e x) = e (F x) := fun x ↦ by simp [T]
  have hTinv : ∀ x : α, T⁻¹ (e x) = e (F⁻¹ x) := fun x ↦ by
    apply T.injective
    change T (T.symm (e x)) = T (e (F.symm x))
    rw [Equiv.apply_symm_apply, hT, Equiv.apply_symm_apply]
  change (T ^ k) (e z) = e ((F ^ k) z)
  induction k using Int.induction_on generalizing z with
  | zero => simp
  | succ n ih =>
    rw [zpow_add, zpow_one, zpow_add, zpow_one, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
      hT, ih]
  | pred n ih =>
    rw [zpow_sub, zpow_one, zpow_sub, zpow_one, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
      hTinv, ih]

private theorem exists_compact_orbit_return_rev (F : Equiv.Perm OpenDisk) (M : SL(2, ℝ))
    (hneg : ∀ w : ℍ, (cayleyHomeomorph.symm.toEquiv.trans (F.trans cayleyHomeomorph.toEquiv)) w =
      M • reflectH w)
    (hTiso : ∀ w₁ w₂ : ℍ,
      dist ((cayleyHomeomorph.symm.toEquiv.trans (F.trans cayleyHomeomorph.toEquiv)) w₁)
        ((cayleyHomeomorph.symm.toEquiv.trans (F.trans cayleyHomeomorph.toEquiv)) w₂) = dist w₁ w₂)
    (hTdisp : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ,
      δ₀ ≤ dist w ((cayleyHomeomorph.symm.toEquiv.trans (F.trans cayleyHomeomorph.toEquiv)) w))
    (c : ℝ → OpenDisk) (C : ℝ)
    (hTbdd : ∀ t : ℝ, 0 ≤ t →
      dist (cayleyHomeomorph (c t))
        ((cayleyHomeomorph.symm.toEquiv.trans (F.trans cayleyHomeomorph.toEquiv))
          (cayleyHomeomorph (c t))) ≤ C) :
    ∃ K : Set OpenDisk, IsCompact K ∧
      ∀ t : ℝ, 0 ≤ t → ∃ k : ℤ, (F ^ k) (c t) ∈ K := by
  let e : OpenDisk ≃ ℍ := cayleyHomeomorph.toEquiv
  let T : Equiv.Perm ℍ := e.symm.trans (F.trans e)
  have hneg' : ∀ w : ℍ, T w = M • reflectH w := hneg
  have hTiso' : ∀ w₁ w₂ : ℍ, dist (T w₁) (T w₂) = dist w₁ w₂ := hTiso
  have hTbdd' : ∀ t : ℝ, 0 ≤ t → dist (e (c t)) (T (e (c t))) ≤ C := hTbdd
  have hMdisp : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w (M • reflectH w) := by
    obtain ⟨δ₀, hδ₀, h⟩ := hTdisp
    exact ⟨δ₀, hδ₀, fun w ↦ by rw [← hneg']; exact h w⟩
  obtain ⟨hsq, htr⟩ := orientation_reversing_sq_hyperbolic M hMdisp
  set M' : SL(2, ℝ) := ⟨!![M 0 0, -(M 0 1); -(M 1 0), M 1 1], by
    have hdet := sl2_det_eq M
    simp only [Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_fin_one]
    linarith⟩
  let N : SL(2, ℝ) := M * M'
  have hT2 : ∀ w : ℍ, T (T w) = N • w := fun w ↦ by rw [hneg', hneg']; exact hsq w
  have hT2pow : ∀ (k : ℤ) (w : ℍ), (T ^ (2 * k)) w = (N ^ k) • w := by
    intro k w
    have hsq_eq : ∀ z : ℍ, (T ^ (2 : ℤ)) z = N • z := fun z ↦ by
      rw [show (2 : ℤ) = 1 + 1 by norm_num, zpow_add, zpow_one, Equiv.Perm.mul_apply]
      exact hT2 z
    rw [zpow_mul]
    induction k using Int.induction_on generalizing w with
    | zero => simp
    | succ n ih =>
      rw [zpow_add, zpow_one, zpow_add, zpow_one, Equiv.Perm.mul_apply, mul_smul, hsq_eq, ih]
    | pred n ih =>
      rw [zpow_sub, zpow_one, zpow_sub, zpow_one, Equiv.Perm.mul_apply, mul_smul]
      have hsq_inv : (T ^ (2 : ℤ))⁻¹ w = N⁻¹ • w := by
        apply (T ^ (2 : ℤ)).injective
        change (T ^ (2 : ℤ)) ((T ^ (2 : ℤ)).symm w) = (T ^ (2 : ℤ)) (N⁻¹ • w)
        rw [Equiv.apply_symm_apply, hsq_eq, smul_inv_smul]
      rw [hsq_inv, ih]
  obtain ⟨S, lam, hlam, hconj⟩ := exists_conjugate_scaling_of_trace_gt_two N htr
  let D : SL(2, ℝ) := S⁻¹ * N * S
  obtain ⟨K₀, hK₀, hret⟩ := compact_orbit_return_scaling D lam hlam hconj (2 * C)
  have hcontS : Continuous (fun w : ℍ ↦ S • w) := (isometry_smul ℍ S).continuous
  let K_H : Set ℍ := (fun w : ℍ ↦ S • w) '' K₀
  refine ⟨cayleyHomeomorph.symm '' K_H,
    (hK₀.image hcontS).image cayleyHomeomorph.symm.continuous, fun t ht ↦ ?_⟩
  have hdt2 : dist (e (c t)) (N • (e (c t))) ≤ 2 * C := by
    rw [← hT2]
    calc dist (e (c t)) (T (T (e (c t))))
        ≤ dist (e (c t)) (T (e (c t))) + dist (T (e (c t))) (T (T (e (c t)))) :=
          dist_triangle _ _ _
      _ = dist (e (c t)) (T (e (c t))) + dist (e (c t)) (T (e (c t))) := by rw [hTiso']
      _ ≤ C + C := add_le_add (hTbdd' t ht) (hTbdd' t ht)
      _ = 2 * C := by ring
  have hdist : dist (S⁻¹ • e (c t)) (D • (S⁻¹ • e (c t))) ≤ 2 * C := by
    have h1 : D • (S⁻¹ • e (c t)) = S⁻¹ • (N • e (c t)) := by
      simp only [D, ← mul_smul, mul_assoc, mul_inv_cancel, mul_one]
    rw [h1, dist_smul]; exact hdt2
  obtain ⟨k, hk⟩ := hret (S⁻¹ • e (c t)) hdist
  refine ⟨2 * k, S • ((D ^ k) • (S⁻¹ • e (c t))), ⟨(D ^ k) • (S⁻¹ • e (c t)), hk, rfl⟩, ?_⟩
  have hpow : D ^ k = S⁻¹ * N ^ k * S := sl2_conj_zpow S N k
  have hNk : S • ((D ^ k) • (S⁻¹ • e (c t))) = (N ^ k) • (e (c t)) := by
    rw [hpow, ← mul_smul, ← mul_smul]
    have heq : S * (S⁻¹ * N ^ k * S) * S⁻¹ = N ^ k := by group
    rw [heq]
  rw [hNk, ← hT2pow k (e (c t)), zpow_conj_apply e F (2 * k) (c t)]
  exact cayleyHomeomorph.left_inv _

/-- Any isometry of the Poincaré disk with uniformly positive displacement admits a compact
fundamental-return set for every curve of uniformly bounded displacement. -/
theorem exists_compact_orbit_return_of_bounded_displacement
    (F : Equiv.Perm (Metric.ball (0 : ℂ) 1))
    (hiso : ∀ z w : Metric.ball (0 : ℂ) 1, diskDist (F z) (F w) = diskDist z w)
    (hdisp : ∃ δ₀ > (0 : ℝ), ∀ z : Metric.ball (0 : ℂ) 1, δ₀ ≤ diskDist z (F z))
    (c : ℝ → Metric.ball (0 : ℂ) 1) (C : ℝ)
    (hbdd : ∀ t : ℝ, 0 ≤ t → diskDist (c t) (F (c t)) ≤ C) :
    ∃ K : Set (Metric.ball (0 : ℂ) 1), IsCompact K ∧
      ∀ t : ℝ, 0 ≤ t → ∃ k : ℤ, (F ^ k) (c t) ∈ K := by
  let e : OpenDisk ≃ ℍ := cayleyHomeomorph.toEquiv
  let T : Equiv.Perm ℍ := e.symm.trans (F.trans e)
  have hTiso : ∀ w₁ w₂ : ℍ, dist (T w₁) (T w₂) = dist w₁ w₂ := fun w₁ w₂ ↦ by
    change dist (cayleyHomeomorph (F (cayleyHomeomorph.symm w₁)))
      (cayleyHomeomorph (F (cayleyHomeomorph.symm w₂))) = dist w₁ w₂
    rw [cayley_dist, hiso, ← cayley_dist]
    simp
  have hTdisp : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w (T w) := by
    obtain ⟨δ₀, hδ₀, h⟩ := hdisp
    refine ⟨δ₀, hδ₀, fun w ↦ ?_⟩
    have hw := h (cayleyHomeomorph.symm w)
    rw [← cayley_dist] at hw
    simpa [T, e] using hw
  have hTbdd : ∀ t : ℝ, 0 ≤ t → dist (e (c t)) (T (e (c t))) ≤ C := fun t ht ↦ by
    have h := hbdd t ht
    rw [← cayley_dist] at h
    simpa [T, e] using h
  obtain ⟨M, hcases⟩ := classify_upperHalfPlane_isometry F hiso
  rcases hcases with hpos | hneg
  · have hpos' : ∀ w : ℍ, T w = M • w := hpos
    have hTpow : ∀ (k : ℤ) (w : ℍ), (T ^ k) w = (M ^ k) • w := by
      intro k w
      induction k using Int.induction_on generalizing w with
      | zero => simp
      | succ n ih =>
        rw [zpow_add, zpow_one, zpow_add, zpow_one, Equiv.Perm.mul_apply, mul_smul, hpos', ih]
      | pred n ih =>
        rw [zpow_sub, zpow_one, zpow_sub, zpow_one, Equiv.Perm.mul_apply, mul_smul]
        have hTinv : T⁻¹ w = M⁻¹ • w := by
          apply T.injective
          change T (T.symm w) = T (M⁻¹ • w)
          rw [Equiv.apply_symm_apply, hpos', smul_inv_smul]
        rw [hTinv, ih]
    have hMdisp : ∃ δ₀ > (0 : ℝ), ∀ w : ℍ, δ₀ ≤ dist w (M • w) := by
      obtain ⟨δ₀, hδ₀, h⟩ := hTdisp
      exact ⟨δ₀, hδ₀, fun w ↦ by rw [← hpos']; exact h w⟩
    obtain ⟨K_H, hK_H, hret⟩ := exists_compact_orbit_return_SL2 M hMdisp C
    refine ⟨cayleyHomeomorph.symm '' K_H,
      hK_H.image cayleyHomeomorph.symm.continuous, fun t ht ↦ ?_⟩
    have hdt : dist (e (c t)) (M • (e (c t))) ≤ C := by
      rw [← hpos']; exact hTbdd t ht
    obtain ⟨k, hk⟩ := hret (e (c t)) hdt
    refine ⟨k, (M ^ k) • (e (c t)), hk, ?_⟩
    rw [← hTpow k (e (c t)), zpow_conj_apply e F k (c t)]
    exact cayleyHomeomorph.left_inv _
  · exact exists_compact_orbit_return_rev F M hneg hTiso hTdisp c C hTbdd

end GrassmannianYangyang.Provider.StripQuotient
