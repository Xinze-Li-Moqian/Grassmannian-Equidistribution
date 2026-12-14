module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianYangyang.Provider.Paper.PrimitiveSymmetrization

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
local notation "m₀" => (liouville g : Measure (UnitSphere g))

/-- GE-S5-primitive. Symmetrization forgets parametrization and iteration. -/
theorem primitiveSymmetrization
    (a : MarkedOrbit g) :
    symmetrizedOrbit (reversal g) a = symmetrizedOrbit (reversal g) a.primitive ∧
    Measure.MutuallySingular (symmetrizedOrbit (reversal g) a : Measure S) m₀ ∧
    ∀ b : MarkedOrbit g, b.point ∈ (Φ).orbit a.point ∨ b.point ∈ (Φ).orbit (reversal g a.point) →
      symmetrizedOrbit (reversal g) b = symmetrizedOrbit (reversal g) a :=
  Provider.primitiveSymmetrization g a

end GrassmannianYangyang
