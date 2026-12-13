module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- The footpoint of a unit tangent vector.
Reuses `GrassmannianEquidistribution.SmoothMetric.base`. -/
abbrev baseProjection
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : C(UnitSphere g, M) :=
  g.base

end GrassmannianYangyang
