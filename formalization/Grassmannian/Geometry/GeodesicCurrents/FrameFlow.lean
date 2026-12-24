module

public import Grassmannian.Geometry.GeodesicCurrents.FrameGeometry
public import Grassmannian.Geometry.GeodesicCurrents.ClosingMatrix
public import Grassmannian.Geometry.GeodesicCurrents.KleinModel
public import Mathlib.Topology.Algebra.Group.Matrix
public import Mathlib.Tactic

@[expose] public section

open Complex
open scoped ComplexConjugate Matrix MatrixGroups

namespace Grassmannian.Surfaces.Measures

noncomputable section

open ClosingMatrix

theorem frameTranslation_entries (t : ℝ) :
    (frameTranslation t : Matrix (Fin 2) (Fin 2) ℝ) =
      !![Real.exp (t / 2), 0; 0, Real.exp (-t / 2)] := by
  have hsq : Real.exp t = Real.exp (t / 2) ^ 2 := by
    rw [pow_two, ← Real.exp_add]
    congr 1
    ring
  have hs : Real.sqrt (Real.exp t) = Real.exp (t / 2) := by
    rw [hsq, Real.sqrt_sq (Real.exp_pos _).le]
  have hneg : (Real.exp (t / 2))⁻¹ = Real.exp (-t / 2) := by
    rw [← Real.exp_neg]
    congr 1
    ring
  change (Real.sqrt (translation t).det)⁻¹ • translation t = _
  rw [det_translation, hs]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [translation, hsq, hneg]
  rw [← hneg, pow_two, inv_mul_cancel_left₀ (Real.exp_ne_zero _)]

theorem frameColumn_translate_zero (g : SL(2, ℝ)) (t : ℝ) :
    frameColumn (g * frameTranslation t) 0 = (Real.exp (t / 2) : ℂ) * frameColumn g 0 := by
  apply Complex.ext <;>
    simp [-Complex.ofReal_exp, frameColumn, Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two,
      frameTranslation_entries, Complex.mul_re, Complex.mul_im, mul_comm]

theorem frameColumn_translate_one (g : SL(2, ℝ)) (t : ℝ) :
    frameColumn (g * frameTranslation t) 1 = (Real.exp (-t / 2) : ℂ) * frameColumn g 1 := by
  apply Complex.ext <;>
    simp [-Complex.ofReal_exp, frameColumn, Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two,
      frameTranslation_entries, Complex.mul_re, Complex.mul_im, mul_comm]

theorem frameTime_translate (g : SL(2, ℝ)) (t : ℝ) :
    frameTime (g * frameTranslation t) = frameTime g + t := by
  have hp : 0 < ‖frameColumn g 0‖ := norm_pos_iff.mpr (frameColumn_ne_zero _ _)
  have hq : 0 < ‖frameColumn g 1‖ := norm_pos_iff.mpr (frameColumn_ne_zero _ _)
  rw [frameTime, frameColumn_translate_zero, frameColumn_translate_one,
    norm_mul, norm_mul, Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le,
    Real.norm_of_nonneg (Real.exp_pos _).le]
  have he : Real.exp (t / 2) / Real.exp (-t / 2) = Real.exp t := by
    rw [← Real.exp_sub]
    congr 1
    ring
  rw [mul_div_mul_comm, he, Real.log_mul (Real.exp_pos _).ne' (div_pos hp hq).ne',
    Real.log_exp, add_comm, frameTime]

theorem frameTime_neg (g : SL(2, ℝ)) : frameTime (-g) = frameTime g := by
  have he (j : Fin 2) : frameColumn (-g) j = -frameColumn g j := by
    apply Complex.ext <;> simp [frameColumn]
  simp [frameTime, he]

theorem frameLine_translate (g : SL(2, ℝ)) (t : ℝ) :
    frameLine (g * frameTranslation t) = frameLine g := by
  have hzero : frameEnd (g * frameTranslation t) 0 = frameEnd g 0 := by
    apply Subtype.ext
    change conj (frameColumn (g * frameTranslation t) 0) / _ = _
    rw [frameColumn_translate_zero, map_mul, Complex.conj_ofReal,
      mul_div_mul_left _ _ (Complex.ofReal_ne_zero.mpr (Real.exp_ne_zero _))]
    rfl
  have hone : frameEnd (g * frameTranslation t) 1 = frameEnd g 1 := by
    apply Subtype.ext
    change conj (frameColumn (g * frameTranslation t) 1) / _ = _
    rw [frameColumn_translate_one, map_mul, Complex.conj_ofReal,
      mul_div_mul_left _ _ (Complex.ofReal_ne_zero.mpr (Real.exp_ne_zero _))]
    rfl
  simp [frameLine, hzero, hone]

/-- The ordered frame fiber is a flow orbit and its central translate. -/
theorem exists_frameTranslation_of_same_endpoints (g h : SL(2, ℝ))
    (h0 : frameEnd g 0 = frameEnd h 0) (h1 : frameEnd g 1 = frameEnd h 1) :
    ∃ t : ℝ, g = h * frameTranslation t ∨ g = -(h * frameTranslation t) := by
  obtain ⟨r, hr, he⟩ := frames_diagonal_of_same_endpoints g h h0 h1
  let t := 2 * Real.log |r|
  have hp : 0 < |r| := abs_pos.mpr hr
  have hpos : Real.exp (t / 2) = |r| := by
    rw [show t / 2 = Real.log |r| by dsimp [t]; ring, Real.exp_log hp]
  have hneg : Real.exp (-t / 2) = |r|⁻¹ := by
    rw [show -t / 2 = -(t / 2) by ring, Real.exp_neg, hpos]
  refine ⟨t, ?_⟩
  rcases hr.lt_or_gt with hn | hn
  · right
    apply Subtype.ext
    change g.val = -(h.val * (frameTranslation t).val)
    rw [he, frameTranslation_entries, hpos, hneg, abs_of_neg hn, inv_neg]
    rw [← Matrix.mul_neg]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  · left
    apply Subtype.ext
    change g.val = h.val * (frameTranslation t).val
    rw [he, frameTranslation_entries, hpos, hneg, abs_of_pos hn]

/-- Switching the ordered endpoints reverses the translation parameter. -/
def frameFlip : SL(2, ℝ) := ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two]⟩

theorem frameFlip_mul (t : ℝ) : frameFlip * frameTranslation t = frameTranslation (-t) * frameFlip := by
  apply Subtype.ext
  change (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ) * (frameTranslation t).val =
    (frameTranslation (-t)).val * !![0, -1; 1, 0]
  rw [frameTranslation_entries, frameTranslation_entries]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

end

end Grassmannian.Surfaces.Measures
