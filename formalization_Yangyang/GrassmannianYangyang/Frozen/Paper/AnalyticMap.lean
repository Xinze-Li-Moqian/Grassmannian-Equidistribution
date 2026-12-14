module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.ChangeOfVariables
import GrassmannianYangyang.Provider.Paper.AnalyticMap

@[expose] public noncomputable section

open Set TopologicalSpace Distribution MeasureTheory
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open GrassmannianEquidistribution.Microlocal
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} (u : 𝓓'(Ω, ℂ))

/-- GE-S2-WF-map. Pullback on a pair of local diffeomorphism charts. -/
theorem analyticMap :
    ∀ (U Ω' : Opens E) (w : 𝓓'(Ω', ℂ)) (e : OpenPartialHomeomorph E E)
      (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source) (hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target)
      (hs : (U : Set E) ⊆ e.source) (hm : MapsTo e U Ω'), U ≤ Ω →
      (restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w →
      ∀ p ξ : E, p ∈ U → AnalyticAt ℝ e p → AnalyticAt ℝ e.symm (e p) →
        ((p, ξ) ∈ analyticWaveFront u ↔
          (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ analyticWaveFront w) :=
  Provider.analyticMap u

end GrassmannianYangyang
