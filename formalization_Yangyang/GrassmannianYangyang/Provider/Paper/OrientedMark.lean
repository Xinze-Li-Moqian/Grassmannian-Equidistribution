module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Frozen.Paper.LiftingPeriodicOrbits
import GrassmannianYangyang.Frozen.Paper.HomoclinicTransversality
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open TauCeti
open GrassmannianEquidistribution.OrientationLift
open scoped GrassmannianEquidistribution.OrientationLift
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "G" => SmoothMetric B M

/-- The tested mark has a transverse homoclinic orbit on its designated oriented surface. -/
theorem orientedMark
    (hk : KupkaSmale g) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period)
    (b : ℝ → ℝ) (_hs : ContDiff ℝ ∞ b) (_hc : HasCompactSupport b)
    (hn : normalIndex g a.point b < 0) :
    (Orientable IB M ∧ g.HyperbolicReturn a.point a.period ∧
        normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) ∨ (¬ Orientable IB M ∧
      ∃ c : MarkedOrbit (orientationCover g).2.2.1,
        (orientationCover g).2.2.2.1 c.point = a.point ∧
        ((orientationCover g).2.2.1).HyperbolicReturn c.point c.period ∧
        normalIndex ((orientationCover g).2.2.1) c.point b < 0 ∧
        ((orientationCover g).2.2.1).HasTransverseHomoclinic c.point) := by
  by_cases ho : Orientable IB M
  · obtain ⟨o⟩ : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact Or.inl ⟨ho, hh, hn, _root_.GrassmannianYangyang.homoclinicTransversality o g hk a hh⟩
  · let : ConnectedSpace (TauCeti.Manifold.OrientationCover IB M) :=
      GrassmannianEquidistribution.OrientationLift.connected ho
    have hlift := _root_.GrassmannianYangyang.liftingPeriodicOrbits g
    have hKS := hlift.1 hk
    obtain ⟨p, hp⟩ := (GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted g).surjective
      a.point
    obtain ⟨c, hpoint, _, hhyper⟩ := hlift.2.2.1 a hh p hp
    have hcproj : (orientationCover g).2.2.2.1 c.point = a.point :=
      (congrArg ((orientationCover g).2.2.2.1) hpoint).trans hp
    have hIndex : normalIndex ((orientationCover g).2.2.1) c.point b =
        normalIndex g ((orientationCover g).2.2.2.1 c.point) b := by
      have hcurvature (x : TauCeti.Manifold.OrientationCover IB M) :
          (metric g).scalarCurvature x = g.scalarCurvature (projection B M x) :=
        g.scalarCurvature_pullback_of_isInvertible TauCeti.Manifold.OrientationCover.contMDiff_proj
          (invertible B M) x
      unfold normalIndex
      apply integral_congr_ae
      filter_upwards with t
      change (deriv b t) ^ 2 - (metric g).scalarCurvature
          ((metric g).base ((metric g).flow t c.point)) / 2 * b t ^ 2 =
        (deriv b t) ^ 2 -
          g.scalarCurvature (g.base (g.flow t (sphereProjection g c.point))) / 2 * b t ^ 2
      rw [← sphereProjection_flow, hcurvature]
      rfl
    have hneg : normalIndex ((orientationCover g).2.2.1) c.point b < 0 := by
      rwa [hIndex, hcproj]
    exact Or.inr ⟨ho, c, hcproj, hhyper, hneg,
      _root_.GrassmannianYangyang.homoclinicTransversality
        (GrassmannianEquidistribution.OrientationLift.canonical B M)
        (orientationCover g).2.2.1 hKS c hhyper⟩

end GrassmannianYangyang.Provider
