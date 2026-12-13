module

public import GrassmannianEquidistribution.Paper.External.MorseIndex

/-!
# The finite-segment index theorem

G. P. Paternain, M. Salo and G. Uhlmann, *Geometric Inverse Problems:
With Emphasis on Two Dimensions*, author PDF (2022),
https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf ,
Definition 3.7.14, p. 97, and Theorem 3.7.18, pp. 99–100.
Only the sign of Ind on the two-component Dirichlet space is used.
In a parallel orthonormal frame the covariant derivative takes ordinary
component derivatives. The sign counts conjugate times strictly before
the right endpoint. Ind₀ is not used.
-/

@[expose] public section

open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]

variable (B M) in
theorem morseIndex : External.MorseIndex B M := by sorry

end ExternalInputs
