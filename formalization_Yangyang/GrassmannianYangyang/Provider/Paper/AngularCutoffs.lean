module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import GrassmannianEquidistribution.Analysis.Distribution.TestFunction.Mollification
import TauCeti.Analysis.Calculus.BumpFunction.Rescale
import TauCeti.Analysis.Calculus.ContDiff.Convolution
import TauCeti.Analysis.Calculus.ContDiff.Bounds

/-! # Angular cutoffs with pointwise derivative bounds -/

@[expose] public noncomputable section

open ContinuousLinearMap Filter MeasureTheory Metric Set TopologicalSpace
open scoped ContDiff Convolution Distributions Topology

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution.Microlocal.Mollification

local notation "Test" => 𝓓((⊤ : Opens ℝ), ℂ)

private theorem iteratedDeriv_repeated_succ (ρ : ContDiffBump (0 : ℝ))
    (φ : Test) (k m : ℕ) :
    iteratedDeriv m (repeated ρ φ (k + 1) : ℝ → ℂ) =
      ρ.normed volume ⋆[lsmul ℝ ℝ, volume] iteratedDeriv m (repeated ρ φ k : ℝ → ℂ) := by
  let f := repeated ρ φ k
  let D := iteratedFDeriv ℝ m (f : ℝ → ℂ)
  have hD : Continuous D := f.contDiff.continuous_iteratedFDeriv (by simp)
  have hs : HasCompactSupport D := f.hasCompactSupport.iteratedFDeriv m
  funext x
  rw [iteratedDeriv_eq_iteratedFDeriv, repeated, TestFunction.iteratedFDeriv_mollify]
  have hi := hs.convolutionExists_right (μ := volume) (lsmul ℝ ℝ)
    (ρ.continuous_normed (μ := volume)).locallyIntegrable hD x
  rw [convolution_def, ContinuousMultilinearMap.integral_apply hi, convolution_def]
  rfl

private theorem derivative_mass_eq {R : ℝ} (hR : 0 < R) (n : ℕ) :
    let ρ (k : ℕ) := ContDiffBump.shrinking (c := (0 : ℝ)) hR k
    (∫ y : ℝ, ‖deriv ((ρ n).normed volume) y‖) =
      ((n : ℝ) + 1) * ∫ y : ℝ, ‖deriv ((ρ 0).normed volume) y‖ := by
  intro ρ
  let c := (n : ℝ) + 1
  have hc : 0 < c := by positivity
  have hr : (ρ 0).rIn / (ρ n).rIn = c := by
    simp only [ρ, ContDiffBump.rIn_shrinking, Nat.cast_zero, c]
    field_simp
    ring
  have he : (ρ n).rOut / (ρ n).rIn = (ρ 0).rOut / (ρ 0).rIn := by
    simp only [ρ, ContDiffBump.rIn_shrinking, ContDiffBump.rOut_shrinking]
    field_simp
  have hd (y : ℝ) :
      deriv ((ρ n).normed volume) y = c ^ 2 * deriv ((ρ 0).normed volume) (c • y) := by
    rw [← fderiv_apply_one_eq_deriv, ← fderiv_apply_one_eq_deriv,
      ContDiffBump.fderiv_normed_apply_eq_of_rOut_div_rIn_eq _ _ he, hr, Module.finrank_self]
  simp_rw [hd, norm_mul, norm_pow, Real.norm_of_nonneg hc.le]
  rw [integral_const_mul, Measure.integral_comp_smul_of_nonneg volume
    (fun y ↦ ‖deriv ((ρ 0).normed volume) y‖) c (hR := hc.le)]
  simp only [Module.finrank_self, pow_one, smul_eq_mul]
  field_simp
  exact mul_comm _ _

private theorem norm_derivative_mollified_le (ρ : ContDiffBump (0 : ℝ))
    {f : ℝ → ℂ} (hf : Continuous f) {M : ℝ} (hM : ∀ y, ‖f y‖ ≤ M) (x : ℝ) :
    ‖deriv (ρ.normed volume ⋆[lsmul ℝ ℝ, volume] f) x‖ ≤
      M * ∫ y : ℝ, ‖deriv (ρ.normed volume) y‖ := by
  let D := deriv (ρ.normed volume)
  have hd : Continuous D := (ρ.contDiff_normed (n := 1)).continuous_deriv le_rfl
  have hs : HasCompactSupport D := ρ.hasCompactSupport_normed.deriv
  have hint : Integrable (fun y : ℝ ↦ D y • f (x - y)) :=
    (hd.smul (hf.comp (continuous_const.sub continuous_id))).integrable_of_hasCompactSupport
      hs.smul_right
  rw [← fderiv_apply_one_eq_deriv,
    ρ.hasCompactSupport_normed.fderiv_convolution_left_apply (lsmul ℝ ℝ)
      ρ.contDiff_normed hf.locallyIntegrable x 1]
  simp only [convolution_def, fderiv_apply_one_eq_deriv, lsmul_apply]
  refine (norm_integral_le_integral_norm _).trans ?_
  calc
    (∫ y : ℝ, ‖D y • f (x - y)‖) ≤ ∫ y : ℝ, ‖D y‖ * M := by
      apply integral_mono hint.norm ((hd.integrable_of_hasCompactSupport hs).norm.mul_const M)
      intro y
      change ‖D y • f (x - y)‖ ≤ ‖D y‖ * M
      rw [norm_smul]
      exact mul_le_mul_of_nonneg_left (hM _) (norm_nonneg _)
    _ = M * ∫ y : ℝ, ‖D y‖ := by rw [integral_mul_const, mul_comm]

private theorem repeated_derivative_bound (ρ : ContDiffBump (0 : ℝ)) (φ : Test)
    {A : ℝ} (hA : ∀ y, ‖iteratedDeriv 2 (φ : ℝ → ℂ) y‖ ≤ A) (k : ℕ) (x : ℝ) :
    ‖iteratedDeriv (k + 2) (repeated ρ φ k : ℝ → ℂ) x‖ ≤
      A * (∫ y : ℝ, ‖deriv (ρ.normed volume) y‖) ^ k := by
  induction k generalizing x with
  | zero => simpa only [repeated, Nat.zero_add, pow_zero, mul_one] using hA x
  | succ k ih =>
    rw [show k + 1 + 2 = k + 2 + 1 by omega, iteratedDeriv_succ,
      iteratedDeriv_repeated_succ, pow_succ, ← mul_assoc]
    exact norm_derivative_mollified_le ρ
      ((repeated ρ φ k).contDiff.continuous_iteratedDeriv (k + 2) (by simp)) ih x

private theorem real_derivative_bound {f : ℝ → ℂ} (hf : ContDiff ℝ ∞ f) (n : ℕ) (x : ℝ) :
    |iteratedDeriv n (fun t ↦ (f t).re) x| ≤ ‖iteratedFDeriv ℝ n f x‖ := by
  change |iteratedDeriv n (Complex.reCLM ∘ f) x| ≤ _
  rw [iteratedDeriv_eq_iteratedFDeriv, Complex.reCLM.iteratedFDeriv_comp_left hf.contDiffAt
    (by simp)]
  change |((iteratedFDeriv ℝ n f x) (fun _ ↦ 1)).re| ≤ _
  exact (Complex.abs_re_le_norm _).trans
    (by simpa only [norm_one, Finset.prod_const_one, mul_one] using
      (iteratedFDeriv ℝ n f x).le_opNorm (fun _ ↦ 1))

/-- A common compact support and plateau, with low-order and growing-order
derivative estimates on the same family of angular cutoffs. -/
theorem angularCutoffs (J : Set ℝ) (hj : IsOpen J) (x : ℝ) (hx : x ∈ J) :
    ∃ a b : ℝ, Icc a b ⊆ J ∧ ∃ C : ℝ, 0 < C ∧ ∃ ψ : ℕ → ℝ → ℝ,
    (∀ᶠ t in 𝓝 x, ∀ n : ℕ, ψ n t = 1) ∧ ∀ n : ℕ, 1 ≤ n →
      ContDiff ℝ ∞ (ψ n) ∧ tsupport (ψ n) ⊆ Icc a b ∧
      (∀ j : ℕ, j ≤ 2 → ∀ t : ℝ, |iteratedDeriv j (ψ n) t| ≤ C) ∧
      ∀ t : ℝ, |iteratedDeriv (n+2) (ψ n) t| ≤ C*(C*n)^n := by
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hj x hx
  let R := r / 5
  have hR : 0 < R := by positivity
  have hJ : closedBall x (4 * R) ⊆ J :=
    (closedBall_subset_ball (by dsimp [R]; linarith)).trans hball
  obtain ⟨φ, hplateau, hsupp, hfixed⟩ := plateau x hR
  let ρ (k : ℕ) := ContDiffBump.shrinking (c := (0 : ℝ)) hR k
  let Ψ (n : ℕ) := repeated (ρ n) φ n
  let ψ (n : ℕ) (t : ℝ) : ℝ := (Ψ n t).re
  obtain ⟨B₀, _, h₀⟩ := hfixed 0
  obtain ⟨B₁, _, h₁⟩ := hfixed 1
  obtain ⟨B₂, _, h₂⟩ := hfixed 2
  have hφ₂ : ContDiff ℝ 2 (φ : ℝ → ℂ) := φ.contDiff.of_le (by simp)
  obtain ⟨A, _, hφ⟩ := φ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff hφ₂
  let D := ∫ y : ℝ, ‖deriv ((ρ 0).normed volume) y‖
  have hD : 0 ≤ D := integral_nonneg fun _ ↦ norm_nonneg _
  let C := max (max 1 A) (max (2 * D) (max B₀ (max B₁ B₂)))
  have hCA : A ≤ C := (le_max_right _ _).trans (le_max_left _ _)
  have hCD : 2 * D ≤ C := (le_max_left _ _).trans (le_max_right _ _)
  have hCj : max B₀ (max B₁ B₂) ≤ C := (le_max_right _ _).trans (le_max_right _ _)
  have hC : 0 < C := zero_lt_one.trans_le ((le_max_left _ _).trans (le_max_left _ _))
  refine ⟨x - 4 * R, x + 4 * R, Real.closedBall_eq_Icc ▸ hJ, C, hC, ψ, ?_, ?_⟩
  · filter_upwards [closedBall_mem_nhds x hR] with t ht n
    exact congrArg Complex.re (hplateau n t ht)
  · intro n hn
    refine ⟨Complex.reCLM.contDiff.comp (Ψ n).contDiff, ?_, ?_, ?_⟩
    · rw [← Real.closedBall_eq_Icc]
      exact (closure_mono (show Function.support (ψ n) ⊆ Function.support (Ψ n : ℝ → ℂ) from
        fun t ht hzero ↦ ht (by change (Ψ n t).re = 0; rw [hzero, Complex.zero_re]))).trans
        (hsupp n)
    · intro j hj t
      refine (real_derivative_bound (Ψ n).contDiff j t).trans ?_
      interval_cases j
      · exact (h₀ n t).trans ((le_max_left _ _).trans hCj)
      · exact (h₁ n t).trans ((le_max_left _ _).trans ((le_max_right _ _).trans hCj))
      · exact (h₂ n t).trans ((le_max_right _ _).trans ((le_max_right _ _).trans hCj))
    · intro t
      rw [show ψ n = fun t ↦ (Ψ n t).re from rfl]
      refine (real_derivative_bound (Ψ n).contDiff (n + 2) t).trans ?_
      rw [norm_iteratedFDeriv_eq_norm_iteratedDeriv]
      have hA' (y : ℝ) : ‖iteratedDeriv 2 (φ : ℝ → ℂ) y‖ ≤ A := by
        rw [← norm_iteratedFDeriv_eq_norm_iteratedDeriv]
        exact hφ 2 le_rfl y
      refine (repeated_derivative_bound (ρ n) φ hA' n t).trans ?_
      have hnR : 1 ≤ (n : ℝ) := by exact_mod_cast hn
      have hmass : (∫ y : ℝ, ‖deriv ((ρ n).normed volume) y‖) ≤ C * n := by
        rw [derivative_mass_eq hR n]
        exact (mul_le_mul_of_nonneg_right (by linarith : (n : ℝ) + 1 ≤ 2 * n) hD).trans
          (by rw [mul_right_comm]; exact mul_le_mul_of_nonneg_right hCD (Nat.cast_nonneg _))
      exact mul_le_mul hCA (pow_le_pow_left₀ (integral_nonneg fun _ ↦ norm_nonneg _) hmass _)
        (by positivity) hC.le

end GrassmannianYangyang.Provider
