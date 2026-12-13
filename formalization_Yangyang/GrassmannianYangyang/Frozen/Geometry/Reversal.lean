module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Negation in the tangent fibre.
Reuses `GrassmannianEquidistribution.SmoothMetric.reverse`. -/
abbrev reversal
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : C(UnitSphere g, UnitSphere g) :=
  g.reverse

end GrassmannianYangyang
