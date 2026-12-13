module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Smooth metrics with the scoped all-orders chart topology.
Reuses `GrassmannianEquidistribution.SmoothMetric`. -/
abbrev SmoothMetric
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] : Type (max u v) :=
  GrassmannianEquidistribution.SmoothMetric B M

end GrassmannianYangyang
