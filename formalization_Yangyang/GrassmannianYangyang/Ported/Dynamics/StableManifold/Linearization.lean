-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Linearization.lean (last changed 7f9e95840, sha256 51313f1a662fd3dc94c7a896367c869bfacc8a4fe5833e07c4742bcff9717f92).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.OrbitEquation
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Mul

/-! # The partial derivative of the orbit operator at the saddle -/

@[expose] public section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Saddle

local notation "P" => ℝ × ℝ
local notation "K" => OnePoint ℕ
local notation "X" => C(K,P)

variable {R : ℝ → (ℝ × ℝ) → ℝ × ℝ}
local notation "U" => (ℝ × ℝ) × X

open ContinuousLinearMap

private theorem line {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (x : E) :
    HasDerivAt (fun t : ℝ ↦ t • x) x 0 := by
  simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const x)

/-- The unstable component of the original orbit cancels, leaving just
the reverse shift with multiplier 1/b. -/
theorem operator_partial {a b : ℝ} (hb : b ≠ 0)
    (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (hd : ∀ v : P, fderiv ℝ (R 0) 0 v = (a*v.1,b*v.2)) (x : X) :
    let y := fderiv ℝ (orbitOperator b R) 0 (0,x)
    (y (0 : ℕ)).1 = 0 ∧
      (∀ n : ℕ, (y (n+1 : ℕ)).1 = a * (x n).1) ∧
      (∀ n : ℕ, (y n).2 = b⁻¹ * (x (n+1 : ℕ)).2) := by
  let Y := fun t : ℝ ↦ orbitOperator b R (0,t • x)
  let y := fderiv ℝ (orbitOperator b R) 0 (0,x)
  have ht := (hasDerivAt_const (0 : ℝ) (0 : P)).prodMk (line x)
  have hu := ht.continuousAt.tendsto
  simp only [zero_smul, Prod.mk_zero_zero] at hu
  have hi := hu.eventually (operator_pointwise b hR)
  have hy : HasDerivAt Y y 0 :=
    ((operator_smooth b hR).differentiableAt one_ne_zero).hasFDerivAt.comp_hasDerivAt_of_eq
      _ ht (by simp; rfl)
  have he (n : ℕ) : HasDerivAt (fun t ↦ Y t n) (y n) 0 :=
    (ContinuousMap.evalCLM ℝ (M := P) (n : K)).hasFDerivAt.comp_hasDerivAt _ hy
  have hfst (n : ℕ) : HasDerivAt (fun t ↦ (Y t n).1) (y n).1 0 :=
    (fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt _ (he n)
  have hsnd (n : ℕ) : HasDerivAt (fun t ↦ (Y t n).2) (y n).2 0 :=
    (snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt _ (he n)
  have hD : DifferentiableAt ℝ (R 0) 0 :=
    (hR.differentiableAt one_ne_zero).comp (0 : P)
      (differentiableAt_const (c := (0 : ℝ)) |>.prodMk differentiableAt_id)
  have hR' (n : ℕ) : HasDerivAt (fun t : ℝ ↦ R 0 (t • x n))
      (a * (x n).1,b * (x n).2) 0 := by
    rw [← hd]
    exact hD.hasFDerivAt.comp_hasDerivAt_of_eq _ (line _) (by simp)
  refine ⟨(hfst 0).unique ?_, fun n ↦ (hfst (n+1)).unique ?_, fun n ↦ (hsnd n).unique ?_⟩
  · exact (hasDerivAt_const _ (0 : ℝ)).congr_of_eventuallyEq (hi.mono fun _ h ↦ h.1)
  · have hv : HasDerivAt (fun t : ℝ ↦ (R 0 (t • x n)).1) (a * (x n).1) 0 :=
      (fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt _ (hR' n)
    exact hv.congr_of_eventuallyEq (hi.mono fun _ h ↦ h.2.1 n)
  · have hv : HasDerivAt (fun t : ℝ ↦ (R 0 (t • x n)).2) (b * (x n).2) 0 :=
      (snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt _ (hR' n)
    have hv' := (line (x n).2).add (((line (x (n+1 : ℕ)).2).sub hv).const_mul b⁻¹)
    rw [mul_sub,inv_mul_cancel_left₀ hb,add_sub_cancel] at hv'
    exact hv'.congr_of_eventuallyEq (hi.mono fun _ h ↦ h.2.2 n)

theorem operator_partial_norm {a b : ℝ} (ha : |a| < 1) (hb : 1 < |b|)
    (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (hd : ∀ v : P, fderiv ℝ (R 0) 0 v = (a*v.1,b*v.2)) :
    ‖fderiv ℝ (orbitOperator b R) 0 ∘L inr ℝ P X‖ < 1 := by
  let r := max |a| |b|⁻¹
  have hr : 0 ≤ r := (abs_nonneg _).trans (le_max_left ..)
  refine lt_of_le_of_lt (opNorm_le_bound _ hr ?_) (max_lt ha (inv_lt_one_of_one_lt₀ hb))
  intro x
  change ‖fderiv ℝ (orbitOperator b R) 0 ((0 : P),x)‖ ≤ _
  obtain ⟨h0,hs,hu⟩ := operator_partial (abs_pos.mp (zero_lt_one.trans hb)) hR hd x
  apply norm_le_of_nat (mul_nonneg hr (norm_nonneg x))
  intro n
  rw [Prod.norm_def]
  refine max_le ?_ ?_
  · cases n with
    | zero => rw [h0,norm_zero]; exact mul_nonneg hr (norm_nonneg x)
    | succ n =>
      rw [hs,norm_mul,Real.norm_eq_abs]
      exact mul_le_mul (le_max_left ..) ((norm_fst_le _).trans (x.norm_coe_le_norm _))
        (norm_nonneg _) hr
  · rw [hu,norm_mul,Real.norm_eq_abs,abs_inv]
    exact mul_le_mul (le_max_right ..) ((norm_snd_le _).trans (x.norm_coe_le_norm _))
      (norm_nonneg _) hr

end GrassmannianEquidistribution.Saddle
