module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Twist
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Topology
public import Mathlib.Topology.Baire.Lemmas

/-! # Theorem 2.11 (`thm:generic-dynamics`), the smooth endpoint of Contreras C(i)

Use the definition of the very same set in §3. The twist jet is expressed
in the coordinates of (4) and transversality uses the immersed branches
of the weak stable and unstable manifolds. No local accumulation, orbit
with a negative index test, or genericity upstairs is part of this input.
-/

@[expose] public section

open Bundle Set TauCeti Filter TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

variable (B M) in
def External.Contreras : Prop :=
  Module.finrank ℝ B = 2 → ∀ᶠ g in residual (SmoothMetric B M),
    g.GenericJets ∧ g.TransverseIntersections

end GrassmannianEquidistribution
