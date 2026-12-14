module

public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.OrbitPersistence

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 5, reference edition lines 211–214, persistence in weak neighborhoods.
Adapted from GrassmannianEquidistribution’s `theorem14_of_selection`. -/
theorem orbitPersistence
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (r : SmoothMetric B M) :
    ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
      ∀ a : MarkedOrbit g.val, ∀ U : Set (ProbabilityMeasure (UnitSphere r)),
        U ∈ 𝓝 (referenceOrbit r g.val a) →
          ∀ᶠ h : interior {k : SmoothMetric B M | NoConjugatePoints k} in 𝓝 g,
            ∃ b : MarkedOrbit h.val, referenceOrbit r h.val b ∈ U :=
  Provider.orbitPersistence r

end GrassmannianYangyang
