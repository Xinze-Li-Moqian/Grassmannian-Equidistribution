module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open MeasureTheory
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Finite Riemannian area from the metric density.
Reuses `GrassmannianEquidistribution.SmoothMetric.area`. -/
abbrev area
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) : FiniteMeasure M :=
  g.area

end GrassmannianYangyang
