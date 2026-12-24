module

public import Grassmannian.Paper.Closing.ConformalMove
public import Grassmannian.Paper.Preliminaries.RadialFamily
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Christoffel.Family
import TauCeti.Geometry.Manifold.Flow.Parametric

/-! Smooth dependence of the ambient ray flow on both conformal parameters. -/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric Filter Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)
local notation "Tests" => C^∞⟮IBm, M; 𝓘(ℝ), ℝ⟯
local notation "G" => SmoothMetric B M
local notation "TM" => TangentBundle IBm M
local notation "JT" => ModelWithCorners.prod IP (ModelWithCorners.tangent IBm)

/-- The logarithmic length multiplier at a base point. -/
def conformalPairFactor (u v : Tests) (p : P × M) : ℝ :=
  p.1.1 * u p.2 + p.1.2 * v p.2

omit [FiniteDimensional ℝ B] [IsManifold 𝓘(ℝ, B) ∞ M] in
theorem smooth_conformalPairFactor (u v : Tests) :
    ContMDiff ((IP).prod IBm) 𝓘(ℝ) ∞ (conformalPairFactor u v) := by
  have h₁ : ContMDiff IP 𝓘(ℝ) ∞ (Prod.fst : P → ℝ) := contDiff_fst.contMDiff
  have h₂ : ContMDiff IP 𝓘(ℝ) ∞ (Prod.snd : P → ℝ) := contDiff_snd.contMDiff
  exact ((h₁.comp contMDiff_fst).mul (u.contMDiff.comp contMDiff_snd)).add
    ((h₂.comp contMDiff_fst).mul (v.contMDiff.comp contMDiff_snd))

omit [FiniteDimensional ℝ B] in
private theorem chartMetric_conformalPair (h : G) (u v : Tests) (x : M)
    {q : P × B} (hq : q.2 ∈ (extChartAt IBm x).target) :
    ContMDiffAt ((IP).prod IBm) 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ) ∞
      (fun z : P × B ↦ (conformalBumpFamily h u v z.1).val.toNondegenerateMetric.chartMetric x z.2)
      q := by
  let e := extChartAt IBm x
  have hE : ContMDiffAt IBm IBm ∞ e.symm q.2 :=
    (contMDiffWithinAt_extChartAt_symm_target (n := ∞) x hq).contMDiffAt
      ((isOpen_extChartAt_target x).mem_nhds hq)
  have hbase : ContMDiffAt ((IP).prod IBm) ((IP).prod IBm) ∞
      (fun z : P × B ↦ (z.1, e.symm z.2)) q :=
    contMDiffAt_fst.prodMk (hE.comp q contMDiffAt_snd)
  have hscale : ContMDiffAt ((IP).prod IBm) 𝓘(ℝ) ∞
      (fun z : P × B ↦ Real.exp (2 * conformalPairFactor u v (z.1, e.symm z.2))) q :=
    Real.contDiff_exp.contDiffAt.comp_contMDiffAt
      (contMDiffAt_const.mul ((smooth_conformalPairFactor u v).contMDiffAt.comp q hbase))
  have hchart : ContMDiffAt ((IP).prod IBm) 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ) ∞
      (fun z : P × B ↦ h.toNondegenerateMetric.chartMetric x z.2) q :=
    ((h.toNondegenerateMetric.contDiffOn_chartMetric x).contDiffAt
      ((isOpen_extChartAt_target x).mem_nhds hq)).contMDiffAt.comp q contMDiffAt_snd
  apply (hscale.smul hchart).congr_of_eventuallyEq
  filter_upwards [continuous_snd.continuousAt.preimage_mem_nhds
    ((isOpen_extChartAt_target x).mem_nhds hq)] with z hz
  change (h.conformal (z.1.1 • u + z.1.2 • v)).toNondegenerateMetric.chartMetric x z.2 =
    Real.exp (2 * conformalPairFactor u v (z.1, e.symm z.2)) •
      h.toNondegenerateMetric.chartMetric x z.2
  ext a b
  simp only [ContMDiffNondegenerateMetric.chartMetric_apply _ hz, toNondegenerateMetric_apply,
    SmoothMetric.conformal_inner, conformalPairFactor, smul_apply, smul_eq_mul]
  rfl

set_option maxHeartbeats 1000000 in
theorem smooth_conformalPairSpray (h : G) (u v : Tests) :
    ContMDiff JT (IBm).tangent.tangent ∞
      (fun p : P × TM ↦ (⟨p.2, metricSpray (conformalBumpFamily h u v p.1).val p.2⟩ :
        TangentBundle (IBm).tangent TM)) := by
  rintro ⟨r, a⟩
  rw [contMDiffAt_totalSpace_iff]
  refine ⟨contMDiffAt_snd, ?_⟩
  have hz : ContMDiffAt JT (IBm).tangent ∞ (fun p : P × TM ↦ p.2) (r, a) := contMDiffAt_snd
  obtain ⟨hp, hv⟩ := contMDiffAt_totalSpace_iff.mp hz
  have hx : ContMDiffAt JT ((IP).prod IBm) ∞ (fun p : P × TM ↦
      (p.1, extChartAt IBm a.proj p.2.proj)) (r, a) :=
    contMDiffAt_fst.prodMk ((contMDiffAt_extChartAt (x := a.proj)).comp_of_eq hp rfl)
  have hi : extChartAt IBm a.proj a.proj ∈ (extChartAt IBm a.proj).target :=
    mem_extChartAt_target a.proj
  let c := fun p : P ↦ (conformalBumpFamily h u v p).val.toNondegenerateMetric.chartMetric a.proj
  have hc : ContMDiffAt ((IP).prod IBm) 𝓘(ℝ, B →L[ℝ] B →L[ℝ] B) ∞
      (fun q : P × B ↦ christoffelSecondKind (c q.1) q.2) (r, extChartAt IBm a.proj a.proj) :=
    ContMDiffAt.christoffelSecondKind_family_of_nondegenerate (g := c)
      (chartMetric_conformalPair h u v a.proj hi) (by simp)
      ((conformalBumpFamily h u v r).val.toNondegenerateMetric.nondegenerate_chartMetric hi)
  apply (hv.prodMk_space (((hc.comp_of_eq hx rfl).clm_apply hv).clm_apply hv).neg).congr_of_eventuallyEq
  filter_upwards [hp.continuousAt.preimage_mem_nhds (chart_source_mem_nhds B a.proj)] with p hsrc
  exact metricSpray_coordinates (conformalBumpFamily h u v p.1).val a p.2 hsrc

variable [CompactSpace M] [T2Space M]

/-- The ambient geodesic flow is smooth jointly in the two conformal parameters,
the traversal time, and the initial tangent vector. -/
theorem smooth_conformalPairSprayFlow (h : G) (u v : Tests) :
    ContMDiff ((IP).prod (𝓘(ℝ).prod (IBm).tangent)) (IBm).tangent ∞
      (fun p : P × ℝ × TM ↦ metricSprayFlow (conformalBumpFamily h u v p.1).val p.2.1 p.2.2) := by
  let X := fun p : P ↦ metricSpray (conformalBumpFamily h u v p).val
  have hcomplete (p : P) : IsCompleteVectorField (X p) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) :=
      ⟨(conformalBumpFamily h u v p).val.toRiemannianMetric⟩
    exact UnitTangent.complete_spray
  have he (p : P) : flowOf (X p) = metricSprayFlow (conformalBumpFamily h u v p).val := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) :=
      ⟨(conformalBumpFamily h u v p).val.toRiemannianMetric⟩
    exact flowOf_eq_globalFlow contMDiff_one_geodesicSpray UnitTangent.complete_spray
  simp_rw [← he]
  rintro ⟨p, t, z⟩
  exact contMDiffAt_flowOf_param (v := X) (n := ⊤) (by simp)
    (smooth_conformalPairSpray h u v) ((hcomplete p).mem_flowDomain t z)

local notation "Q" => ℝ × ℝ × ℝ
local notation "IQ" => 𝓘(ℝ, Q)

/-- The ambient endpoint uses the last coordinate as the traversal time. -/
def conformalEndpoint (h : G) (u v : Tests) : Q × TM → TM :=
  (fun p : P × ℝ × TM ↦ metricSprayFlow (conformalBumpFamily h u v p.1).val p.2.1 p.2.2) ∘
    fun q : Q × TM ↦ ((q.1.1, q.1.2.1), q.1.2.2, q.2)

set_option maxHeartbeats 2000000 in
theorem smooth_conformalEndpoint (h : G) (u v : Tests) :
    ContMDiff ((IQ).prod (IBm).tangent) (IBm).tangent ∞ (conformalEndpoint h u v) := by
  have h₁ : ContMDiff IQ IP ∞ (fun q : Q ↦ (q.1, q.2.1)) :=
    (contDiff_fst.prodMk (contDiff_fst.comp contDiff_snd)).contMDiff
  have h₂ : ContMDiff IQ 𝓘(ℝ) ∞ (fun q : Q ↦ q.2.2) :=
    (contDiff_snd.comp contDiff_snd).contMDiff
  have hin : ContMDiff ((IQ).prod (IBm).tangent) ((IP).prod (𝓘(ℝ).prod (IBm).tangent)) ∞
      (fun q : Q × TM ↦ ((q.1.1, q.1.2.1), q.1.2.2, q.2)) :=
    (h₁.comp contMDiff_fst).prodMk ((h₂.comp contMDiff_fst).prodMk contMDiff_snd)
  unfold conformalEndpoint
  exact (smooth_conformalPairSprayFlow h u v).comp hin

theorem conformalEndpoint_center (h : G) (u v : Tests) (z : h.Sphere) {T : ℝ}
    (hT : h.flow T z = z) : conformalEndpoint h u v ((0, 0, T), z.val) = z.val := by
  change metricSprayFlow (conformalBumpFamily h u v 0).val T z.val = z.val
  rw [conformalBumpFamily_zero]
  exact congrArg Subtype.val hT

/-- If both profiles vanish near the marked point, the ambient endpoint
coincides locally with the conjugated flow on the reference sphere. -/
theorem conformalEndpoint_eventually_eq_radialFlow (h : G) (u v : Tests) (z : h.Sphere) {T : ℝ}
    (hT : h.flow T z = z)
    (hu : (u : M → ℝ) =ᶠ[𝓝 (h.base z)] 0) (hv : (v : M → ℝ) =ᶠ[𝓝 (h.base z)] 0) :
    ∀ᶠ q : Q × h.Sphere in 𝓝 ((0, 0, T), z),
      conformalEndpoint h u v (q.1, q.2.val) =
        (h.radialFlow (conformalBumpFamily h u v (q.1.1, q.1.2.1)).val q.1.2.2 q.2).val := by
  let F := fun q : Q × h.Sphere ↦ conformalEndpoint h u v (q.1, q.2.val)
  have hproj : Tendsto (fun q : Q × h.Sphere ↦ (F q).proj) (𝓝 ((0, 0, T), z)) (𝓝 (h.base z)) := by
    have hin : Tendsto (fun q : Q × h.Sphere ↦ (q.1, q.2.val))
        (𝓝 ((0, 0, T), z)) (𝓝 ((0, 0, T), z.val)) :=
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)).continuousAt.tendsto
    have hf : Tendsto F (𝓝 ((0, 0, T), z)) (𝓝 z.val) := by
      simpa only [F, Function.comp_def, conformalEndpoint_center h u v z hT] using
        (smooth_conformalEndpoint h u v).continuous.continuousAt.tendsto.comp hin
    exact (FiberBundle.continuous_proj B (TangentSpace IBm)).continuousAt.tendsto.comp hf
  have hbase : Tendsto (fun q : Q × h.Sphere ↦ h.base q.2) (𝓝 ((0, 0, T), z)) (𝓝 (h.base z)) :=
    (h.base.continuous.comp continuous_snd).continuousAt.tendsto
  filter_upwards [hbase.eventually hu, hbase.eventually hv, hproj.eventually hu, hproj.eventually hv]
    with q hu₀ hv₀ hu₁ hv₁
  let k := (conformalBumpFamily h u v (q.1.1, q.1.2.1)).val
  have hinner (x : M) (a b : TangentSpace IBm x) (hux : u x = 0) (hvx : v x = 0) :
      k.inner x a b = h.inner x a b := by
    change (h.conformal (q.1.1 • u + q.1.2.1 • v)).inner x a b = _
    rw [SmoothMetric.conformal_inner]
    change Real.exp (2 * (q.1.1 * u x + q.1.2.1 * v x)) * h.inner x a b = _
    simp [hux, hvx]
  have hinit : (h.radial k q.2).val = q.2.val := by
    change k.normalizeVector q.2.val = q.2.val
    have hi : k.inner q.2.val.proj q.2.val.snd q.2.val.snd = 1 :=
      (hinner _ _ _ hu₀ hv₀).trans (h.unit_inner q.2)
    simp only [SmoothMetric.normalizeVector, hi, Real.sqrt_one, inv_one, one_smul]
  let w := k.flow q.1.2.2 (h.radial k q.2)
  have hw : w.val = F q := by
    change metricSprayFlow k q.1.2.2 (h.radial k q.2).val = metricSprayFlow k q.1.2.2 q.2.val
    rw [hinit]
  have hz : h.inner w.val.proj w.val.snd w.val.snd = 1 := by
    rw [← hinner _ _ _ (hw.symm ▸ hu₁) (hw.symm ▸ hv₁), k.unit_inner]
  rw [h.radialFlow_apply]
  change F q = h.normalizeVector w.val
  rw [← hw]
  simp only [SmoothMetric.normalizeVector, hz, Real.sqrt_one, inv_one, one_smul]

end Grassmannian
