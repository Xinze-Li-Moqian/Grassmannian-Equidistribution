module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticTransport
import GrassmannianYangyang.Provider.Paper.Characteristic

@[expose] public noncomputable section

open Set TopologicalSpace Distribution MeasureTheory
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open GrassmannianEquidistribution.Microlocal
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} (u : 𝓓'(Ω, ℂ))

/-- GE-S2-WF-X. Weak analytic transport in constant directions. -/
theorem characteristic :
    ∀ (X : E → E) (p ξ : E), SolvesAnalyticTransport u X →
      (p, ξ) ∈ analyticWaveFront u → ⟪X p, ξ⟫ = 0 :=
  Provider.characteristic u

end GrassmannianYangyang
