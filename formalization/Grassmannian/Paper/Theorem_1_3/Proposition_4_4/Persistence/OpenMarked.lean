module

public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.OrientationCover.Cover
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Persistence.MarkedOrbits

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
open scoped Grassmannian.OrientationLift
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "G" => SmoothMetric B M

open Bundle ContMDiffRiemannianMetric

/-- Smooth openness of the designated marked locus follows from chart C² persistence. -/
theorem openMarked
    : IsOpen {h : G | ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧
      ((Orientable IB M ∧ ∃ a : MarkedOrbit h, h.HyperbolicReturn a.point a.period ∧
        Grassmannian.SmoothMetric.normalIndex h a.point b < 0 ∧
        h.HasTransverseHomoclinic a.point) ∨
      (¬ Orientable IB M ∧ ∃ a : MarkedOrbit ((orientationCover h).2.2.1),
        ((orientationCover h).2.2.1).HyperbolicReturn a.point a.period ∧
        Grassmannian.SmoothMetric.normalIndex ((orientationCover h).2.2.1) a.point b < 0 ∧
        ((orientationCover h).2.2.1).HasTransverseHomoclinic a.point))} := by
  refine isOpen_iff_mem_nhds.mpr ?_
  intro h hh
  rcases hh with ⟨b, hb, hc, hmark⟩
  have htop : chartCInftyTopology (I := IB) (M := M) ≤ chartCkTopology 2 :=
    antitone_chartCkTopology (by simp)
  obtain ⟨hbase, hcover⟩ := _root_.Grassmannian.Surfaces.persistence h b hb hc
  rcases hmark with ⟨ho, a, ha⟩ | ⟨ho, a, ha⟩
  · have hp := hbase ho a ha univ (univ_mem : Set.univ ∈ 𝓝 (a.point, a.period))
    filter_upwards [hp.filter_mono (nhds_mono htop)] with k hk
    obtain ⟨c, hhyper, hneg, hhom, _⟩ := hk
    exact ⟨b, hb, hc, Or.inl ⟨ho, c, hhyper, hneg, hhom⟩⟩
  · have hp := hcover ho a ha univ (univ_mem : Set.univ ∈ 𝓝 (a.point, a.period))
    filter_upwards [hp.filter_mono (nhds_mono htop)] with k hk
    obtain ⟨c, hhyper, hneg, hhom, _⟩ := hk
    exact ⟨b, hb, hc, Or.inr ⟨ho, c, hhyper, hneg, hhom⟩⟩

end Grassmannian.Surfaces
