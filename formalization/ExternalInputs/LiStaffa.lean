module

public import GrassmannianEquidistribution.Paper.External.LiStaffa

/-!
# Literature input only

X. Li and B. Staffa, arXiv:2205.13694v3 (19 July 2023), Theorem 1.1,
pp. 1–2. We use the closed connected surface case, with no orientation
assumption. Each arclength circle is written on its periodic real cover.
The tests in the cited theorem are smooth.
-/

@[expose] public section

open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M]

variable (B M) in
theorem liStaffa : External.LiStaffa B M := by sorry

end ExternalInputs

