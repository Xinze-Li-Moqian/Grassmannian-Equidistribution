module

public import Grassmannian.Geometry.GeodesicCurrents.KleinModel
public import Mathlib.Analysis.Complex.UpperHalfPlane.ProperAction
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Tactic

@[expose] public section

open Complex Set
open scoped Matrix MatrixGroups ComplexConjugate UpperHalfPlane

namespace Grassmannian.Surfaces.Measures

noncomputable section

/-- Express a disk Möbius map in real projective coordinates after conjugating
by the Cayley transformation. -/
theorem exists_real_matrix_of_disk_mobius (a : Disk) (u : Circle) :
    ∃ g : SL(2, ℝ), ∀ z : Disk,
      (↑(g • cayleyHomeo z) : ℂ) = Complex.I * (1 + u.val * mobMove a z.val) /
        (1 - u.val * mobMove a z.val) := by
  obtain ⟨v, hv⟩ := IsAlgClosed.exists_pow_nat_eq u.val (by norm_num : 0 < 2)
  have hu : ‖u.val‖ = 1 := norm_eq_one_of_mem_circle u
  have hvn : ‖v‖ = 1 := by
    have h := congrArg norm hv
    rw [norm_pow, hu] at h
    nlinarith only [h, norm_nonneg v]
  let p := v
  let q := -v * a.val
  let M : Matrix (Fin 2) (Fin 2) ℝ :=
    !![(p + q).re, (p - q).im; -(p + q).im, (p - q).re]
  have hV : conj v * v = 1 := by
    rw [show conj v = star v from rfl, star_mul_eq_norm_sq, hvn]
    norm_num
  have hdet : M.det = 1 - ‖a.val‖ ^ 2 := by
    rw [Matrix.det_fin_two]
    change (p + q).re * (p - q).re - (p - q).im * -(p + q).im = _
    have hp : Complex.normSq p = 1 := by rw [Complex.normSq_eq_norm_sq, show ‖p‖ = 1 from hvn]; norm_num
    have hq : Complex.normSq q = ‖a.val‖ ^ 2 := by
      rw [Complex.normSq_eq_norm_sq, show ‖q‖ = ‖a.val‖ from by simp [q, hvn]]
    simp only [Complex.add_re, Complex.sub_re, Complex.add_im, Complex.sub_im]
    rw [Complex.normSq_apply] at hp hq
    nlinarith only [hp, hq]
  have ha : ‖a.val‖ < 1 := norm_lt_one_of_mem_disk a
  have hdetpos : 0 < M.det := by
    rw [hdet]
    nlinarith only [ha, norm_nonneg a.val]
  let r := (Real.sqrt M.det)⁻¹
  have hs : (Real.sqrt M.det) ^ 2 = M.det := Real.sq_sqrt hdetpos.le
  have hr : r ≠ 0 := inv_ne_zero (Real.sqrt_pos.2 hdetpos).ne'
  let g : SL(2, ℝ) := ⟨r • M, by
    rw [Matrix.det_smul, Fintype.card_fin]
    dsimp [r]
    rw [inv_pow, hs, inv_mul_cancel₀ hdetpos.ne']⟩
  refine ⟨g, fun z ↦ ?_⟩
  let w : ℂ := cayleyHomeo z
  have hz : 1 - z.val ≠ 0 := by
    intro h
    have hz : z.val = 1 := by linear_combination -h
    have hzn := norm_lt_one_of_mem_disk z
    simp [hz] at hzn
  have hw : w = Complex.I * (1 + z.val) / (1 - z.val) := rfl
  have hpq : (p + q) * w + I * (q - p) =
      (2 * I / (1 - z.val)) * (p * z.val + q) := by
    rw [hw]
    field_simp
    ring
  have hpq' : (conj q + conj p) * w + I * (conj p - conj q) =
      (2 * I / (1 - z.val)) * (conj q * z.val + conj p) := by
    rw [hw]
    field_simp
    ring
  let d := (conj q * z.val + conj p)
  have hd : d ≠ 0 := by
    have he : d = conj v * (1 - conj a.val * z.val) := by
      simp [d, p, q]
      ring
    rw [he]
    refine mul_ne_zero ?_ ?_
    · intro hv0
      simp [hv0] at hV
    · exact one_sub_star_mul_ne_zero a (norm_lt_one_of_mem_disk z).le
  have hf : u.val * mobMove a z.val = (p * z.val + q) / d := by
    have he : d = conj v * (1 - conj a.val * z.val) := by
      simp [d, p, q]
      ring
    have hstar : star a.val = conj a.val := rfl
    have hden : 1 - conj a.val * z.val ≠ 0 := fun hh ↦ hd (by rw [he, hh, mul_zero])
    rw [mobMove, hstar, he, ← hv, pow_two]
    let D := 1 - conj a.val * z.val
    have hv0 : conj v ≠ 0 := fun h ↦ by simp [h] at hV
    calc
      v * v * ((z.val - a.val) / D) = (v * v * (z.val - a.val)) / D := by ring
      _ = (p * z.val + q) / (conj v * D) := by
        apply (div_eq_div_iff hden (mul_ne_zero hv0 hden)).mpr
        dsimp [p, q]
        linear_combination (v * (z.val - a.val) * D) * hV
  rw [UpperHalfPlane.coe_specialLinearGroup_apply, hf]
  change (((r * (p + q).re : ℝ) : ℂ) * w + ((r * (p - q).im : ℝ) : ℂ)) /
      (((r * -(p + q).im : ℝ) : ℂ) * w + ((r * (p - q).re : ℝ) : ℂ)) = _
  simp only [Complex.ofReal_mul, Complex.ofReal_neg]
  have hsum : 2 * (((p + q).re : ℂ) * w + (p - q).im) =
      (2 * I / (1 - z.val)) * (p * z.val + q + d) := by
    calc
      _ = (p + q) * w + I * (q - p) +
          ((conj q + conj p) * w + I * (conj p - conj q)) := by
        apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, Complex.add_re,
          Complex.add_im, Complex.sub_re, Complex.sub_im] <;> ring
      _ = _ := by rw [hpq, hpq']; unfold d; ring
  have hdiff : (2 * I) * ((-(p + q).im : ℂ) * w + (p - q).re) =
      (2 * I / (1 - z.val)) * (d - (p * z.val + q)) := by
    calc
      _ = ((conj q + conj p) * w + I * (conj p - conj q)) -
          ((p + q) * w + I * (q - p)) := by
        apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, Complex.add_re,
          Complex.add_im, Complex.sub_re, Complex.sub_im] <;> ring
      _ = _ := by rw [hpq, hpq']; unfold d; ring
  have num : ((p + q).re : ℂ) * w + (p - q).im =
      (I / (1 - z.val)) * (p * z.val + q + d) := by
    field_simp [hz] at hsum ⊢
    exact hsum
  have den : (-(p + q).im : ℂ) * w + (p - q).re =
      (1 / (1 - z.val)) * (d - (p * z.val + q)) := by
    field_simp [hz] at hdiff ⊢
    exact hdiff
  rw [mul_assoc, ← mul_add, mul_assoc, ← mul_add, num, den]
  have hr' : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr
  rw [mul_div_mul_left _ _ hr']
  rw [show 1 + (p * z.val + q) / d = (p * z.val + q + d) / d by field_simp [hd]; ring,
    show 1 - (p * z.val + q) / d = (d - (p * z.val + q)) / d by field_simp [hd]]
  rw [div_mul_eq_mul_div, one_div_mul_eq_div, div_div_div_cancel_right₀ hz,
    mul_div_assoc I (p * z.val + q + d) (d - (p * z.val + q))]
  rw [← mul_div_assoc I (p * z.val + q + d) d, div_div_div_cancel_right₀ hd, mul_div_assoc]

end

end Grassmannian.Surfaces.Measures
