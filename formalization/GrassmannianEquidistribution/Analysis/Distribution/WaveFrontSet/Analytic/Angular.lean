module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Basic
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Angular

/-!
# Analytic wave front exclusion for positive angular modes
-/

public section

open Set TopologicalSpace MeasureTheory
open scoped Distributions Topology RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}
  [FiniteDimensional ℝ E]

/-- The one-sided bound in a single angular chart, with no
transport assumption. This uses the full sequence condition on distributions. -/
theorem HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [MeasurableSpace B] [BorelSpace B] {e : (B × ℝ) ≃L[ℝ] E} {a : ℕ → B → ℂ}
    (hu : HasPositiveAngularExpansion u e a) (hw : (p, ξ) ∈ chartAnalyticWaveFrontSet u) :
    0 ≤ ⟪e (0, 1), ξ⟫ :=
  le_of_not_gt fun h ↦ hw.2.2 ((hu.negative_frequency hw.1 h).1.isAnalyticDirection hw.1)

end GrassmannianEquidistribution.Microlocal
