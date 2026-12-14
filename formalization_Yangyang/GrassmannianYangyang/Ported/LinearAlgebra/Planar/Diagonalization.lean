-- Ported from formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Diagonalization.lean (last changed 7f9e95840c, sha256 fe5d7872ebdddeb04445f49783df0621bb891923a8821adfca05ddec2918a960).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Multipliers
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-! # Real eigendirections of a hyperbolic area return -/

@[expose] public noncomputable section

open Module Polynomial
open scoped ComplexConjugate

namespace GrassmannianEquidistribution.Planar

local notation "P" => ℝ × ℝ

variable {A B : End ℝ P} {z : ℂ}

theorem real_saddle_pair (hd : LinearMap.det A = 1)
    (hh : ∀ z, Multiplier A z → ‖z‖ ≠ 1) :
    ∃ a b : ℝ, 0 < |a| ∧ |a| < 1 ∧ 1 < |b| ∧ A.HasEigenvalue a ∧ A.HasEigenvalue b := by
  obtain ⟨z,hz⟩ := exists_multiplier A
  let a := z.re
  let b := LinearMap.trace ℝ P A - a
  have hr : (a : ℂ) = z := hz.real_of_norm_ne hd (hh z hz)
  have ha : A.HasEigenvalue a := multiplier_ofReal.mp (by rw [hr]; exact hz)
  have he := (real_iff a).mp ha
  rw [hd] at he
  have hb : A.HasEigenvalue b := by
    rw [real_iff,hd]
    dsimp [b]
    linarith
  have hprod : |a| * |b| = 1 := by
    rw [← abs_mul,show a * b = 1 by dsimp [b]; nlinarith,abs_one]
  have hne : |a| ≠ 1 := by
    simpa only [← hr,Complex.norm_real,Real.norm_eq_abs] using hh z hz
  rcases lt_or_gt_of_ne hne with hlt|hlt
  · exact ⟨a,b,by nlinarith [abs_nonneg a,abs_nonneg b],hlt,
      by nlinarith [abs_nonneg a],ha,hb⟩
  · exact ⟨b,a,by nlinarith [abs_nonneg b],by nlinarith [abs_nonneg b],hlt,hb,ha⟩

theorem eigenbasis {a b : ℝ} (hab : a ≠ b)
    (ha : A.HasEigenvalue a) (hb : A.HasEigenvalue b) :
    ∃ L : P ≃L[ℝ] P, ∀ v : P, A (L v) = L (a * v.1,b * v.2) := by
  obtain ⟨x,hx⟩ := ha.exists_hasEigenvector
  obtain ⟨y,hy⟩ := hb.exists_hasEigenvector
  let m : P →ₗ[ℝ] P :=
    { toFun := fun v ↦ v.1 • x + v.2 • y
      map_add' := fun v w ↦ by simp only [Prod.fst_add,Prod.snd_add,add_smul]; abel
      map_smul' := fun r v ↦ by simp [smul_add,smul_smul] }
  have hi : Function.Injective m := by
    apply (injective_iff_map_eq_zero m).mpr
    rintro ⟨r,s⟩ h
    change r • x + s • y = 0 at h
    have h' := congrArg A h
    rw [map_add,map_smul,map_smul,hx.apply_eq_smul,hy.apply_eq_smul,map_zero] at h'
    have h'' : ((a - b) * r) • x = 0 := by
      rw [sub_mul,sub_smul]
      have hm := congrArg (b • ·) h
      simp only [smul_add,smul_zero] at hm
      rw [mul_smul,mul_smul,smul_comm a]
      rw [smul_comm s] at h'
      exact sub_eq_zero.mpr (add_right_cancel (h'.trans hm.symm))
    have hr : r = 0 := (mul_eq_zero.mp
      ((smul_eq_zero.mp h'').resolve_right hx.2)).resolve_left (sub_ne_zero.mpr hab)
    rw [hr,zero_smul,zero_add] at h
    exact Prod.ext hr ((smul_eq_zero.mp h).resolve_right hy.2)
  let L := (LinearEquiv.ofBijective m ⟨hi,LinearMap.injective_iff_surjective.mp hi⟩
    ).toContinuousLinearEquiv
  refine ⟨L,fun v ↦ ?_⟩
  change A (v.1 • x + v.2 • y) = (a*v.1) • x + (b*v.2) • y
  rw [map_add,map_smul,map_smul,hx.apply_eq_smul,hy.apply_eq_smul,smul_comm v.1,
    smul_comm v.2,mul_smul,mul_smul]

theorem diagonalize (hd : LinearMap.det A = 1)
    (hh : ∀ z, Multiplier A z → ‖z‖ ≠ 1) :
    ∃ (L : P ≃L[ℝ] P) (a b : ℝ), 0 < |a| ∧ |a| < 1 ∧ 1 < |b| ∧
      ∀ v : P, A (L v) = L (a * v.1,b * v.2) := by
  obtain ⟨a,b,h₁,h₂,h₃,ha,hb⟩ := real_saddle_pair hd hh
  obtain ⟨L,hL⟩ := eigenbasis (fun he ↦ (h₂.trans h₃).ne (congrArg abs he)) ha hb
  exact ⟨L,a,b,h₁,h₂,h₃,hL⟩

end GrassmannianEquidistribution.Planar
