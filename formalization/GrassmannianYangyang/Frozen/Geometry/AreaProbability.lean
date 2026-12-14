module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Riemannian area divided by total area.
Reuses `GrassmannianEquidistribution.SmoothMetric.areaProbability`. -/
abbrev areaProbability
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) : ProbabilityMeasure M :=
  g.areaProbability

end GrassmannianYangyang
