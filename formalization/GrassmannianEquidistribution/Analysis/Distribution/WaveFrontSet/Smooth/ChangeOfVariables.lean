module

public import TauCeti.Analysis.Distribution.WaveFrontSet.ChangeOfVariables

/-!
# Smooth wave front sets under local pullback
-/

public section

open Set TopologicalSpace MeasureTheory
open scoped Distributions RealInnerProductSpace InnerProduct

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

section Pullback

variable [FiniteDimensional ℝ E] {U Ω Ω' : Opens E} {u : 𝓓'(Ω, ℂ)} {w : 𝓓'(Ω', ℂ)}
  {f : OpenPartialHomeomorph E E} {hf : ContDiffOn ℝ (⊤ : ℕ∞) f f.source}
  {hi : ContDiffOn ℝ (⊤ : ℕ∞) f.symm f.target} {hs : (U : Set E) ⊆ f.source}
  {hm : MapsTo f U Ω'} {p ξ : E}

/-- A local identity u = f* w transports the smooth wave front covector by
the transpose of the derivative of the inverse. Both directions hold. -/
theorem mem_waveFrontSet_iff_of_pullback (hU : U ≤ Ω) (hp : p ∈ U)
    (he : (Distribution.restrictCLM u : 𝓓'(U, ℂ)) =
      Distribution.compCLMOfOpenPartialHomeomorph f hf hi hs hm w) :
    (p, ξ) ∈ u.waveFrontSet ↔ (f p, ((fderiv ℝ f.symm (f p))†) ξ) ∈ w.waveFrontSet := by
  have h := congrArg Distribution.waveFrontSet he
  rw [Distribution.waveFrontSet_restrictCLM hU,
    Distribution.waveFrontSet_compCLMOfOpenPartialHomeomorph] at h
  have h' := Set.ext_iff.mp h (p, ξ)
  rw [f.mem_covectorPullback_iff hf hi hs] at h'
  simpa [hp] using h'

end Pullback

end GrassmannianEquidistribution.Microlocal
