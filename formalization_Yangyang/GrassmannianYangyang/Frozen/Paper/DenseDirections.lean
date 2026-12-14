module

public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
import GrassmannianYangyang.Provider.Paper.DenseDirections

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle 𝓘(ℝ,B) M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M


/-- GE-S1-directions. Reverse the other unit vector over a periodic line. -/
theorem denseDirections
    (h : Dense (lineProjection g '' {z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z})) : Dense ({z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z}) :=
  Provider.denseDirections g h

end GrassmannianYangyang
