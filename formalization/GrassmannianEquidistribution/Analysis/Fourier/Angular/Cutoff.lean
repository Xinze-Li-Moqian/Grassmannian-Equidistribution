module

public import GrassmannianEquidistribution.Analysis.Distribution.TestFunction.Mollification
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Transform
import Mathlib.Analysis.Real.Pi.Bounds
import TauCeti.Analysis.Calculus.BumpFunction.Rescale
import TauCeti.Analysis.Calculus.ContDiff.Bounds
import TauCeti.Analysis.Fourier.ChangeOfVariables
import TauCeti.Analysis.Fourier.Convolution
import TauCeti.Analysis.Fourier.Decay

/-!
# Angular cutoffs with uniform Fourier decay

Starting from one smooth plateau, apply N convolutions with a normalized
mollifier of radius R/(N+1). In Fourier space each factor contributes one
power of decay at cost O(N), and the fixed plateau contributes two more.
This avoids estimating a growing-order Leibniz sum.
-/

@[expose] public section

noncomputable section

open MeasureTheory Metric Set TopologicalSpace
open scoped Distributions FourierTransform ContDiff Topology Pointwise

namespace GrassmannianEquidistribution.Microlocal

open Mollification

local notation "Test" => 𝓓((⊤ : Opens ℝ), ℂ)

/-- Any fixed smooth compactly supported angular function has rapid Fourier decay. -/
theorem angularFourier_decay {f : ℝ → ℂ} (hf : ContDiff ℝ ∞ f)
    (hs : HasCompactSupport f) (m : ℕ) :
    ∃ B : ℝ, 0 < B ∧ ∀ t : ℝ, (1 + |t|) ^ m * ‖angularFourier f t‖ ≤ B := by
  have hm : ContDiff ℝ m f := hf.of_le (by simp)
  obtain ⟨C, -, hC⟩ := hs.exists_bound_iteratedFDeriv_of_contDiff hm
  have hp : 0 < 2 * Real.pi := by positivity
  refine ⟨max 1 ((2 * Real.pi) ^ m * (2 ^ m * (C * volume.real (tsupport f)))),
    lt_of_lt_of_le one_pos (le_max_left _ _), fun t ↦ ?_⟩
  have h : 1 + |t| ≤ 2 * Real.pi * (1 + ‖(2 * Real.pi)⁻¹ * t‖) := by
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (inv_pos.mpr hp), mul_add, mul_one,
      mul_inv_cancel_left₀ hp.ne']
    linarith [Real.pi_gt_three]
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) h m)
    (norm_nonneg _)).trans ?_
  rw [mul_pow, mul_assoc]
  exact (mul_le_mul_of_nonneg_left
    (TauCeti.one_add_norm_pow_mul_norm_fourier_le_of_tsupport_subset hm
      hs.isCompact.measure_ne_top (Set.Subset.rfl) hC _) (by positivity)).trans (le_max_right _ _)


private theorem repeated_fourier (ρ : ContDiffBump (0 : ℝ)) (φ : Test) (k : ℕ) (t : ℝ) :
    angularFourier (repeated ρ φ k) t =
      angularFourier (fun y ↦ (ρ.normed volume y : ℂ)) t ^ k * angularFourier φ t := by
  induction k with
  | zero => simp [repeated]
  | succ k ih =>
    have hi := (repeated ρ φ k).continuous.integrable_of_hasCompactSupport
      (μ := volume) (repeated ρ φ k).hasCompactSupport
    rw [repeated, TestFunction.coe_mollify, angularFourier,
      Real.fourier_convolution_eq ρ.integrable_normed hi, smul_eq_mul, pow_succ', mul_assoc, ← ih]
    rfl

private theorem shrinking_fourier {R : ℝ} (hR : 0 < R) (n : ℕ) (t : ℝ) :
    angularFourier (fun y ↦ ((ContDiffBump.shrinking (c := (0 : ℝ)) hR n).normed volume y : ℂ)) t =
      angularFourier (fun y ↦ ((ContDiffBump.shrinking (c := (0 : ℝ)) hR 0).normed volume y : ℂ))
        (((n : ℝ) + 1)⁻¹ * t) := by
  let ρ (k : ℕ) := ContDiffBump.shrinking (c := (0 : ℝ)) hR k
  have hr : (ρ 0).rIn / (ρ n).rIn = (n : ℝ) + 1 := by
    simp only [ρ, ContDiffBump.rIn_shrinking, Nat.cast_zero]
    field_simp
    ring
  have heq : (ρ n).rOut / (ρ n).rIn = (ρ 0).rOut / (ρ 0).rIn := by
    simp only [ρ, ContDiffBump.rIn_shrinking, ContDiffBump.rOut_shrinking]
    field_simp
  let c := ((n : ℝ) + 1)⁻¹
  have hc : 0 < c := by unfold c; positivity
  have he : (fun y ↦ ((ρ n).normed volume y : ℂ)) = fun y ↦
      (c ^ Module.finrank ℝ ℝ)⁻¹ • ((ρ 0).normed volume (c⁻¹ • y) : ℂ) := by
    funext y
    rw [ContDiffBump.normed_eq_mul_normed_smul_of_rOut_div_rIn_eq _ _ heq, hr]
    simp [c, Complex.real_smul]
  change angularFourier (fun y ↦ ((ρ n).normed volume y : ℂ)) t = _
  rw [he, angularFourier, TauCeti.fourier_inv_pow_finrank_smul_comp_inv_smul
    (fun y ↦ ((ρ 0).normed volume y : ℂ)) hc,
    angularFourier, smul_eq_mul, mul_left_comm]

private theorem shrinking_bound {R : ℝ} (hR : 0 < R) :
    ∃ B : ℝ, 0 < B ∧ ∀ n : ℕ, 1 ≤ n → ∀ t : ℝ,
      (1 + |t|) * ‖angularFourier
        (fun y ↦ ((ContDiffBump.shrinking (c := (0 : ℝ)) hR n).normed volume y : ℂ)) t‖ ≤
        B * n := by
  let ρ := ContDiffBump.shrinking (c := (0 : ℝ)) hR 0
  have hf : ContDiff ℝ ∞ (fun y ↦ (ρ.normed volume y : ℂ)) :=
    Complex.ofRealCLM.contDiff.comp ρ.contDiff_normed
  obtain ⟨B, hB, hd⟩ := angularFourier_decay hf
    (ρ.hasCompactSupport_normed.comp_left Complex.ofReal_zero) 1
  refine ⟨2 * B, by positivity, fun n hn t ↦ ?_⟩
  have hn' : 1 ≤ (n : ℝ) := by exact_mod_cast hn
  have h : 1 + |t| ≤ (n + 1 : ℝ) * (1 + |((n : ℝ) + 1)⁻¹ * t|) := by
    rw [abs_mul, abs_of_pos (by positivity : 0 < ((n : ℝ) + 1)⁻¹), mul_add,
      mul_inv_cancel_left₀ (by positivity : (n : ℝ) + 1 ≠ 0)]
    linarith
  rw [shrinking_fourier]
  refine (mul_le_mul_of_nonneg_right h (norm_nonneg _)).trans ?_
  rw [mul_assoc]
  have h₁ := hd (((n : ℝ) + 1)⁻¹ * t)
  rw [pow_one] at h₁
  exact (mul_le_mul_of_nonneg_left h₁ (by positivity : 0 ≤ (n : ℝ) + 1)).trans
    (by nlinarith)

private theorem repeated_decay {R : ℝ} (hR : 0 < R) (φ : Test) :
    ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 1 ≤ N → ∀ t : ℝ, (1 + |t|) ^ (N + 2) *
      ‖angularFourier (repeated (ContDiffBump.shrinking hR N) φ N) t‖ ≤ C * (C * N) ^ N := by
  obtain ⟨A, hA, hφ⟩ := angularFourier_decay φ.contDiff φ.hasCompactSupport 2
  obtain ⟨B, hB, hρ⟩ := shrinking_bound hR
  refine ⟨max A B, lt_of_lt_of_le hA (le_max_left _ _), fun N hN t ↦ ?_⟩
  rw [repeated_fourier, norm_mul, norm_pow, pow_add, mul_mul_mul_comm, ← mul_pow, mul_comm]
  exact mul_le_mul ((hφ t).trans (le_max_left _ _)) (pow_le_pow_left₀ (by positivity)
    ((hρ N hN t).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (Nat.cast_nonneg N))) N)
    (by positivity) (hA.le.trans (le_max_left _ _))

/-- A common plateau, common support, uniform bounds at every fixed derivative
order, and the growing-order Fourier estimate for the angular cutoff. The support
radius can be chosen arbitrarily small. -/
theorem exists_angular_cutoffs (θ : ℝ) {R : ℝ} (hR : 0 < R) :
    ∃ ψ : ℕ → Test,
      (∀ n, ∀ y ∈ closedBall θ R, ψ n y = 1) ∧
      (∀ n, tsupport (ψ n) ⊆ closedBall θ (4 * R)) ∧
      (∀ m : ℕ, ∃ B : ℝ, 0 ≤ B ∧ ∀ n y, ‖iteratedFDeriv ℝ m (ψ n : ℝ → ℂ) y‖ ≤ B) ∧
      ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n → ∀ t : ℝ,
        (1 + |t|) ^ (n + 2) * ‖angularFourier (ψ n) t‖ ≤ C * (C * n) ^ n := by
  obtain ⟨φ, hp, hs, hb⟩ := plateau θ hR
  exact ⟨fun n ↦ repeated (ContDiffBump.shrinking hR n) φ n, hp, hs, hb, repeated_decay hR φ⟩

end GrassmannianEquidistribution.Microlocal
