module

public import Grassmannian.Paper.Closing.ConformalFlow
public import Grassmannian.Paper.Closing.ConformalVariation
import Grassmannian.Geometry.GeodesicFlow.Geodesic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Surface

/-! Smooth conformal geodesic variations with fixed initial data. -/

@[expose] public noncomputable section

open Bundle CovariantDerivative Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)
local notation "TM" => TangentBundle IBm M
local notation "Tests" => C^∞⟮IBm, M; IR, ℝ⟯

/-- The ambient geodesic flow is the lift of the geodesic by its velocity. -/
theorem metricSprayFlow_eq_geodesic_lift (g : SmoothMetric B M) (z : TM) (t : ℝ) :
    metricSprayFlow g t z =
      TotalSpace.mk' B (g.geodesic z t) (curveVelocity IBm (g.geodesic z) t) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  exact UnitTangent.sprayFlow_eq t z

/-- A one-parameter conformal change induces a smooth variation in parameter
and time when the initial tangent vector is fixed. -/
theorem smooth_conformalGeodesic (g : SmoothMetric B M) (u : Tests) (z : TM) :
    ContMDiff IP IBm ∞ (fun p : P ↦ (g.conformal (p.1 • u)).geodesic z p.2) := by
  have hin : ContMDiff IP (𝓘(ℝ, ℝ × ℝ × ℝ).prod (IBm).tangent) ∞
      (fun p : P ↦ ((p.1, (0 : ℝ), p.2), z)) :=
    ((contDiff_fst.prodMk (contDiff_const.prodMk contDiff_snd)).contMDiff).prodMk contMDiff_const
  have hproj : ContMDiff (IBm).tangent IBm ∞ (fun v : TM ↦ v.proj) := Bundle.contMDiff_proj _
  have h := hproj.comp ((smooth_conformalEndpoint g u 0).comp hin)
  have he : (fun p : P ↦ (conformalEndpoint g u 0 ((p.1, 0, p.2), z)).proj) =
      fun p : P ↦ (g.conformal (p.1 • u)).geodesic z p.2 := by
    funext p
    change (metricSprayFlow (g.conformal (p.1 • u + 0 • (0 : Tests))) p.2 z).proj = _
    rw [zero_smul, add_zero, metricSprayFlow_eq_geodesic_lift]
  exact he ▸ h

/-- The variation along the conformal geodesic satisfies the first-order equation
with the forcing measured by the reference metric. -/
theorem conformal_geodesic_variation_eq_forcing (g : SmoothMetric B M) (u : Tests)
    (z : TM) (t : ℝ) :
    let F := fun s : ℝ ↦ (g.conformal (s • u)).geodesic z
    let γ := F 0
    let V := fun r ↦ curveVelocity IBm (fun q ↦ F q r) 0
    alongCurve g.leviCivita γ (alongCurve g.leviCivita γ V) t +
      g.leviCivita.curvatureTensor (γ t) (V t) (curveVelocity IBm γ t) (curveVelocity IBm γ t) =
      conformalForcing g u (curveVelocity IBm γ t) := by
  refine conformal_variation_eq_forcing g u (fun s ↦ (g.conformal (s • u)).geodesic z)
    (smooth_conformalGeodesic g u z) t ?_
  intro s
  let h := g.conformal (s • u)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨h.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle IBm ∞ B (fun x : M ↦ TangentSpace IBm x) :=
    instIsContMDiffRiemannianBundle h
  exact (isGeodesicCurveOn_univ.mp
    (isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace z.proj z.snd).isGeodesicCurveOn
    ).acceleration_eq_zero t

/-- Varying the metric while holding the initial tangent vector fixed gives
zero initial value and zero initial covariant derivative of the variation field. -/
theorem conformal_geodesic_variation_initial (g : SmoothMetric B M) (u : Tests) (z : TM) :
    let F := fun s : ℝ ↦ (g.conformal (s • u)).geodesic z
    let V := fun r ↦ curveVelocity IBm (fun q ↦ F q r) 0
    V 0 = 0 ∧ alongCurve g.leviCivita (F 0) V 0 = 0 := by
  let F := fun s : ℝ ↦ (g.conformal (s • u)).geodesic z
  let V := fun r ↦ curveVelocity IBm (fun q ↦ F q r) 0
  let W := fun s ↦ curveVelocity IBm (F s) 0
  have hdata (s : ℝ) : TotalSpace.mk' B (F s 0) (W s) = z := by
    exact (metricSprayFlow_eq_geodesic_lift (g.conformal (s • u)) z 0).symm.trans
      ((metricSprayFlow (g.conformal (s • u))).map_zero_apply z)
  have hbase (s : ℝ) : F s 0 = z.proj := congrArg TotalSpace.proj (hdata s)
  have hvel (s : ℝ) : HEq (W s) z.snd := (TotalSpace.mk.inj
    (show TotalSpace.mk' B (F s 0) (W s) = TotalSpace.mk' B z.proj z.snd from hdata s)).2
  have hv : V 0 = 0 := by
    change curveVelocity IBm (fun q ↦ F q 0) 0 = 0
    rw [funext hbase]
    simp [curveVelocity_apply]
    rfl
  refine ⟨hv, ?_⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle IBm ∞ B (fun x : M ↦ TangentSpace IBm x) :=
    instIsContMDiffRiemannianBundle g
  have htor : g.leviCivita.IsTorsionFree :=
    (isTorsionFree_iff_torsion_eq_zero _).2 (torsion_leviCivitaConnection_eq_zero IBm)
  have : IsManifold IBm (minSmoothness ℝ 2) M := IsManifold.of_le (n := ∞) (by simp)
  have hcomm : alongCurve g.leviCivita (F 0) V 0 = alongCurve g.leviCivita (fun s ↦ F s 0) W 0 :=
    alongCurve_curveVelocity_comm g.leviCivita htor (f := F) (u := 0) (v := 0)
      (((smooth_conformalGeodesic g u z).of_le (by simp)).contMDiffAt)
  rw [hcomm]
  have he := alongCurve_congr_heq (γ := fun s ↦ F s 0) (δ := fun _ ↦ z.proj)
    (W := fun _ ↦ z.snd) g.leviCivita W
    (Filter.Eventually.of_forall hbase) (Filter.Eventually.of_forall hvel) (t := 0)
  exact eq_of_heq (he.trans (heq_of_eq (alongCurve_const_const g.leviCivita z.proj z.snd 0)))

end Grassmannian
