module

public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.Persistence

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti
open ContMDiffRiemannianMetric
open scoped GrassmannianEquidistribution.OrientationLift
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "G" => SmoothMetric B M

/-- Persistence of each designated mark with the same compact negative test under C² changes. -/
theorem persistence (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) :
    (Orientable IB M → ∀ a : MarkedOrbit g, (g.HyperbolicReturn a.point a.period ∧
        normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) →
      ∀ V : Set (UnitSphere g × ℝ), V ∈ 𝓝 (a.point,a.period) →
        ∀ᶠ h in @nhds G (chartCkTopology 2) g, ∃ c : MarkedOrbit h,
          h.HyperbolicReturn c.point c.period ∧
        normalIndex h c.point b < 0 ∧
        h.HasTransverseHomoclinic c.point ∧
          (radial h g c.point,c.period) ∈ V) ∧
    (¬ Orientable IB M → ∀ a : MarkedOrbit ((orientationCover g).2.2.1), (((orientationCover g).2.2.1).HyperbolicReturn a.point a.period ∧
        normalIndex ((orientationCover g).2.2.1) a.point b < 0 ∧
        ((orientationCover g).2.2.1).HasTransverseHomoclinic a.point) →
      ∀ V : Set (UnitSphere ((orientationCover g).2.2.1) × ℝ), V ∈ 𝓝 (a.point,a.period) →
        ∀ᶠ h in @nhds G (chartCkTopology 2) g, ∃ c : MarkedOrbit ((orientationCover h).2.2.1),
          ((orientationCover h).2.2.1).HyperbolicReturn c.point c.period ∧
        normalIndex ((orientationCover h).2.2.1) c.point b < 0 ∧
        ((orientationCover h).2.2.1).HasTransverseHomoclinic c.point ∧
          (radial ((orientationCover h).2.2.1) ((orientationCover g).2.2.1) c.point,c.period) ∈ V) :=
  Provider.persistence g b hs hc

end GrassmannianYangyang
