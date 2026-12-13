module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Angular
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Smooth.ChangeOfVariables

/-!
# Smooth wave front exclusion for positive angular modes
-/

public section

open Set TopologicalSpace MeasureTheory
open scoped Distributions RealInnerProductSpace InnerProduct

namespace GrassmannianEquidistribution.Microlocal

section

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] {Ω : Opens E}

variable {u : 𝓓'(Ω, ℂ)} {e : (B × ℝ) ≃L[ℝ] E} {a : ℕ → B → ℂ}

/-- For the smooth wave front set the one-sided conclusion so far is non-strict.
Strict positivity also needs information along a bicharacteristic. -/
theorem HasPositiveAngularExpansion.nonneg_of_mem_waveFrontSet [FiniteDimensional ℝ E]
    (hu : HasPositiveAngularExpansion u e a) {p ξ : E} (hw : (p, ξ) ∈ u.waveFrontSet) :
    0 ≤ ⟪e (0, 1), ξ⟫ :=
  le_of_not_gt fun h ↦ (hu.negative_frequency (Distribution.mem_waveFrontSet_iff.mp hw).1 h).2 hw

end

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

section Pullback

variable [FiniteDimensional ℝ E] {U Ω Ω' : Opens E} {u : 𝓓'(Ω, ℂ)} {w : 𝓓'(Ω', ℂ)}
  {f : OpenPartialHomeomorph E E} {hf : ContDiffOn ℝ (⊤ : ℕ∞) f f.source}
  {hi : ContDiffOn ℝ (⊤ : ℕ∞) f.symm f.target} {hs : (U : Set E) ⊆ f.source}
  {hm : MapsTo f U Ω'} {p ξ : E}

/-- Application to the positive angular expansion at the target of the
coordinate change. In particular the map f can be a local time map. -/
theorem nonneg_of_smooth_pullback {B : Type*}
    [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [MeasurableSpace B] [BorelSpace B] {e : (B × ℝ) ≃L[ℝ] E} {a : ℕ → B → ℂ}
    (hw : HasPositiveAngularExpansion w e a) (hU : U ≤ Ω) (hp : p ∈ U)
    (he : (Distribution.restrictCLM u : 𝓓'(U, ℂ)) =
      Distribution.compCLMOfOpenPartialHomeomorph f hf hi hs hm w)
    (h : (p, ξ) ∈ u.waveFrontSet) :
    0 ≤ ⟪e (0, 1), ((fderiv ℝ f.symm (f p))†) ξ⟫ :=
  hw.nonneg_of_mem_waveFrontSet ((mem_waveFrontSet_iff_of_pullback hU hp he).mp h)

end Pullback

end GrassmannianEquidistribution.Microlocal
