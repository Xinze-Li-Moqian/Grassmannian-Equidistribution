module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.AnalyticRigidity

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

/-- GE-P3.4. Analytic marked rigidity. -/
theorem analyticRigidity
    (ha : g.IsAnalytic) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
    (a : MarkedOrbit g) (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hm : g.HyperbolicReturn a.point a.period ∧
        normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) :
    admissible g = {liouville g} :=
  Provider.analyticRigidity g ha o a b hs hc hm

end GrassmannianYangyang
