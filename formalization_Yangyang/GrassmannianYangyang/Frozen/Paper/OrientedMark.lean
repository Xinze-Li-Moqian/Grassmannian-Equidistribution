module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.OrientedMark

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open TauCeti
open scoped GrassmannianEquidistribution.OrientationLift
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "G" => SmoothMetric B M

/-- GE-S3-mark. The tested witness on the designated oriented surface. -/
theorem orientedMark
    (hk : KupkaSmale g) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period)
    (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hn : normalIndex g a.point b < 0) :
    (Orientable IB M ∧ g.HyperbolicReturn a.point a.period ∧
        normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) ∨ (¬ Orientable IB M ∧
      ∃ c : MarkedOrbit (orientationCover g).2.2.1,
        (orientationCover g).2.2.2.1 c.point = a.point ∧
        ((orientationCover g).2.2.1).HyperbolicReturn c.point c.period ∧
        normalIndex ((orientationCover g).2.2.1) c.point b < 0 ∧
        ((orientationCover g).2.2.1).HasTransverseHomoclinic c.point) :=
  Provider.orientedMark g hk a hh b hs hc hn

end GrassmannianYangyang
