-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Subtraction.lean (last changed 7f9e95840c, sha256 a59357181417730713234dc854828425e371aab6eee346a0e5976a1ee484f663).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.CommonCutoffs

/-! # Subtracting distributions in a common analytic direction -/

@[expose] public section

open Filter Set TopologicalSpace Distribution
open scoped Distributions ContDiff Topology InnerProduct

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} {u v : 𝓓'(Ω, ℂ)} {p ξ : E}

/-- The two witnesses need not have the same cutoff or support. Localize
both on a smaller common neighborhood before subtracting. -/
theorem IsAnalyticDirection.sub (hu : IsAnalyticDirection u p ξ)
    (hv : IsAnalyticDirection v p ξ) (hp : p ∈ Ω) :
    IsAnalyticDirection (u - v) p ξ := by
  obtain ⟨W,hW,Γ,hΓ,hξ,hc,h⟩ := hu.estimate hp
  obtain ⟨V,hV,Δ,hΔ,hξ',hd,h'⟩ := hv.estimate hp
  obtain ⟨s,hs,hw⟩ := exists_weighted_cutoffs hp (inter_mem hW hV)
  obtain ⟨C,hC,h₁⟩ := h s (hs.trans inter_subset_left) hw
  obtain ⟨D,hD,h₂⟩ := h' s (hs.trans inter_subset_right) hw
  apply HasAnalyticCutoffs.isAnalyticDirection _ hp
  refine hasAnalyticCutoffs_of_localFourier s (hΓ.inter hΔ) ⟨hξ,hξ'⟩
    (fun t ht η hη ↦ ⟨hc t ht η hη.1,hd t ht η hη.2⟩) (add_pos hC hD) ?_
  intro n hn η hη
  rw [localFourier_sub]
  apply (mul_le_mul_of_nonneg_left (norm_sub_le ..) (by positivity :
    0 ≤ (1 + ‖η‖)^n)).trans
  rw [mul_add,add_mul]
  refine add_le_add ((h₁ n hn η hη.1).trans ?_) ((h₂ n hn η hη.2).trans ?_)
  · exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
      (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hD.le) (by positivity)) n) hC.le
  · exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
      (mul_le_mul_of_nonneg_right (le_add_of_nonneg_left hC.le) (by positivity)) n) hD.le

end GrassmannianEquidistribution.Microlocal

