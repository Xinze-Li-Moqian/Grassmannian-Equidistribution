module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianEquidistribution.Paper.Section01.Theorem_1_1.Density

public noncomputable section

open MeasureTheory Module Set
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Full support of the line law makes the lifts of the given sequence dense. -/
theorem denseLineLifts
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {g : SmoothMetric B M} {γ : ℕ → MarkedOrbit g}
    (h : ProjectedEquidistributed γ (lineProjection g) (lineProbability g)) :
    Dense (⋃ j : ℕ, lineProjection g '' (geodesicFlow g).orbit (γ j).point) := by
  letI : Measure.IsOpenPosMeasure (lineProbability g : Measure (TangentLines g)) :=
    g.grassmannian_open_pos
  exact GrassmannianEquidistribution.ProjectedEquidistributed.dense h

end GrassmannianYangyang.Provider
