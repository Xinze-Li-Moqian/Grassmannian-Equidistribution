-- Ported from formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Area.lean (last changed 7f9e95840c, sha256 b86129adb2cfea312e783be201364c5f11405d176f1d1de03c50715aec48f656).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Multipliers
import Mathlib.LinearAlgebra.Determinant

/-! # From preservation of a transverse area form to determinant one -/

@[expose] public noncomputable section

open Module Polynomial
open scoped ComplexConjugate

namespace GrassmannianEquidistribution.Planar

local notation "P" => ℝ × ℝ

variable {A B : End ℝ P} {z : ℂ}

theorem det_eq_one_of_alternating (Ω : AlternatingMap ℝ P ℝ (Fin 2))
    (hΩ : Ω ≠ 0) (h : ∀ v : Fin 2 → P, Ω (A ∘ v) = Ω v) :
    LinearMap.det A = 1 := by
  let b := finBasisOfFinrankEq (R := ℝ) (M := P)
    (show finrank ℝ P = 2 by simp [finrank_prod])
  have hb : Ω b ≠ 0 := (Ω.map_basis_ne_zero_iff b).mpr hΩ
  have hd : Ω b * LinearMap.det A = Ω b := by
    calc
      _ = (Ω b • b.det) (A ∘ b) := by simp [Basis.det_comp,Basis.det_self]
      _ = Ω (A ∘ b) := by rw [← Ω.eq_smul_basis_det b]
      _ = _ := h b
  exact mul_left_cancel₀ hb (hd.trans (mul_one _).symm)

theorem det_conjugate (L : P ≃ₗ[ℝ] P) (hL : ∀ v, L (A v) = B (L v)) :
    LinearMap.det A = LinearMap.det B := by
  have he : L.conj A = B := by
    apply LinearMap.ext
    intro v
    rw [LinearEquiv.conj_apply_apply,hL,L.apply_symm_apply]
  exact he ▸ (LinearMap.det_conj A L).symm

end GrassmannianEquidistribution.Planar
