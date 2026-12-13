module

public import GrassmannianEquidistribution.Paper.External.Liouville

/-!
# Liouville's theorem on oriented closed surfaces

G. P. Paternain, M. Salo and G. Uhlmann, *Geometric Inverse Problems:
With Emphasis on Two Dimensions*, author PDF (2022),
https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf ,
§3.6, pp. 85–87, invariance of dΣ immediately before Lemma 3.6.4.
Use the compact connected oriented case with empty boundary. The unit
circle has arclength dθ in every orthonormal frame.
-/

@[expose] public section

open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] [Fact (finrank ℝ B = 2)]

variable (B M) in
theorem liouville : External.Liouville B M := by sorry

end ExternalInputs
