module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
public import Grassmannian.Dynamics.Flow.FlowBoxDerivative
import Grassmannian.Geometry.OrientationCover.Equivariance
import Grassmannian.Geometry.GeodesicFlow.MetricDependence
import Grassmannian.Geometry.Surface.JointAction
import Grassmannian.Dynamics.Flow.TransverseFrame
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Christoffel.Basic
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-!
# Geodesic ODE, smooth surface flow box, and spectrum conjugacy bridges for `GE-S3-selectJets`

Internal helper module providing the chart geodesic ODE equivalence (`UnitLine` <-> `g.flow`),
neighborhood-`C^∞` surface flow boxes without orientability, and `SectionReturn` conjugacy.
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold Topology RealInnerProductSpace TensorProduct
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Dynamics

universe u v

section GeodesicBridge

open Grassmannian

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "Form" => B →L[ℝ] B →L[ℝ] ℝ
local notation "Coeff" => B →L[ℝ] B →L[ℝ] B

/-- Chart metric bilinear form `g.toNondegenerateMetric.chartMetric p x`. -/
def chartComponents (g : SmoothMetric B M) (p : M) (x : B) : Form :=
  g.toNondegenerateMetric.chartMetric p x

/-- Coordinate Christoffel identity from the metric derivatives. -/
def IsChristoffel (G : B → Form) (V : Set B) (A : B → Coeff) : Prop :=
  ∀ x : B, x ∈ V → ∀ u v w : B, 2 * G x (A x u v) w =
    fderiv ℝ G x u v w + fderiv ℝ G x v u w - fderiv ℝ G x w u v

/-- Coordinate unit-speed geodesic predicate matching `GE-T2.11`. -/
def UnitLine (g : SmoothMetric B M) (c : ℝ → M) : Prop :=
  ContMDiff 𝓘(ℝ) IB 2 c ∧ ∀ t : ℝ, ∀ p : M, c t ∈ (chartAt B p).source →
    let e := chartAt B p
    let x := (e ∘ c) t
    let v := deriv (e ∘ c) t
    chartComponents g p x v v = 1 ∧
      ∃ A : B → Coeff, IsChristoffel (chartComponents g p) e.target A ∧
      deriv (deriv (e ∘ c)) t + A x v v = 0

/-- Chart position and velocity coordinates of a curve at `t = 0`. -/
def velCoord (p : M) (c : ℝ → M) : B × B :=
  ((chartAt B p) (c 0), deriv (chartAt B p ∘ c) 0)

/-- Time-shift of a curve `c` by `s`. -/
def shiftCurve (c : ℝ → M) (s t : ℝ) : M := c (t + s)

/-- Tangent-bundle lift `t ↦ ⟨c t, mfderiv c t 1⟩` of a curve `c`. -/
def liftedCurve (c : ℝ → M) (t : ℝ) : TM :=
  ⟨c t, mfderiv 𝓘(ℝ) IB c t 1⟩

omit [CompactSpace M] [T2Space M] in
/-- The second-kind Christoffel symbols of `chartComponents g p` satisfy `IsChristoffel`. -/
theorem christoffelSecondKind_isChristoffel (g : SmoothMetric B M) (p : M) :
    IsChristoffel (chartComponents g p) (chartAt B p).target
      (christoffelSecondKind (chartComponents g p)) := by
  intro x hx u v w
  have hnd := g.toNondegenerateMetric.nondegenerate_chartMetric (x₀ := p) (z := x)
    (by simpa using hx)
  unfold chartComponents
  rw [apply_christoffelSecondKind hnd, christoffelFirstKind_apply]
  ring

omit [CompactSpace M] [T2Space M] in
/-- Uniqueness of Christoffel coefficients satisfying `IsChristoffel`. -/
theorem eq_christoffelSecondKind_of_isChristoffel (g : SmoothMetric B M) (p : M)
    {A : B → Coeff} (hA : IsChristoffel (chartComponents g p) (chartAt B p).target A)
    {x : B} (hx : x ∈ (chartAt B p).target) (u v : B) :
    A x u v = christoffelSecondKind (chartComponents g p) x u v := by
  have hnd := g.toNondegenerateMetric.nondegenerate_chartMetric (x₀ := p) (z := x)
    (by simpa using hx)
  apply sub_eq_zero.mp
  apply hnd.1
  intro w
  change chartComponents g p x (A x u v - christoffelSecondKind (chartComponents g p) x u v) w = 0
  rw [map_sub]
  change chartComponents g p x (A x u v) w -
    chartComponents g p x (christoffelSecondKind (chartComponents g p) x u v) w = 0
  have h1 := hA x hx u v w
  have h2 := christoffelSecondKind_isChristoffel g p x hx u v w
  linarith

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- The chart derivative of a curve equals the fiber coordinate of `liftedCurve` in
`trivializationAt`. -/
theorem deriv_chartAt_eq_trivializationAt_snd {c : ℝ → M} {t : ℝ} {p : M}
    (hc : MDifferentiableAt 𝓘(ℝ) IB c t) (hp : c t ∈ (chartAt B p).source) :
    deriv (chartAt B p ∘ c) t =
      (trivializationAt B (TangentSpace IB) p (liftedCurve c t)).2 := by
  have htriv : c t ∈ (trivializationAt B (TangentSpace IB) p).baseSet := by
    simpa only [TangentBundle.trivializationAt_baseSet] using hp
  have hfd := hc.hasMFDerivAt.hasFDerivAt_extChartAt_comp (e := mfderiv 𝓘(ℝ) IB c t) hp
  have hderiv : deriv (chartAt B p ∘ c) t =
      (trivializationAt B (TangentSpace IB) p).continuousLinearMapAt ℝ (c t)
        (mfderiv 𝓘(ℝ) IB c t 1) := hfd.hasDerivAt.deriv
  rw [hderiv, Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ htriv]
  rfl

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- Tangent-bundle chart coordinates of `liftedCurve c t`. -/
theorem extChartAt_tangent_liftedCurve {c : ℝ → M} {t : ℝ} {p : M}
    {a : TM} (ha : a.proj = p)
    (hc : MDifferentiableAt 𝓘(ℝ) IB c t) (hp : c t ∈ (chartAt B p).source) :
    extChartAt (IB).tangent a (liftedCurve c t) =
      (chartAt B p (c t), deriv (chartAt B p ∘ c) t) := by
  rw [deriv_chartAt_eq_trivializationAt_snd hc hp]
  cases ha
  rfl

/-- Projected geodesic flow curve satisfies `UnitLine` and lifts to `g.flow`. -/
theorem unitLine_of_flow (g : SmoothMetric B M) (z : g.Sphere) :
    let c : ℝ → M := fun t ↦ g.base (g.flow t z)
    UnitLine g c ∧ ∀ t : ℝ, liftedCurve c t = (g.flow t z).val := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro c
  have hflow_int : IsMIntegralCurve (fun t ↦ (g.flow t z).val) (metricSpray g) :=
    isMIntegralCurve_globalFlow contMDiff_one_geodesicSpray UnitTangent.complete_spray z.val
  have hflow_smooth : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ (g.flow t z).val) :=
    (UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp (contMDiff_id.prodMk contMDiff_const)
  have hc_smooth : ContMDiff 𝓘(ℝ) IB ∞ c :=
    (Bundle.contMDiff_proj (TangentSpace IB)).comp hflow_smooth
  have hlifted : ∀ t : ℝ, liftedCurve c t = (g.flow t z).val := by
    intro t
    have hvel : mfderiv 𝓘(ℝ) IB c t 1 = (g.flow t z).val.snd := by
      have hcurve : c = maximalGeodesic IB M z.val.proj z.val.snd :=
        funext fun s ↦ congrArg TotalSpace.proj (UnitTangent.sprayFlow_eq s z.val)
      have h1 := UnitTangent.sprayFlow_eq t z.val
      change (g.flow t z).val = ⟨maximalGeodesic IB M z.val.proj z.val.snd t,
        curveVelocity IB (maximalGeodesic IB M z.val.proj z.val.snd) t⟩ at h1
      rw [hcurve]
      exact curveVelocity_apply.symm.trans (congrArg TotalSpace.snd h1).symm
    exact TotalSpace.ext rfl (heq_of_eq hvel)
  refine ⟨⟨hc_smooth.of_le (by simp), fun t p hp ↦ ?_⟩, hlifted⟩
  have hmem_nhds : ∀ᶠ s in 𝓝 t, c s ∈ (chartAt B p).source :=
    (hc_smooth.continuous.continuousAt).preimage_mem_nhds ((chartAt B p).open_source.mem_nhds hp)
  have htriv_snd : deriv (chartAt B p ∘ c) t =
      (trivializationAt B (TangentSpace IB) p (g.flow t z).val).2 := by
    rw [deriv_chartAt_eq_trivializationAt_snd ((hc_smooth t).mdifferentiableAt (by simp)) hp,
      hlifted t]
  refine ⟨?_, christoffelSecondKind (chartComponents g p),
    christoffelSecondKind_isChristoffel g p, ?_⟩
  · rw [htriv_snd]
    have hp' : (g.flow t z).val.proj ∈ (chartAt B p).source := hp
    have hmem : (g.flow t z).val.proj ∈ (extChartAt IB p).source := by
      rw [extChartAt_source]; exact hp'
    have hcm := g.toNondegenerateMetric.chartMetric_extChartAt_apply (x₀ := p) hmem
    have hbase : (g.flow t z).val.proj ∈ (trivializationAt B (TangentSpace IB) p).baseSet := by
      simpa only [TangentBundle.trivializationAt_baseSet] using hp'
    have hsymm : (trivializationAt B (TangentSpace IB) p).symm (g.flow t z).val.proj
        (trivializationAt B (TangentSpace IB) p (g.flow t z).val).2 = (g.flow t z).val.snd :=
      (trivializationAt B (TangentSpace IB) p).symm_apply_apply_mk hbase _
    change g.toNondegenerateMetric.chartMetric p (extChartAt IB p (g.flow t z).val.proj) _ _ = 1
    rw [hcm, hsymm, g.toNondegenerateMetric_apply]
    change inner ℝ (g.flow t z).val.snd (g.flow t z).val.snd = 1
    rw [real_inner_self_eq_norm_sq, (g.flow t z).property, one_pow]
  · let a : TM := ⟨p, 0⟩
    have ha_proj : a.proj = p := rfl
    have hcurve_eq : ∀ᶠ s in 𝓝 t,
        extChartAt (IB).tangent a (g.flow s z).val =
          (chartAt B p (c s), deriv (chartAt B p ∘ c) s) := by
      filter_upwards [hmem_nhds] with s hs
      rw [← hlifted s]
      exact extChartAt_tangent_liftedCurve ha_proj ((hc_smooth s).mdifferentiableAt (by simp)) hs
    have hderiv_spray : HasDerivAt (fun s ↦ extChartAt (IB).tangent a (g.flow s z).val)
        ((trivializationAt (B × B) (TangentSpace (IB).tangent) a
          (TotalSpace.mk' (B × B) (g.flow t z).val (metricSpray g (g.flow t z).val))).2) t := by
      have hmf := (isMIntegralCurve_iff_isMIntegralCurveOn.mp hflow_int t (mem_univ t))
      have hbase_t : (g.flow t z).val ∈ (chartAt (ModelProd B B) a).source :=
        (TangentBundle.mem_chart_source_iff _ a).2 hp
      have htriv_a :
          (g.flow t z).val ∈ (trivializationAt (B × B) (TangentSpace (IB).tangent) a).baseSet := by
        rw [TangentBundle.trivializationAt_baseSet]
        exact hbase_t
      have hfd := (hasMFDerivWithinAt_univ.mp hmf).hasFDerivAt_extChartAt_comp
        (Q := fun s ↦ (g.flow s z).val)
        (e := (1 : ℝ →L[ℝ] ℝ).smulRight (metricSpray g (g.flow t z).val)) hbase_t
      simpa [Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ htriv_a,
        Function.comp_def] using hfd.hasDerivAt
    have hsnd_deriv : HasDerivAt (fun s ↦ deriv (chartAt B p ∘ c) s)
        (-christoffelSecondKind (chartComponents g p) (chartAt B p (c t))
          (deriv (chartAt B p ∘ c) t) (deriv (chartAt B p ∘ c) t)) t := by
      have h1 := ((ContinuousLinearMap.snd ℝ B B).hasFDerivAt.comp_hasDerivAt t
        hderiv_spray).congr_of_eventuallyEq
        (hcurve_eq.mono fun s hs ↦ congrArg Prod.snd hs.symm)
      rw [metricSpray_coordinates g a (g.flow t z).val hp] at h1
      change HasDerivAt (fun s ↦ deriv (chartAt B p ∘ c) s)
        (-christoffelSecondKind (chartComponents g a.proj)
          (extChartAt IB a.proj (g.flow t z).val.proj)
          (trivializationAt B (TangentSpace IB) a.proj (g.flow t z).val).2
          (trivializationAt B (TangentSpace IB) a.proj (g.flow t z).val).2) t at h1
      have hproj_eq : (g.flow t z).val.proj = c t := rfl
      simpa only [ha_proj, htriv_snd, hproj_eq, extChartAt_coe, modelWithCornersSelf_coe,
        Function.id_comp, id_eq] using h1
    rw [hsnd_deriv.deriv]
    exact neg_add_cancel _

omit [CompactSpace M] [T2Space M] in
private theorem unitLine_isMIntegralCurve (g : SmoothMetric B M) {c : ℝ → M} (hc : UnitLine g c) :
    IsMIntegralCurve (I := (IB).tangent) (liftedCurve c) (metricSpray g) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hc_diff : ∀ t, MDifferentiableAt 𝓘(ℝ) IB c t := fun t ↦ (hc.1 t).mdifferentiableAt (by simp)
  rw [isMIntegralCurve_iff_isMIntegralCurveOn]
  intro t _
  let p : M := c t
  let a : TM := liftedCurve c t
  have hp : c t ∈ (chartAt B p).source := mem_chart_source B p
  have hmem_nhds : ∀ᶠ s in 𝓝 t, c s ∈ (chartAt B p).source :=
    (hc.1.continuous.continuousAt).preimage_mem_nhds ((chartAt B p).open_source.mem_nhds hp)
  have hchart_c2 : ContDiffAt ℝ 2 (chartAt B p ∘ c) t := by
    have h1 : ContMDiffAt 𝓘(ℝ) 𝓘(ℝ, B) 2 (extChartAt IB p ∘ c) t :=
      (contMDiffAt_extChartAt' (by simpa using hp)).comp t (hc.1 t)
    exact contMDiffAt_iff_contDiffAt.mp h1
  have hd1 : HasDerivAt (chartAt B p ∘ c) (deriv (chartAt B p ∘ c) t) t :=
    (hchart_c2.differentiableAt (by norm_num)).hasDerivAt
  have hd2 : HasDerivAt (deriv (chartAt B p ∘ c)) (deriv (deriv (chartAt B p ∘ c)) t) t := by
    have h1 : ContDiffAt ℝ 1 (deriv (chartAt B p ∘ c)) t := by
      have hf := hchart_c2.fderiv_right (m := 1) (by norm_num)
      have heval : ContDiff ℝ 1 (fun L : ℝ →L[ℝ] B ↦ L 1) :=
        (ContinuousLinearMap.apply ℝ B (1 : ℝ)).contDiff
      exact (heval.contDiffAt.comp t hf).congr_of_eventuallyEq
        (Eventually.of_forall fun _ ↦ fderiv_apply_one_eq_deriv.symm)
    exact (h1.differentiableAt one_ne_zero).hasDerivAt
  obtain ⟨_, A, hA_chr, hA_ode⟩ := hc.2 t p hp
  have hA_eq : A (chartAt B p (c t)) (deriv (chartAt B p ∘ c) t) (deriv (chartAt B p ∘ c) t) =
      christoffelSecondKind (chartComponents g p) (chartAt B p (c t))
        (deriv (chartAt B p ∘ c) t) (deriv (chartAt B p ∘ c) t) :=
    eq_christoffelSecondKind_of_isChristoffel g p hA_chr ((chartAt B p).map_source hp) _ _
  have hdd : deriv (deriv (chartAt B p ∘ c)) t =
      -christoffelSecondKind (chartComponents g p) (chartAt B p (c t))
        (deriv (chartAt B p ∘ c) t) (deriv (chartAt B p ∘ c) t) := by
    rw [← hA_eq]
    exact eq_neg_of_add_eq_zero_left hA_ode
  have hpair_ev : (extChartAt (IB).tangent a ∘ liftedCurve c) =ᶠ[𝓝 t]
      fun s ↦ (chartAt B p (c s), deriv (chartAt B p ∘ c) s) := by
    filter_upwards [hmem_nhds] with s hs
    exact extChartAt_tangent_liftedCurve rfl (hc_diff s) hs
  have hpair_deriv : HasDerivAt (extChartAt (IB).tangent a ∘ liftedCurve c)
      (deriv (chartAt B p ∘ c) t,
        -christoffelSecondKind (chartComponents g p) (chartAt B p (c t))
          (deriv (chartAt B p ∘ c) t) (deriv (chartAt B p ∘ c) t)) t := by
    have hprod := hd1.prodMk (hdd ▸ hd2)
    exact HasDerivAt.congr_of_eventuallyEq hprod hpair_ev
  have hspray_coord := metricSpray_coordinates g a a hp
  have htriv_snd : (trivializationAt B (TangentSpace IB) p a).2 = deriv (chartAt B p ∘ c) t :=
    (deriv_chartAt_eq_trivializationAt_snd (hc_diff t) hp).symm
  have ha_triv : a ∈ (trivializationAt (B × B) (TangentSpace (IB).tangent) a).baseSet :=
    mem_baseSet_trivializationAt _ _ a
  have hspray_val : (metricSpray g a : B × B) =
      (deriv (chartAt B p ∘ c) t,
        -christoffelSecondKind (chartComponents g p) (chartAt B p (c t))
          (deriv (chartAt B p ∘ c) t) (deriv (chartAt B p ∘ c) t)) := by
    have h1 : (trivializationAt (B × B) (TangentSpace (IB).tangent) a
          (TotalSpace.mk' (B × B) a (metricSpray g a))).2 = metricSpray g a := by
      rw [← Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ ha_triv,
        TangentBundle.continuousLinearMapAt_trivializationAt_eq_core
          ((TangentBundle.mem_chart_source_iff a a).2 hp)]
      exact (tangentBundleCore (IB).tangent TM).coordChange_self (achart (ModelProd B B) a) a
        (mem_chart_source _ a) (metricSpray g a)
    rw [← h1]
    change (trivializationAt (B × B) (TangentSpace (IB).tangent) a
      (TotalSpace.mk' (B × B) a (metricSpray g a))).2 = _
    rw [hspray_coord]
    have ha_proj : a.proj = p := rfl
    simp only [ha_proj, htriv_snd, extChartAt_coe, modelWithCornersSelf_coe, Function.id_comp]
    rfl
  have hcont : ContinuousAt (liftedCurve (B := B) c) t := by
    have h1 := ((chartAt (ModelProd B B) a).continuousOn_symm.continuousAt
      ((chartAt (ModelProd B B) a).open_target.mem_nhds
        ((chartAt (ModelProd B B) a).map_source (mem_chart_source _ a))))
    have h2 := h1.comp_of_eq hpair_deriv.continuousAt (by rfl)
    refine h2.congr ?_
    filter_upwards [hmem_nhds] with s hs
    have hmem_s : liftedCurve c s ∈ (chartAt (ModelProd B B) a).source :=
      (TangentBundle.mem_chart_source_iff _ a).2 hs
    exact (chartAt (ModelProd B B) a).left_inv hmem_s
  refine ⟨hcont.continuousWithinAt, ?_⟩
  have hfl_fd : HasFDerivAt (writtenInExtChartAt 𝓘(ℝ) (IB).tangent t (liftedCurve (B := B) c))
      ((1 : ℝ →L[ℝ] ℝ).smulRight (metricSpray g a)) t := by
    rw [hspray_val]
    exact hpair_deriv.hasFDerivAt
  have hfl_fd' : HasFDerivAt (writtenInExtChartAt 𝓘(ℝ) (IB).tangent t (liftedCurve (B := B) c))
      ((tangentSpaceCastModel (IB).tangent a).toContinuousLinearMap.comp
        (((1 : ℝ →L[ℝ] ℝ).smulRight (metricSpray g a)).comp
          (tangentSpaceCastModel 𝓘(ℝ) t).symm.toContinuousLinearMap)) t :=
    hfl_fd.congr_fderiv (by ext <;> rfl)
  exact hfl_fd'.hasFDerivWithinAt

/-- Every `UnitLine` curve is the projection of a unique geodesic flow orbit. -/
theorem flow_of_unitLine (g : SmoothMetric B M) {c : ℝ → M} (hc : UnitLine g c) :
    ∃ z : g.Sphere, ∀ t : ℝ, liftedCurve c t = (g.flow t z).val ∧ c t = g.base (g.flow t z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hc_diff : ∀ t, MDifferentiableAt 𝓘(ℝ) IB c t := fun t ↦ (hc.1 t).mdifferentiableAt (by simp)
  have hint := unitLine_isMIntegralCurve g hc
  have hnorm0 : ‖(liftedCurve (B := B) c 0).snd‖ = 1 := by
    let p := c 0
    have hp : c 0 ∈ (chartAt B p).source := mem_chart_source B p
    have h1 := (hc.2 0 p hp).1
    have htriv : deriv (chartAt B p ∘ c) 0 =
        (trivializationAt B (TangentSpace IB) p (liftedCurve c 0)).2 :=
      deriv_chartAt_eq_trivializationAt_snd (hc_diff 0) hp
    rw [htriv] at h1
    have hbase :
        (liftedCurve (B := B) c 0).proj ∈ (trivializationAt B (TangentSpace IB) p).baseSet := by
      rw [TangentBundle.trivializationAt_baseSet]; exact hp
    have hsymm : (trivializationAt B (TangentSpace IB) p).symm (liftedCurve (B := B) c 0).proj
        (trivializationAt B (TangentSpace IB) p (liftedCurve (B := B) c 0)).2 =
        (liftedCurve (B := B) c 0).snd :=
      (trivializationAt B (TangentSpace IB) p).symm_apply_apply_mk hbase _
    have hcm := g.toNondegenerateMetric.chartMetric_extChartAt_apply (x₀ := p)
      (show (liftedCurve (B := B) c 0).proj ∈ (extChartAt IB p).source by
        rw [extChartAt_source]; exact hp)
    change g.toNondegenerateMetric.chartMetric p
      (extChartAt IB p (liftedCurve (B := B) c 0).proj) _ _ = 1 at h1
    rw [hcm, hsymm, g.toNondegenerateMetric_apply] at h1
    change inner ℝ (liftedCurve (B := B) c 0).snd (liftedCurve (B := B) c 0).snd = 1 at h1
    rw [real_inner_self_eq_norm_sq] at h1
    nlinarith [norm_nonneg (liftedCurve (B := B) c 0).snd]
  let z : g.Sphere := ⟨liftedCurve c 0, hnorm0⟩
  refine ⟨z, fun t ↦ ?_⟩
  have heq : liftedCurve c t = (g.flow t z).val :=
    (globalFlow_eq_of_isMIntegralCurve (I := (IB).tangent)
      contMDiff_one_geodesicSpray UnitTangent.complete_spray hint t).symm
  exact ⟨heq, congrArg TotalSpace.proj heq⟩

end GeodesicBridge

/-! ### Step 2b: Smooth surface flow box, sectionReturn conjugacy, and spectrum equivalence -/

section FlowBoxAndSpectrum

open Grassmannian Grassmannian.Surface

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "Mc" => OrientationCover 𝓘(ℝ, B) M
local notation "TMc" => TangentBundle 𝓘(ℝ, B) (OrientationCover 𝓘(ℝ, B) M)
local notation "P" => ℝ × ℝ

/-- If `f : E → F` is `C^∞` at every point in a neighborhood of `a` and has an invertible strict
derivative at `a`, then its local inverse is `C^∞` at every point in a neighborhood of `f a`. -/
theorem eventually_contDiffAt_infty_localInverse {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : E → F} {f' : E ≃L[ℝ] F} {a : E}
    (hf_nhds : ∀ᶠ x in 𝓝 a, ContDiffAt ℝ ∞ f x)
    (hf' : HasStrictFDerivAt f f'.toContinuousLinearMap a) :
    ∀ᶠ y in 𝓝 (f a), ContDiffAt ℝ ∞ (hf'.localInverse f f' a) y := by
  let φ := hf'.toOpenPartialHomeomorph f
  have hcont_fd : ContinuousAt (fderiv ℝ f) a :=
    (hf_nhds.self_of_nhds.fderiv_right (m := 1) (by norm_num)).continuousAt
  have hopen : ∀ᶠ x in 𝓝 a, IsUnit (f'.symm.toContinuousLinearMap.comp (fderiv ℝ f x)) := by
    have h0 : f'.symm.toContinuousLinearMap.comp (fderiv ℝ f a) = 1 := by
      rw [hf'.hasFDerivAt.fderiv]
      apply ContinuousLinearMap.ext; intro v; simp
    have hcomp : ContinuousAt (fun x ↦ f'.symm.toContinuousLinearMap.comp (fderiv ℝ f x)) a :=
      ((ContinuousLinearMap.compL ℝ E F E f'.symm.toContinuousLinearMap).continuous.continuousAt
        ).comp hcont_fd
    exact hcomp.tendsto.eventually (by rw [h0]; exact Units.isOpen.mem_nhds isUnit_one)
  have hsymm_t : Tendsto φ.symm (𝓝 (f a)) (𝓝 a) := by
    have h1 := (φ.symm.continuousAt hf'.image_mem_toOpenPartialHomeomorph_target).tendsto
    have h0 : φ.symm (f a) = a := hf'.localInverse_apply_image
    rwa [h0] at h1
  filter_upwards [φ.open_target.mem_nhds hf'.image_mem_toOpenPartialHomeomorph_target,
    hsymm_t.eventually hf_nhds, hsymm_t.eventually hopen] with y hy hfy hunit
  obtain ⟨u, hu⟩ := hunit
  let uval : E →L[ℝ] E := u.val
  let uinv : E →L[ℝ] E := u.inv
  let e_x : E ≃L[ℝ] F := {
    toLinearMap := (f'.toContinuousLinearMap.comp uval).toLinearMap
    invFun := fun w ↦ uinv (f'.symm w)
    left_inv := fun v ↦ by
      change uinv (f'.symm (f' (uval v))) = v
      rw [f'.symm_apply_apply]
      exact congrArg (fun L : E →L[ℝ] E ↦ L v) u.inv_val
    right_inv := fun w ↦ by
      change f' (uval (uinv (f'.symm w))) = w
      have h1 : uval (uinv (f'.symm w)) = f'.symm w :=
        congrArg (fun L : E →L[ℝ] E ↦ L (f'.symm w)) u.val_inv
      rw [h1, f'.apply_symm_apply]
    continuous_toFun := (f'.toContinuousLinearMap.comp uval).continuous
    continuous_invFun := uinv.continuous.comp f'.symm.continuous }
  have he_x : e_x.toContinuousLinearMap = fderiv ℝ f (φ.symm y) := by
    apply ContinuousLinearMap.ext; intro v
    change f' (uval v) = fderiv ℝ f (φ.symm y) v
    have h1 : f'.symm (fderiv ℝ f (φ.symm y) v) = uval v :=
      congrArg (fun L : E →L[ℝ] E ↦ L v) hu.symm
    rw [← h1, f'.apply_symm_apply]
  exact φ.contDiffAt_symm hy (f₀' := e_x)
    (he_x.symm ▸ (hfy.differentiableAt (by simp)).hasFDerivAt) hfy

private theorem smooth_flowBox_inv_local {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E]
    (L : (ℝ × P) ≃L[ℝ] E) {x : E} {F : ℝ × E → E}
    (hf : ∀ᶠ v in 𝓝 ((0 : ℝ), x), ContDiffAt ℝ ∞ F v)
    (ht : HasDerivAt (fun t ↦ F (t, x)) (L (1, 0)) (0 : ℝ))
    (h0 : ∀ᶠ y in 𝓝 x, F (0, y) = y) :
    ∃ b : OpenPartialHomeomorph (ℝ × P) E, 0 ∈ b.source ∧ b 0 = x ∧
      (∀ z, b z = F (z.1, x + L (0, z.2))) ∧ ∀ᶠ y in 𝓝 x, ContDiffAt ℝ ∞ b.symm y := by
  let K : ℝ × P → E := fun z ↦ F (z.1, x + L (0, z.2))
  have hx : F (0, x) = x := h0.self_of_nhds
  have hk : K 0 = x := by
    change F (0, x + L 0) = x
    rw [map_zero, add_zero, hx]
  have hg_cd : ContDiff ℝ ∞ (fun z : ℝ × P ↦ (z.1, x + L (0, z.2))) :=
    contDiff_fst.prodMk (contDiff_const.add
      (L.contDiff.comp (contDiff_const.prodMk contDiff_snd)))
  have hg0 : ((0 : ℝ), x + L (0, 0)) = (0, x) := by
    change ((0 : ℝ), x + L 0) = (0, x)
    rw [map_zero, add_zero]
  have ha_nhds : ∀ᶠ z in 𝓝 (0 : ℝ × P), ContDiffAt ℝ ∞ K z := by
    have hgt : Tendsto (fun z : ℝ × P ↦ (z.1, x + L (0, z.2))) (𝓝 0) (𝓝 ((0 : ℝ), x)) := by
      have h1 := (hg_cd.continuous.continuousAt (x := (0 : ℝ × P))).tendsto
      rwa [show ((0 : ℝ × P).1, x + L (0, (0 : ℝ × P).2)) = ((0 : ℝ), x) from hg0] at h1
    exact (hgt.eventually hf).mono fun z hz ↦ hz.comp z hg_cd.contDiffAt
  have ha : ContDiffAt ℝ ∞ K 0 := ha_nhds.self_of_nhds
  have hkt : HasDerivAt (fun t ↦ K (t, 0)) (L (1, 0)) (0 : ℝ) := by
    change HasDerivAt (fun t ↦ F (t, x + L 0)) _ _
    simpa using ht
  have hks : ∀ᶠ y in 𝓝 (0 : P), K (0, y) = K 0 + L (0, y) := by
    have h : Tendsto (fun y : P ↦ x + L (0, y)) (𝓝 0) (𝓝 x) := by
      have hc : Continuous (fun y : P ↦ x + L (0, y)) := by fun_prop
      simpa only [show L (0, 0) = 0 from map_zero L, add_zero] using hc.tendsto 0
    rw [hk]
    exact h.eventually h0
  have hd := flowBox_derivative L (ha.differentiableAt (by simp)) hkt hks
  have hn : (∞ : ℕ∞ω) ≠ 0 := by simp
  have hstrict : HasStrictFDerivAt K L.toContinuousLinearMap 0 := ha.hasStrictFDerivAt hd hn
  refine ⟨ha.toOpenPartialHomeomorph K hd hn, ha.mem_toOpenPartialHomeomorph_source hd hn,
    hk, fun _ ↦ rfl, ?_⟩
  have hi := eventually_contDiffAt_infty_localInverse ha_nhds hstrict
  rw [hk] at hi
  exact hi

private theorem smooth_flowCoords_local {N E : Type*} [TopologicalSpace N]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {φ : Flow ℝ N} {p : N}
    (a : OpenPartialHomeomorph N E) (L : (ℝ × P) ≃L[ℝ] E) (hp : p ∈ a.source)
    (hf : ∀ᶠ v in 𝓝 ((0 : ℝ), a p), ContDiffAt ℝ ∞ (fun v : ℝ × E ↦ a (φ v.1 (a.symm v.2))) v)
    (ht : HasDerivAt (fun t ↦ a (φ t p)) (L (1, 0)) (0 : ℝ)) :
    ∃ d : FlowCoordinates φ p P, ∃ (σ : P → E) (prj : E → P) (τ : E → ℝ),
      σ 0 = a p ∧ (∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ σ y) ∧
      (∀ᶠ z in 𝓝 (a p), ContDiffAt ℝ ∞ prj z) ∧
      (∀ᶠ z in 𝓝 (a p), ContDiffAt ℝ ∞ τ z) ∧
      d.slice = a.symm ∘ σ ∧ d.project = prj ∘ a ∧ d.clock = τ ∘ a := by
  let F := fun v : ℝ × E ↦ a (φ v.1 (a.symm v.2))
  have h0 : ∀ᶠ y in 𝓝 (a p), F (0, y) = y := by
    filter_upwards [a.open_target.mem_nhds (a.map_source hp)] with y hy
    simp [F, a.right_inv hy]
  have hg : HasDerivAt (fun t ↦ F (t, a p)) (L (1, 0)) (0 : ℝ) := by
    simpa only [F, a.left_inv hp] using ht
  obtain ⟨b, hb, hx, hf', hi⟩ := smooth_flowBox_inv_local L (F := F) hf hg h0
  let v : P → E := fun y ↦ a p + L (0, y)
  have hv : ContDiff ℝ ∞ v :=
    contDiff_const.add (L.contDiff.comp (contDiff_const.prodMk contDiff_id))
  have hv0 : v 0 = a p := by
    change a p + L 0 = a p
    rw [map_zero, add_zero]
  have hvt : Tendsto v (𝓝 (0 : P)) (𝓝 (a p)) := by
    have h1 := (hv.continuous.continuousAt (x := (0 : P))).tendsto
    rwa [hv0] at h1
  have hs : ∀ᶠ y in 𝓝 0, b (0, y) = v y := by
    filter_upwards [hvt.eventually h0] with y hy
    rw [hf']
    exact hy
  have hm : Tendsto (fun z : ℝ × P ↦ φ z.1 (a.symm (v z.2))) (𝓝 0) (𝓝 p) := by
    have h1 : Tendsto (fun z : ℝ × P ↦ a.symm (v z.2)) (𝓝 0) (𝓝 p) := by
      have hc := (a.symm.continuousAt (a.map_source hp)).tendsto.comp hvt
      rw [a.left_inv hp] at hc
      exact hc.comp (continuousAt_snd (p := (0 : ℝ × P))).tendsto
    have hh := φ.cont'.continuousAt.tendsto (x := ((0 : ℝ), p))
    change Tendsto (Function.uncurry φ.toFun) (𝓝 (0, p)) (𝓝 (φ 0 p)) at hh
    rw [φ.map_zero_apply] at hh
    exact hh.comp (continuousAt_fst.tendsto.prodMk_nhds h1)
  let d : FlowCoordinates φ p P :=
    { toOpenPartialHomeomorph := a.trans b.symm
      mem := ⟨hp, show a p ∈ b.target by rw [← hx]; exact b.map_source hb⟩
      center := by
        change b.symm (a p) = 0
        rw [← hx, b.left_inv hb]
      time := by
        filter_upwards [hm (a.open_source.mem_nhds hp),
          continuousAt_snd.eventually hs] with z hz hz'
        change a.symm (b z) = φ z.1 (a.symm (b (0, z.2)))
        rw [hz', hf']
        exact a.left_inv hz }
  refine ⟨d, fun y ↦ b (0, y), fun x ↦ (b.symm x).2, fun x ↦ (b.symm x).1, hx, ?_,
    hi.mono fun z hz ↦ contDiffAt_snd.comp z hz, hi.mono fun z hz ↦ contDiffAt_fst.comp z hz,
    rfl, rfl, rfl⟩
  filter_upwards [hs.eventually_nhds] with y hy
  exact hv.contDiffAt.congr_of_eventuallyEq hy

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
/-- Smooth (`C^∞`) local ambient inverse to `tangentMap IB IB (OrientationLift.projection B M)`. -/
private theorem smooth_ambient_inverse (g : SmoothMetric B M)
    (p : (OrientationLift.metric g).Sphere) :
    ∃ Q : TM → TMc,
      (∀ᶠ z in 𝓝 (OrientationLift.sphereProjection g p).val,
        ContMDiffAt (IB).tangent (IB).tangent ∞ Q z) ∧
      ∀ᶠ z in 𝓝 p, Q (tangentMap IB IB (OrientationLift.projection B M) z.val) = z.val := by
  have hf : IsLocalDiffeomorph IB IB ∞ (OrientationLift.projection B M) :=
    OrientationCover.isLocalDiffeomorph_proj
  have h := hf p.val.proj
  let e := h.localInverse
  have hd (x : Mc) (hx : x ∈ e.target) :
      ContMDiffAt IB IB ∞ e (OrientationLift.projection B M x) := by
    have he : OrientationLift.projection B M x ∈ e.source := by
      have hm := e.map_target hx
      have hn : OrientationLift.projection B M (e (e.invFun x)) = e.invFun x :=
        h.localInverse_right_inv hm
      rw [show e (e.invFun x) = x from e.right_inv hx] at hn
      rwa [hn]
    exact e.contMDiffOn_toFun.contMDiffAt (e.open_source.mem_nhds he)
  have hp : p.val.proj ∈ e.target := h.localInverse_mem_target
  have hsrc : (OrientationLift.sphereProjection g p).val.proj ∈ e.source := by
    have hm := e.map_target hp
    have hn : OrientationLift.projection B M (e (e.invFun p.val.proj)) = e.invFun p.val.proj :=
      h.localInverse_right_inv hm
    rw [show e (e.invFun p.val.proj) = p.val.proj from e.right_inv hp] at hn
    change OrientationLift.projection B M p.val.proj ∈ e.source
    rwa [hn]
  refine ⟨tangentMap IB IB e, ?_, ?_⟩
  · have hc : Continuous (fun z : TM ↦ z.proj) := FiberBundle.continuous_proj B (TangentSpace IB)
    filter_upwards [hc.continuousAt.preimage_mem_nhds (e.open_source.mem_nhds hsrc)] with z hz
    exact (e.contMDiffOn_toFun.contMDiffAt (e.open_source.mem_nhds hz)).contMDiffAt_tangentMap
      (X := z) (m := ∞) (by simp)
  · have hc : Continuous (fun z : TMc ↦ z.proj) := FiberBundle.continuous_proj B (TangentSpace IB)
    filter_upwards [continuous_subtypeVal.continuousAt.tendsto.eventually
      (hc.continuousAt.preimage_mem_nhds (e.open_target.mem_nhds hp))] with z hz
    have h₁ := (hd _ hz).mdifferentiableAt (by simp)
    have h₂ := (hf.contMDiff z.val.proj).mdifferentiableAt (by simp)
    rw [← tangentMap_comp_at z.val h₁ h₂]
    have hu : UniqueMDiffWithinAt IB e.target z.val.proj := e.open_target.uniqueMDiffOn _ hz
    exact (tangentMapWithin_eq_tangentMap hu (h₁.comp _ h₂)).symm.trans
      ((tangentMapWithin_congr (fun _ h' ↦ h.localInverse_eqOn_left h') z.val hz).trans
        ((tangentMapWithin_eq_tangentMap hu mdifferentiableAt_id).trans
          (congrFun tangentMap_id z.val)))

private theorem exists_smooth_cover_flowBox (g : SmoothMetric B M)
    (phat : (OrientationLift.metric g).Sphere) :
    ∃ (D : FlowCoordinates (OrientationLift.metric g).flow phat P) (Fpu : TMc → P) (Fcu : TMc → ℝ),
      (∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (D.slice w).val) y) ∧
      (∀ᶠ z in 𝓝 phat.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fpu z) ∧
      D.project =ᶠ[𝓝 phat] (fun w ↦ Fpu w.val) ∧
      (∀ᶠ z in 𝓝 phat.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fcu z) ∧
      D.clock =ᶠ[𝓝 phat] (fun w ↦ Fcu w.val) := by
  let gu := OrientationLift.metric g
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨gu.toRiemannianMetric⟩
  let o := OrientationLift.canonical B M
  obtain ⟨c, hp, _, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o phat
  let e : (B × ℝ) ≃L[ℝ] (B × ℝ) := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  have hx : c.chart e phat ∈ c.target e := c.read_mem e hp
  have hdim : finrank ℝ (B × ℝ) = 3 := by
    rw [finrank_prod, (Fact.out : finrank ℝ B = 2), finrank_self]
  have hspan :
      Submodule.span ℝ
        ({c.X e (c.chart e phat), c.H e (c.chart e phat), e (0, 1)} : Set (B × ℝ)) = ⊤ :=
    (c.frame_equations_of_le e le_rfl hx).frame_span
  obtain ⟨L, hL⟩ := transverse_frame hdim hspan
  have hvel : HasDerivAt (fun t ↦ c.chart e (gu.flow t phat)) (L (1, 0)) (0 : ℝ) := by
    rw [hL]
    have h := c.hasDerivAt_orbit_of_le e le_rfl (show gu.flow 0 phat ∈ c.source by simpa using hp)
    rwa [Flow.map_zero_apply] at h
  have hjoint : ∀ᶠ v in 𝓝 ((0 : ℝ), c.chart e phat), ContDiffAt ℝ ∞
      (fun w : ℝ × (B × ℝ) ↦ c.chart e (gu.flow w.1 ((c.chart e).symm w.2))) v := by
    have hsrc : gu.flow 0 ((c.chart e).symm (c.chart e phat)) ∈ c.source := by
      rw [(c.chart e).left_inv hp, Flow.map_zero_apply]; exact hp
    have hcont : ContinuousAt (fun w : ℝ × (B × ℝ) ↦ gu.flow w.1 ((c.chart e).symm w.2))
        (0, c.chart e phat) :=
      gu.flow.cont'.continuousAt.comp
        (continuousAt_fst.prodMk
          (((c.chart e).symm.continuousAt (x := ((0 : ℝ), c.chart e phat).2) hx).comp
            continuousAt_snd))
    filter_upwards [continuousAt_snd.preimage_mem_nhds ((c.chart e).open_target.mem_nhds hx),
      hcont.preimage_mem_nhds (c.open_source.mem_nhds hsrc)] with v hv1 hv2
    exact c.joint_flow e c le_rfl (p := v) hv1 hv2
  obtain ⟨D, σ, prj, clk, h0, hσ, hprj, hclk, hds, hdp, hdc⟩ :=
    smooth_flowCoords_local (φ := gu.flow) (c.chart e) L hp hjoint hvel
  have hread_nhds : ∀ᶠ z in 𝓝 phat.val, ContMDiffAt (IB).tangent 𝓘(ℝ, B × ℝ) ∞ (c.read e) z := by
    have hproj_cont : Continuous (fun z : TMc ↦ z.proj) :=
      FiberBundle.continuous_proj B (TangentSpace IB)
    have hax_cont : ContinuousAt
        (fun z : TMc ↦ inner ℝ (Surface.direction c.s z.proj c.δ) z.snd) phat.val :=
      (c.analytic_axis hp.1).continuousAt
    filter_upwards [hproj_cont.continuousAt.preimage_mem_nhds (c.isOpen.mem_nhds hp.1),
      hax_cont.eventually (Ioi_mem_nhds hp.2)] with z hz1 hz2
    have hnorm_s : ContMDiffAt IB (IB).tangent ∞
        (fun x ↦ TotalSpace.mk' B x (Surface.normal c.s x c.δ)) z.proj :=
      ((c.frame.contMDiffAt c.isOpen hz1 0).const_smul_section (a := -Real.sin c.δ)).add_section
        ((c.frame.contMDiffAt c.isOpen hz1 1).const_smul_section (a := Real.cos c.δ))
    have hn : ContMDiffAt (IB).tangent 𝓘(ℝ) ∞
        (fun y : TMc ↦ inner ℝ (Surface.normal c.s y.proj c.δ) y.snd) z :=
      ContMDiffAt.inner_bundle (E := fun x : Mc ↦ TangentSpace IB x)
        (b := fun y : TMc ↦ y.proj) (v := fun y ↦ Surface.normal c.s y.proj c.δ)
        (w := fun y ↦ y.snd) (hnorm_s.comp z (Bundle.contMDiffAt_proj _)) contMDiffAt_id
    have hθ : ContMDiffAt (IB).tangent 𝓘(ℝ) ∞
        (fun y : TMc ↦ Surface.polarAngle c.s y.proj c.δ y.snd) z :=
      contMDiffAt_const.add ((Real.contDiff_arctan.contDiffAt.contMDiffAt).comp _
        (hn.div₀ (c.analytic_axis hz1) hz2.ne'))
    have hc : ContMDiffAt IB IB ∞ (chartAt B c.center) z.proj :=
      contMDiffOn_chart.contMDiffAt ((chartAt B c.center).open_source.mem_nhds (c.sub hz1))
    exact e.contDiff.contDiffAt.contMDiffAt.comp _
      ((hc.comp _ (Bundle.contMDiffAt_proj _)).prodMk_space hθ)
  refine ⟨D, prj ∘ c.read e, clk ∘ c.read e, ?_, ?_, ?_, ?_, ?_⟩
  · have ht : Tendsto σ (𝓝 (0 : P)) (𝓝 (c.chart e phat)) := by
      simpa only [h0] using hσ.self_of_nhds.continuousAt.tendsto
    have hdec_nhds : ∀ᶠ w in 𝓝 (c.chart e phat),
        ContMDiffAt 𝓘(ℝ, B × ℝ) (IB).tangent ∞ (c.decode e) w :=
      Filter.Eventually.mono ((c.chart e).open_target.mem_nhds hx) fun w hw ↦ c.analytic_decode e hw
    have hev_sl : (fun w ↦ (D.slice w).val) =ᶠ[𝓝 (0 : P)] fun w ↦ c.decode e (σ w) := by
      filter_upwards [ht ((c.chart e).open_target.mem_nhds hx)] with y hy
      rw [hds, Function.comp_apply, c.chart_symm_val e hy]
    filter_upwards [hσ, ht.eventually hdec_nhds, hev_sl.eventually_nhds] with y hy hdecy hevy
    exact (hdecy.comp y hy.contMDiffAt).congr_of_eventuallyEq hevy
  · have hrt : Tendsto (c.read e) (𝓝 phat.val) (𝓝 (c.chart e phat)) := by
      have h1 : c.read e phat.val = c.chart e phat := rfl
      simpa [h1] using (c.analytic_read e hp).continuousAt.tendsto
    filter_upwards [hread_nhds, hrt.eventually hprj] with z hrz hprjz
    exact hprjz.contMDiffAt.comp z hrz
  · rw [hdp]; exact EventuallyEq.rfl
  · have hrt : Tendsto (c.read e) (𝓝 phat.val) (𝓝 (c.chart e phat)) := by
      have h1 : c.read e phat.val = c.chart e phat := rfl
      simpa [h1] using (c.analytic_read e hp).continuousAt.tendsto
    filter_upwards [hread_nhds, hrt.eventually hclk] with z hrz hclkz
    exact hclkz.contMDiffAt.comp z hrz
  · rw [hdc]; exact EventuallyEq.rfl

/-- Build a `C^∞` regular flow box at any unit tangent vector `p` on any closed smooth surface
(without assuming orientability), with `C^∞` slice and `C^∞` ambient projection/clock extensions
on open neighborhoods. -/
theorem exists_smooth_surface_flowBox (g : SmoothMetric B M) (p : g.Sphere) :
    ∃ (e₀ : FlowCoordinates g.flow p P) (Fp : TM → P) (Fc : TM → ℝ),
      (∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₀.slice w).val) y) ∧
      (∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp z) ∧
      e₀.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val) ∧
      (∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc z) ∧
      e₀.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val) := by
  let πg := OrientationLift.sphereProjection g
  let TP := tangentMap IB IB (OrientationLift.projection B M)
  obtain ⟨phat, hphat⟩ := (Grassmannian.OrientationLift.sphereTwoSheeted g).surjective p
  obtain ⟨D, Fpu, Fcu, hDsl, hFpu, hFpu_eq, hFcu, hFcu_eq⟩ := exists_smooth_cover_flowBox g phat
  obtain ⟨Q, hQ, hQ_inv⟩ := smooth_ambient_inverse g phat
  have hloc : IsLocalHomeomorph πg := Grassmannian.Surfaces.Dynamics.local_sphereProjection g
  obtain ⟨h, hphath, hheq⟩ := hloc phat
  have hheq' : ∀ x, OrientationLift.sphereProjection g x = h x := congrFun hheq
  have hp_tgt : p ∈ h.target := by
    rw [← hphat, hheq']
    exact h.map_source hphath
  have hsymm_p : h.symm p = phat := by
    rw [← hphat, hheq', h.left_inv hphath]
  let e₀ : FlowCoordinates g.flow p P :=
    { toOpenPartialHomeomorph := h.symm.trans D.toOpenPartialHomeomorph
      mem := ⟨hp_tgt, by change h.symm p ∈ D.source; rw [hsymm_p]; exact D.mem⟩
      center := by
        change D.toOpenPartialHomeomorph (h.symm p) = 0
        rw [hsymm_p]
        exact D.center
      time := by
        have ht1 : Tendsto (fun w : ℝ × P ↦ D.toOpenPartialHomeomorph.symm w) (𝓝 0) (𝓝 phat) := by
          have hc := D.toOpenPartialHomeomorph.symm.continuousAt D.target_zero
          simpa [show D.toOpenPartialHomeomorph.symm 0 = phat from D.slice_zero] using hc.tendsto
        have ht2 : Tendsto (fun w : ℝ × P ↦ D.slice w.2) (𝓝 0) (𝓝 phat) :=
          D.slice_tendsto.comp continuousAt_snd.tendsto
        filter_upwards [D.time, ht1 (h.open_source.mem_nhds hphath),
          ht2 (h.open_source.mem_nhds hphath)] with w hw hw1 hw2
        change h (D.invFun w) = g.flow w.1 (h (D.invFun (0, w.2)))
        rw [hw, ← hheq', ← hheq', Grassmannian.OrientationLift.sphereProjection_flow g] }
  have he₀_slice : ∀ᶠ y in 𝓝 (0 : P), (e₀.slice y).val = TP (D.slice y).val := by
    filter_upwards [D.slice_tendsto (h.open_source.mem_nhds hphath)] with y hy
    change (h (D.slice y)).val = TP (D.slice y).val
    rw [← hheq']
    rfl
  have hTP : ContMDiff (IB).tangent (IB).tangent ∞ TP :=
    (show ContMDiff IB IB ∞ (OrientationLift.projection B M) from OrientationCover.contMDiff_proj
      ).contMDiff_tangentMap (m := ∞) (by simp)
  have he₀_sl_smooth :
      ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₀.slice w).val) y := by
    filter_upwards [hDsl, he₀_slice.eventually_nhds] with y hy hevy
    have hcomp : ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ TP (D.slice w).val) y :=
      (hTP (D.slice y).val).comp y hy
    exact hcomp.congr_of_eventuallyEq hevy
  have hQ_symm : ∀ᶠ w in 𝓝 p, Q w.val = (h.symm w).val := by
    have hcont : Tendsto h.symm (𝓝 p) (𝓝 phat) := by
      simpa [hsymm_p] using (h.symm.continuousAt hp_tgt).tendsto
    filter_upwards [hcont hQ_inv, h.open_target.mem_nhds hp_tgt] with w hw hwt
    have hv : TP (h.symm w).val = w.val := by
      change (OrientationLift.sphereProjection g (h.symm w)).val = w.val
      rw [hheq', h.right_inv hwt]
    rw [← hv]
    exact hw
  have hQp : Q p.val = phat.val := by
    have := hQ_symm.self_of_nhds
    rwa [hsymm_p] at this
  have hQ_p : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent (IB).tangent ∞ Q z := by
    rwa [← hphat]
  have hQt : Tendsto Q (𝓝 p.val) (𝓝 phat.val) := by
    simpa [hQp] using hQ_p.self_of_nhds.continuousAt.tendsto
  have hFp_comp : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ (Fpu ∘ Q) z := by
    filter_upwards [hQ_p, hQt.eventually hFpu] with z hQz hFpuz
    exact hFpuz.comp z hQz
  have hFc_comp : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ (Fcu ∘ Q) z := by
    filter_upwards [hQ_p, hQt.eventually hFcu] with z hQz hFcuz
    exact hFcuz.comp z hQz
  have hcont : Tendsto h.symm (𝓝 p) (𝓝 phat) := by
    simpa [hsymm_p] using (h.symm.continuousAt hp_tgt).tendsto
  have hFp_ev : e₀.project =ᶠ[𝓝 p] (fun w ↦ (Fpu ∘ Q) w.val) := by
    filter_upwards [hcont hFpu_eq, hQ_symm] with w hw1 hw2
    change D.project (h.symm w) = Fpu (Q w.val)
    rw [hw2]
    exact hw1
  have hFc_ev : e₀.clock =ᶠ[𝓝 p] (fun w ↦ (Fcu ∘ Q) w.val) := by
    filter_upwards [hcont hFcu_eq, hQ_symm] with w hw1 hw2
    change D.clock (h.symm w) = Fcu (Q w.val)
    rw [hw2]
    exact hw1
  exact ⟨e₀, Fpu ∘ Q, Fcu ∘ Q, he₀_sl_smooth, hFp_comp, hFp_ev, hFc_comp, hFc_ev⟩

omit [Fact (finrank ℝ B = 2)] in
/-- Smoothness of `e₀.poincare T` and `e₀.returnTime T` on a neighborhood of `0` for any period
`T` of `p`, given a `C^∞` flow box. -/
theorem contDiffAt_poincare_of_smooth_flowBox (g : SmoothMetric B M)
    {p : g.Sphere} {T : ℝ} (hT : g.flow T p = p)
    (e₀ : FlowCoordinates g.flow p P) {Fp : TM → P} {Fc : TM → ℝ}
    (hsl : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₀.slice w).val) y)
    (hFp : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp z)
    (hFp_ev : e₀.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val))
    (hFc : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc z)
    (hFc_ev : e₀.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val)) :
    (∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ (e₀.poincare T) y) ∧
    (∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ (e₀.returnTime T) y) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hspray : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞
      (fun w ↦ (g.flow T (e₀.slice w)).val) y := by
    filter_upwards [hsl] with y hy
    have h1 : ContMDiffAt 𝓘(ℝ, P) (𝓘(ℝ).prod (IB).tangent) ∞
        (fun w ↦ (T, (e₀.slice w).val)) y :=
      contMDiffAt_const.prodMk hy
    have h2 : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) (IB).tangent ∞
        (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (T, (e₀.slice y).val) :=
      UnitTangent.smooth_sprayFlow (I := IB) (M := M) _
    change ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞
      ((fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) ∘
        fun w ↦ (T, (e₀.slice w).val)) y
    exact h2.comp y h1
  have ht_val : Tendsto (fun w : P ↦ (g.flow T (e₀.slice w)).val) (𝓝 (0 : P)) (𝓝 p.val) := by
    have h1 := hspray.self_of_nhds.continuousAt.tendsto
    have h0 : (g.flow T (e₀.slice 0)).val = p.val := by rw [e₀.slice_zero, hT]
    rwa [h0] at h1
  have hpoinc : ∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ (e₀.poincare T) y := by
    have hev : e₀.poincare T =ᶠ[𝓝 (0 : P)] (fun w ↦ Fp (g.flow T (e₀.slice w)).val) :=
      (e₀.end_tendsto hT).eventually hFp_ev
    filter_upwards [hspray, ht_val.eventually hFp, hev.eventually_nhds] with y hsy hFpy hevy
    exact contMDiffAt_iff_contDiffAt.mp ((hFpy.comp y hsy).congr_of_eventuallyEq hevy)
  have hret : ∀ᶠ y in 𝓝 (0 : P), ContDiffAt ℝ ∞ (e₀.returnTime T) y := by
    have hev : (fun w ↦ e₀.clock (g.flow T (e₀.slice w))) =ᶠ[𝓝 (0 : P)]
        (fun w ↦ Fc (g.flow T (e₀.slice w)).val) :=
      (e₀.end_tendsto hT).eventually hFc_ev
    filter_upwards [hspray, ht_val.eventually hFc, hev.eventually_nhds] with y hsy hFcy hevy
    have hclk : ContDiffAt ℝ ∞ (fun w ↦ e₀.clock (g.flow T (e₀.slice w))) y :=
      contMDiffAt_iff_contDiffAt.mp ((hFcy.comp y hsy).congr_of_eventuallyEq hevy)
    exact contDiffAt_const.sub hclk
  exact ⟨hpoinc, hret⟩

/-- Real/imaginary eigenvector system for `fderiv ℝ F 0`. -/
def EigenVec {k : ℕ} (F : (Fin k → ℝ) → (Fin k → ℝ)) (z : ℂ) : Prop :=
  let L := fderiv ℝ F 0
  ∃ a b : Fin k → ℝ, (a ≠ 0 ∨ b ≠ 0) ∧
    L a = z.re • a - z.im • b ∧ L b = z.im • a + z.re • b

private def complexifyRe : ℂ ⊗[ℝ] P →ₗ[ℝ] P := TensorProduct.lift
  (LinearMap.mk₂ ℝ (fun c p ↦ c.re • p)
    (fun _ _ _ ↦ by simp [add_smul])
    (fun r c p ↦ by
      rw [Complex.real_smul, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
        zero_mul, sub_zero, mul_smul])
    (fun _ _ _ ↦ by simp [smul_add])
    (fun r c p ↦ smul_comm c.re r p))

private def complexifyIm : ℂ ⊗[ℝ] P →ₗ[ℝ] P := TensorProduct.lift
  (LinearMap.mk₂ ℝ (fun c p ↦ c.im • p)
    (fun _ _ _ ↦ by simp [add_smul])
    (fun r c p ↦ by
      rw [Complex.real_smul, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
        zero_mul, add_zero, mul_smul])
    (fun _ _ _ ↦ by simp [smul_add])
    (fun r c p ↦ smul_comm c.im r p))

private theorem complexify_decomp (u : ℂ ⊗[ℝ] P) :
    u = (1 : ℂ) ⊗ₜ[ℝ] (complexifyRe u) + Complex.I ⊗ₜ[ℝ] (complexifyIm u) := by
  have hreal (r : ℝ) (c : ℂ) (x : P) : ((r : ℂ) * c) ⊗ₜ[ℝ] x = c ⊗ₜ[ℝ] (r • x) := by
    rw [← Complex.real_smul, TensorProduct.smul_tmul]
  induction u using TensorProduct.inductionOn with
  | tmul c p =>
    simp only [complexifyRe, complexifyIm, TensorProduct.lift.tmul, LinearMap.mk₂_apply]
    have hc : c = (c.re : ℂ) * 1 + (c.im : ℂ) * Complex.I := by
      rw [mul_one]; exact (Complex.re_add_im c).symm
    conv_lhs => rw [hc]
    rw [TensorProduct.add_tmul, hreal, hreal]
  | add x y ihx ihy =>
    simp only [map_add, TensorProduct.tmul_add]
    calc x + y = ((1 : ℂ) ⊗ₜ[ℝ] complexifyRe x + Complex.I ⊗ₜ[ℝ] complexifyIm x) +
          ((1 : ℂ) ⊗ₜ[ℝ] complexifyRe y + Complex.I ⊗ₜ[ℝ] complexifyIm y) := by rw [← ihx, ← ihy]
      _ = _ := by abel

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
/-- Equivalence between the real/imaginary eigenvector system `EigenVec` on `Fin 2 → ℝ`
and `Planar.Multiplier` after conjugacy by a linear equivalence `L : (Fin 2 → ℝ) ≃L[ℝ] P`. -/
private theorem eigenVec_iff_multiplier {F : (Fin 2 → ℝ) → (Fin 2 → ℝ)}
    {A : P →L[ℝ] P} (L : (Fin 2 → ℝ) ≃L[ℝ] P)
    (hconj : ∀ v, L (fderiv ℝ F 0 v) = A (L v)) (z : ℂ) :
    EigenVec F z ↔ Planar.Multiplier A.toLinearMap z := by
  have hreal (r : ℝ) (c : ℂ) (x : P) : ((r : ℂ) * c) ⊗ₜ[ℝ] x = c ⊗ₜ[ℝ] (r • x) := by
    rw [← Complex.real_smul, TensorProduct.smul_tmul]
  have hsmul_tmul (z c : ℂ) (x : P) : z • (c ⊗ₜ[ℝ] x) = (z * c) ⊗ₜ[ℝ] x := rfl
  have hbasis : ∀ x y : P,
      ((1 : ℂ) ⊗ₜ[ℝ] x + Complex.I ⊗ₜ[ℝ] y : ℂ ⊗[ℝ] P) = 0 ↔ x = 0 ∧ y = 0 := by
    intro x y
    constructor
    · intro h
      exact ⟨by simpa [complexifyRe] using congrArg complexifyRe h,
        by simpa [complexifyIm] using congrArg complexifyIm h⟩
    · rintro ⟨rfl, rfl⟩; simp
  have hmul : ∀ u v : P,
      A u = z.re • u - z.im • v ∧ A v = z.im • u + z.re • v ↔
        A.toLinearMap.baseChange ℂ ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v) =
          z • ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v) := by
    intro u v
    have h1 : A.toLinearMap.baseChange ℂ ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v) -
        z • ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v) =
        (1 : ℂ) ⊗ₜ[ℝ] (A u - (z.re • u - z.im • v)) +
        Complex.I ⊗ₜ[ℝ] (A v - (z.im • u + z.re • v)) := by
      have hz : z = (z.re : ℂ) * 1 + (z.im : ℂ) * Complex.I := by
        rw [mul_one]; exact (Complex.re_add_im z).symm
      have hsmul1 : z • ((1 : ℂ) ⊗ₜ[ℝ] u) =
          (1 : ℂ) ⊗ₜ[ℝ] (z.re • u) + Complex.I ⊗ₜ[ℝ] (z.im • u) := by
        rw [hsmul_tmul, mul_one]; conv_lhs => rw [hz]
        rw [TensorProduct.add_tmul, hreal, hreal]
      have hsmul2 : z • (Complex.I ⊗ₜ[ℝ] v) =
          (1 : ℂ) ⊗ₜ[ℝ] (-(z.im • v)) + Complex.I ⊗ₜ[ℝ] (z.re • v) := by
        rw [hsmul_tmul]; conv_lhs => rw [hz]
        rw [add_mul, mul_assoc, one_mul, mul_assoc, Complex.I_mul_I, mul_neg_one,
          TensorProduct.add_tmul, add_comm]
        congr 1
        · rw [show -(z.im : ℂ) = ((-z.im : ℝ) : ℂ) * 1 by simp, hreal, neg_smul]
        · rw [hreal]
      simp only [map_add, LinearMap.baseChange_tmul, ContinuousLinearMap.coe_coe, smul_add,
        hsmul1, hsmul2, TensorProduct.tmul_sub, TensorProduct.tmul_add, TensorProduct.tmul_neg]
      abel
    rw [show (A.toLinearMap.baseChange ℂ ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v) =
          z • ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v)) ↔
          A.toLinearMap.baseChange ℂ ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v) -
          z • ((1 : ℂ) ⊗ₜ[ℝ] u + Complex.I ⊗ₜ[ℝ] v) = 0 from sub_eq_zero.symm,
      h1, hbasis, sub_eq_zero, sub_eq_zero]
  constructor
  · rintro ⟨a, b, hab, h1, h2⟩
    refine Module.End.hasEigenvalue_of_hasEigenvector
      (x := (1 : ℂ) ⊗ₜ[ℝ] (L a) + Complex.I ⊗ₜ[ℝ] (L b)) ⟨?_, ?_⟩
    · rw [Module.End.mem_eigenspace_iff, ← hmul]
      exact ⟨by rw [← hconj, h1, map_sub, map_smul, map_smul],
        by rw [← hconj, h2, map_add, map_smul, map_smul]⟩
    · intro h0
      have ha : L a = 0 := by simpa [complexifyRe] using congrArg complexifyRe h0
      have hb : L b = 0 := by simpa [complexifyIm] using congrArg complexifyIm h0
      rcases hab with h | h
      · exact h (L.injective (ha.trans (map_zero L).symm))
      · exact h (L.injective (hb.trans (map_zero L).symm))
  · intro hm
    obtain ⟨w, hw⟩ := hm.exists_hasEigenvector
    have hdecomp := complexify_decomp w
    have hEq := hw.apply_eq_smul
    rw [hdecomp] at hEq
    have hpair := (hmul (complexifyRe w) (complexifyIm w)).mpr hEq
    refine ⟨L.symm (complexifyRe w), L.symm (complexifyIm w), ?_, ?_, ?_⟩
    · by_contra h0; push Not at h0
      have hre : complexifyRe w = 0 := by
        rw [← L.apply_symm_apply (complexifyRe w), h0.1, map_zero]
      have him : complexifyIm w = 0 := by
        rw [← L.apply_symm_apply (complexifyIm w), h0.2, map_zero]
      rw [hre, him, TensorProduct.tmul_zero, TensorProduct.tmul_zero, add_zero] at hdecomp
      exact hw.2 hdecomp
    · apply L.injective; rw [hconj, map_sub, map_smul, map_smul]; simpa using hpair.1
    · apply L.injective; rw [hconj, map_add, map_smul, map_smul]; simpa using hpair.2

/-- Coordinate section-return predicate matching `GE-T2.11`. -/
def SectionReturn (g : SmoothMetric B M) (c : ℝ → M) (T : ℝ)
    (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)) : Prop :=
  let p := c 0
  let chart := fun z : (Fin 2 → ℝ) × ℝ ↦ velCoord (B := B) p (shiftCurve (s z.1) z.2)
  s 0 = c ∧ Function.Injective (fderiv ℝ chart 0) ∧ F 0 = 0 ∧
  ∃ τ : (Fin 2 → ℝ) → ℝ, τ 0 = T ∧ ContDiffAt ℝ 3 F 0 ∧ ContDiffAt ℝ 3 τ 0 ∧
    ContDiffAt ℝ 3 chart 0 ∧ ∀ᶠ z in 𝓝 0, UnitLine g (s z) ∧
      s z 0 ∈ (chartAt B p).source ∧ s (F z) = shiftCurve (s z) (τ z)

omit [Fact (finrank ℝ B = 2)] in
/-- Local conjugacy between a hit map on a section and `e₀.poincare T`. -/
theorem poincare_local_conjugacy_aux {N : Type*} [TopologicalSpace N] [Zero N]
    (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ} (hT : g.flow T p = p)
    (e₀ : FlowCoordinates g.flow p P)
    (σ : N → g.Sphere) (Pmap : N → N) (δ : N → ℝ)
    (hσ_cont : Tendsto σ (𝓝 0) (𝓝 p))
    (hδ_tend : Tendsto δ (𝓝 0) (𝓝 T))
    (hψ_tend : Tendsto (fun u ↦ e₀.project (σ u)) (𝓝 0) (𝓝 (0 : P)))
    (hχ_tend : Tendsto (fun u ↦ e₀.clock (σ u)) (𝓝 0) (𝓝 (0 : ℝ)))
    (hhit : ∀ᶠ u in 𝓝 0, σ (Pmap u) = g.flow (δ u) (σ u)) :
    (fun u ↦ e₀.project (σ (Pmap u))) =ᶠ[𝓝 0]
      (fun u ↦ e₀.poincare T (e₀.project (σ u))) := by
  let ψ := fun u ↦ e₀.project (σ u)
  let χ := fun u ↦ e₀.clock (σ u)
  let s := fun u ↦ δ u + χ u - T
  have hs_tend : Tendsto s (𝓝 0) (𝓝 (0 : ℝ)) := by
    simpa [s] using (hδ_tend.add hχ_tend).sub (tendsto_const_nhds (x := T))
  let w := fun u ↦ g.flow T (e₀.slice (ψ u))
  have hw_tend : Tendsto w (𝓝 0) (𝓝 p) := (e₀.end_tendsto hT).comp hψ_tend
  have hclk_w : Tendsto (fun u ↦ e₀.clock (w u)) (𝓝 0) (𝓝 (0 : ℝ)) :=
    (show Tendsto e₀.clock (𝓝 p) (𝓝 0) by
      simpa using e₀.continuousAt_clock.tendsto).comp hw_tend
  have hpoinc_w : Tendsto (fun u ↦ e₀.poincare T (ψ u)) (𝓝 0) (𝓝 (0 : P)) :=
    (e₀.poincare_tendsto hT).comp hψ_tend
  have hpair_tend :
      Tendsto (fun u ↦ (s u + e₀.clock (w u), e₀.poincare T (ψ u))) (𝓝 0) (𝓝 (0 : ℝ × P)) :=
    (show Tendsto (fun u ↦ s u + e₀.clock (w u)) (𝓝 0) (𝓝 (0 : ℝ)) by
      simpa using hs_tend.add hclk_w).prodMk_nhds hpoinc_w
  filter_upwards [hhit, hσ_cont.eventually e₀.flow_slice, hw_tend.eventually e₀.flow_slice,
    hpair_tend.eventually e₀.time,
    hpair_tend (e₀.toOpenPartialHomeomorph.open_target.mem_nhds e₀.target_zero)]
    with u hu_hit hu_sl hu_w hu_time hu_tgt
  have h1 :
      σ (Pmap u) = g.flow (s u + e₀.clock (w u)) (e₀.slice (e₀.poincare T (ψ u))) := by
    calc σ (Pmap u)
        = g.flow (δ u) (σ u) := hu_hit
      _ = g.flow (δ u) (g.flow (χ u) (e₀.slice (ψ u))) := congrArg (g.flow (δ u)) hu_sl.symm
      _ = g.flow (δ u + χ u) (e₀.slice (ψ u)) := (g.flow.map_add _ _ _).symm
      _ = g.flow (s u + T) (e₀.slice (ψ u)) := by
          rw [show δ u + χ u = s u + T by dsimp [s]; ring]
      _ = g.flow (s u) (w u) := g.flow.map_add _ _ _
      _ = g.flow (s u) (g.flow (e₀.clock (w u)) (e₀.slice (e₀.project (w u)))) :=
          congrArg (g.flow (s u)) hu_w.symm
      _ = g.flow (s u + e₀.clock (w u)) (e₀.slice (e₀.poincare T (ψ u))) :=
          (g.flow.map_add _ _ _).symm
  have h2 :
      σ (Pmap u) = e₀.toOpenPartialHomeomorph.symm
        (s u + e₀.clock (w u), e₀.poincare T (ψ u)) :=
    h1.trans hu_time.symm
  change e₀.project (σ (Pmap u)) = e₀.poincare T (ψ u)
  rw [h2]
  unfold FlowCoordinates.project
  rw [e₀.toOpenPartialHomeomorph.right_inv hu_tgt]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] in
private theorem liftedCurve_shiftCurve_zero {γ : ℝ → M} {τ : ℝ}
    (hγ : ContMDiff 𝓘(ℝ) IB 2 γ) :
    liftedCurve (B := B) (shiftCurve γ τ) 0 = liftedCurve (B := B) γ τ := by
  have h0 : liftedCurve (B := B) (shiftCurve γ τ) 0 = liftedCurve (B := B) γ (0 + τ) := by
    apply TotalSpace.ext
    · rfl
    · refine heq_of_eq ?_
      have hmf_add : HasMFDerivAt 𝓘(ℝ) 𝓘(ℝ) (fun t : ℝ ↦ t + τ) 0 (ContinuousLinearMap.id ℝ ℝ) :=
        hasMFDerivAt_iff_hasFDerivAt.mpr ((hasFDerivAt_id (0 : ℝ)).add_const τ)
      have hcomp := ((hγ (0 + τ)).mdifferentiableAt (by simp)).hasMFDerivAt.comp 0 hmf_add
      change mfderiv 𝓘(ℝ) IB (γ ∘ fun t ↦ t + τ) 0 1 = mfderiv 𝓘(ℝ) IB γ (0 + τ) 1
      rw [hcomp.mfderiv]; rfl
  exact h0.trans (congrArg (liftedCurve (B := B) γ) (zero_add τ))

omit [Fact (finrank ℝ B = 2)] in
private theorem sectionReturn_chart_eq (g : SmoothMetric B M) {p : g.Sphere}
    {s : (Fin 2 → ℝ) → ℝ → M} {σ : (Fin 2 → ℝ) → g.Sphere}
    (hσ0 : σ 0 = p)
    (hchart_c3 : ContDiffAt ℝ 3
      (fun z : (Fin 2 → ℝ) × ℝ ↦ velCoord (B := B) p.val.proj (shiftCurve (s z.1) z.2)) 0)
    (hev_sr : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ), UnitLine g (s y) ∧ s y 0 ∈ (chartAt B p.val.proj).source)
    (hσ_flow : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ),
      ∀ t, liftedCurve (B := B) (s y) t = (g.flow t (σ y)).val) :
    ∀ᶠ z : (Fin 2 → ℝ) × ℝ in 𝓝 0,
      extChartAt (IB).tangent p.val (g.flow z.2 (σ z.1)).val =
        velCoord (B := B) p.val.proj (shiftCurve (s z.1) z.2) := by
  let chart : (Fin 2 → ℝ) × ℝ → B × B :=
    fun z ↦ velCoord (B := B) p.val.proj (shiftCurve (s z.1) z.2)
  have hσ_chart : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ),
      extChartAt (IB).tangent p.val (σ y).val = chart (y, 0) := by
    filter_upwards [hev_sr, hσ_flow] with y hy hfl
    have hfl0 := hfl 0
    rw [Flow.map_zero_apply] at hfl0
    rw [← hfl0]
    have hdiff : MDifferentiableAt 𝓘(ℝ) IB (s y) 0 := (hy.1.1 0).mdifferentiableAt (by simp)
    have heq := extChartAt_tangent_liftedCurve (a := p.val) (p := p.val.proj) rfl hdiff hy.2
    have hsh0 : shiftCurve (s y) 0 = s y := funext fun t ↦ by simp [shiftCurve]
    simpa only [chart, velCoord, hsh0] using heq
  have hσ_cont : Tendsto σ (𝓝 0) (𝓝 p) := by
    have hchart0 : chart (0, 0) = extChartAt (IB).tangent p.val p.val := by
      have h := hσ_chart.self_of_nhds; rw [hσ0] at h; exact h.symm
    have hsymm_cont : ContinuousAt (extChartAt (IB).tangent p.val).symm (chart (0, 0)) := by
      rw [hchart0]
      exact (chartAt (ModelProd B B) p.val).continuousOn_symm.continuousAt
        ((chartAt (ModelProd B B) p.val).open_target.mem_nhds
          ((chartAt (ModelProd B B) p.val).map_source (mem_chart_source _ p.val)))
    have hc0_map : ContinuousAt (fun y ↦ chart (y, 0)) 0 :=
      (hchart_c3.continuousAt).comp_of_eq (continuousAt_id.prodMk continuousAt_const) rfl
    have hval_cont : ContinuousAt (fun y ↦ (σ y).val) 0 := by
      refine (hsymm_cont.comp_of_eq hc0_map rfl).congr ?_
      filter_upwards [hev_sr, hσ_flow, hσ_chart] with y hy hfl hch
      have hmem : (σ y).val ∈ (extChartAt (IB).tangent p.val).source := by
        rw [extChartAt_source]
        refine (TangentBundle.mem_chart_source_iff _ p.val).2 ?_
        have hfl0 := hfl 0
        rw [Flow.map_zero_apply] at hfl0
        have hp0 : (σ y).val.proj = s y 0 := (congrArg TotalSpace.proj hfl0).symm
        rw [hp0]; exact hy.2
      change (extChartAt (IB).tangent p.val).symm (chart (y, 0)) = (σ y).val
      rw [← hch, (extChartAt (IB).tangent p.val).left_inv hmem]
    have hind : Topology.IsInducing (Subtype.val : g.Sphere → TM) := ⟨rfl⟩
    simpa only [hσ0] using (hind.continuousAt_iff.mpr hval_cont).tendsto
  have hflow_cont : Tendsto (fun z : (Fin 2 → ℝ) × ℝ ↦ g.flow z.2 (σ z.1)) (𝓝 0) (𝓝 p) := by
    have h := (g.flow.cont'.continuousAt (x := ((0 : ℝ), p))).tendsto
    change Tendsto (Function.uncurry g.flow.toFun) (𝓝 (0, p)) (𝓝 (g.flow 0 p)) at h
    rw [Flow.map_zero_apply] at h
    exact h.comp ((continuousAt_snd (p := (0 : (Fin 2 → ℝ) × ℝ))).tendsto.prodMk_nhds
      (hσ_cont.comp (continuousAt_fst (p := (0 : (Fin 2 → ℝ) × ℝ))).tendsto))
  have hproj_mem : ∀ᶠ z : (Fin 2 → ℝ) × ℝ in 𝓝 0, s z.1 z.2 ∈ (chartAt B p.val.proj).source := by
    have hopen : IsOpen {w : g.Sphere | w.val.proj ∈ (chartAt B p.val.proj).source} :=
      ((chartAt B p.val.proj).open_source).preimage
        ((FiberBundle.continuous_proj B (TangentSpace IB)).comp continuous_subtypeVal)
    filter_upwards [hflow_cont (hopen.mem_nhds (mem_chart_source B _)),
      continuousAt_fst.eventually hσ_flow] with z hz hfl
    have hproj : s z.1 z.2 = (g.flow z.2 (σ z.1)).val.proj := congrArg TotalSpace.proj (hfl z.2)
    rwa [hproj]
  filter_upwards [continuousAt_fst.eventually hev_sr, continuousAt_fst.eventually hσ_flow,
    hproj_mem] with z hz hfl hpm
  have hshift_diff : MDifferentiableAt 𝓘(ℝ) IB (shiftCurve (s z.1) z.2) 0 := by
    have h1 : ContMDiff 𝓘(ℝ) 𝓘(ℝ) 2 (fun t : ℝ ↦ t + z.2) :=
      contMDiff_iff_contDiff.mpr (contDiff_id.add contDiff_const)
    exact ((hz.1.1.comp h1) 0).mdifferentiableAt (by simp)
  have heq := extChartAt_tangent_liftedCurve (a := p.val) (p := p.val.proj) rfl hshift_diff
    (by simpa [shiftCurve] using hpm)
  rw [liftedCurve_shiftCurve_zero hz.1.1, hfl z.2] at heq
  exact heq

omit [Fact (finrank ℝ B = 2)] in
private theorem sectionReturn_proj_injective (g : SmoothMetric B M) {p : g.Sphere}
    {chart : (Fin 2 → ℝ) × ℝ → B × B} (hinj_chart : Function.Injective (fderiv ℝ chart 0))
    (e₀ : FlowCoordinates g.flow p P)
    (hsl : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₀.slice w).val) y)
    {σ : (Fin 2 → ℝ) → g.Sphere} (hσ_cont : Tendsto σ (𝓝 0) (𝓝 p))
    (hchart_eq : ∀ᶠ z : (Fin 2 → ℝ) × ℝ in 𝓝 0,
      extChartAt (IB).tangent p.val (g.flow z.2 (σ z.1)).val = chart z)
    (hψ0 : e₀.project (σ 0) = 0) (hχ0 : e₀.clock (σ 0) = 0)
    (hψ_c3 : ContDiffAt ℝ 3 (fun y ↦ e₀.project (σ y)) 0)
    (hχ_c3 : ContDiffAt ℝ 3 (fun y ↦ e₀.clock (σ y)) 0) :
    Function.Injective (fderiv ℝ (fun y ↦ e₀.project (σ y)) 0) := by
  let ψ : (Fin 2 → ℝ) → P := fun y ↦ e₀.project (σ y)
  let χ : (Fin 2 → ℝ) → ℝ := fun y ↦ e₀.clock (σ y)
  change Function.Injective (fderiv ℝ ψ 0).toLinearMap
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro u hu
  have hdu : fderiv ℝ ψ 0 u = 0 := hu
  let c₀ : ℝ := fderiv ℝ χ 0 u
  let Φ : ℝ × P → B × B := fun w ↦ extChartAt (IB).tangent p.val (g.flow w.1 (e₀.slice w.2)).val
  let Ψ : (Fin 2 → ℝ) × ℝ → ℝ × P := fun z ↦ (z.2 + χ z.1, ψ z.1)
  have hΦ_diff : DifferentiableAt ℝ Φ 0 := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have h1 : ContMDiffAt 𝓘(ℝ, ℝ × P) (IB).tangent ∞
        (fun w : ℝ × P ↦ (g.flow w.1 (e₀.slice w.2)).val) 0 := by
      have hfl := UnitTangent.smooth_sprayFlow (I := IB) (M := M) (0, p.val)
      have ha : ContMDiffAt 𝓘(ℝ, ℝ × P) (𝓘(ℝ).prod (IB).tangent) ∞
          (fun w : ℝ × P ↦ (w.1, (e₀.slice w.2).val)) 0 :=
        (contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst).prodMk
          (hsl.self_of_nhds.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd) rfl)
      exact hfl.comp_of_eq ha (by simp [e₀.slice_zero])
    have h2 : ContMDiffAt 𝓘(ℝ, ℝ × P) 𝓘(ℝ, B × B) ∞ Φ 0 :=
      (contMDiffAt_extChartAt' (I := (IB).tangent) (x := p.val)
        (mem_chart_source _ p.val)).comp_of_eq h1
        (by change (g.flow 0 (e₀.slice 0)).val = p.val; rw [e₀.slice_zero, Flow.map_zero_apply])
    exact (contMDiffAt_iff_contDiffAt.mp h2).differentiableAt (by simp)
  have hΨ_diff : DifferentiableAt ℝ Ψ 0 :=
    (differentiableAt_snd.add
      ((hχ_c3.differentiableAt (by norm_num)).comp (f := Prod.fst) (0 : (Fin 2 → ℝ) × ℝ)
        differentiableAt_fst)).prodMk
      ((hψ_c3.differentiableAt (by norm_num)).comp (f := Prod.fst) (0 : (Fin 2 → ℝ) × ℝ)
        differentiableAt_fst)
  have hcomp_ev : chart =ᶠ[𝓝 (0 : (Fin 2 → ℝ) × ℝ)] Φ ∘ Ψ := by
    filter_upwards [hchart_eq, continuousAt_fst.eventually (hσ_cont.eventually e₀.flow_slice)]
      with z hz hsl_z
    rw [← hz]
    change extChartAt (IB).tangent p.val (g.flow z.2 (σ z.1)).val =
      extChartAt (IB).tangent p.val (g.flow (z.2 + χ z.1) (e₀.slice (ψ z.1))).val
    rw [g.flow.map_add, hsl_z]
  have hΨ0 : Ψ 0 = 0 := Prod.ext (by simp [Ψ, χ, hχ0]) (by simp [Ψ, ψ, hψ0])
  have hΨ_u : fderiv ℝ Ψ 0 (u, -c₀) = 0 := by
    have h1 : HasFDerivAt (fun z : (Fin 2 → ℝ) × ℝ ↦ z.2 + χ z.1)
        (ContinuousLinearMap.snd ℝ (Fin 2 → ℝ) ℝ +
          (fderiv ℝ χ 0).comp (ContinuousLinearMap.fst ℝ (Fin 2 → ℝ) ℝ)) 0 :=
      hasFDerivAt_snd.add ((hχ_c3.differentiableAt (by norm_num)).hasFDerivAt.comp
        (g := χ) (0 : (Fin 2 → ℝ) × ℝ) (hasFDerivAt_fst (𝕜 := ℝ)))
    have h2 : HasFDerivAt (fun z : (Fin 2 → ℝ) × ℝ ↦ ψ z.1)
        ((fderiv ℝ ψ 0).comp (ContinuousLinearMap.fst ℝ (Fin 2 → ℝ) ℝ)) 0 :=
      (hψ_c3.differentiableAt (by norm_num)).hasFDerivAt.comp
        (g := ψ) (0 : (Fin 2 → ℝ) × ℝ) (hasFDerivAt_fst (𝕜 := ℝ))
    rw [(h1.prodMk h2).fderiv]
    exact Prod.ext (by simp [c₀]) (by simpa using hdu)
  have hch_u : fderiv ℝ chart 0 (u, -c₀) = 0 := by
    rw [hcomp_ev.fderiv_eq, fderiv_comp 0 (hΨ0.symm ▸ hΦ_diff) hΨ_diff]
    simp [hΨ_u]
  exact congrArg Prod.fst (hinj_chart (hch_u.trans (map_zero _).symm))

omit [Fact (finrank ℝ B = 2)] in
private theorem sectionReturn_smooth_lift (g : SmoothMetric B M) {p : g.Sphere}
    {s : (Fin 2 → ℝ) → ℝ → M} {σ : (Fin 2 → ℝ) → g.Sphere}
    {chart : (Fin 2 → ℝ) × ℝ → B × B} (hσ0 : σ 0 = p)
    (hchart_c3 : ContDiffAt ℝ 3 chart 0)
    (hev_sr : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ), s y 0 ∈ (chartAt B p.val.proj).source)
    (hσ_flow : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ), ∀ t, liftedCurve (B := B) (s y) t = (g.flow t (σ y)).val)
    (hchart_eq : ∀ᶠ z : (Fin 2 → ℝ) × ℝ in 𝓝 0,
      extChartAt (IB).tangent p.val (g.flow z.2 (σ z.1)).val = chart z) :
    ContMDiffAt 𝓘(ℝ, Fin 2 → ℝ) (IB).tangent 3 (fun y ↦ (σ y).val) 0 := by
  have hch0 : ContDiffAt ℝ 3 (fun y ↦ chart (y, 0)) 0 :=
    hchart_c3.comp (g := chart) (f := fun y : Fin 2 → ℝ ↦ (y, (0 : ℝ))) 0
      (contDiffAt_id.prodMk contDiffAt_const)
  have hsymm : ContMDiffAt 𝓘(ℝ, B × B) (IB).tangent ∞ (extChartAt (IB).tangent p.val).symm
      (extChartAt (IB).tangent p.val p.val) :=
    (contMDiffOn_extChartAt_symm (I := (IB).tangent) (x := p.val)).contMDiffAt
      ((isOpen_extChartAt_target (I := (IB).tangent) p.val).mem_nhds (mem_extChartAt_target p.val))
  have hchart0 : chart (0, 0) = extChartAt (IB).tangent p.val p.val := by
    have h := hchart_eq.self_of_nhds
    rw [show (0 : (Fin 2 → ℝ) × ℝ).1 = 0 from rfl, show (0 : (Fin 2 → ℝ) × ℝ).2 = 0 from rfl,
      hσ0, Flow.map_zero_apply] at h
    exact h.symm
  have hcomp : ContMDiffAt 𝓘(ℝ, Fin 2 → ℝ) (IB).tangent 3
      (fun y ↦ (extChartAt (IB).tangent p.val).symm (chart (y, 0))) 0 :=
    (hsymm.of_le (by simp)).comp_of_eq (contMDiffAt_iff_contDiffAt.mpr hch0) hchart0
  refine hcomp.congr_of_eventuallyEq ?_
  have ht0 : Tendsto (fun y : Fin 2 → ℝ ↦ (y, (0 : ℝ))) (𝓝 0) (𝓝 0) :=
    continuousAt_id.tendsto.prodMk_nhds tendsto_const_nhds
  filter_upwards [ht0.eventually hchart_eq, hev_sr, hσ_flow] with y hy hsr_y hfl
  have hmem : (σ y).val ∈ (extChartAt (IB).tangent p.val).source := by
    rw [extChartAt_source]
    refine (TangentBundle.mem_chart_source_iff _ p.val).2 ?_
    have hfl0 := hfl 0; rw [Flow.map_zero_apply] at hfl0
    have hp0 : (σ y).val.proj = s y 0 := (congrArg TotalSpace.proj hfl0).symm
    rwa [hp0]
  rw [Flow.map_zero_apply] at hy
  rw [← hy, (extChartAt (IB).tangent p.val).left_inv hmem]

omit [Fact (finrank ℝ B = 2)] in
/-- Given a `SectionReturn` `(s, F)` for the geodesic curve of a periodic point `(p, T)`
and any `C^∞` flow box `(e₀, Fp, Fc)` at `p`, the lifted section `σ` yields a `C^3`
local conjugacy `ψ = e₀.project ∘ σ` between `F` and `e₀.poincare T`, with invertible
differential at `0` and identical Floquet multipliers. -/
theorem sectionReturn_conjugacy (g : SmoothMetric B M)
    {p : g.Sphere} {T : ℝ} (hT : g.flow T p = p)
    {s : (Fin 2 → ℝ) → ℝ → M} {F : (Fin 2 → ℝ) → (Fin 2 → ℝ)}
    (hsr : SectionReturn g (fun t ↦ g.base (g.flow t p)) T s F)
    (e₀ : FlowCoordinates g.flow p P) {Fp : TM → P} {Fc : TM → ℝ}
    (hsl : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₀.slice w).val) y)
    (hFp : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp z)
    (hFp_ev : e₀.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val))
    (hFc : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc z)
    (hFc_ev : e₀.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val)) :
    ∃ (σ : (Fin 2 → ℝ) → g.Sphere) (ψ : (Fin 2 → ℝ) → P) (L : (Fin 2 → ℝ) ≃L[ℝ] P),
      σ 0 = p ∧
      (∀ᶠ y in 𝓝 0, ∀ t, liftedCurve (s y) t = (g.flow t (σ y)).val) ∧
      ContMDiffAt 𝓘(ℝ, Fin 2 → ℝ) (IB).tangent 3 (fun y ↦ (σ y).val) 0 ∧
      ψ = (fun y ↦ e₀.project (σ y)) ∧
      ψ 0 = 0 ∧
      ContDiffAt ℝ 3 ψ 0 ∧
      (∀ v, L v = fderiv ℝ ψ 0 v) ∧
      (ψ ∘ F =ᶠ[𝓝 0] e₀.poincare T ∘ ψ) ∧
      (∀ z : ℂ, EigenVec F z ↔ g.HasMultiplier p T z) := by
  classical
  let c : ℝ → M := fun t ↦ g.base (g.flow t p)
  have hc0 : c 0 = p.val.proj := by dsimp [c]; rw [Flow.map_zero_apply]; rfl
  obtain ⟨hs0, hinj_chart, hF0, τ, hτ0, hF_c3, hτ_c3, hchart_c3, hev_sr⟩ := hsr
  let chart : (Fin 2 → ℝ) × ℝ → B × B := fun z ↦ velCoord (c 0) (shiftCurve (s z.1) z.2)
  let σ : (Fin 2 → ℝ) → g.Sphere := fun y ↦
    if h : UnitLine g (s y) then (flow_of_unitLine g h).choose else p
  have hσ_flow : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ), ∀ t, liftedCurve (s y) t = (g.flow t (σ y)).val := by
    filter_upwards [hev_sr] with y hy
    simp only [σ, hy.1, ↓reduceDIte]
    exact fun t ↦ ((flow_of_unitLine g hy.1).choose_spec t).1
  have hσ0 : σ 0 = p := by
    apply Subtype.ext
    have h0 := hσ_flow.self_of_nhds 0
    rw [hs0] at h0
    have h1 := (unitLine_of_flow g p).2 0
    rw [Flow.map_zero_apply] at h0 h1
    exact h0.symm.trans h1
  have hchart_eq : ∀ᶠ z : (Fin 2 → ℝ) × ℝ in 𝓝 0,
      extChartAt (IB).tangent p.val (g.flow z.2 (σ z.1)).val = chart z := by
    have h1 := sectionReturn_chart_eq g hσ0 (by rw [← hc0]; exact hchart_c3)
      (hev_sr.mono fun y hy ↦ ⟨hy.1, by rw [← hc0]; exact hy.2.1⟩) hσ_flow
    simpa [chart, hc0] using h1
  have hσ_smooth : ContMDiffAt 𝓘(ℝ, Fin 2 → ℝ) (IB).tangent 3 (fun y ↦ (σ y).val) 0 :=
    sectionReturn_smooth_lift g hσ0 hchart_c3
      (hev_sr.mono fun y hy ↦ by rw [← hc0]; exact hy.2.1) hσ_flow hchart_eq
  have hσ_cont : Tendsto σ (𝓝 0) (𝓝 p) := by
    have hind : Topology.IsInducing (Subtype.val : g.Sphere → TM) := ⟨rfl⟩
    simpa only [hσ0] using (hind.continuousAt_iff.mpr hσ_smooth.continuousAt).tendsto
  let ψ : (Fin 2 → ℝ) → P := fun y ↦ e₀.project (σ y)
  let χ : (Fin 2 → ℝ) → ℝ := fun y ↦ e₀.clock (σ y)
  have hψ0 : ψ 0 = 0 := by simp [ψ, hσ0]
  have hχ0 : χ 0 = 0 := by simp [χ, hσ0]
  have hψ_c3 : ContDiffAt ℝ 3 ψ 0 :=
    contMDiffAt_iff_contDiffAt.mp
      (((hFp.self_of_nhds.of_le (by simp)).comp_of_eq hσ_smooth
        (congrArg Subtype.val hσ0)).congr_of_eventuallyEq (hσ_cont.eventually hFp_ev))
  have hχ_c3 : ContDiffAt ℝ 3 χ 0 :=
    contMDiffAt_iff_contDiffAt.mp
      (((hFc.self_of_nhds.of_le (by simp)).comp_of_eq hσ_smooth
        (congrArg Subtype.val hσ0)).congr_of_eventuallyEq (hσ_cont.eventually hFc_ev))
  have hψ_inj : Function.Injective (fderiv ℝ ψ 0) :=
    sectionReturn_proj_injective g hinj_chart e₀ hsl hσ_cont hchart_eq hψ0 hχ0 hψ_c3 hχ_c3
  have hfin : finrank ℝ (Fin 2 → ℝ) = finrank ℝ P := by simp [finrank_prod]
  let L : (Fin 2 → ℝ) ≃L[ℝ] P :=
    (LinearEquiv.ofBijective (fderiv ℝ ψ 0).toLinearMap
      ⟨hψ_inj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hfin).mp hψ_inj⟩
      ).toContinuousLinearEquiv
  have hhit : ∀ᶠ y in 𝓝 (0 : Fin 2 → ℝ), σ (F y) = g.flow (τ y) (σ y) := by
    have hF_tend : Tendsto F (𝓝 0) (𝓝 0) := by simpa only [hF0] using hF_c3.continuousAt.tendsto
    filter_upwards [hev_sr, hσ_flow, hF_tend.eventually hσ_flow] with y hy hfl_y hfl_Fy
    apply Subtype.ext
    have h1 := hfl_Fy 0
    rw [Flow.map_zero_apply, hy.2.2, liftedCurve_shiftCurve_zero hy.1.1] at h1
    rw [← h1, hfl_y (τ y)]
  have hconj_ev : ψ ∘ F =ᶠ[𝓝 0] e₀.poincare T ∘ ψ :=
    poincare_local_conjugacy_aux g hT e₀ σ F τ hσ_cont (hτ0 ▸ hτ_c3.continuousAt.tendsto)
      (hψ0 ▸ hψ_c3.continuousAt.tendsto) (hχ0 ▸ hχ_c3.continuousAt.tendsto) hhit
  obtain ⟨hpoinc_inf_nhds, _⟩ :=
    contDiffAt_poincare_of_smooth_flowBox g hT e₀ hsl hFp hFp_ev hFc hFc_ev
  have hpoinc_inf : ContDiffAt ℝ ∞ (e₀.poincare T) 0 := hpoinc_inf_nhds.self_of_nhds
  have he₀_chart : g.ReturnChart T e₀ :=
    ⟨⟨hsl.self_of_nhds.mdifferentiableAt (by simp), Fp,
      hFp.self_of_nhds.mdifferentiableAt (by simp), hFp_ev⟩,
      hpoinc_inf.differentiableAt (by simp)⟩
  have hconj_deriv : ∀ v, L (fderiv ℝ F 0 v) = fderiv ℝ (e₀.poincare T) 0 (L v) := by
    intro v
    have h := hconj_ev.fderiv_eq (𝕜 := ℝ)
    rw [fderiv_comp 0 (hF0.symm ▸ hψ_c3.differentiableAt (by norm_num))
        (hF_c3.differentiableAt (by norm_num)),
      fderiv_comp 0 (hψ0.symm ▸ hpoinc_inf.differentiableAt (by simp))
        (hψ_c3.differentiableAt (by norm_num)),
      hF0, hψ0] at h
    exact DFunLike.congr_fun h v
  refine ⟨σ, ψ, L, hσ0, hσ_flow, hσ_smooth, rfl, hψ0, hψ_c3, fun _ ↦ rfl, hconj_ev, fun z ↦ ?_⟩
  rw [eigenVec_iff_multiplier L hconj_deriv z, ← g.hasMultiplier_iff hT he₀_chart]

end FlowBoxAndSpectrum

end Grassmannian.Surfaces.Dynamics
