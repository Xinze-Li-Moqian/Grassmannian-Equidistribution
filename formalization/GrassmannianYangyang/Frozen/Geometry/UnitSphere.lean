module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- The actual unit tangent bundle of g.
Reuses `GrassmannianEquidistribution.SmoothMetric.Sphere`. -/
abbrev UnitSphere
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : Type (max u v) :=
  g.Sphere

end GrassmannianYangyang
