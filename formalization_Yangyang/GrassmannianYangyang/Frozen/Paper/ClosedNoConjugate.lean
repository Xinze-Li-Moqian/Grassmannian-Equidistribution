module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Provider.Paper.ClosedNoConjugate

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Section 2, lines 90–97, closedness of the no-conjugate-points locus.
Adapted from GrassmannianEquidistribution’s `SmoothMetric.isClosed_noConjugatePoints`. -/
theorem closedNoConjugate
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    IsClosed {g : SmoothMetric B M | NoConjugatePoints g} := Provider.closedNoConjugate

end GrassmannianYangyang
