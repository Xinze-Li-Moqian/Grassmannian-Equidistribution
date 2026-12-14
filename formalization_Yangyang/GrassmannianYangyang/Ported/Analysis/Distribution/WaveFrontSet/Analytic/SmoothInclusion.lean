-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SmoothInclusion.lean (last changed d40ad8a47, sha256 276b304ff3266ee5a5caa03f43f0fb4256954cecfeb7cb3ba53fd16ea2242951).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import TauCeti.Analysis.Normed.Module.Cone

/-!
# Smooth singularities are analytic singularities

The sequence in the analytic test can vary with the decay order. We use
Tau Ceti's Fourier localization at one order at a time on a smaller cone.
The final test and the smaller cone are chosen before the order.
-/

public section

open Filter Set TopologicalSpace TestFunction
open scoped Distributions Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}

/-- The homogeneous estimate at order N+1 controls the inhomogeneous weight
of order N. Near frequency zero only polynomial growth is needed. -/
private theorem one_order (χ : 𝓓(Ω, ℂ)) {Γ : Set E}
    (hc : ∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) {N : ℕ} {A : ℝ}
    (h : ∀ η ∈ Γ, ‖η‖ ^ (N + 1) * ‖cutoffFourier u χ η‖ ≤ A) :
    ∃ C, ∀ η ∈ Γ, (1 + ‖η‖) ^ N * ‖u.localFourier χ η‖ ≤ C := by
  obtain ⟨B, k, hb⟩ := u.exists_norm_localFourier_le χ
  refine ⟨max A (2 ^ N * (|B| * 2 ^ k)), fun η hη ↦ ?_⟩
  by_cases ht : 1 ≤ ‖η‖
  · have hπ : 0 < 2 * Real.pi := by positivity
    have hbig : 1 + ‖η‖ ≤ ‖(2 * Real.pi) • η‖ := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos hπ]
      nlinarith [Real.pi_gt_three]
    have hpow : (1 + ‖η‖) ^ N ≤ ‖(2 * Real.pi) • η‖ ^ (N + 1) :=
      (pow_le_pow_left₀ (by positivity) hbig N).trans
        (pow_le_pow_right₀ (by linarith) (Nat.le_succ _))
    have hη' := h _ (hc _ hπ η hη)
    rw [cutoffFourier, inv_smul_smul₀ hπ.ne'] at hη'
    exact (mul_le_mul_of_nonneg_right hpow (norm_nonneg _)).trans
      (hη'.trans (le_max_left _ _))
  · apply le_trans _ (le_max_right _ _)
    apply mul_le_mul _ ((hb η).trans _) (norm_nonneg _) (by positivity)
    · gcongr; linarith
    · exact mul_le_mul (le_abs_self B) (pow_le_pow_left₀ (by positivity) (by linarith) k)
        (by positivity) (abs_nonneg _)

variable [FiniteDimensional ℝ E]

/-- A distribution satisfying the analytic Fourier sequence test in a chart
is microlocally smooth in Tau Ceti's sense. -/
theorem IsAnalyticDirection.isMicrolocallySmoothAt (h : IsAnalyticDirection u p ξ) :
    u.IsMicrolocallySmoothAt p ξ := by
  obtain ⟨W, K, v, χ, hW, hp, hb, ha, hχ, Γ, ho, hξ, hc, C, -, hd⟩ := h
  obtain ⟨Γ', ho', hξ', hc', c, hpos, hball⟩ := ho.exists_cone_closedBall_subset hc hξ
  obtain ⟨ψ, _, hψ⟩ := exists_tsupport_subset_apply_eq (Ω := W) (n := ⊤)
    (W.isOpen.mem_nhds hp) subset_rfl (1 : ℂ)
  apply (Distribution.isMicrolocallySmoothAt_restrictCLM_iff hW hp).mp
  refine Distribution.isMicrolocallySmoothAt_iff.mpr
    ⟨ψ, hψ.trans_ne one_ne_zero, Γ', ho', hξ', hc', fun N ↦ ?_⟩
  let f : 𝓓(Ω, ℂ) := monoCLM ℝ ψ
  let g := bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) f.contDiff χ
  have hg (x : E) : g x = χ x * f x := by simp [g]
  have hloc (η : E) : (Distribution.restrictCLM u : 𝓓'(W, ℂ)).localFourier ψ η =
      (v (N + 1)).localFourier g η := by
    rw [← ha (N + 1), Distribution.localFourier_restrictCLM,
      Distribution.localFourier_def, Distribution.localFourier_def]
    apply Distribution.complexPairing_eq_of_eventuallyEq
    refine Filter.EventuallyEq.filter_mono ?_ (nhdsSet_mono (hb.support _))
    filter_upwards [hχ] with x hx
    simp [hg, hx, f]
  simp_rw [hloc]
  exact Distribution.exists_one_add_norm_pow_mul_norm_localFourier_le_of_eq_mul
    f.contDiff.contDiffOn hg hpos hball (one_order χ hc (hd (N + 1) (by omega)))

/-- The ordinary wave front set is contained in the chart analytic wave front set. -/
theorem waveFrontSet_subset_chartAnalyticWaveFrontSet (u : 𝓓'(Ω, ℂ)) :
    u.waveFrontSet ⊆ chartAnalyticWaveFrontSet u := by
  rintro ⟨x, η⟩ h
  obtain ⟨hx, hη, hns⟩ := Distribution.mem_waveFrontSet_iff.mp h
  exact ⟨hx, hη, fun hreg ↦ hns hreg.isMicrolocallySmoothAt⟩

end GrassmannianEquidistribution.Microlocal
