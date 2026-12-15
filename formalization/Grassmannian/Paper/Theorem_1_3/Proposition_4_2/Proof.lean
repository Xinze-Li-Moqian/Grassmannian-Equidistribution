module

public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.PositivePart
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Saturation
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.StableChart
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Homoclinic
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Recovery
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Propagate
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ArcBridge
import Grassmannian.Analysis.Fourier.ArcMoments
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible

/-! # Rigidity from a negative index test and a transverse homoclinic -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped Grassmannian.SmoothMetric
open Grassmannian Grassmannian.Surface
open Grassmannian.Microlocal

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "Plane" => ℝ × ℝ
local notation "Φ" => geodesicFlow g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "IB" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "RA" => IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)
local notation "RS" => IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)
local notation "D" => (S → ℂ) → ℂ

private theorem analytic_on_slice {u : D} {W : Set S} {F : S → ℂ} {p : S}
    (hF : AnalyticRep g o ha u W F) (hp : p ∈ W) (e : FlowCoordinates (Φ) p Plane)
    (he : ContMDiffAt 𝓘(ℝ,Plane) (IB).tangent ω (fun y ↦ (e.slice y).val) 0) :
    AnalyticAt ℝ (F ∘ e.slice) 0 := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let c : AngularFrame o ω := AngularFrame.atPoint o p
  have hpc : p ∈ c.source := AngularFrame.mem_atPoint o p
  have hread := c.analytic_read L hpc
  have hcoord : AnalyticAt ℝ (c.chart L ∘ e.slice) 0 := by
    have hcomp := (show ContMDiffAt (IB).tangent 𝓘(ℝ,E) ω (c.read L) (e.slice 0).val
      from by simpa only [e.slice_zero] using hread).comp 0 he
    exact (contMDiffAt_iff_contDiffAt.mp hcomp).analyticAt
  have hcomp := (hF.2 c p ⟨hp, hpc⟩).comp_of_eq hcoord
    (by simp only [Function.comp_apply, e.slice_zero])
  refine hcomp.congr ?_
  have hsource : ∀ᶠ y in 𝓝 (0 : Plane), e.slice y ∈ c.source :=
    e.continuousAt_slice.preimage_mem_nhds (c.open_source.mem_nhds (by simpa only [e.slice_zero]))
  filter_upwards [hsource] with y hy
  simp only [Function.comp_apply, (c.chart L).left_inv hy]

private theorem constant_rep_near_center {u : D} {W : Set S} {F : S → ℂ} {p : S} {c : ℂ}
    (hW : IsOpen W) (hp : p ∈ W) (hF : AnalyticRep g o ha u W F)
    (hinv : ∀ z ∈ W, ∀ t : ℝ, Φ t z ∈ W → F (Φ t z) = F z) (e : FlowCoordinates (Φ) p Plane)
    (hslice : ∀ᶠ y in 𝓝 (0 : Plane), F (e.slice y) = c) :
    ∃ V : Set S, IsOpen V ∧ p ∈ V ∧ AnalyticRep g o ha u V (fun _ ↦ c) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  have heW : ∀ᶠ y in 𝓝 (0 : Plane), e.slice y ∈ W :=
    e.continuousAt_slice.preimage_mem_nhds (hW.mem_nhds (by simpa only [e.slice_zero]))
  have hpr : Tendsto e.project (𝓝 p) (𝓝 0) := by
    simpa only [e.project_center] using e.continuousAt_project.tendsto
  have hconst : ∀ᶠ z in 𝓝 p, z ∈ W ∧ F z = c := by
    filter_upwards [hW.mem_nhds hp, e.flow_slice, hpr.eventually heW,
      hpr.eventually hslice] with z hz hflow hzW hzC
    exact ⟨hz, by rw [← hflow]; exact (hinv _ hzW (e.clock z) (hflow.symm ▸ hz)).trans hzC⟩
  obtain ⟨V, hV, hVo, hpV⟩ := _root_.mem_nhds_iff.mp hconst
  refine ⟨V, hVo, hpV, ⟨fun z _ ↦ smoothTest_const c z, ?_⟩,
    fun _ _ _ ↦ analyticAt_const⟩
  intro ψ hψ hsupp
  rw [hF.1.2 ψ hψ (hsupp.trans fun _ h ↦ (hV h).1)]
  refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
  change F z * ψ z = c * ψ z
  by_cases hz : z ∈ V
  · rw [(hV hz).2]
  · rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hz (hsupp h)), mul_zero, mul_zero]

/-- Analytic rigidity from a marked saddle, a negative compact test, and a transverse homoclinic. -/
theorem analyticRigidity
    (ha : g.IsAnalytic) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
    (a : MarkedOrbit g) (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hm : g.HyperbolicReturn a.point a.period ∧
        Grassmannian.SmoothMetric.normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) :
    admissible g = {liouville g} := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  refine subset_antisymm ?_ (singleton_subset_iff.mpr (liouvilleMemAdmissible g))
  intro μ hμ
  obtain ⟨u, hpart, hexp, _, hnear⟩ := positivePart g o ha μ hμ
  obtain ⟨W, F, hW, hp, hF⟩ := hnear a.point b hs hc hm.2.1
  have hinv := analyticRep_return g o ha hexp.1 hexp.2.1 hW hF
  obtain ⟨e, _, _, he, haxis⟩ := stableChart_all_small g ha a hm.1
  obtain ⟨q, ho, hq, _, ht⟩ := hm.2.2
  obtain ⟨d, hd, hdc, hs', hb⟩ := TransverseBranches.separated ht
  let c := F a.point
  let H := fun y ↦ F (e.slice y) - c
  have han : AnalyticAt ℝ H 0 := (analytic_on_slice g o ha hF hp e he).sub analyticAt_const
  have hzero : ∀ᶠ y in 𝓝 (0 : Plane), F (e.slice y) = c := by
    refine (homoclinic_zero_germ a e haxis ho hq hd hdc hs' hb han ?_).mono
      (fun _ h ↦ sub_eq_zero.mp h)
    filter_upwards [e.continuousAt_slice.preimage_mem_nhds
      (hW.mem_nhds (by simpa only [e.slice_zero]))] with y hy hback
    exact sub_eq_zero.mpr (local_return_value hback (hW.mem_nhds hp) hy
      (hF.1.1 _ hp).continuousAt hinv)
  obtain ⟨U, hU, hpU, hUrep⟩ := constant_rep_near_center g o ha hW hp hF hinv e hzero
  have hrot := propagate_rotation_tests g o arc_unique μ u c hpart.2
  have hglobal := propagate g o ha u c U hexp.1 hexp.2.1 hU ⟨a.point, hpU⟩ hUrep.1 hrot
  exact mem_singleton_iff.mpr (recoverPositivePart g o ha μ hμ u c hpart.2 hglobal).2.1

end Grassmannian.Surfaces
