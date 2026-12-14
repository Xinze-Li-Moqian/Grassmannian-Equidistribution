module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.DenseLineLifts

public noncomputable section

open Module Set
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- The tangent-line lifts of the given cumulatively equidistributed sequence are dense
in the line bundle (§6, lines 42–45). -/
theorem denseLineLifts
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {g : SmoothMetric B M} {γ : ℕ → MarkedOrbit g}
    (h : ProjectedEquidistributed γ (lineProjection g) (lineProbability g)) :
    Dense (⋃ j : ℕ, lineProjection g '' (geodesicFlow g).orbit (γ j).point) :=
  Provider.denseLineLifts h

end GrassmannianYangyang
