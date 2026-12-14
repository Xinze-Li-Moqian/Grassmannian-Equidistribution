module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
import GrassmannianYangyang.Provider.Paper.AnalyticLocal

@[expose] public noncomputable section

open Set TopologicalSpace Distribution MeasureTheory
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open GrassmannianEquidistribution.Microlocal
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} (u : 𝓓'(Ω, ℂ))

/-- GE-S2-WF-local. Local criterion and analytic representative. -/
theorem analyticLocal [MeasurableSpace E] [BorelSpace E] :
    (∀ p ξ : E, p ∈ Ω → ξ ≠ 0 →
      ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ)) ∧
    ∀ p : E, p ∈ Ω → (∀ ξ : E, (p, ξ) ∉ analyticWaveFront u) →
      HasAnalyticRepresentative u p :=
  Provider.analyticLocal u

end GrassmannianYangyang
