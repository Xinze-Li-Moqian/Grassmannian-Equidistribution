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
import GrassmannianYangyang.Frozen.Paper.ClosedNoConjugate
import GrassmannianYangyang.Frozen.Paper.ConjugateMember
import GrassmannianYangyang.Frozen.Paper.GenericBase
import GrassmannianYangyang.Frozen.Paper.IndexCriterion
import GrassmannianYangyang.Frozen.Paper.SelectGenericJets
import GrassmannianYangyang.Frozen.Paper.SmoothBaire

@[expose] public noncomputable section

open Bundle.ContMDiffRiemannianMetric Filter MeasureTheory Module Set TauCeti TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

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
      ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex h a.point b < 0 ∧
      ∃ V : Set (UnitSphere h), V ∈ 𝓝 a.point ∧
        ∀ᶠ k in @nhds G (chartCkTopology 2) h, ∀ z : UnitSphere h, z ∈ V →
          normalIndex k (radial h k z) b < 0 := by
  let C : Set G := {h | NoConjugatePoints h}ᶜ
  let P : Set G := {h | ∃ γ : ℕ → MarkedOrbit h,
    ProjectedEquidistributed γ (baseProjection h) (areaProbability h)}
  let Q : Set G := {h | GenericJets h ∧ h.TransverseIntersections}
  let W : ℕ → Set G
    | 0 => P
    | 1 => Q
    | _ + 2 => univ
  have hW (n : ℕ) : W n ∈ residual G := by
    cases n with
    | zero => exact genericBase
    | succ n =>
      cases n with
      | zero => exact selectGenericJets
      | succ n => exact univ_mem
  obtain ⟨h, ⟨hhU, hhC⟩, hhW⟩ :=
    (smoothBaire (U ∩ C) (hu.inter _root_.GrassmannianYangyang.closedNoConjugate.isOpen_compl)
      hn W hW).2.2
  have hP : h ∈ P := mem_iInter.mp hhW 0
  have hQ : h ∈ Q := mem_iInter.mp hhW 1
  obtain ⟨γ, hγ⟩ := hP
  obtain ⟨n, hj⟩ := conjugateMember h γ hhC hγ
  let a := (γ n).primitive
  have hconj : HasConjugatePoints h (fun t ↦ baseProjection h (geodesicFlow h t a.point)) := by
    simpa only [a, Flow.PeriodicTrajectory.point_primitive] using hj
  have hindex := _root_.GrassmannianYangyang.indexCriterion (B := B) (M := M)
  obtain ⟨b, hb, hc, hi⟩ := (hindex.1 h a.point).mp hconj
  refine ⟨h, hhU, hhC, hQ.1, hQ.2, a, b, ?_, hb, hc, hi, ?_⟩
  · simp only [a, Flow.PeriodicTrajectory.period_primitive, Flow.PeriodicTrajectory.point_primitive]
  · let : TopologicalSpace G := chartCkTopology 2
    have hp := hindex.2.1 h a.point b hb hc hi
    obtain ⟨K, hK, V, hV, hKV⟩ := mem_nhds_prod_iff.mp hp
    refine ⟨V, hV, mem_of_superset hK ?_⟩
    intro k hk z hz
    exact hKV (a := (k, z)) ⟨hk, hz⟩

end GrassmannianYangyang.Provider
