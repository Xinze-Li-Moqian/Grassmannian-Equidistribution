module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- The complete unit-speed geodesic flow.
Reuses `GrassmannianEquidistribution.SmoothMetric.flow`. -/
abbrev geodesicFlow
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Flow ℝ (UnitSphere g) :=
  g.flow

end GrassmannianYangyang
