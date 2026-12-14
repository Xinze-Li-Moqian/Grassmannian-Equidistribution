-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CommonCutoffs.lean (last changed d40ad8a472, sha256 54e5f82e9a4b9a5ebc5799ac9ba5ae35c6d74ba7d5e8a1925c688c2885fb10c4).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.Pullback
import TauCeti.Analysis.Normed.Module.Cone

/-!
# A common sequence of cutoffs for a regular fibre

Intersect the spatial neighborhoods first, use a single weighted cutoff
sequence, then take a finite maximum of the analytic constants. No bound
is obtained by interchanging an infinite supremum with a limit.
-/

public section

open Filter Metric Set TopologicalSpace Distribution
open scoped Distributions ContDiff Topology InnerProduct

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}

theorem IsAnalyticDirection.estimate (h : IsAnalyticDirection u p ξ) (hp : p ∈ Ω) :
    ∃ W ∈ 𝓝 p, ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧
      (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
      ∀ s : CutoffSequence Ω p, (s.K : Set E) ⊆ W → s.Weighted →
      ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
        (1 + ‖η‖) ^ N * ‖u.localFourier (s.φ N) η‖ ≤ C * (C * N) ^ N := by
  let e := OpenPartialHomeomorph.refl E
  have he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source := contDiff_id.contDiffOn
  have hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target := contDiff_id.contDiffOn
  have hm : MapsTo e Ω Ω := fun _ hx ↦ hx
  have h' : IsAnalyticDirection u (e p) (((fderiv ℝ e.symm (e p))†) ξ) := by
    change IsAnalyticDirection u p (((fderiv ℝ id p)†) ξ)
    simpa using h
  have hh := h'.pullback_estimate he hi (subset_univ _) hm hp (show AnalyticAt ℝ e p from
    analyticAt_id)
  erw [compCLMOfOpenPartialHomeomorph_refl, restrictCLM_self] at hh
  exact hh

theorem exists_common_cutoffs (hp : p ∈ Ω) (h : ∀ ξ, (p, ξ) ∉ chartAnalyticWaveFrontSet u)
    {U : Set E} (hU : U ∈ 𝓝 p) :
    ∃ s : CutoffSequence Ω p, (s.K : Set E) ⊆ U ∧ ∃ D : ℝ, 1 ≤ D ∧
      ∀ N : ℕ, 1 ≤ N → ∀ η : E,
        (1 + ‖η‖) ^ N * ‖u.localFourier (s.φ N) η‖ ≤ D * (D * N) ^ N := by
  classical
  have hdir (ξ : sphere (0 : E) 1) : IsAnalyticDirection u p ξ :=
    by_contra fun hn ↦ h ξ ⟨hp, ne_zero_of_mem_unit_sphere ξ, hn⟩
  choose W hW Γ ho hξ hc he using fun ξ ↦ (hdir ξ).estimate hp
  obtain ⟨t, ht⟩ := TauCeti.exists_finset_compl_singleton_subset_biUnion ho hξ hc
  have htW : (⋂ ξ ∈ t, W ξ) ∈ 𝓝 p := (biInter_finset_mem t).mpr fun ξ _ ↦ hW ξ
  obtain ⟨s, hs, hw⟩ := exists_weighted_cutoffs hp (inter_mem hU htW)
  have hbound (ξ) (hξt : ξ ∈ t) := he ξ s
    (hs.trans (inter_subset_right.trans (biInter_subset_of_mem hξt))) hw
  choose! C hC hdec using hbound
  obtain ⟨m, A, hA, ha⟩ := exists_cutoffFourier_bound u s.subset
  obtain ⟨B, hB, hb⟩ := s.bounded m
  let D := max 1 (max (A * B) (∑ ξ ∈ t, C ξ))
  have hD : 1 ≤ D := le_max_left _ _
  have hD' := zero_le_one.trans hD
  refine ⟨s, hs.trans inter_subset_left, D, hD, fun N hN η ↦ ?_⟩
  by_cases hz : η = 0
  · subst η
    have h0 := ha (s.φ N) (s.support N) B hB (hb N) 0
    simp only [cutoffFourier, smul_zero, norm_zero, add_zero, one_pow, mul_one, one_mul] at h0 ⊢
    have hAB : A * B ≤ D := (le_max_left _ _).trans (le_max_right _ _)
    exact (h0.trans hAB).trans (le_mul_of_one_le_right hD'
      (one_le_pow₀ (one_le_mul_of_one_le_of_one_le hD (by exact_mod_cast hN))))
  obtain ⟨ξ, hξt, hη⟩ := mem_iUnion₂.mp (ht (show η ∈ ({0} : Set E)ᶜ from hz))
  have hCD : C ξ ≤ D := (Finset.single_le_sum (f := C) (fun i hi ↦ (hC i hi).le) hξt).trans
    ((le_max_right _ _).trans (le_max_right _ _))
  have hC' := (hC ξ hξt).le
  exact (hdec ξ hξt N hN η hη).trans (by gcongr)

end GrassmannianEquidistribution.Microlocal
