module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Complex Floquet multiplier of the transverse Poincaré return map of the
unit-speed geodesic flow of `g` at `(p, T)` (`sec:dynamics`). Reuses
`GrassmannianEquidistribution.SmoothMetric.HasMultiplier`; companion predicates
`ReturnChart`, `NondegenerateReturn`, `HyperbolicReturn`, `IrrationalElliptic`,
and `SaddleReturn` are re-exported transparently from `Multipliers`. -/
abbrev HasMultiplier
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (p : UnitSphere g) (T : ℝ) (z : ℂ) : Prop :=
  g.HasMultiplier p T z

end GrassmannianYangyang
