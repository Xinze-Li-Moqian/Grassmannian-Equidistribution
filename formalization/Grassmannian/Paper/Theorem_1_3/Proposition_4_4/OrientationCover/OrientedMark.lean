module

public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.OrientationCover.Cover
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.OrientationCover.LiftingPeriodicOrbits
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Homoclinics.Transversality
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open TauCeti
open Grassmannian.OrientationLift
open scoped Grassmannian.OrientationLift
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "G" => SmoothMetric B M

/-- The tested mark has a transverse homoclinic orbit on its designated oriented surface. -/
theorem orientedMark
    (hk : KupkaSmale g) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period)
    (b : ℝ → ℝ) (_hs : ContDiff ℝ ∞ b) (_hc : HasCompactSupport b)
    (hn : Grassmannian.SmoothMetric.normalIndex g a.point b < 0) :
    (Orientable IB M ∧ g.HyperbolicReturn a.point a.period ∧
        Grassmannian.SmoothMetric.normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) ∨ (¬ Orientable IB M ∧
      ∃ c : MarkedOrbit (orientationCover g).2.2.1,
        (orientationCover g).2.2.2.1 c.point = a.point ∧
        ((orientationCover g).2.2.1).HyperbolicReturn c.point c.period ∧
        Grassmannian.SmoothMetric.normalIndex ((orientationCover g).2.2.1) c.point b < 0 ∧
        ((orientationCover g).2.2.1).HasTransverseHomoclinic c.point) := by
  by_cases ho : Orientable IB M
  · obtain ⟨o⟩ : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact Or.inl ⟨ho, hh, hn, _root_.Grassmannian.Surfaces.homoclinicTransversality o g hk a hh⟩
  · let : ConnectedSpace (TauCeti.Manifold.OrientationCover IB M) :=
      Grassmannian.OrientationLift.connected ho
    have hlift := _root_.Grassmannian.Surfaces.liftingPeriodicOrbits g
    have hKS := hlift.1 hk
    obtain ⟨p, hp⟩ := (Grassmannian.OrientationLift.sphereTwoSheeted g).surjective
      a.point
    obtain ⟨c, hpoint, _, hhyper⟩ := hlift.2.2.1 a hh p hp
    have hcproj : (orientationCover g).2.2.2.1 c.point = a.point :=
      (congrArg ((orientationCover g).2.2.2.1) hpoint).trans hp
    have hIndex : Grassmannian.SmoothMetric.normalIndex ((orientationCover g).2.2.1) c.point b =
        Grassmannian.SmoothMetric.normalIndex g ((orientationCover g).2.2.2.1 c.point) b := by
      have hcurvature (x : TauCeti.Manifold.OrientationCover IB M) :
          (metric g).scalarCurvature x = g.scalarCurvature (projection B M x) :=
        g.scalarCurvature_pullback_of_isInvertible TauCeti.Manifold.OrientationCover.contMDiff_proj
          (invertible B M) x
      unfold Grassmannian.SmoothMetric.normalIndex
      apply integral_congr_ae
      filter_upwards with t
      change (deriv b t) ^ 2 - (metric g).scalarCurvature
          ((metric g).base ((metric g).flow t c.point)) / 2 * b t ^ 2 =
        (deriv b t) ^ 2 -
          g.scalarCurvature (g.base (g.flow t (sphereProjection g c.point))) / 2 * b t ^ 2
      rw [← sphereProjection_flow, hcurvature]
      rfl
    have hneg : Grassmannian.SmoothMetric.normalIndex ((orientationCover g).2.2.1) c.point b < 0 := by
      rwa [hIndex, hcproj]
    exact Or.inr ⟨ho, c, hcproj, hhyper, hneg,
      _root_.Grassmannian.Surfaces.homoclinicTransversality
        (Grassmannian.OrientationLift.canonical B M)
        (orientationCover g).2.2.1 hKS c hhyper⟩

end Grassmannian.Surfaces
