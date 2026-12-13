module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.LiouvilleAdmissible

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`lem:closed-graph`), Liouville probability belongs to the admissible
fibre at every smooth metric on a closed connected surface, without orientability. -/
theorem liouvilleMemAdmissible
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M]
    (g : SmoothMetric B M) :
    liouville g ∈ admissible g :=
  Provider.liouvilleMemAdmissible g

end GrassmannianYangyang
