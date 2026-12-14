module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Positive radial identification from g to the reference metric.
Reuses `GrassmannianEquidistribution.SmoothMetric.radial`. -/
abbrev radial
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) (r : SmoothMetric B M) : UnitSphere g ≃ₜ UnitSphere r :=
  g.radial r

end GrassmannianYangyang
