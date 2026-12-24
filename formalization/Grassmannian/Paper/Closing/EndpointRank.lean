module

public import Grassmannian.Paper.Closing.ConformalGeodesic
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Parametric.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Surface

/-! Read the normal endpoint jets in the ambient tangent bundle. -/

@[expose] public noncomputable section

open Bundle CovariantDerivative Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold Topology

namespace Grassmannian

local notation "Q" => ℝ × ℝ × ℝ
local notation "IQ" => 𝓘(ℝ, Q)
local notation "IR" => 𝓘(ℝ)

section Linear

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Two independent projected columns and a nonzero vertical column
give an injective three-parameter derivative. -/
theorem injective_of_projected_columns (A : Q →L[ℝ] E) (L : E →L[ℝ] F) (n v : F)
    (hframe : Function.Injective (fun r : ℝ × ℝ ↦ r.1 • n + r.2 • v))
    (h₁ : L (A (1, 0, 0)) = n) (h₂ : L (A (0, 1, 0)) = 0)
    (h₃ : L (A (0, 0, 1)) = v) (hn : A (0, 1, 0) ≠ 0) :
    Function.Injective A := by
  have hsum (q : Q) : A q =
      q.1 • A (1, 0, 0) + q.2.1 • A (0, 1, 0) + q.2.2 • A (0, 0, 1) := by
    calc
      A q = A (q.1 • ((1, 0, 0) : Q) + q.2.1 • ((0, 1, 0) : Q) + q.2.2 • ((0, 0, 1) : Q)) :=
        congrArg A (by ext <;> simp)
      _ = _ := by simp only [map_add, map_smul]
  have hz (q : Q) (hq : A q = 0) : q = 0 := by
    have he := congrArg L hq
    rw [hsum, map_add, map_add, map_smul, map_smul, map_smul, h₁, h₂, h₃,
      smul_zero, add_zero, map_zero] at he
    have hp : (q.1, q.2.2) = ((0, 0) : ℝ × ℝ) :=
      hframe (by simpa only [Prod.fst, Prod.snd, zero_smul, add_zero] using he)
    have hp₁ : q.1 = 0 := congrArg Prod.fst hp
    have hp₃ : q.2.2 = 0 := congrArg Prod.snd hp
    rw [hsum, hp₁, hp₃, zero_smul, zero_smul, zero_add, add_zero] at hq
    have hp₂ := (smul_eq_zero.mp hq).resolve_right hn
    exact Prod.ext hp₁ (Prod.ext hp₂ hp₃)
  intro x y hxy
  exact sub_eq_zero.mp (hz (x - y) (by rw [map_sub, hxy, sub_self]))

end Linear

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IBm M
local notation "Tests" => C^∞⟮IBm, M; IR, ℝ⟯

omit [CompactSpace M] [T2Space M] in
/-- A tangent-bundle curve with zero derivative has zero covariant
derivative in the vertical component as well. -/
theorem alongCurve_eq_zero_of_lift_velocity_eq_zero
    (D : CovariantDerivative IBm B (fun x : M ↦ TangentSpace IBm x))
    (c : ℝ → M) (V : ∀ s, TangentSpace IBm (c s)) (t : ℝ)
    (hL : MDifferentiableAt IR (IBm).tangent (fun s ↦ TotalSpace.mk' B (c s) (V s)) t)
    (hzero : curveVelocity (IBm).tangent (fun s ↦ TotalSpace.mk' B (c s) (V s)) t = 0) :
    alongCurve D c V t = 0 := by
  let L := fun s ↦ (TotalSpace.mk' B (c s) (V s) : TM)
  let e := trivializationAt B (TangentSpace IBm) (c t)
  have hc : MDifferentiableAt IR IBm c t :=
    ((mdifferentiableAt_totalSpace_iff IBm _).mp hL).1
  have hbase : curveVelocity IBm c t = 0 := by
    have hp : ContMDiff (IBm).tangent IBm ∞ (fun z : TM ↦ z.proj) := Bundle.contMDiff_proj _
    change curveVelocity IBm (TotalSpace.proj ∘ L) t = 0
    rw [curveVelocity_map (hp.mdifferentiable (by simp) (L t)) hL, hzero, map_zero]
  have hderbase : deriv (extChartAt IBm (c t) ∘ c) t = 0 := by
    rw [(hasDerivAt_comp_curve (mdifferentiableAt_extChartAt (mem_chart_source B (c t)))
      (hasMFDerivAt_curveVelocity hc)).deriv, hbase, map_zero]
  have hread : MDifferentiableAt (IBm).tangent 𝓘(ℝ, B) (fun z : TM ↦ (e z).2) (L t) :=
    ((mdifferentiableAt_totalSpace_iff IBm _).mp
      (mdifferentiableAt_id (I := (IBm).tangent) (x := L t))).2
  have chair : (fun s ↦ (e (L s)).2) =ᶠ[𝓝 t] sectionCoord ℝ (F := B) c V (c t) := by
    filter_upwards [hc.continuousAt.preimage_mem_nhds
      (e.open_baseSet.mem_nhds (mem_baseSet_trivializationAt B (TangentSpace IBm) (c t)))] with s hs
    rw [sectionCoord_apply, Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ hs]
  have hder : deriv (sectionCoord ℝ (F := B) c V (c t)) t = 0 := by
    rw [← chair.deriv_eq]
    exact ((hasDerivAt_comp_curve hread (hasMFDerivAt_curveVelocity hL)).deriv).trans
      (by rw [hzero, map_zero])
  simp only [alongCurve_apply, alongCurveInChartWithin_apply, derivWithin_univ, hder, hderbase,
    map_zero, add_zero]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem endpoint_axis_velocity (J : Q → TM) (p w : Q)
    (hJ : MDifferentiableAt IQ (IBm).tangent J p) :
    curveVelocity (IBm).tangent (fun s : ℝ ↦ J (p + s • w)) 0 =
      mfderiv IQ (IBm).tangent J p w := by
  have hlin : HasDerivAt (fun s : ℝ ↦ p + s • w) w 0 := by
    simpa only [id_eq, one_smul] using ((hasDerivAt_id (0 : ℝ)).smul_const w).const_add p
  have hpoint : p + (0 : ℝ) • w = p := by simp
  have hJ₀ : MDifferentiableAt IQ (IBm).tangent J (p + (0 : ℝ) • w) := hpoint.symm ▸ hJ
  have hm := hJ₀.hasMFDerivAt.comp 0 hlin.hasFDerivAt.hasMFDerivAt
  have he := congrArg (fun f : ℝ →L[ℝ] B × B ↦ f 1) hm.mfderiv
  have hw : (ContinuousLinearMap.toSpanSingleton ℝ w) (1 : ℝ) = w := one_smul ℝ w
  have hpw : (p + (0 : ℝ) • w, (ContinuousLinearMap.toSpanSingleton ℝ w) 1) = (p, w) :=
    Prod.ext hpoint hw
  have ha := congrArg (fun q : Q × Q ↦ (mfderiv IQ (IBm).tangent J q.1 q.2 : B × B)) hpw
  exact curveVelocity_apply.trans (he.trans ha)

set_option maxHeartbeats 1300000 in
/-- The endpoint derivative is injective when the first conformal variation
has normal displacement and the second has zero displacement and nonzero normal velocity. -/
theorem conformalEndpoint_injective_of_jets (g : SmoothMetric B M) (u v : Tests) (z : g.Sphere)
    (T : ℝ) (n : B)
    (hframe : let w : B := curveVelocity IBm (g.geodesic z.val) T
      Function.Injective (fun q : ℝ × ℝ ↦ q.1 • n + q.2 • w))
    (h₁ : (curveVelocity IBm (fun s ↦ (g.conformal (s • u)).geodesic z.val T) 0 : B) = n)
    (h₂ : curveVelocity IBm (fun s ↦ (g.conformal (s • v)).geodesic z.val T) 0 = 0)
    (h₂' : let F := fun s : ℝ ↦ (g.conformal (s • v)).geodesic z.val
      let V := fun t ↦ curveVelocity IBm (fun s ↦ F s t) 0
      alongCurve g.leviCivita (F 0) V T ≠ 0) :
    Function.Injective (mfderiv IQ (IBm).tangent
      (fun q : Q ↦ conformalEndpoint g u v (q, z.val)) (0, 0, T)) := by
  let p : Q := (0, 0, T)
  let J := fun q : Q ↦ conformalEndpoint g u v (q, z.val)
  let b : TM → M := TotalSpace.proj
  have hJ : MDifferentiableAt IQ (IBm).tangent J p :=
    (((smooth_conformalEndpoint g u v).comp
      (contMDiff_id.prodMk contMDiff_const)).mdifferentiable (by simp)) p
  have hb : MDifferentiableAt (IBm).tangent IBm b (J p) :=
    (Bundle.contMDiff_proj (TangentSpace IBm)).mdifferentiable (n := ∞) (by simp) (J p)
  let A : Q →L[ℝ] B × B := mfderiv IQ (IBm).tangent J p
  let L : B × B →L[ℝ] B := mfderiv (IBm).tangent IBm b (J p)
  have hproj (w : Q) : (curveVelocity IBm (fun s : ℝ ↦ b (J (p + s • w))) 0 : B) = L (A w) := by
    have hin : MDifferentiableAt IR IQ (fun s : ℝ ↦ p + s • w) 0 :=
      ((hasDerivAt_id (0 : ℝ)).smul_const w |>.const_add p).hasFDerivAt.hasMFDerivAt.mdifferentiableAt
    have hin' : MDifferentiableAt IR (IBm).tangent (fun s : ℝ ↦ J (p + s • w)) 0 :=
      hJ.comp_of_eq 0 hin (by simp)
    have hb' : MDifferentiableAt (IBm).tangent IBm b (J (p + (0 : ℝ) • w)) := by
      simpa only [zero_smul, add_zero] using hb
    have h := curveVelocity_map hb' hin'
    change (curveVelocity IBm (fun s : ℝ ↦ b (J (p + s • w))) 0 : B) = _ at h
    rw [endpoint_axis_velocity J p w hJ, zero_smul, add_zero] at h
    exact h
  have ha₁ (s : ℝ) : J (p + s • ((1, 0, 0) : Q)) =
      metricSprayFlow (g.conformal (s • u)) T z.val := by
    simp [J, p, conformalEndpoint, conformalBumpFamily]
  have ha₂ (s : ℝ) : J (p + s • ((0, 1, 0) : Q)) =
      metricSprayFlow (g.conformal (s • v)) T z.val := by
    simp [J, p, conformalEndpoint, conformalBumpFamily]
  have ha₃ (s : ℝ) : J (p + s • ((0, 0, 1) : Q)) = metricSprayFlow g (T + s) z.val := by
    simp [J, p, conformalEndpoint, conformalBumpFamily]
  have ha₁b : (fun s : ℝ ↦ b (J (p + s • ((1, 0, 0) : Q)))) =
      fun s ↦ (g.conformal (s • u)).geodesic z.val T := by
    funext s
    exact congrArg b ((ha₁ s).trans (metricSprayFlow_eq_geodesic_lift _ _ _))
  have ha₂b : (fun s : ℝ ↦ b (J (p + s • ((0, 1, 0) : Q)))) =
      fun s ↦ (g.conformal (s • v)).geodesic z.val T := by
    funext s
    exact congrArg b ((ha₂ s).trans (metricSprayFlow_eq_geodesic_lift _ _ _))
  have ha₃b : (fun s : ℝ ↦ b (J (p + s • ((0, 0, 1) : Q)))) =
      fun s ↦ g.geodesic z.val (T + s) := by
    funext s
    exact congrArg b ((ha₃ s).trans (metricSprayFlow_eq_geodesic_lift _ _ _))
  have ha₃der : (curveVelocity IBm (fun s ↦ g.geodesic z.val (T + s)) 0 : B) =
      curveVelocity IBm (g.geodesic z.val) T := by
    have he : (fun s ↦ g.geodesic z.val (T + s)) = fun s ↦ g.geodesic z.val (s + T) :=
      funext fun s ↦ congrArg (g.geodesic z.val) (add_comm T s)
    rw [he]
    exact (curveVelocity_comp_add_right (I := IBm) (g.geodesic z.val) 0 T).trans
      (congrArg (fun t : ℝ ↦ (curveVelocity IBm (g.geodesic z.val) t : B)) (zero_add T))
  refine injective_of_projected_columns A L n _ hframe ?_ ?_ ?_ ?_
  · rw [← hproj, ha₁b]
    exact h₁
  · rw [← hproj, ha₂b]
    exact h₂
  · rw [← hproj, ha₃b]
    exact ha₃der
  · intro hz
    let F := fun s : ℝ ↦ (g.conformal (s • v)).geodesic z.val
    let W := fun s ↦ curveVelocity IBm (F s) T
    have hlift : (fun s : ℝ ↦ J (p + s • ((0, 1, 0) : Q))) =
        fun s ↦ TotalSpace.mk' B (F s T) (W s) :=
      funext fun s ↦ (ha₂ s).trans (metricSprayFlow_eq_geodesic_lift _ _ _)
    have hs := (smooth_conformalGeodesic g v z.val).contMDiffAt (x := (0, T))
    have hlin : MDifferentiableAt IR IQ (fun s : ℝ ↦ p + s • ((0, 1, 0) : Q)) 0 :=
      (((hasDerivAt_id (0 : ℝ)).smul_const ((0, 1, 0) : Q)).const_add p
        ).hasFDerivAt.hasMFDerivAt.mdifferentiableAt
    have hL : MDifferentiableAt IR (IBm).tangent
        (fun s ↦ TotalSpace.mk' B (F s T) (W s)) 0 :=
      hlift ▸ hJ.comp_of_eq 0 hlin (by simp)
    have hcov : alongCurve g.leviCivita (fun s ↦ F s T) W 0 = 0 :=
      alongCurve_eq_zero_of_lift_velocity_eq_zero _ _ _ _ hL
        (hlift ▸ ((endpoint_axis_velocity J p (0, 1, 0) hJ).trans hz))
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
    let _ : IsContMDiffRiemannianBundle IBm ∞ B (fun x : M ↦ TangentSpace IBm x) :=
      instIsContMDiffRiemannianBundle g
    have htor : g.leviCivita.IsTorsionFree :=
      (isTorsionFree_iff_torsion_eq_zero _).2 (torsion_leviCivitaConnection_eq_zero IBm)
    have : IsManifold IBm (minSmoothness ℝ 2) M := IsManifold.of_le (n := ∞) (by simp)
    exact h₂' ((alongCurve_curveVelocity_comm g.leviCivita htor (f := F)
      (u := 0) (v := T) (hs.of_le (by simp))).trans hcov)

end Grassmannian
