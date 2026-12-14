module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.GenericJets
import GrassmannianYangyang.Provider.Paper.NearbyHyperbolic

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
local notation "G" => SmoothMetric B M

/-- GE-S3-hyper. Hyperbolic approximation preserving the negative test. -/
theorem nearbyHyperbolic
    (hj : GenericJets g) (a : MarkedOrbit g) (b : ℝ → ℝ)
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hn : normalIndex g a.point b < 0)
    (U : Set (UnitSphere g)) (hu : U ∈ 𝓝 a.point) :
    ∃ c : MarkedOrbit g, c.point ∈ U ∧ g.HyperbolicReturn c.point c.period ∧ normalIndex g c.point b < 0 :=
  Provider.nearbyHyperbolic g hj a b hb hc hn U hu

end GrassmannianYangyang
