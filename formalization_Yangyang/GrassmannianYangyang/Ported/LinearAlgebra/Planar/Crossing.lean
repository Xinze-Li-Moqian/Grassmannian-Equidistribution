-- Ported from formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Crossing.lean (last changed 7f9e95840, sha256 5e2164574074d69b4319b61542adf0928defe6fc1b46f41f88ee545f55cb430d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Multipliers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! # The determinant test for a planar hyperbolic fixed point -/

@[expose] public noncomputable section

open Module Polynomial
open scoped ComplexConjugate

namespace GrassmannianEquidistribution.Planar

local notation "P" => ℝ × ℝ

variable {A B : End ℝ P} {z : ℂ}

theorem displacement_det (A : End ℝ P) :
    LinearMap.det (1 - A) = 1 - LinearMap.trace ℝ P A + LinearMap.det A := by
  let b := Module.finBasisOfFinrankEq (R := ℝ) (M := P)
    (show finrank ℝ P = 2 by simp [finrank_prod])
  have h := Matrix.eval_charpoly (LinearMap.toMatrix b b A) 1
  rw [LinearMap.charpoly_toMatrix,charpoly] at h
  rw [← LinearMap.det_toMatrix b (1-A),map_sub,LinearMap.toMatrix_one]
  simpa using h.symm

theorem hyperbolic_of_displacement (hd : LinearMap.det A = 1)
    (hn : ¬ Multiplier A 1) (hs : LinearMap.det (1-A) ≤ 0)
    (z : ℂ) (hz : Multiplier A z) : ‖z‖ ≠ 1 := by
  have ht : 2 < LinearMap.trace ℝ P A := by
    rw [displacement_det,hd] at hs
    by_contra! he
    have hh : LinearMap.trace ℝ P A = 2 := by linarith
    apply hn
    rw [multiplier_iff,hh,hd]
    norm_num
  intro h
  have hnz : z ≠ 0 := norm_ne_zero_iff.mp (h ▸ one_ne_zero)
  have hp : z * conj z = 1 := by rw [Complex.mul_conj,← Complex.sq_norm,h,one_pow,Complex.ofReal_one]
  have he : z + conj z = (LinearMap.trace ℝ P A : ℂ) := by
    apply mul_left_cancel₀ hnz
    rw [mul_add,hp,← sq]
    rw [multiplier_iff,hd,Complex.ofReal_one] at hz
    linear_combination hz
  have hr := congrArg Complex.re he
  simp only [Complex.add_re,Complex.conj_re,Complex.ofReal_re] at hr
  linarith [Complex.re_le_norm z]

end GrassmannianEquidistribution.Planar

