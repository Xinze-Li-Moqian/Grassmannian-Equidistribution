module

public import Grassmannian.Analysis.Microlocal.Analytic.Basic

@[expose] public noncomputable section

open TopologicalSpace
open scoped Distributions
namespace Grassmannian.Surfaces

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E}

/-- The punctured analytic wavefront in a real chart by the bounded Fourier sequence criterion. -/
def analyticWaveFront (u : 𝓓'(Ω, ℂ)) : Set (E × E) :=
  Grassmannian.Microlocal.chartAnalyticWaveFrontSet u

end Grassmannian.Surfaces
