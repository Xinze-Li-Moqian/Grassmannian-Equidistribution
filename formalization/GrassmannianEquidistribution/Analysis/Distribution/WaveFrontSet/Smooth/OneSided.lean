module

public import TauCeti.Analysis.Distribution.WaveFrontSet.SingularSupport

/-!
# One-sided frequencies and singular support

If a distribution has no pair of opposite singular frequencies at a point,
its singularities there cannot disappear upon adding its complex conjugate.
The one-sided hypothesis is an input, not a formalization of BLP.
-/

public section

open TopologicalSpace
open scoped Distributions

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] {Ω : Opens E} {u : 𝓓'(Ω, ℂ)}

/-- A frequency in WF(u) which is absent from WF(conj u) persists in twice the real part. -/
theorem mem_waveFrontSet_add_conj {x ξ : E} (h : (x, ξ) ∈ u.waveFrontSet)
    (hneg : (x, -ξ) ∉ u.waveFrontSet) :
    (x, ξ) ∈ (u + Distribution.mapCLM Complex.conjCLE.toContinuousLinearMap u).waveFrontSet := by
  let w := Distribution.mapCLM Complex.conjCLE.toContinuousLinearMap u
  have hw : (x, ξ) ∉ w.waveFrontSet := by
    rw [show w.waveFrontSet = _ from Distribution.waveFrontSet_conj u]
    exact hneg
  have hdiff : (x, ξ) ∈ ((u + w) - w).waveFrontSet := by rwa [add_sub_cancel_right]
  exact (Distribution.waveFrontSet_sub_subset (u + w) w hdiff).resolve_right hw

/-- Locally, if all singular frequencies at x pair positively with V,
smoothness of the real part at x forces smoothness of the distribution there. -/
theorem notMem_singularSupport_of_oneSided [MeasurableSpace E] [BorelSpace E]
    {x V : E} (hpos : ∀ ξ, (x, ξ) ∈ u.waveFrontSet → 0 < inner ℝ V ξ)
    (hreal : x ∉ (u + Distribution.mapCLM Complex.conjCLE.toContinuousLinearMap u).singularSupport) :
    x ∉ u.singularSupport := by
  rw [← Distribution.fst_image_waveFrontSet] at hreal ⊢
  rintro ⟨⟨y, ξ⟩, h, rfl⟩
  refine hreal ⟨(y, ξ), mem_waveFrontSet_add_conj h ?_, rfl⟩
  intro hneg
  have hn := hpos (-ξ) hneg
  rw [inner_neg_right] at hn
  exact (neg_neg_of_pos (hpos ξ h)).not_gt hn

end GrassmannianEquidistribution
