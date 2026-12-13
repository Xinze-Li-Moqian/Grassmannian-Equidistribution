module

public import GrassmannianEquidistribution.Paper.External.StrohmaierWitten

/-!
# Analytic unique continuation

A. Strohmaier and E. Witten, Analytic states in quantum field theory on
curved spacetimes, arXiv:2302.02709v2, Proposition D.2, p. 36
(https://arxiv.org/pdf/2302.02709v2), DOI 10.1007/s00023-024-01419-0.
This is the connected-manifold clause for complex scalar distributions.
See Proposition B.2, p. 33 for the bounded-sequence convention.
The application in Proposition 3.4 separately checks connectedness,
the subtraction of the constant, and the exclusion of opposite covectors.
-/

@[expose] public section

open Bundle Set TauCeti
open scoped Manifold ContDiff

open GrassmannianEquidistribution
namespace ExternalInputs

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]
  [MeasurableSpace E] [BorelSpace E]

variable (E N) in
theorem strohmaierWitten : External.StrohmaierWitten E N := by sorry

end ExternalInputs

