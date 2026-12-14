module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Basic

@[expose] public noncomputable section

open TopologicalSpace
open scoped Distributions
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E}

/-- The punctured analytic wavefront in a real chart by the bounded Fourier sequence criterion. -/
def analyticWaveFront (u : 𝓓'(Ω, ℂ)) : Set (E × E) :=
  GrassmannianEquidistribution.Microlocal.chartAnalyticWaveFrontSet u

end GrassmannianYangyang
