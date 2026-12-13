module

public import TauCeti.Geometry.Manifold.Diffeomorph.Perturbation
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Compactly supported motion of a nonzero tangent vector

The parameter is a pair of displacements. Only near the zero parameter
must the prescribed value and directional derivative be attained. The
family consists of global diffeomorphisms for every parameter.
-/

@[expose] public noncomputable section

open Metric Set Filter
open scoped ContDiff Manifold Topology NNReal

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

theorem exists_smooth_motion_of_vector (c v : E) (hv : v ≠ 0) {r : ℝ} (hr : 0 < r) :
    ∃ τ : E × E → E ≃ₘ^∞⟮𝓘(ℝ, E), 𝓘(ℝ, E)⟯ E,
      ContDiff ℝ ∞ (fun p : (E × E) × E ↦ τ p.1 p.2) ∧
      (∀ d x, x ∉ closedBall c r → τ d x = x) ∧
      (∀ x, τ 0 x = x) ∧
      ∀ᶠ d in 𝓝 (0 : E × E), τ d c = c + d.1 ∧ fderiv ℝ (τ d) c v = v + d.2 := by
  obtain ⟨u, _, hu⟩ := exists_dual_vector ℝ v (norm_ne_zero_iff.mpr hv)
  let l : E →L[ℝ] ℝ := ‖v‖⁻¹ • u
  have hl : l v = 1 := by
    change ‖v‖⁻¹ * u v = 1
    rw [hu]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)
  let ρ : ContDiffBump c := ⟨r / 2, r, by positivity, by linarith⟩
  let A : E → (E × E →L[ℝ] E) := fun x ↦
    ρ x • (ContinuousLinearMap.fst ℝ E E + l (x - c) • ContinuousLinearMap.snd ℝ E E)
  have hA : ContDiff ℝ ∞ A := ρ.contDiff.smul
    (contDiff_const.add ((l.contDiff.comp (contDiff_id.sub contDiff_const)).smul contDiff_const))
  have hAc : HasCompactSupport A :=
    ρ.hasCompactSupport.smul_right (f' := fun x ↦ ContinuousLinearMap.fst ℝ E E +
      l (x - c) • ContinuousLinearMap.snd ℝ E E)
  obtain ⟨K, hK⟩ := ContDiff.lipschitzWith_of_hasCompactSupport hAc
    (hA.of_le (by simp : (1 : WithTop ℕ∞) ≤ ∞)) one_ne_zero
  let b : ℝ := 1 / (2 * (K + 1))
  have hb : 0 < b := by unfold b; positivity
  have hkb : (K : ℝ) * b < 1 := by
    rw [show b = _ from (rfl : b = 1 / (2 * (K + 1))), mul_one_div,
      div_lt_one (by positivity)]
    linarith [K.coe_nonneg]
  let χ : ContDiffBump (0 : E × E) := ⟨b / 2, b, by positivity, by linarith⟩
  let κ (d : E × E) := χ d • d
  have hκ (d : E × E) : ‖κ d‖ ≤ b := by
    by_cases hd : ‖d‖ < b
    · rw [show κ d = _ from (rfl : κ d = χ d • d), norm_smul, Real.norm_of_nonneg χ.nonneg]
      exact (mul_le_of_le_one_left (norm_nonneg _) χ.le_one).trans hd.le
    · simp [κ, χ.zero_of_le_dist (by simpa using hd), hb.le]
  have hlt (d : E × E) : K * ‖κ d‖₊ < 1 := by
    rw [← NNReal.coe_lt_coe, NNReal.coe_mul, coe_nnNorm, NNReal.coe_one]
    exact (mul_le_mul_of_nonneg_left (hκ d) K.coe_nonneg).trans_lt hkb
  have hlip (d : E × E) : LipschitzWith (K * ‖κ d‖₊) (fun x ↦ A x (κ d)) := by
    refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
    rw [dist_eq_norm, NNReal.coe_mul, coe_nnNorm,
      mul_right_comm]
    exact ((A x - A y).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (by rw [← dist_eq_norm]; exact hK.dist_le_mul x y)
        (norm_nonneg _))
  let τ (d : E × E) : E ≃ₘ^∞⟮𝓘(ℝ, E), 𝓘(ℝ, E)⟯ E :=
    (hlip d).idAddDiffeomorph (hlt d) (hA.clm_apply contDiff_const) (by simp)
  have hτ (d x) : τ d x = x + A x (κ d) := by
    simp only [τ, LipschitzWith.coe_idAddDiffeomorph]
  refine ⟨τ, ?_, ?_, ?_, ?_⟩
  · simp only [hτ]
    exact contDiff_snd.add ((hA.comp contDiff_snd).clm_apply
      ((χ.contDiff.smul contDiff_id).comp contDiff_fst))
  · intro d x hx
    have he : ρ x = 0 := ρ.zero_of_le_dist (le_of_not_ge (by simpa using hx))
    simp [hτ, A, he]
  · intro x
    simp [hτ, κ]
  · filter_upwards [closedBall_mem_nhds (0 : E × E) (show 0 < b / 2 by positivity)] with d hd
    have hk : κ d = d := by simp only [κ, χ.one_of_mem_closedBall hd, one_smul]
    have he : (τ d : E → E) =ᶠ[𝓝 c] fun x ↦ x + (d.1 + l (x - c) • d.2) := by
      filter_upwards [closedBall_mem_nhds c (show 0 < r / 2 by positivity)] with x hx
      simp [hτ, A, hk, ρ.one_of_mem_closedBall hx]
    refine ⟨by simpa using he.eq_of_nhds, ?_⟩
    have hf := (hasFDerivAt_id (𝕜 := ℝ) c).add ((hasFDerivAt_const (𝕜 := ℝ) d.1 c).add
      ((l.hasFDerivAt.comp c ((hasFDerivAt_id c).sub_const c)).smul_const d.2))
    change HasFDerivAt (fun x ↦ x + (d.1 + l (x - c) • d.2)) _ c at hf
    rw [he.fderiv_eq, hf.fderiv]
    simp [hl]

end GrassmannianEquidistribution
