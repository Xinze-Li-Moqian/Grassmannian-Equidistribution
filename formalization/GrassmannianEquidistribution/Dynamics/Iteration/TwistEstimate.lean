module

public import GrassmannianEquidistribution.Dynamics.Iteration.Rescaling
public import GrassmannianEquidistribution.Dynamics.Iteration.Twist
public import GrassmannianEquidistribution.Dynamics.Iteration.Uniform
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Rescaled C¹ estimates through the whole cycle -/

@[expose] public noncomputable section

open Filter Set Metric Function Complex
open scoped Topology ContDiff ComplexConjugate

namespace GrassmannianEquidistribution.Elliptic

variable {ζ : ℂ} {b : ℝ} {F : ℂ → ℂ}

theorem model_lipschitz (b : ℝ) (hζ : ‖ζ‖ = 1) (R : ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ (n : ℕ), 0 < n → ∀ m ≤ n, ∀ x : ℂ × ℂ, ‖x‖ ≤ R →
      ∀ y : ℂ × ℂ, ‖y‖ ≤ R →
      dist ((tangentStep (twist ζ ((n : ℝ)⁻¹ * b)))^[m] x)
           ((tangentStep (twist ζ ((n : ℝ)⁻¹ * b)))^[m] y) ≤ K * dist x y := by
  let r := max (max 1 |b|) R
  obtain ⟨K,hK⟩ := smooth_tangent_twist.contDiffOn.exists_lipschitzOnWith
    one_ne_zero (convex_closedBall (0 : (ℂ × ℝ) × (ℂ × ℂ)) r) (isCompact_closedBall _ _)
  refine ⟨K+1,by positivity,?_⟩
  intro n hn m hm x hx y hy
  let a : ℂ × ℝ := (ζ^m, m * ((n : ℝ)⁻¹ * b))
  have ham : ‖a.2‖ ≤ |b| := by
    have hmn : (m : ℝ) * (n : ℝ)⁻¹ ≤ 1 := by
      rw [← div_eq_mul_inv]
      exact (div_le_one (by positivity)).mpr (by exact_mod_cast hm)
    change ‖(m : ℝ) * ((n : ℝ)⁻¹ * b)‖ ≤ _
    rw [← mul_assoc,Real.norm_eq_abs,abs_mul,abs_of_nonneg (by positivity : 0 ≤ (m : ℝ) * (n : ℝ)⁻¹)]
    exact mul_le_of_le_one_left (abs_nonneg _) hmn
  have hmem (x : ℂ × ℂ) (hx : ‖x‖ ≤ R) : (a,x) ∈ closedBall (0 : (ℂ × ℝ) × (ℂ × ℂ)) r := by
    have ha : ‖a.1‖ = 1 := by simp [a,hζ]
    rw [mem_closedBall,dist_zero_right,Prod.norm_def,Prod.norm_def a,ha]
    exact max_le_max (max_le_max le_rfl ham) hx
  have h := hK.dist_le_mul _ (hmem x hx) _ (hmem y hy)
  have he : dist (a,x) (a,y) = dist x y := by
    rw [Prod.dist_eq,dist_self,max_eq_right dist_nonneg]
  rw [he] at h
  rw [iterate_tangent_twist hζ,iterate_tangent_twist hζ]
  exact h.trans (mul_le_mul_of_nonneg_right (by linarith) dist_nonneg)

/-- Control both the values and all directional derivatives by iterating
on the tangent bundle. The bound holds for every prefix of the cycle. -/
theorem twist_estimate (hζ : ‖ζ‖ = 1) (h : FlatJetThree (F - twist ζ b))
    (hd : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ 3 F x) (r : ℝ) (hr : 0 < r) :
    ∃ R : ℝ, 0 < R ∧ ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop,
    ∀ z : ℂ × ℂ, ‖z‖ ≤ r → ∀ m ≤ n,
      dist ((tangentStep (rescaled (radialScale n) F))^[m] z)
        (tangentStep (twist (ζ^m) (m*((n : ℝ)⁻¹*b))) z) ≤ ε ∧
      ‖(tangentStep (rescaled (radialScale n) F))^[m] z‖ ≤ R := by
  have h₁ := scaled_tangent_error h
    (hd.mono fun _ hx ↦ ⟨hx,((contDiff_twist ζ b).of_le (by simp)).contDiffAt⟩)
  let G := fun n : ℕ ↦ tangentStep (twist ζ ((n : ℝ)⁻¹*b))
  have h₂ : ∀ A : ℝ, 0 < A → ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop,
      ∀ z : ℂ × ℂ, ‖z‖ ≤ A →
        (n : ℝ) * dist (tangentStep (rescaled (radialScale n) F) z) (G n z) ≤ ε := by
    intro A hA ε he
    filter_upwards [h₁ A hA ε he,eventually_gt_atTop 0] with n hn hp
    rw [rescaled_twist (radialScale_pos hp),radialScale_sq] at hn
    exact hn
  obtain ⟨R,hR,hb⟩ := uniform_iteration (G := G)
    (fun n ↦ by simp [G,tangentStep]) (fun A _ ↦ model_lipschitz b hζ A) h₂ r hr
  refine ⟨R,hR,fun ε hε ↦ ?_⟩
  filter_upwards [hb ε hε] with n hn z hz m hm
  simpa only [G,iterate_tangent_twist hζ] using hn z hz m hm

end GrassmannianEquidistribution.Elliptic

