module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.Dynamics.Hyperbolicity.GenericJets
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.Riemannian.Reference
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.Proof
import Grassmannian.Paper.Preliminaries.GenericBase
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.GenericMetrics.SelectGenericJets
import Grassmannian.Geometry.Riemannian.Topology

@[expose] public noncomputable section

open Bundle.ContMDiffRiemannianMetric Filter MeasureTheory Module Set TauCeti TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M

/-- A prime marked geodesic satisfies one negative test throughout a chart-C² rectangle. -/
theorem selectPrimeMark
    (U : Set G) (hu : IsOpen U) (hn : ∃ h : G, h ∈ U ∧ ¬ NoConjugatePoints h) :
    ∃ h : G, h ∈ U ∧ ¬ NoConjugatePoints h ∧ GenericJets h ∧ h.TransverseIntersections ∧
    ∃ (a : MarkedOrbit h) (b : ℝ → ℝ), a.period = (geodesicFlow h).minimalPeriod a.point ∧
      ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ Grassmannian.SmoothMetric.normalIndex h a.point b < 0 ∧
      ∃ V : Set (UnitSphere h), V ∈ 𝓝 a.point ∧
        ∀ᶠ k in @nhds G (chartCkTopology 2) h, ∀ z : UnitSphere h, z ∈ V →
          Grassmannian.SmoothMetric.normalIndex k (radial h k z) b < 0 := by
  have := Grassmannian.smoothMetric_baire B M
  have hd := dense_of_mem_residual (inter_mem (genericBase (B := B) (M := M))
    (selectGenericJets (B := B) (M := M)))
  obtain ⟨h, ⟨hhU, hhC⟩, ⟨γ, hγ⟩, hQ⟩ := hd.inter_open_nonempty
    (U ∩ {h : G | NoConjugatePoints h}ᶜ) (hu.inter closedNoConjugate.isOpen_compl) hn
  obtain ⟨n, hj⟩ := conjugateMember h γ hhC hγ
  let a := (γ n).primitive
  have hconj : HasConjugatePoints h (fun t ↦ baseProjection h (geodesicFlow h t a.point)) := by
    simpa only [a, Flow.PeriodicTrajectory.point_primitive] using hj
  have hindex := _root_.Grassmannian.Surfaces.indexCriterion (B := B) (M := M)
  obtain ⟨b, hb, hc, hi⟩ := (hindex.1 h a.point).mp hconj
  refine ⟨h, hhU, hhC, hQ.1, hQ.2, a, b, ?_, hb, hc, hi, ?_⟩
  · simp only [a, Flow.PeriodicTrajectory.period_primitive, Flow.PeriodicTrajectory.point_primitive]
  · let : TopologicalSpace G := chartCkTopology 2
    have hp := hindex.2.1 h a.point b hb hc hi
    obtain ⟨K, hK, V, hV, hKV⟩ := mem_nhds_prod_iff.mp hp
    refine ⟨V, hV, mem_of_superset hK ?_⟩
    intro k hk z hz
    exact hKV (a := (k, z)) ⟨hk, hz⟩

end Grassmannian.Surfaces
