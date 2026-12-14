module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Dynamics.Flow.Saddle
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.StableChart

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
open GrassmannianEquidistribution (FlowCoordinates Approaches trappedStable)
local notation "Plane" => ℝ × ℝ

/-- GE-S3-stable. Straightened local analytic saddle chart. -/
theorem stableChart
    (ha : g.IsAnalytic) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period) :
    ∃ e : FlowCoordinates (geodesicFlow g) a.point Plane,
      g.ReturnChart a.period e ∧ AnalyticAt ℝ (e.poincare a.period) 0 ∧
      ContMDiffAt 𝓘(ℝ,Plane) (𝓘(ℝ,B)).tangent ω (fun x ↦ (e.slice x).val) 0 ∧
      ∃ r : ℝ, 0 < r ∧ ∀ᶠ x in 𝓝 (0:Plane), x ∈ trappedStable (e.poincare a.period) r ↔ x.2 = 0 :=
  Provider.stableChart g ha a hh

end GrassmannianYangyang
