import Phase
import Mathlib.Analysis.Fourier.FourierTransformDeriv

/-! Endpoint after change of variables. The support and local equality hypotheses
belong to the construction of the zero extension on an angular interval. -/

open Set Filter MeasureTheory
open scoped ContDiff Topology FourierTransform
namespace PhasePrototype

private theorem fourier_bound {G : ℝ → ℂ} (hg : ContDiff ℝ ∞ G)
    (hs : HasCompactSupport G) {n : ℕ} {A : ℝ}
    (hb : ∀ t ∈ tsupport G, ‖iteratedDeriv n G t‖ ≤ A) (ξ : ℝ) :
    (2 * Real.pi * |ξ|)^n * ‖𝓕 G ξ‖ ≤ A * volume.real (tsupport G) := by
  have hi (k : ℕ) (_ : k ≤ n) : Integrable (iteratedDeriv k G) := by
    have h := (hg.continuous_iteratedFDeriv (𝕜 := ℝ) (m := k) (by simp)).integrable_of_hasCompactSupport
      (μ := volume) (hs.iteratedFDeriv k)
    rw [iteratedFDeriv_eq_equiv_comp] at h
    exact (LinearIsometryEquiv.integrable_comp_iff _).mp h
  have h := Real.norm_fourier_le_integral_norm (iteratedDeriv n G) ξ
  rw [Real.fourier_iteratedDeriv (N := n) (hg.of_le (by simp))
      (fun k hk ↦ hi k (by exact_mod_cast hk)) le_rfl, norm_smul, norm_pow] at h
  simp [abs_of_nonneg Real.pi_nonneg] at h
  refine h.trans ?_
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (s := tsupport G) ?_]
  · exact le_trans (le_abs_self _) (norm_setIntegral_le_of_norm_le_const (μ := volume) (f := fun t ↦ ‖iteratedDeriv n G t‖)
      (show IsCompact (tsupport G) from hs).measure_lt_top (fun t ht ↦ by simpa using hb t ht))
  · intro t ht
    rw [← norm_iteratedFDeriv_eq_norm_iteratedDeriv, norm_eq_zero]
    exact by_contra fun hh ↦ ht (support_iteratedFDeriv_subset n hh)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [FiniteDimensional ℝ E]
    {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]

/-- The same constant works for all parameters, derivative orders and Fourier frequencies.
The amplitude is identified in local inverse charts on its support. -/
theorem phase_decay {p : E × ℝ → ℝ} {R : E × ℝ → Y} {K : Set (E × ℝ)}
    (hK : IsCompact K) (hp : AnalyticOnNhd ℝ p K) (hR : AnalyticOnNhd ℝ R K)
    (hne : ∀ z ∈ K, fderiv ℝ p z (0, 1) ≠ 0) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (B : Y → ℂ), ContDiff ℝ ∞ B →
      ∀ M D : ℝ, 0 ≤ M → 1 ≤ D → ∀ n : ℕ,
      (∀ z ∈ K, ∀ j ≤ n, ‖iteratedFDeriv ℝ j B (R z)‖ ≤ M * (D*n) ^ j) →
      ∀ G : ℝ → ℂ, ContDiff ℝ ∞ G → HasCompactSupport G →
      (∀ t ∈ tsupport G, ∃ z ∈ K, p z = t ∧ ∀ I : E × ℝ → E × ℝ,
        AnalyticAt ℝ I (change p z) → I (change p z) = z →
        (∀ᶠ w in 𝓝 (change p z), change p (I w) = w) →
        G =ᶠ[𝓝 t] fun s ↦ jac I (z.1,s) • B (R (I (z.1,s)))) →
      ∀ ξ : ℝ, (2 * Real.pi * |ξ|)^n * ‖𝓕 G ξ‖ ≤
        2 * (C * M * ((2 * C * D * Real.exp 1) ^ n * n.factorial)) *
          volume.real (tsupport G) := by
  obtain ⟨C,hc,h⟩ := angular_factorial hK hp hR hne
  refine ⟨C,hc,fun B hB M D hM hD n hjet G hg hs he ξ ↦ fourier_bound hg hs ?_ ξ⟩
  intro t ht
  obtain ⟨z,hz,rfl,hgerm⟩ := he t ht
  obtain ⟨I,hi,hl,hr,hb⟩ := h z hz
  rw [← norm_iteratedFDeriv_eq_norm_iteratedDeriv,
    ((hgerm I hi hl hr).iteratedFDeriv (𝕜 := ℝ) n).self_of_nhds,
    norm_iteratedFDeriv_eq_norm_iteratedDeriv]
  exact hb B hB M D hM hD n (hjet z hz)

end PhasePrototype
#print axioms PhasePrototype.phase_decay
