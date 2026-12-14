-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Conformal.lean (last changed 7f9e95840, sha256 7549616845e276ecbbe63dec2304ee869712957e2112e191dcdc9eb703ef2122).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Conformal

/-! # A change preserving the first metric jet along a geodesic -/

@[expose] public section

open Bundle Set Filter TauCeti TauCeti.Manifold Module ContMDiffRiemannianMetric
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]

local notation "IE" => 𝓘(ℝ, E)
local notation "G" => ContMDiffRiemannianMetric IE ∞ E (fun x : M ↦ TangentSpace IE x)

omit [FiniteDimensional ℝ E] in
private theorem chart_constant_jet {f : M → ℝ} {p : M}
    (hf : HasMFDerivAt IE 𝓘(ℝ) f p 0) :
    HasFDerivAt (f ∘ (extChartAt IE p).symm) (0 : E →L[ℝ] ℝ) (extChartAt IE p p) := by
  have h₀ : (extChartAt IE p).symm (extChartAt IE p p) = p :=
    (extChartAt IE p).left_inv (mem_extChartAt_source _)
  have h₁ := mdifferentiableWithinAt_extChartAt_symm (mem_extChartAt_target (I := IE) p)
  have h₂ : HasMFDerivAt IE 𝓘(ℝ) f ((extChartAt IE p).symm (extChartAt IE p p)) 0 := by
    rwa [h₀]
  have h : HasMFDerivAt IE 𝓘(ℝ) (f ∘ (extChartAt IE p).symm) (extChartAt IE p p) 0 :=
    (h₂.comp _ (h₁.mdifferentiableAt (by simp)).hasMFDerivAt).congr_mfderiv (by ext; rfl)
  exact h.hasFDerivAt

omit [FiniteDimensional ℝ E] in
private theorem product_jet {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {x : E} {f : E → ℝ} {a b : E → F} (hf : HasFDerivAt f (0 : E →L[ℝ] ℝ) x)
    (h : f x = 1) (ha : DifferentiableAt ℝ a x)
    (he : b =ᶠ[𝓝 x] fun y ↦ f y • a y) : fderiv ℝ b x = fderiv ℝ a x := by
  have hs : HasFDerivAt (fun y ↦ f y • a y) (fderiv ℝ a x) x := by
    have hs' := hf.smul ha.hasFDerivAt
    rw [h,one_smul,ContinuousLinearMap.zero_smulRight,add_zero] at hs'
    exact hs'
  exact he.fderiv_eq.trans hs.fderiv

set_option maxHeartbeats 800000 in
theorem metricSpray_rescale (g : G) (f : M → ℝ) (hf : ContMDiff IE 𝓘(ℝ) ∞ f)
    (hp : ∀ x, 0 < f x) (z : TangentBundle IE M)
    (h0 : f z.proj = 1) (h1 : HasMFDerivAt IE 𝓘(ℝ) f z.proj 0) :
    metricSpray (g.rescale f hf hp) z = metricSpray g z := by
  let _ : NormedAddCommGroup (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let x := z.proj
  let e := extChartAt IE x
  let F := f ∘ e.symm
  let a := g.toNondegenerateMetric.chartMetric x
  let b := (g.rescale f hf hp).toNondegenerateMetric.chartMetric x
  have hz : e x ∈ e.target := mem_extChartAt_target (I := IE) x
  have hF : F (e x) = 1 := by
    exact (congrArg f (e.left_inv (mem_extChartAt_source x))).trans h0
  have he : b =ᶠ[𝓝 (e x)] fun y ↦ F y • a y := by
    filter_upwards [(isOpen_extChartAt_target x).mem_nhds hz] with y hy
    ext v w
    simp only [b,a,smul_apply,
      ContMDiffNondegenerateMetric.chartMetric_apply _ hy, toNondegenerateMetric_apply,
      rescale_inner,smul_eq_mul]
    rfl
  have hval : b (e x) = a (e x) := by rw [he.eq_of_nhds,hF,one_smul]
  have hdf : HasFDerivAt F (0 : E →L[ℝ] ℝ) (e x) := chart_constant_jet h1
  have ha : DifferentiableAt ℝ a (e x) :=
    ((g.toNondegenerateMetric.contDiffOn_chartMetric x).contDiffAt
      ((isOpen_extChartAt_target x).mem_nhds hz)).differentiableAt (by simp)
  have hd : fderiv ℝ b (e x) = fderiv ℝ a (e x) :=
    product_jet hdf hF ha he
  have hc : christoffelSecondKind b (e x) = christoffelSecondKind a (e x) := by
    rw [christoffelSecondKind_def,christoffelSecondKind_def,hval,hd]
  let tr := trivializationAt (E × E) (TangentSpace (IE).tangent) z
  apply (tr.continuousLinearEquivAt ℝ z (FiberBundle.mem_baseSet_trivializationAt _ _ _)).injective
  simp only [Trivialization.continuousLinearEquivAt_apply,tr]
  rw [metricSpray_coordinates _ z z
    (ChartedSpace.mem_chart_source _),metricSpray_coordinates g z z (ChartedSpace.mem_chart_source _)]
  unfold b a e x at hc
  rw [hc]

variable [CompactSpace M] [T2Space M]

theorem metricSprayFlow_integral (g : G) (z : TangentBundle IE M) :
    IsMIntegralCurve (fun t ↦ metricSprayFlow g t z) (metricSpray g) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨g.toRiemannianMetric⟩
  exact isMIntegralCurve_globalFlow contMDiff_one_geodesicSpray UnitTangent.complete_spray z

theorem metricSprayFlow_eq {g h : G} {z : TangentBundle IE M}
    (he : ∀ t, metricSpray h (metricSprayFlow g t z) = metricSpray g (metricSprayFlow g t z))
    (s : ℝ) : metricSprayFlow h s z = metricSprayFlow g s z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨h.toRiemannianMetric⟩
  have hi : IsMIntegralCurve (fun t ↦ metricSprayFlow g t z) (metricSpray h) := by
    intro t
    dsimp only
    rw [he t]
    exact metricSprayFlow_integral g z t
  have ha : metricSprayFlow h s (metricSprayFlow g 0 z) = metricSprayFlow g s z :=
    globalFlow_eq_of_isMIntegralCurve contMDiff_one_geodesicSpray
      UnitTangent.complete_spray hi s
  simpa using ha

end GrassmannianEquidistribution
