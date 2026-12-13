module

public import GrassmannianEquidistribution.Paper.External.ContrerasOliveira

/-!
# Homoclinic existence

G. Contreras and F. Oliveira, *Homoclinic orbits for geodesic flows
of surfaces*, https://arxiv.org/pdf/2205.14848v2 (7 January 2023),
p. 2, definitions of strong stable and unstable sets, Kupka–Smale,
and Theorem A. Published DOI 10.1007/s10884-024-10349-8.
We specialize to a smooth metric on a closed connected oriented surface.
We retain existence outside the orbit in the intersection of the two
unions of strong leaves, dropping the component and closure conclusions.
No perturbation, finite-regularity extension or genericity assertion is used.
-/

@[expose] public section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

open GrassmannianEquidistribution

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [Fact (Module.finrank ℝ B = 2)]

local notation "IB" => 𝓘(ℝ, B)

variable (B M) in
theorem contrerasOliveira : External.ContrerasOliveira B M := by sorry

end ExternalInputs

