-- Ported from formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Multipliers.lean (last changed 7f9e95840, sha256 2d20186702ba02fcaf49c66ac05776f5800be8e2c61f8542e1e73d8f6cdca1ea).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Charpoly.BaseChange
public import Mathlib.LinearAlgebra.Charpoly.ToMatrix
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Complex.Polynomial.Basic

/-! # The two multipliers of a real planar map -/

@[expose] public noncomputable section

open Module Polynomial
open scoped ComplexConjugate

namespace GrassmannianEquidistribution.Planar

local notation "P" => ℝ × ℝ

variable {A B : End ℝ P} {z : ℂ}

/-- A multiplier is an eigenvalue on the complexified transverse space. -/
def Multiplier (A : End ℝ P) (z : ℂ) : Prop :=
  End.HasEigenvalue (A.baseChange ℂ) z

theorem charpoly (A : End ℝ P) : A.charpoly =
    X ^ 2 - C (LinearMap.trace ℝ P A) * X + C (LinearMap.det A) := by
  let b := Module.finBasisOfFinrankEq (R := ℝ) (M := P)
    (show finrank ℝ P = 2 by simp [finrank_prod])
  rw [← LinearMap.charpoly_toMatrix A b, Matrix.charpoly_fin_two,
    ← LinearMap.trace_eq_matrix_trace,LinearMap.det_toMatrix]

theorem real_iff (a : ℝ) : A.HasEigenvalue a ↔
    a ^ 2 - LinearMap.trace ℝ P A * a + LinearMap.det A = 0 := by
  rw [End.hasEigenvalue_iff_isRoot_charpoly,charpoly]
  simp [Polynomial.IsRoot.def]

theorem multiplier_iff : Multiplier A z ↔
    z ^ 2 - (LinearMap.trace ℝ P A : ℂ) * z + ((LinearMap.det A : ℝ) : ℂ) = 0 := by
  rw [Multiplier,End.hasEigenvalue_iff_isRoot_charpoly,LinearMap.charpoly_baseChange,charpoly]
  simp [Polynomial.IsRoot.def]

theorem multiplier_ofReal {a : ℝ} : Multiplier A a ↔ A.HasEigenvalue a := by
  rw [multiplier_iff,real_iff]
  norm_cast

theorem exists_multiplier (A : End ℝ P) : ∃ z, Multiplier A z :=
  by
    have hdeg : (A.charpoly.map (algebraMap ℝ ℂ)).degree ≠ 0 := by
      intro h
      have hh := natDegree_eq_of_degree_eq_some (n := 0) h
      rw [A.charpoly_monic.natDegree_map,LinearMap.charpoly_natDegree] at hh
      simp [finrank_prod] at hh
    obtain ⟨z,hz⟩ := IsAlgClosed.exists_root _ hdeg
    exact ⟨z, (End.hasEigenvalue_iff_isRoot_charpoly _ _).mpr
      (by rw [LinearMap.charpoly_baseChange]; exact hz)⟩

theorem Multiplier.pow (hz : Multiplier A z) (n : ℕ) : Multiplier (A ^ n) (z ^ n) := by
  rw [Multiplier,LinearMap.baseChange_pow]
  exact End.HasEigenvalue.pow hz n

theorem Multiplier.conj (hz : Multiplier A z) : Multiplier A (conj z) := by
  rw [multiplier_iff] at hz ⊢
  simpa using congrArg (starRingEnd ℂ) hz

theorem multiplier_conjugate (L : P ≃ₗ[ℝ] P) (hL : ∀ v, L (A v) = B (L v)) :
    Multiplier A z ↔ Multiplier B z := by
  have he : L.conj A = B := by
    apply LinearMap.ext
    intro v
    rw [LinearEquiv.conj_apply_apply,hL,L.apply_symm_apply]
  rw [Multiplier,Multiplier,End.hasEigenvalue_iff_isRoot_charpoly,
    End.hasEigenvalue_iff_isRoot_charpoly,LinearMap.charpoly_baseChange,
    LinearMap.charpoly_baseChange,← he,LinearEquiv.charpoly_conj]

theorem Multiplier.product {w : ℂ} (hz : Multiplier A z) (hw : Multiplier A w) (h : z ≠ w) :
    z * w = ((LinearMap.det A : ℝ) : ℂ) := by
  rw [multiplier_iff] at hz hw
  apply mul_left_cancel₀ (sub_ne_zero.mpr h)
  linear_combination w * hz - z * hw

theorem Multiplier.real_of_norm_ne (hd : LinearMap.det A = 1)
    (hz : Multiplier A z) (hn : ‖z‖ ≠ 1) : (z.re : ℂ) = z := by
  by_cases hc : z = conj z
  · apply Complex.ext <;> simp
    have h := congrArg Complex.im hc
    simp at h
    linarith
  · have hh := hz.product hz.conj hc
    rw [hd,Complex.mul_conj,Complex.normSq_eq_norm_sq] at hh
    have he : ‖z‖ ^ 2 = 1 := by exact_mod_cast hh
    exact (hn (by nlinarith [norm_nonneg z])).elim

end GrassmannianEquidistribution.Planar
