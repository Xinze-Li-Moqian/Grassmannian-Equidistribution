module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith

/-! # Traces of planar maps under small rotations -/

@[expose] public section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution.Planar

/-- A trace on the boundary of the elliptic region cannot stay outside
under both positive and negative small rotations. -/
theorem trace_sq_ne_four_of_small_rotations {τ κ : ℝ}
    (h : ∀ᶠ r : ℝ × ℝ in 𝓝 (1,0), r.1 ^ 2 + r.2 ^ 2 = 1 →
      4 ≤ (r.1 * τ + r.2 * κ) ^ 2) : τ ^ 2 ≠ 4 := by
  intro hτ
  have ht : Tendsto (fun t : ℝ ↦ (Real.cos t, Real.sin t)) (𝓝 0) (𝓝 (1,0)) := by
    simpa using (Real.continuous_cos.prodMk Real.continuous_sin).tendsto 0
  have hp : ∀ᶠ t : ℝ in 𝓝 0, 4 ≤ τ * (Real.cos t * τ + Real.sin t * κ) := by
    have hpos : ∀ᶠ t : ℝ in 𝓝 0, 0 < τ * (Real.cos t * τ + Real.sin t * κ) :=
      (isOpen_lt (continuous_const (y := (0:ℝ)))
        (show Continuous (fun t : ℝ ↦ τ * (Real.cos t * τ + Real.sin t * κ)) by
          fun_prop)).eventually_mem
        (by simp only [mem_ofPred_eq, Real.cos_zero, Real.sin_zero, one_mul, zero_mul, add_zero]
            nlinarith)
    filter_upwards [ht.eventually h,hpos] with t h' h₁
    have h₂ : 4 ≤ (Real.cos t * τ + Real.sin t * κ) ^ 2 := h' (Real.cos_sq_add_sin_sq t)
    have h₃ : 4 ^ 2 ≤ (τ * (Real.cos t * τ + Real.sin t * κ)) ^ 2 := by
      rw [mul_pow,hτ]
      nlinarith
    nlinarith
  have hm : ∀ᶠ t : ℝ in 𝓝 0, 4 ≤ τ * (Real.cos (-t) * τ + Real.sin (-t) * κ) :=
    (show Tendsto (fun t : ℝ ↦ -t) (𝓝 0) (𝓝 0) by simpa using
      (continuous_neg.tendsto (0 : ℝ))).eventually hp
  have hi : ∀ᶠ t : ℝ in 𝓝[>] 0, t ∈ Ioo 0 Real.pi := Ioo_mem_nhdsGT Real.pi_pos
  obtain ⟨t,⟨ht₀,htπ⟩,h₁,h₂⟩ := (hi.and ((hp.and hm).filter_mono nhdsWithin_le_nhds)).exists
  rw [Real.cos_neg,Real.sin_neg] at h₂
  have hc := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl htπ.le ht₀
  rw [Real.cos_zero] at hc
  nlinarith [congrArg (fun x ↦ Real.cos t * x) hτ]

end GrassmannianEquidistribution.Planar
