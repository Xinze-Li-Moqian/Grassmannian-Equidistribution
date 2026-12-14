module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier

@[expose] public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Kupka–Smale condition for the unit-speed geodesic flow of `g` (`sec:dynamics`):
nonresonance (no root-of-unity Floquet multiplier at any marked periodic orbit)
and transverse intersection of all weak stable and unstable immersed branches
for every ordered pair of hyperbolic periodic orbits (including the diagonal).
Reuses `GrassmannianEquidistribution.SmoothMetric.KupkaSmale` and publicly
re-exports `SimpleReturns`, `Nonresonant`, `TransverseIntersections`,
`transverse`, and `HasTransverseHomoclinic`. All orbit clauses quantify over
genuine `MarkedOrbit g` periods (advisory A2); non-vacuity of the universal
multiplier clauses on surfaces uses `finrank ℝ B = 2` and a return chart
(advisory A1). -/
abbrev KupkaSmale
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Prop :=
  g.KupkaSmale

end GrassmannianYangyang
