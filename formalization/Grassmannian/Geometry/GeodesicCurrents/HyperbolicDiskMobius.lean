module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.OpenPartialHomeomorph.Defs
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

public noncomputable section

open Complex Set
open scoped ComplexConjugate ContDiff

namespace Grassmannian.Surfaces.Internal

local notation "Disk" => Metric.ball (0 : ℂ) 1

private def mobiusFun (a z : ℂ) : ℂ :=
  (z - a) / (1 - conj a * z)

private theorem mobiusDenom_ne_zero {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    1 - conj a * z ≠ 0 := by
  have hprod : ‖conj a * z‖ < 1 := by
    rw [norm_mul, Complex.norm_conj]
    exact (mul_le_of_le_one_right (norm_nonneg a) hz.le).trans_lt ha
  intro heq
  have h : conj a * z = 1 := (sub_eq_zero.mp heq).symm
  simp [h] at hprod

private theorem mobius_norm_identity {a z : ℂ} (hdenom : 1 - conj a * z ≠ 0) :
    1 - ‖mobiusFun a z‖ ^ 2 =
      ((1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2)) / ‖1 - conj a * z‖ ^ 2 := by
  have hnorm : ‖1 - conj a * z‖ ≠ 0 := norm_ne_zero_iff.mpr hdenom
  rw [mobiusFun, norm_div, div_pow]
  apply (eq_div_iff (pow_ne_zero 2 hnorm)).2
  rw [sub_mul, one_mul, div_mul_cancel₀ _ (pow_ne_zero 2 hnorm)]
  simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, one_re, one_im,
    mul_re, mul_im, conj_re, conj_im]
  ring

private theorem mobius_norm_lt_one {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    ‖mobiusFun a z‖ < 1 := by
  have hden := mobiusDenom_ne_zero ha hz
  have h := mobius_norm_identity hden
  have hpos : 0 < (1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2) / ‖1 - conj a * z‖ ^ 2 :=
    div_pos (mul_pos (by nlinarith [norm_nonneg a]) (by nlinarith [norm_nonneg z]))
      (sq_pos_of_pos (norm_pos_iff.mpr hden))
  rw [← h] at hpos
  nlinarith [norm_nonneg (mobiusFun a z)]

private theorem mobius_inverse {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    mobiusFun (-a) (mobiusFun a z) = z := by
  have hden := mobiusDenom_ne_zero ha hz
  have hinv := mobiusDenom_ne_zero (a := -a) (z := mobiusFun a z)
    (by simpa using ha) (mobius_norm_lt_one ha hz)
  unfold mobiusFun at hinv ⊢
  apply (div_eq_iff hinv).2
  rw [map_neg]
  have hden' : 1 - z * conj a ≠ 0 := by rwa [mul_comm z]
  field_simp [hden, hden']
  ring

private theorem mobius_contDiffAt {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    ContDiffAt ℝ ∞ (mobiusFun a) z := by
  have h : ContDiffAt ℂ ∞ (fun w : ℂ ↦ (w - a) / (1 - conj a * w)) z :=
    (contDiffAt_id.sub contDiffAt_const).div
      (contDiffAt_const.sub (contDiffAt_const.mul contDiffAt_id))
      (mobiusDenom_ne_zero ha hz)
  exact h.restrict_scalars ℝ

private theorem mobius_hasDerivAt {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    HasDerivAt (mobiusFun a) ((1 - conj a * a) / (1 - conj a * z) ^ 2) z := by
  have hden := mobiusDenom_ne_zero ha hz
  have hnum : HasDerivAt (fun w : ℂ ↦ w - a) 1 z := (hasDerivAt_id z).sub_const a
  have hden' : HasDerivAt (fun w : ℂ ↦ 1 - conj a * w) (-(conj a)) z := by
    simpa using ((hasDerivAt_id z).const_mul (conj a)).const_sub (1 : ℂ)
  have hdiv := hnum.div hden' hden
  have hval : (1 * (1 - conj a * z) - (z - a) * -(conj a)) / (1 - conj a * z) ^ 2 =
      (1 - conj a * a) / (1 - conj a * z) ^ 2 := by
    congr 1
    ring
  rw [hval] at hdiv
  exact hdiv

private theorem mobius_fderiv_norm {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) (v : ℂ) :
    ‖fderiv ℝ (mobiusFun a) z v‖ = ((1 - ‖a‖ ^ 2) / ‖1 - conj a * z‖ ^ 2) * ‖v‖ := by
  have hd := (mobius_hasDerivAt ha hz).hasFDerivAt.restrictScalars ℝ
  rw [hd.fderiv]
  change ‖v * ((1 - conj a * a) / (1 - conj a * z) ^ 2)‖ = _
  have ha' : 0 < 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  have hnorm : ‖1 - conj a * a‖ = 1 - ‖a‖ ^ 2 := by
    rw [Complex.conj_mul', ← Complex.ofReal_pow, ← Complex.ofReal_one, ← Complex.ofReal_sub,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos ha']
  rw [norm_mul, norm_div, norm_pow, hnorm, mul_comm]

private def mobiusHomeomorph (a : ℂ) (ha : ‖a‖ < 1) : OpenPartialHomeomorph ℂ ℂ where
  toFun := mobiusFun a
  invFun := mobiusFun (-a)
  source := Disk
  target := Disk
  map_source' z hz := by
    simp only [Metric.mem_ball, dist_zero_right] at hz ⊢
    exact mobius_norm_lt_one ha hz
  map_target' z hz := by
    simp only [Metric.mem_ball, dist_zero_right] at hz ⊢
    exact mobius_norm_lt_one (by simpa using ha) hz
  left_inv' z hz := by
    simp only [Metric.mem_ball, dist_zero_right] at hz
    exact mobius_inverse ha hz
  right_inv' z hz := by
    simp only [Metric.mem_ball, dist_zero_right] at hz
    simpa using mobius_inverse (a := -a) (by simpa using ha) hz
  open_source := Metric.isOpen_ball
  open_target := Metric.isOpen_ball
  continuousOn_toFun z hz := by
    simp only [Metric.mem_ball, dist_zero_right] at hz
    exact (mobius_contDiffAt ha hz).continuousAt.continuousWithinAt
  continuousOn_invFun z hz := by
    simp only [Metric.mem_ball, dist_zero_right] at hz
    exact (mobius_contDiffAt (by simpa using ha) hz).continuousAt.continuousWithinAt

/-- The Möbius automorphism `z ↦ (z - a) / (1 - conj a * z)` of the open unit disk `Disk` sends `a`
to `0`, is smooth with smooth inverse `z ↦ (z + a) / (1 + conj a * z)` on `Disk`, preserves the
Poincaré disk length element `2 |dz| / (1 - |z|²)`, and satisfies the two-point ratio identity
`|μ z| / √(1 - |μ z|²) = |a - z| / √((1 - |a|²)(1 - |z|²))`. -/
theorem diskMobiusGeometry (a : ℂ) (ha : ‖a‖ < 1) :
    ∃ μ : OpenPartialHomeomorph ℂ ℂ,
      μ.source = Disk ∧ μ.target = Disk ∧ μ a = 0 ∧
      (∀ z ∈ Disk, ContDiffAt ℝ ∞ μ z) ∧
      (∀ z ∈ Disk, ContDiffAt ℝ ∞ μ.symm z) ∧
      (∀ (z : ℂ), z ∈ Disk → ∀ v : ℂ,
        (1 - ‖z‖ ^ 2) * ‖fderiv ℝ μ z v‖ = (1 - ‖μ z‖ ^ 2) * ‖v‖) ∧
      ∀ z ∈ Disk,
        ‖μ z‖ / Real.sqrt (1 - ‖μ z‖ ^ 2) =
          ‖a - z‖ / Real.sqrt ((1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2)) := by
  refine ⟨mobiusHomeomorph a ha, rfl, rfl, ?_, ?_, ?_, ?_, ?_⟩
  · change mobiusFun a a = 0
    simp [mobiusFun]
  · intro z hz
    simp only [Metric.mem_ball, dist_zero_right] at hz
    exact mobius_contDiffAt ha hz
  · intro z hz
    simp only [Metric.mem_ball, dist_zero_right] at hz
    exact mobius_contDiffAt (by simpa using ha) hz
  · intro z hz v
    simp only [Metric.mem_ball, dist_zero_right] at hz
    have hden := mobiusDenom_ne_zero ha hz
    change (1 - ‖z‖ ^ 2) * ‖fderiv ℝ (mobiusFun a) z v‖ = (1 - ‖mobiusFun a z‖ ^ 2) * ‖v‖
    rw [mobius_fderiv_norm ha hz v, mobius_norm_identity hden]
    ring
  · intro z hz
    simp only [Metric.mem_ball, dist_zero_right] at hz
    have hden := mobiusDenom_ne_zero ha hz
    have hnorm_pos : 0 < ‖1 - conj a * z‖ := norm_pos_iff.mpr hden
    have hprod_nonneg : 0 ≤ (1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2) :=
      mul_nonneg (by nlinarith [norm_nonneg a]) (by nlinarith [norm_nonneg z])
    change ‖mobiusFun a z‖ / Real.sqrt (1 - ‖mobiusFun a z‖ ^ 2) = _
    rw [mobius_norm_identity hden, Real.sqrt_div hprod_nonneg,
      Real.sqrt_sq hnorm_pos.le, mobiusFun, norm_div, norm_sub_rev]
    exact div_div_div_cancel_right₀ hnorm_pos.ne' _ _

end Grassmannian.Surfaces.Internal
