module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
import GrassmannianYangyang.Provider.Paper.SelectPrimeMark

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
open Bundle TauCeti ContMDiffRiemannianMetric

/-- GE-S3-select. A prime witness with a fixed test stable in the chart C² topology. -/
theorem selectPrimeMark
    (U : Set G) (hu : IsOpen U) (hn : ∃ h : G, h ∈ U ∧ ¬ NoConjugatePoints h) :
    ∃ h : G, h ∈ U ∧ ¬ NoConjugatePoints h ∧ GenericJets h ∧ h.TransverseIntersections ∧
    ∃ (a : MarkedOrbit h) (b : ℝ → ℝ), a.period = (geodesicFlow h).minimalPeriod a.point ∧
      ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex h a.point b < 0 ∧
      ∃ V : Set (UnitSphere h), V ∈ 𝓝 a.point ∧
        ∀ᶠ k in @nhds G (chartCkTopology 2) h, ∀ z : UnitSphere h, z ∈ V →
          normalIndex k (radial h k z) b < 0 :=
  Provider.selectPrimeMark U hu hn

end GrassmannianYangyang
