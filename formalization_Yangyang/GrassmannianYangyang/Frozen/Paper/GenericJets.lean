module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Twist
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier

@[expose] public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Generic return 3-jet conditions of Contreras Theorem C(i) on a surface
(`thm:generic-dynamics`): simple multipliers for every marked periodic orbit
and all positive iterates, and at every elliptic return both order-four
nonresonance (`z ^ k ≠ 1` for `1 ≤ k ≤ 4`) and a nonzero cubic Birkhoff twist
coefficient in a smooth area-preserving transverse disk chart. Reuses
`GrassmannianEquidistribution.SmoothMetric.GenericJets` and publicly re-exports
`SymplecticDiskReturn` and `TwistJet`. Quantifies over genuine `MarkedOrbit g`
trajectories (advisory A2); `SimpleReturns` supplies explicit multiplier
witnesses (advisory A1). -/
abbrev GenericJets
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Prop :=
  g.GenericJets

end GrassmannianYangyang
