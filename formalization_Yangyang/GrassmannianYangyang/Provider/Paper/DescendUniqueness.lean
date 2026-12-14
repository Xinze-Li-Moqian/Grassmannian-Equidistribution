module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Homoclinic
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Frozen.Paper.AnalyticRigidity
import GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)
open TauCeti
open scoped GrassmannianEquidistribution.OrientationLift

/-- Apply analytic rigidity on the oriented base or on its prescribed orientation cover. -/
theorem descendUniqueness
    [IsManifold IB ω M] (ha : g.IsAnalytic) (b : ℝ → ℝ) (hb : ContDiff ℝ ∞ b)
    (hc : HasCompactSupport b)
    (hm : (Orientable IB M ∧ (∃ a : MarkedOrbit g, g.HyperbolicReturn a.point a.period ∧
          normalIndex g a.point b < 0 ∧ g.HasTransverseHomoclinic a.point)) ∨
      (¬ Orientable IB M ∧
        (∃ a : MarkedOrbit ((orientationCover g).2.2.1),
          ((orientationCover g).2.2.1).HyperbolicReturn a.point a.period ∧
          normalIndex ((orientationCover g).2.2.1) a.point b < 0 ∧
          ((orientationCover g).2.2.1).HasTransverseHomoclinic a.point))) :
    admissible g = {liouville g} := by
  rcases hm with ⟨horient, a, hmark⟩ | ⟨hnonorient, a, hmark⟩
  · obtain ⟨o⟩ : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact horient.nonempty_orientation
    exact _root_.GrassmannianYangyang.analyticRigidity g ha o a b hb hc hmark
  · let : ConnectedSpace (TauCeti.Manifold.OrientationCover IB M) :=
      GrassmannianEquidistribution.OrientationLift.connected hnonorient
    apply (_root_.GrassmannianYangyang.orientationDoubleCover g).2.2.2.2
    exact _root_.GrassmannianYangyang.analyticRigidity (orientationCover g).2.2.1 ha.lift
      (GrassmannianEquidistribution.OrientationLift.canonical B M) a b hb hc hmark

end GrassmannianYangyang.Provider
