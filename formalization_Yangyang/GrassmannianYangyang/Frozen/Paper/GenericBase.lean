module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.GenericBase

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- GE-S1-generic. One simultaneous sequence per generic metric. -/
theorem genericBase
    : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ γ : ℕ → MarkedOrbit h,
      ProjectedEquidistributed γ (baseProjection h) (areaProbability h) :=
  Provider.genericBase

end GrassmannianYangyang
