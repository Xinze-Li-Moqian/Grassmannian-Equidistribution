module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.OrientationCover.Cover
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Dynamics.PoincareMap.Homoclinic
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Proof
import Grassmannian.Geometry.OrientationCover.DoubleCover

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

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
open scoped Grassmannian.OrientationLift

/-- Apply analytic rigidity on the oriented base or on its prescribed orientation cover. -/
theorem descendUniqueness
    [IsManifold IB ω M] (ha : g.IsAnalytic) (b : ℝ → ℝ) (hb : ContDiff ℝ ∞ b)
    (hc : HasCompactSupport b)
    (hm : (Orientable IB M ∧ (∃ a : MarkedOrbit g, g.HyperbolicReturn a.point a.period ∧
          Grassmannian.SmoothMetric.normalIndex g a.point b < 0 ∧ g.HasTransverseHomoclinic a.point)) ∨
      (¬ Orientable IB M ∧
        (∃ a : MarkedOrbit ((orientationCover g).2.2.1),
          ((orientationCover g).2.2.1).HyperbolicReturn a.point a.period ∧
          Grassmannian.SmoothMetric.normalIndex ((orientationCover g).2.2.1) a.point b < 0 ∧
          ((orientationCover g).2.2.1).HasTransverseHomoclinic a.point))) :
    admissible g = {liouville g} := by
  rcases hm with ⟨horient, a, hmark⟩ | ⟨hnonorient, a, hmark⟩
  · obtain ⟨o⟩ : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact horient.nonempty_orientation
    exact _root_.Grassmannian.Surfaces.analyticRigidity g ha o a b hb hc hmark
  · let : ConnectedSpace (TauCeti.Manifold.OrientationCover IB M) :=
      Grassmannian.OrientationLift.connected hnonorient
    apply (_root_.Grassmannian.Surfaces.orientationDoubleCover g).2.2.2.2
    exact _root_.Grassmannian.Surfaces.analyticRigidity (orientationCover g).2.2.1 ha.lift
      (Grassmannian.OrientationLift.canonical B M) a b hb hc hmark

end Grassmannian.Surfaces
