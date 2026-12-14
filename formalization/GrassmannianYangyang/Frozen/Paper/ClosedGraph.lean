module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.ClosedGraph

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`lem:closed-graph`), closedness of the reference admissible graph
in `SmoothMetric B M × ProbabilityMeasure (UnitSphere r)` and compactness of
every admissible fibre. -/
theorem admissibleClosedGraph
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (r : SmoothMetric B M) :
    IsClosed {p : SmoothMetric B M × ProbabilityMeasure (UnitSphere r) |
      p.2.map (radial r p.1) ∈ admissible p.1} ∧
    (∀ (g : SmoothMetric B M),
      IsCompact {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g}) ∧
    (∀ (g : SmoothMetric B M), IsCompact (admissible g)) := Provider.admissibleClosedGraph r

end GrassmannianYangyang
