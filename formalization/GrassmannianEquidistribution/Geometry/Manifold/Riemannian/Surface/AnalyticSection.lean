module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AnalyticAction
public import GrassmannianEquidistribution.Geometry.Manifold.AnalyticFlow
public import GrassmannianEquidistribution.Dynamics.Flow.AnalyticBox
public import GrassmannianEquidistribution.Dynamics.Flow.TransverseFrame
public import GrassmannianEquidistribution.Dynamics.Flow.DifferentiableSection

/-! # An analytic section in the actual geodesic flow -/

@[expose] public noncomputable section

open Bundle Set Filter Metric
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable [T2Space M] [CompactSpace M]

local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [Fact (Module.finrank ℝ B = 2)]
local notation "P" => ℝ × ℝ

variable (o) in
/-- At a periodic unit vector, the analytic section, the ambient slice
derivative and the analytic return are obtained from geodesic data. -/
theorem analytic_section (z : SM) (T : ℝ) (hT : Φ T z = z) :
    letI := chartedSpace o e
    ∃ d : FlowCoordinates (Φ) z P, d.Regular (IB).tangent (fun w ↦ w.val) ∧
      ContMDiffAt 𝓘(ℝ,P) IE ω d.slice 0 ∧ AnalyticAt ℝ (d.poincare T) 0 := by
  let := chartedSpace o e
  have := isManifold o e
  have : FiniteDimensional ℝ E := .of_injective e.symm.toLinearMap e.symm.injective
  let a := atPoint o z
  have ha : z ∈ a.source := mem_atPoint o z
  have hx : a.chart e z ∈ a.target e := a.read_mem e ha
  have hdim : Module.finrank ℝ E = 3 := by
    rw [← e.toLinearEquiv.finrank_eq,Module.finrank_prod,
      (Fact.out : Module.finrank ℝ B = 2),Module.finrank_self]
  obtain ⟨L,hL⟩ := transverse_frame hdim (a.span_XHV e hx)
  have hvel : HasDerivAt (fun t ↦ a.chart e (Φ t z)) (L (1,0)) (0 : ℝ) := by
    rw [hL]
    have h := a.hasDerivAt_orbit e (show Φ 0 z ∈ a.source by simpa using ha)
    rw [Flow.map_zero_apply] at h
    exact h
  obtain ⟨d,σ,prj,h0,hσ,hprj,hds,hdp⟩ :=
    analytic_flowCoordinates (φ := Φ) (a.chart e) L ha (a.analytic_timeMap_zero e hx) hvel
  have hca : a.chart e ∈ atlas E SM := ⟨a,rfl⟩
  have hch : ContMDiffAt IE IE ω (a.chart e) z :=
    contMDiffAt_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hca) ha
  have hinv : ContMDiffAt IE IE ω (a.chart e).symm (a.chart e z) :=
    contMDiffAt_symm_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hca) hx
  have hsl : ContMDiffAt 𝓘(ℝ,P) IE ω d.slice 0 := by
    rw [hds]
    exact hinv.comp_of_eq hσ.contDiffAt.contMDiffAt h0
  have hpr : ContMDiffAt IE 𝓘(ℝ,P) ω d.project z := by
    rw [hdp]
    exact hprj.contDiffAt.contMDiffAt.comp z hch
  refine ⟨d,⟨?_,prj ∘ a.read e,?_,?_⟩,hsl,?_⟩
  · have hd := (a.analytic_decode e hx).comp_of_eq hσ.contDiffAt.contMDiffAt h0
    apply (hd.mdifferentiableAt (by simp)).congr_of_eventuallyEq
    have ht : Tendsto σ (𝓝 0) (𝓝 (a.chart e z)) := by
      simpa only [h0] using hσ.continuousAt.tendsto
    filter_upwards [ht ((a.chart e).open_target.mem_nhds hx)] with y hy
    rw [Function.comp_apply,hds,Function.comp_apply,a.chart_symm_val e hy]
    rfl
  · exact (hprj.contDiffAt.contMDiffAt.comp z.val (a.analytic_read e ha)).mdifferentiableAt
      (by simp)
  · rw [hdp]
    exact Filter.EventuallyEq.rfl
  · have hf := analytic_flow_maps (φ := Φ) (analytic_action_zero o e) T z
    have h₁ := hf.comp_of_eq hsl d.slice_zero
    have h₂ := hpr.comp_of_eq h₁ (by rw [Function.comp_apply,d.slice_zero,hT])
    exact h₂.contDiffAt.analyticAt

end GrassmannianEquidistribution.Surface.AngularFrame
