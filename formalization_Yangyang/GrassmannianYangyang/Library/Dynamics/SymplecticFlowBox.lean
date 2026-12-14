module

public import GrassmannianEquidistribution.Paper.External.SymplecticReturn
public import GrassmannianYangyang.Frozen.Paper.ExternalSymplecticReturn
import GrassmannianEquidistribution.Dynamics.Flow.FlowBoxDerivative
import GrassmannianEquidistribution.Dynamics.Flow.LiftReturn
import GrassmannianEquidistribution.Dynamics.Flow.TransverseFrame
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.JointAction
import GrassmannianYangyang.Library.Dynamics.OrientationCoverEquivariance
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Basic

/-! # Option B flow-box bridge for `GE-X-symplecticReturn`

Constructs a regular smooth flow box `FlowCoordinates` around any periodic unit
tangent vector on a closed smooth surface (by building a smooth angular-frame
flow box on the orientation double cover and pushing it down along the local
diffeomorphism `sphereProjection`), and conjugates the linearized Poincaré map
of the Option B external stub `GrassmannianYangyang.externalSymplecticReturn`
into this flow box to obtain `GrassmannianEquidistribution.External.SymplecticReturn`.
-/

@[expose] public noncomputable section

open Bundle CovariantDerivative Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology
open GrassmannianEquidistribution GrassmannianEquidistribution.Surface

namespace GrassmannianYangyang.Library.Dynamics

section SmoothFlowBox

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace B] [CompleteSpace E]
  {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}

omit [CompleteSpace E] in
private theorem smooth_flowBox_inverse (L : (ℝ × B) ≃L[ℝ] E)
    {x : E} {F : ℝ × E → E} (hf : ContDiffAt ℝ ∞ F (0, x))
    (ht : HasDerivAt (fun t ↦ F (t, x)) (L (1, 0)) (0 : ℝ))
    (h0 : ∀ᶠ y in 𝓝 x, F (0, y) = y) :
    ∃ b : OpenPartialHomeomorph (ℝ × B) E, 0 ∈ b.source ∧ b 0 = x ∧
      (∀ z, b z = F (z.1, x + L (0, z.2))) ∧ ContDiffAt ℝ ∞ b.symm x := by
  let K : ℝ × B → E := fun z ↦ F (z.1, x + L (0, z.2))
  have hx : F (0, x) = x := h0.self_of_nhds
  have hk : K 0 = x := by
    change F (0, x + L 0) = x
    rw [map_zero, add_zero, hx]
  have ha : ContDiffAt ℝ ∞ K 0 := by
    have hg : ContDiffAt ℝ ∞ (fun z : ℝ × B ↦ (z.1, x + L (0, z.2))) 0 :=
      contDiffAt_fst.prodMk (contDiffAt_const.add
        (L.contDiff.contDiffAt.comp _ (contDiffAt_const.prodMk contDiffAt_snd)))
    have hg0 : ((0 : ℝ), x + L (0, 0)) = (0, x) := by
      change ((0 : ℝ), x + L 0) = (0, x)
      rw [map_zero, add_zero]
    exact (hg0 ▸ hf : ContDiffAt ℝ ∞ F ((0 : ℝ), x + L (0, 0))).comp 0 hg
  have hkt : HasDerivAt (fun t ↦ K (t, 0)) (L (1, 0)) (0 : ℝ) := by
    change HasDerivAt (fun t ↦ F (t, x + L 0)) _ _
    simpa using ht
  have hks : ∀ᶠ y in 𝓝 (0 : B), K (0, y) = K 0 + L (0, y) := by
    have h : Tendsto (fun y : B ↦ x + L (0, y)) (𝓝 0) (𝓝 x) := by
      have hc : Continuous (fun y : B ↦ x + L (0, y)) := by fun_prop
      simpa only [show L (0, 0) = 0 from map_zero L, add_zero] using hc.tendsto 0
    rw [hk]
    exact h.eventually h0
  have hd := flowBox_derivative L (ha.differentiableAt (by simp)) hkt hks
  have hn : (∞ : ℕ∞ω) ≠ 0 := by simp
  refine ⟨ha.toOpenPartialHomeomorph K hd hn, ha.mem_toOpenPartialHomeomorph_source hd hn,
    hk, fun _ ↦ rfl, ?_⟩
  have hi := ha.to_localInverse hd hn
  rw [hk] at hi
  exact hi

omit [CompleteSpace E] in
private theorem smooth_flowCoordinates (a : OpenPartialHomeomorph N E)
    (L : (ℝ × B) ≃L[ℝ] E) (hp : p ∈ a.source)
    (hf : ContDiffAt ℝ ∞ (fun v : ℝ × E ↦ a (φ v.1 (a.symm v.2))) (0, a p))
    (ht : HasDerivAt (fun t ↦ a (φ t p)) (L (1, 0)) (0 : ℝ)) :
    ∃ d : FlowCoordinates φ p B, ∃ (σ : B → E) (prj : E → B) (τ : E → ℝ),
      σ 0 = a p ∧ ContDiffAt ℝ ∞ σ 0 ∧ ContDiffAt ℝ ∞ prj (a p) ∧
      ContDiffAt ℝ ∞ τ (a p) ∧
      d.slice = a.symm ∘ σ ∧ d.project = prj ∘ a ∧ d.clock = τ ∘ a := by
  let F := fun v : ℝ × E ↦ a (φ v.1 (a.symm v.2))
  have h0 : ∀ᶠ y in 𝓝 (a p), F (0, y) = y := by
    filter_upwards [a.open_target.mem_nhds (a.map_source hp)] with y hy
    simp [F, a.right_inv hy]
  have hg : HasDerivAt (fun t ↦ F (t, a p)) (L (1, 0)) (0 : ℝ) := by
    simpa only [F, a.left_inv hp] using ht
  obtain ⟨b, hb, hx, hf', hi⟩ := smooth_flowBox_inverse L (F := F) hf hg h0
  let v : B → E := fun y ↦ a p + L (0, y)
  have hv : ContDiffAt ℝ ∞ v 0 :=
    contDiffAt_const.add (L.contDiff.contDiffAt.comp _ (contDiffAt_const.prodMk contDiffAt_id))
  have hv0 : v 0 = a p := by
    change a p + L 0 = a p
    rw [map_zero, add_zero]
  have hvt : Tendsto v (𝓝 0) (𝓝 (a p)) := by
    simpa only [hv0] using hv.continuousAt.tendsto
  have hs : ∀ᶠ y in 𝓝 0, b (0, y) = v y := by
    filter_upwards [hvt.eventually h0] with y hy
    rw [hf']
    exact hy
  have hm : Tendsto (fun z : ℝ × B ↦ φ z.1 (a.symm (v z.2))) (𝓝 0) (𝓝 p) := by
    have h1 : Tendsto (fun z : ℝ × B ↦ a.symm (v z.2)) (𝓝 0) (𝓝 p) := by
      have hc := (a.symm.continuousAt (a.map_source hp)).tendsto.comp hvt
      rw [a.left_inv hp] at hc
      exact hc.comp (continuousAt_snd (p := (0 : ℝ × B))).tendsto
    have hh := φ.cont'.continuousAt.tendsto (x := ((0 : ℝ), p))
    change Tendsto (Function.uncurry φ.toFun) (𝓝 (0, p)) (𝓝 (φ 0 p)) at hh
    rw [φ.map_zero_apply] at hh
    exact hh.comp (continuousAt_fst.tendsto.prodMk_nhds h1)
  let d : FlowCoordinates φ p B :=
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
  refine ⟨d, fun y ↦ b (0, y), fun x ↦ (b.symm x).2, fun x ↦ (b.symm x).1, hx,
    hv.congr_of_eventuallyEq hs, contDiffAt_snd.comp _ hi, contDiffAt_fst.comp _ hi,
    rfl, rfl, rfl⟩

end SmoothFlowBox

section SurfaceFlowBox

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "Mc" => OrientationCover 𝓘(ℝ, B) M
local notation "TMc" => TangentBundle 𝓘(ℝ, B) (OrientationCover 𝓘(ℝ, B) M)
local notation "P" => ℝ × ℝ

/-- Build a smooth regular flow box at any point of the unit tangent bundle of
the orientation double cover, together with ambient smooth extensions of both
the transverse projection and the flow clock. -/
private theorem exists_cover_flowBox (g : SmoothMetric B M)
    (p : (OrientationLift.metric g).Sphere) :
    let gu := OrientationLift.metric g
    ∃ (D : FlowCoordinates gu.flow p P) (F_proj : TMc → P) (F_clock : TMc → ℝ),
      MDifferentiableAt 𝓘(ℝ, P) (IB).tangent (fun y ↦ (D.slice y).val) 0 ∧
      MDifferentiableAt (IB).tangent 𝓘(ℝ, P) F_proj p.val ∧
      D.project =ᶠ[𝓝 p] (fun w ↦ F_proj w.val) ∧
      MDifferentiableAt (IB).tangent 𝓘(ℝ, ℝ) F_clock p.val ∧
      D.clock =ᶠ[𝓝 p] (fun w ↦ F_clock w.val) := by
  intro gu
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨gu.toRiemannianMetric⟩
  let o := OrientationLift.canonical B M
  obtain ⟨c, hp, _, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o p
  let e : (B × ℝ) ≃L[ℝ] (B × ℝ) := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  have hx : c.chart e p ∈ c.target e := c.read_mem e hp
  have hdim : finrank ℝ (B × ℝ) = 3 := by
    rw [finrank_prod, (Fact.out : finrank ℝ B = 2), finrank_self]
  have hspan :
      Submodule.span ℝ ({c.X e (c.chart e p), c.H e (c.chart e p), e (0, 1)} : Set (B × ℝ)) = ⊤ :=
    (c.frame_equations_of_le e le_rfl hx).frame_span
  obtain ⟨L, hL⟩ := transverse_frame hdim hspan
  have hvel : HasDerivAt (fun t ↦ c.chart e (gu.flow t p)) (L (1, 0)) (0 : ℝ) := by
    rw [hL]
    have h := c.hasDerivAt_orbit_of_le e le_rfl (show gu.flow 0 p ∈ c.source by simpa using hp)
    rw [Flow.map_zero_apply] at h
    exact h
  have hjoint : ContDiffAt ℝ ∞
      (fun v : ℝ × (B × ℝ) ↦ c.chart e (gu.flow v.1 ((c.chart e).symm v.2)))
      (0, c.chart e p) := by
    refine c.joint_flow e c le_rfl (p := (0, c.chart e p)) hx ?_
    change gu.flow 0 ((c.chart e).symm (c.chart e p)) ∈ c.source
    rw [(c.chart e).left_inv hp, Flow.map_zero_apply]
    exact hp
  obtain ⟨D, σ, prj, clk, h0, hσ, hprj, hclk, hds, hdp, hdc⟩ :=
    smooth_flowCoordinates (φ := gu.flow) (c.chart e) L hp hjoint hvel
  refine ⟨D, prj ∘ c.read e, clk ∘ c.read e, ?_, ?_, ?_, ?_, ?_⟩
  · have hd := (c.analytic_decode e hx).comp_of_eq hσ.contMDiffAt h0
    apply (hd.mdifferentiableAt (by simp)).congr_of_eventuallyEq
    have ht : Tendsto σ (𝓝 0) (𝓝 (c.chart e p)) := by
      simpa only [h0] using hσ.continuousAt.tendsto
    filter_upwards [ht ((c.chart e).open_target.mem_nhds hx)] with y hy
    rw [Function.comp_apply, hds, Function.comp_apply, c.chart_symm_val e hy]
  · exact (hprj.contMDiffAt.comp p.val (c.analytic_read e hp)).mdifferentiableAt (by simp)
  · rw [hdp]
    exact EventuallyEq.rfl
  · exact (hclk.contMDiffAt.comp p.val (c.analytic_read e hp)).mdifferentiableAt (by simp)
  · rw [hdc]
    exact EventuallyEq.rfl

omit [Fact (finrank ℝ B = 2)] in
/-- Smoothness of the time-`γ.period` geodesic spray flow yields differentiability of
the flow-box Poincaré map and return time at `0`. -/
private theorem flowBox_return_differentiable (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) (e₀ : FlowCoordinates g.flow γ.point P)
    {Fp : TM → P} {Fc : TM → ℝ}
    (he₀_sl_diff : MDifferentiableAt 𝓘(ℝ, P) (IB).tangent (fun y ↦ (e₀.slice y).val) 0)
    (hFp_comp : MDifferentiableAt (IB).tangent 𝓘(ℝ, P) Fp γ.point.val)
    (hFp_ev : e₀.project =ᶠ[𝓝 γ.point] (fun w ↦ Fp w.val))
    (hFc_comp : MDifferentiableAt (IB).tangent 𝓘(ℝ, ℝ) Fc γ.point.val)
    (hFc_ev : e₀.clock =ᶠ[𝓝 γ.point] (fun w ↦ Fc w.val)) :
    DifferentiableAt ℝ (e₀.poincare γ.period) 0 ∧
      DifferentiableAt ℝ (e₀.returnTime γ.period) 0 := by
  have hspray : MDifferentiableAt 𝓘(ℝ, P) (IB).tangent
      (fun y ↦ (g.flow γ.period (e₀.slice y)).val) 0 := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have h1 : MDifferentiableAt 𝓘(ℝ, P) (𝓘(ℝ).prod (IB).tangent)
        (fun y ↦ (γ.period, (e₀.slice y).val)) 0 :=
      mdifferentiableAt_const.prodMk he₀_sl_diff
    have h2 : MDifferentiableAt (𝓘(ℝ).prod (IB).tangent) (IB).tangent
        (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2)
        (γ.period, (e₀.slice 0).val) :=
      (UnitTangent.smooth_sprayFlow (I := IB) (M := M) _).mdifferentiableAt (by simp)
    change MDifferentiableAt 𝓘(ℝ, P) (IB).tangent
      ((fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) ∘
        fun y ↦ (γ.period, (e₀.slice y).val)) 0
    exact h2.comp 0 h1
  have hpoinc_diff : DifferentiableAt ℝ (e₀.poincare γ.period) 0 := by
    have hcomp := hFp_comp.comp_of_eq 0 hspray
      (by rw [e₀.slice_zero, γ.apply_period])
    have hev : e₀.poincare γ.period =ᶠ[𝓝 0] (fun y ↦ Fp (g.flow γ.period (e₀.slice y)).val) :=
      (e₀.end_tendsto γ.apply_period).eventually hFp_ev
    exact mdifferentiableAt_iff_differentiableAt.mp (hcomp.congr_of_eventuallyEq hev)
  have hret_diff : DifferentiableAt ℝ (e₀.returnTime γ.period) 0 := by
    have hcomp := hFc_comp.comp_of_eq 0 hspray
      (by rw [e₀.slice_zero, γ.apply_period])
    have hev : (fun y ↦ e₀.clock (g.flow γ.period (e₀.slice y))) =ᶠ[𝓝 0]
        (fun y ↦ Fc (g.flow γ.period (e₀.slice y)).val) :=
      (e₀.end_tendsto γ.apply_period).eventually hFc_ev
    have hclk_diff : DifferentiableAt ℝ (fun y ↦ e₀.clock (g.flow γ.period (e₀.slice y))) 0 :=
      mdifferentiableAt_iff_differentiableAt.mp (hcomp.congr_of_eventuallyEq hev)
    exact (differentiableAt_const γ.period).sub hclk_diff
  exact ⟨hpoinc_diff, hret_diff⟩

/-- Push the smooth regular flow box from the orientation double cover down to
any closed smooth surface `M`, preserving ambient smooth extensions of both
`project` and `clock` as well as differentiability of the return map and time. -/
private theorem exists_surface_flowBox (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) :
    ∃ (e₀ : FlowCoordinates g.flow γ.point P) (F_proj : TM → P) (F_clock : TM → ℝ),
      e₀.Regular (IB).tangent (fun w ↦ w.val) ∧
      MDifferentiableAt (IB).tangent 𝓘(ℝ, P) F_proj γ.point.val ∧
      e₀.project =ᶠ[𝓝 γ.point] (fun w ↦ F_proj w.val) ∧
      MDifferentiableAt (IB).tangent 𝓘(ℝ, ℝ) F_clock γ.point.val ∧
      e₀.clock =ᶠ[𝓝 γ.point] (fun w ↦ F_clock w.val) ∧
      DifferentiableAt ℝ (e₀.poincare γ.period) 0 ∧
      DifferentiableAt ℝ (e₀.returnTime γ.period) 0 := by
  let gu := OrientationLift.metric g
  let πg := OrientationLift.sphereProjection g
  let TP := tangentMap IB IB (OrientationLift.projection B M)
  obtain ⟨phat, hphat⟩ := (Library.Dynamics.sphereTwoSheeted g).surjective γ.point
  obtain ⟨D, Fp, Fc, hDsl, hFp, hFp_eq, hFc, hFc_eq⟩ := exists_cover_flowBox g phat
  obtain ⟨Q, hQ, hQ_inv⟩ := Library.Dynamics.ambient_inverse g phat
  have hloc : IsLocalHomeomorph πg := Library.Dynamics.local_sphereProjection g
  obtain ⟨h, hphath, hheq⟩ := hloc phat
  have hheq' : ∀ x, OrientationLift.sphereProjection g x = h x := congrFun hheq
  have hp_tgt : γ.point ∈ h.target := by
    rw [← hphat, hheq']
    exact h.map_source hphath
  have hsymm_p : h.symm γ.point = phat := by
    rw [← hphat, hheq', h.left_inv hphath]
  let e₀ : FlowCoordinates g.flow γ.point P :=
    { toOpenPartialHomeomorph := h.symm.trans D.toOpenPartialHomeomorph
      mem := ⟨hp_tgt, by change h.symm γ.point ∈ D.source; rw [hsymm_p]; exact D.mem⟩
      center := by
        change D.toOpenPartialHomeomorph (h.symm γ.point) = 0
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
        rw [hw, ← hheq', ← hheq', Library.Dynamics.sphereProjection_flow g] }
  have he₀_slice : ∀ᶠ y in 𝓝 (0 : P), (e₀.slice y).val = TP (D.slice y).val := by
    filter_upwards [D.slice_tendsto (h.open_source.mem_nhds hphath)] with y hy
    change (h (D.slice y)).val = TP (D.slice y).val
    rw [← hheq']
    rfl
  have hTP : MDifferentiable (IB).tangent (IB).tangent TP :=
    Library.Dynamics.tangent_projection B M
  have he₀_sl_diff : MDifferentiableAt 𝓘(ℝ, P) (IB).tangent (fun y ↦ (e₀.slice y).val) 0 := by
    have hcomp := (hTP (D.slice 0).val).comp_of_eq 0 hDsl (by rw [D.slice_zero])
    exact hcomp.congr_of_eventuallyEq he₀_slice
  have hQ_symm : ∀ᶠ w in 𝓝 γ.point, Q w.val = (h.symm w).val := by
    have hcont : Tendsto h.symm (𝓝 γ.point) (𝓝 phat) := by
      simpa [hsymm_p] using (h.symm.continuousAt hp_tgt).tendsto
    filter_upwards [hcont hQ_inv, h.open_target.mem_nhds hp_tgt] with w hw hwt
    have hv : TP (h.symm w).val = w.val := by
      change (OrientationLift.sphereProjection g (h.symm w)).val = w.val
      rw [hheq', h.right_inv hwt]
    rw [← hv]
    exact hw
  have hQp : Q γ.point.val = phat.val := by
    have := hQ_symm.self_of_nhds
    rwa [hsymm_p] at this
  have hFp_comp : MDifferentiableAt (IB).tangent 𝓘(ℝ, P) (Fp ∘ Q) γ.point.val :=
    hFp.comp_of_eq γ.point.val (by rw [← hphat]; exact hQ) hQp
  have hFc_comp : MDifferentiableAt (IB).tangent 𝓘(ℝ, ℝ) (Fc ∘ Q) γ.point.val :=
    hFc.comp_of_eq γ.point.val (by rw [← hphat]; exact hQ) hQp
  have hcont : Tendsto h.symm (𝓝 γ.point) (𝓝 phat) := by
    simpa [hsymm_p] using (h.symm.continuousAt hp_tgt).tendsto
  have hFp_ev : e₀.project =ᶠ[𝓝 γ.point] (fun w ↦ (Fp ∘ Q) w.val) := by
    filter_upwards [hcont hFp_eq, hQ_symm] with w hw1 hw2
    change D.project (h.symm w) = Fp (Q w.val)
    rw [hw2]
    exact hw1
  have hFc_ev : e₀.clock =ᶠ[𝓝 γ.point] (fun w ↦ (Fc ∘ Q) w.val) := by
    filter_upwards [hcont hFc_eq, hQ_symm] with w hw1 hw2
    change D.clock (h.symm w) = Fc (Q w.val)
    rw [hw2]
    exact hw1
  obtain ⟨hpoinc_diff, hret_diff⟩ :=
    flowBox_return_differentiable g γ e₀ he₀_sl_diff hFp_comp hFp_ev hFc_comp hFc_ev
  exact ⟨e₀, Fp ∘ Q, Fc ∘ Q, ⟨he₀_sl_diff, Fp ∘ Q, hFp_comp, hFp_ev⟩,
    hFp_comp, hFp_ev, hFc_comp, hFc_ev, hpoinc_diff, hret_diff⟩

/-- Transport the canonical symplectic 2-form `(v₁, h₁), (v₂, h₂) ↦ ⟨h₁, v₂⟩ - ⟨v₁, h₂⟩`
from `V × V` to `W` along a continuous linear equivalence `L : (V × V) ≃L[ℝ] W`. -/
private def pullbackSymplecticForm
    {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W]
    (L : (V × V) ≃L[ℝ] W) : AlternatingMap ℝ W ℝ (Fin 2) :=
  let bil : (V × V) →ₗ[ℝ] (V × V) →ₗ[ℝ] ℝ :=
    { toFun := fun w₁ ↦
        { toFun := fun w₂ ↦ inner ℝ w₁.2 w₂.1 - inner ℝ w₁.1 w₂.2
          map_add' := fun x y ↦ by
            simp only [Prod.fst_add, Prod.snd_add, inner_add_right]
            ring
          map_smul' := fun r x ↦ by
            simp only [Prod.smul_fst, Prod.smul_snd, inner_smul_right,
              RingHom.id_apply, smul_eq_mul]
            ring }
      map_add' := fun x y ↦ LinearMap.ext fun z ↦ by
        simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply, Prod.fst_add,
          Prod.snd_add, inner_add_left]
        ring
      map_smul' := fun r x ↦ LinearMap.ext fun z ↦ by
        simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply, RingHom.id_apply,
          smul_eq_mul, Prod.smul_fst, Prod.smul_snd, real_inner_smul_left]
        ring }
  { toFun := fun v ↦ bil (L.symm (v 0)) (L.symm (v 1))
    map_update_add' := fun v i x y ↦ by
      fin_cases i
      · simp [Function.update, map_add]
      · simp [Function.update, map_add]
    map_update_smul' := fun v i r x ↦ by
      fin_cases i
      · simp [Function.update, map_smul]
      · simp [Function.update, map_smul]
    map_eq_zero_of_eq' := fun v i j hv hij ↦ by
      fin_cases i <;> fin_cases j
      · exact (hij rfl).elim
      · have hv' : v 0 = v 1 := hv
        simp only [bil, LinearMap.coe_mk, AddHom.coe_mk, hv', real_inner_comm, sub_self]
      · have hv' : v 1 = v 0 := hv
        simp only [bil, LinearMap.coe_mk, AddHom.coe_mk, hv', real_inner_comm, sub_self]
      · exact (hij rfl).elim }

private theorem pullbackSymplecticForm_ne_zero
    {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [Nontrivial V]
    [NormedAddCommGroup W] [NormedSpace ℝ W]
    (L : (V × V) ≃L[ℝ] W) : pullbackSymplecticForm L ≠ 0 := by
  intro h0
  obtain ⟨v₀, hv₀⟩ := exists_ne (0 : V)
  have hev : inner ℝ v₀ v₀ = 0 := by
    have h := congrFun (congrArg DFunLike.coe h0) ![L (0, v₀), L (v₀, 0)]
    change inner ℝ (L.symm (L (0, v₀))).2 (L.symm (L (v₀, 0))).1 -
      inner ℝ (L.symm (L (0, v₀))).1 (L.symm (L (v₀, 0))).2 = 0 at h
    simpa only [L.symm_apply_apply, inner_zero_left, inner_zero_right, sub_zero] using h
  have hpos : 0 < inner ℝ v₀ v₀ := by
    rw [real_inner_self_eq_norm_sq]
    exact sq_pos_of_pos (norm_pos_iff.mpr hv₀)
  linarith

private theorem pullbackSymplecticForm_pres
    {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W]
    (L : (V × V) ≃L[ℝ] W) (A : (V × V) →L[ℝ] (V × V)) (C : W →L[ℝ] W)
    (hconj : ∀ w, L (A w) = C (L w))
    (hsymp : ∀ w₁ w₂ : V × V,
      inner ℝ (A w₁).2 (A w₂).1 - inner ℝ (A w₁).1 (A w₂).2 =
        inner ℝ w₁.2 w₂.1 - inner ℝ w₁.1 w₂.2)
    (v : Fin 2 → W) :
    pullbackSymplecticForm L (C ∘ v) = pullbackSymplecticForm L v := by
  have hcomm : ∀ x : W, L.symm (C x) = A (L.symm x) := by
    intro x
    apply L.injective
    rw [L.apply_symm_apply, hconj, L.apply_symm_apply]
  change inner ℝ (L.symm (C (v 0))).2 (L.symm (C (v 1))).1 -
      inner ℝ (L.symm (C (v 0))).1 (L.symm (C (v 1))).2 =
    inner ℝ (L.symm (v 0)).2 (L.symm (v 1)).1 -
      inner ℝ (L.symm (v 0)).1 (L.symm (v 1)).2
  rw [hcomm, hcomm]
  exact hsymp (L.symm (v 0)) (L.symm (v 1))

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
/-- If a curve `c : ℝ → TM` has zero manifold differential at `0`, then the
Levi-Civita covariant derivative of its fibre part along its base curve vanishes at `0`. -/
private theorem alongCurve_eq_zero_of_hasMFDerivAt_zero
    (g : SmoothMetric B M) (c : ℝ → TM)
    (hc : HasMFDerivAt 𝓘(ℝ, ℝ) (IB).tangent c 0
      ((1 : ℝ →L[ℝ] ℝ).smulRight (0 : TangentSpace (IB).tangent (c 0)))) :
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    (leviCivitaConnection IB M).alongCurve (fun t ↦ (c t).proj) (fun t ↦ (c t).snd) 0 = 0 := by
  intro _
  have hchart : HasDerivWithinAt (extChartAt (IB).tangent (c 0) ∘ c) 0 univ 0 :=
    hasDerivWithinAt_extChartAt_comp_curve hc.hasMFDerivWithinAt
  let γu : ℝ → M := fun t ↦ (c t).proj
  let Qu : ∀ t, TangentSpace IB (γu t) := fun t ↦ (c t).snd
  have hfst : HasDerivWithinAt (extChartAt IB (γu 0) ∘ γu) 0 univ 0 := by
    have hcomp_eq : (extChartAt IB (γu 0) ∘ γu) =
        Prod.fst ∘ (extChartAt (IB).tangent (c 0) ∘ c) := rfl
    rw [hcomp_eq]
    exact (ContinuousLinearMap.fst ℝ B B).hasFDerivWithinAt.comp_hasDerivWithinAt
      0 hchart (mapsTo_univ _ _)
  have hsnd : HasDerivWithinAt (sectionCoord ℝ (F := B) γu Qu (γu 0)) 0 univ 0 := by
    have hbase_ev : ∀ᶠ t in 𝓝 (0 : ℝ),
        (c t).proj ∈ (trivializationAt B (TangentSpace IB) (c 0).proj).baseSet := by
      have hcont : ContinuousAt (fun t ↦ (c t).proj) 0 :=
        (FiberBundle.continuous_proj B (TangentSpace IB)).continuousAt.comp hc.continuousAt
      exact hcont ((trivializationAt B (TangentSpace IB) (c 0).proj).open_baseSet.mem_nhds
        (mem_baseSet_trivializationAt B (TangentSpace IB) (c 0).proj))
    have hsnd_ev : sectionCoord ℝ (F := B) γu Qu (γu 0) =ᶠ[𝓝 (0 : ℝ)]
        Prod.snd ∘ (extChartAt (IB).tangent (c 0) ∘ c) := by
      filter_upwards [hbase_ev] with t ht
      rw [sectionCoord_apply, Trivialization.continuousLinearMapAt_apply,
        Trivialization.linearMapAt_def_of_mem _ ht]
      rfl
    have h0 := (ContinuousLinearMap.snd ℝ B B).hasFDerivWithinAt.comp_hasDerivWithinAt
      0 hchart (mapsTo_univ _ _)
    exact h0.congr_of_eventuallyEq (by simpa [nhdsWithin_univ] using hsnd_ev) hsnd_ev.self_of_nhds
  rw [← alongCurveWithin_univ, alongCurveWithin_apply, alongCurveInChartWithin_apply,
    hfst.derivWithin uniqueDiffWithinAt_univ, hsnd.derivWithin uniqueDiffWithinAt_univ,
    map_zero, add_zero, map_zero]

omit [Fact (finrank ℝ B = 2)] in
/-- The time-direction partial differential of the projected geodesic spray flow at
`(0, θ)` sends `(c0, 0)` to `c0 • θ.snd`. -/
private theorem sprayFlow_proj_mfderiv_time (g : SmoothMetric B M) (θ : TM) (c0 : ℝ) :
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    mfderiv (𝓘(ℝ, ℝ).prod (IB).tangent) IB
      (fun q : ℝ × TM ↦ (UnitTangent.sprayFlow IB M q.1 q.2).proj) (0, θ) (c0, 0) =
      c0 • θ.snd := by
  intro _
  let G : ℝ × TM → M := fun q ↦ (UnitTangent.sprayFlow IB M q.1 q.2).proj
  have hS_md : MDifferentiableAt (𝓘(ℝ, ℝ).prod (IB).tangent) (IB).tangent
      (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (0, θ) :=
    (UnitTangent.smooth_sprayFlow (I := IB) (M := M) (0, θ)).mdifferentiableAt (by simp)
  have hG_diff0 : MDifferentiableAt (𝓘(ℝ, ℝ).prod (IB).tangent) IB G (0, θ) :=
    ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp _ hS_md
  have hlin : HasDerivAt (fun t : ℝ ↦ c0 * t) c0 0 := by
    simpa using (hasDerivAt_id (0 : ℝ)).const_mul c0
  have hG_unc : Function.uncurry (fun t q ↦ G (t, q)) = G := by
    funext ⟨t, q⟩; rfl
  have hcur := MDifferentiableAt.curveVelocity_eq_mfderiv_uncurry_apply_mk_zero
    (I := (IB).tangent) (I' := IB) (f := fun t q ↦ G (t, q))
    (by rw [hG_unc, mul_zero]; exact hG_diff0) hlin
  rw [hG_unc, mul_zero] at hcur
  rw [← hcur]
  have hGeq : (fun t : ℝ ↦ G (c0 * t, θ)) =
      maximalGeodesic IB M θ.proj θ.snd ∘ (fun t : ℝ ↦ c0 * t) := by
    funext t
    exact congrArg TotalSpace.proj (UnitTangent.sprayFlow_eq (c0 * t) θ)
  rw [hGeq]
  have hgeod_diff : MDifferentiableAt 𝓘(ℝ, ℝ) IB (maximalGeodesic IB M θ.proj θ.snd) (c0 * 0) := by
    rw [mul_zero]
    have h1 : MDifferentiableAt 𝓘(ℝ, ℝ) (𝓘(ℝ, ℝ).prod (IB).tangent) (fun t : ℝ ↦ (t, θ)) 0 :=
      mdifferentiableAt_id.prodMk mdifferentiableAt_const
    have h2 : (G ∘ fun t : ℝ ↦ (t, θ)) = maximalGeodesic IB M θ.proj θ.snd := by
      funext t
      exact congrArg TotalSpace.proj (UnitTangent.sprayFlow_eq t θ)
    rw [← h2]
    exact hG_diff0.comp 0 h1
  rw [curveVelocity_comp hlin hgeod_diff, mul_zero]
  congr 1
  rw [← curveVelocityWithin_of_mem_nhds
    (isOpen_geodesicInterval.mem_nhds (zero_mem_geodesicInterval (p := θ.proj) (v := θ.snd)))]
  exact eq_of_heq (isGeodesicCurveOnFrom_maximalGeodesic θ.proj θ.snd).velocity_heq

omit [Fact (finrank ℝ B = 2)] in
/-- If a curve `c : ℝ → TM` locally agrees with `t ↦ sprayFlow (c_t t) (c_m t)` where
`c_t` has derivative `c0` at `0` with `c_t 0 = 0` and `c_m` has zero differential at `0`
with `c_m 0 = θ`, then the base projection `t ↦ (c t).proj` has velocity `c0 • θ.snd`. -/
private theorem sprayFlow_curve_proj_velocity (g : SmoothMetric B M) (θ : TM) (c0 : ℝ)
    (c : ℝ → TM) (c_t : ℝ → ℝ) (c_m : ℝ → TM)
    (ht0 : c_t 0 = 0) (hm0 : c_m 0 = θ)
    (hct : HasDerivAt c_t c0 0)
    (hcm : HasMFDerivAt 𝓘(ℝ, ℝ) (IB).tangent c_m 0 0)
    (hsplit :
      let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      c =ᶠ[𝓝 (0 : ℝ)] (fun t ↦ UnitTangent.sprayFlow IB M (c_t t) (c_m t))) :
    curveVelocity IB (fun t ↦ (c t).proj) 0 = c0 • θ.snd := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let f_pair : ℝ → ℝ × TM := fun t ↦ (c_t t, c_m t)
  have hf0 : f_pair 0 = (0, θ) := Prod.ext ht0 hm0
  let G : ℝ × TM → M := fun q ↦ (UnitTangent.sprayFlow IB M q.1 q.2).proj
  have hS_md : MDifferentiableAt (𝓘(ℝ, ℝ).prod (IB).tangent) (IB).tangent
      (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (f_pair 0) :=
    (UnitTangent.smooth_sprayFlow (I := IB) (M := M) (f_pair 0)).mdifferentiableAt (by simp)
  have hG_diff : MDifferentiableAt (𝓘(ℝ, ℝ).prod (IB).tangent) IB G (f_pair 0) :=
    ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp _ hS_md
  have hct_md : HasMFDerivAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) c_t 0 ((1 : ℝ →L[ℝ] ℝ).smulRight c0) :=
    hasMFDerivAt_iff_hasFDerivAt.2 hct.hasFDerivAt
  have hproj_md : HasMFDerivAt 𝓘(ℝ, ℝ) IB (fun t ↦ (c t).proj) 0
      ((mfderiv (𝓘(ℝ, ℝ).prod (IB).tangent) IB G (f_pair 0)).comp
        (((1 : ℝ →L[ℝ] ℝ).smulRight c0).prod 0)) :=
    (hG_diff.hasMFDerivAt.comp 0 (hct_md.prodMk hcm)).congr_of_eventuallyEq
      (hsplit.mono fun _ ht ↦ congrArg TotalSpace.proj ht)
  rw [curveVelocity_apply, hproj_md.mfderiv]
  change mfderiv (𝓘(ℝ, ℝ).prod (IB).tangent) IB G (f_pair 0) ((1 : ℝ) • c0, 0) = _
  rw [one_smul, hf0]
  exact sprayFlow_proj_mfderiv_time g θ c0

omit [Fact (finrank ℝ B = 2)] in
/-- If `c : ℝ → TM` locally agrees with `t ↦ sprayFlow (c_t t) (c_m t)` where both
`c_t` and `c_m` have zero derivative at `0`, then the Levi-Civita covariant derivative
of `t ↦ (c t).snd` along `t ↦ (c t).proj` vanishes at `0`. -/
private theorem sprayFlow_curve_alongCurve_zero (g : SmoothMetric B M)
    (c : ℝ → TM) (c_t : ℝ → ℝ) (c_m : ℝ → TM)
    (hct : HasDerivAt c_t 0 0)
    (hcm : HasMFDerivAt 𝓘(ℝ, ℝ) (IB).tangent c_m 0 0)
    (hsplit :
      let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      c =ᶠ[𝓝 (0 : ℝ)] (fun t ↦ UnitTangent.sprayFlow IB M (c_t t) (c_m t))) :
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    (leviCivitaConnection IB M).alongCurve (fun t ↦ (c t).proj) (fun t ↦ (c t).snd) 0 = 0 := by
  intro _
  have hpair_zero : HasMFDerivAt 𝓘(ℝ, ℝ) (𝓘(ℝ, ℝ).prod (IB).tangent)
      (fun t ↦ (c_t t, c_m t)) 0 0 := by
    have hχ0' : HasMFDerivAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) c_t 0 0 := by
      have h0 : HasFDerivAt c_t (0 : ℝ →L[ℝ] ℝ) 0 := by
        simpa [ContinuousLinearMap.smulRight_zero] using hct.hasFDerivAt
      exact hasMFDerivAt_iff_hasFDerivAt.2 h0
    exact (hχ0'.prodMk hcm).congr_mfderiv (by ext <;> rfl)
  have hS_md : MDifferentiableAt (𝓘(ℝ, ℝ).prod (IB).tangent) (IB).tangent
      (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (c_t 0, c_m 0) :=
    (UnitTangent.smooth_sprayFlow (I := IB) (M := M) _).mdifferentiableAt (by simp)
  have hσ_zero_md : HasMFDerivAt 𝓘(ℝ, ℝ) (IB).tangent c 0
      ((1 : ℝ →L[ℝ] ℝ).smulRight (0 : TangentSpace (IB).tangent (c 0))) := by
    have h0 := (hS_md.hasMFDerivAt.comp 0 hpair_zero).congr_of_eventuallyEq hsplit
    exact h0.congr_mfderiv (by
      simp only [ContinuousLinearMap.comp_zero, ContinuousLinearMap.smulRight_zero]; ext; rfl)
  exact alongCurve_eq_zero_of_hasMFDerivAt_zero g c hσ_zero_md

omit [Fact (finrank ℝ B = 2)] in
/-- Along a smooth section `σ` tangent to `ker λ_θ = θ⊥ ⊕ θ⊥` at `θ = γ.point`, the
flow-box transverse projection `ψ = e₀.project ∘ σ` has injective differential at `0`. -/
private theorem psi_fderiv_injective
    (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory)
    (e₀ : FlowCoordinates g.flow γ.point P)
    (he₀_reg : e₀.Regular (IB).tangent (fun w ↦ w.val)) :
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (σ : (↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ ×
            ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ) →
            g.Sphere),
      σ 0 = γ.point →
      MDifferentiableAt
        𝓘(ℝ, ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ ×
             ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ)
        (IB).tangent (fun u ↦ (σ u).val) 0 →
      Tendsto σ (𝓝 0) (𝓝 γ.point) →
      DifferentiableAt ℝ (fun u ↦ e₀.project (σ u)) 0 →
      DifferentiableAt ℝ (fun u ↦ e₀.clock (σ u)) 0 →
      (∀ u, mfderiv
        𝓘(ℝ, ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ ×
             ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ)
        IB (fun w ↦ (σ w).val.proj) 0 u = u.1.val) →
      (∀ u,
        (leviCivitaConnection IB M).alongCurve
          (fun t : ℝ ↦ (σ (t • u)).val.proj)
          (fun t : ℝ ↦ (σ (t • u)).val.snd) 0 = u.2.val) →
      Function.Injective (fderiv ℝ (fun u ↦ e₀.project (σ u)) 0) := by
  intro _ σ hσ0 hσ_diff hσ_cont hψ_diff hχ_diff hσhoriz hσvert
  let ψ := fun u ↦ e₀.project (σ u)
  let χ := fun u ↦ e₀.clock (σ u)
  have hψ0 : ψ 0 = 0 := by simp [ψ, hσ0]
  have hχ0 : χ 0 = 0 := by simp [χ, hσ0]
  change Function.Injective (fderiv ℝ ψ 0).toLinearMap
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro u hu
  have hdu : fderiv ℝ ψ 0 u = 0 := hu
  let c0 : ℝ := fderiv ℝ χ 0 u
  have hray_cont : Continuous (fun t : ℝ ↦ t • u) := by fun_prop
  have hray : Tendsto (fun t : ℝ ↦ t • u) (𝓝 0) (𝓝 0) := by
    simpa [zero_smul] using hray_cont.tendsto 0
  have hray_diff : HasDerivAt (fun t : ℝ ↦ t • u) u 0 := by
    simpa using (hasDerivAt_id (0 : ℝ)).smul_const u
  have hψ_ray : HasDerivAt (fun t : ℝ ↦ ψ (t • u)) 0 0 := by
    have h := (show HasFDerivAt ψ (fderiv ℝ ψ 0) ((0 : ℝ) • u) by
      rw [zero_smul]; exact hψ_diff.hasFDerivAt).comp_hasDerivAt 0 hray_diff
    simpa [Function.comp_def, hdu] using h
  have hχ_ray : HasDerivAt (fun t : ℝ ↦ χ (t • u)) c0 0 := by
    have h := (show HasFDerivAt χ (fderiv ℝ χ 0) ((0 : ℝ) • u) by
      rw [zero_smul]; exact hχ_diff.hasFDerivAt).comp_hasDerivAt 0 hray_diff
    simpa [Function.comp_def, c0] using h
  have hsplit_ev : (fun t : ℝ ↦ (σ (t • u)).val) =ᶠ[𝓝 (0 : ℝ)]
      (fun t : ℝ ↦ UnitTangent.sprayFlow IB M (χ (t • u)) (e₀.slice (ψ (t • u))).val) := by
    filter_upwards [(hσ_cont.comp hray).eventually e₀.flow_slice] with t ht
    exact congrArg Subtype.val ht.symm
  have hsl_md : HasMFDerivAt 𝓘(ℝ, ℝ) (IB).tangent (fun t : ℝ ↦ (e₀.slice (ψ (t • u))).val) 0 0 := by
    have h1 : HasMFDerivAt 𝓘(ℝ, ℝ) 𝓘(ℝ, P) (fun t : ℝ ↦ ψ (t • u)) 0 0 := by
      have h0 : HasFDerivAt (fun t : ℝ ↦ ψ (t • u)) (0 : ℝ →L[ℝ] P) 0 := by
        simpa [ContinuousLinearMap.smulRight_zero] using hψ_ray.hasFDerivAt
      exact hasMFDerivAt_iff_hasFDerivAt.2 h0
    have h2 : HasMFDerivAt 𝓘(ℝ, P) (IB).tangent (fun y ↦ (e₀.slice y).val) (ψ ((0 : ℝ) • u))
        (mfderiv 𝓘(ℝ, P) (IB).tangent (fun y ↦ (e₀.slice y).val) (ψ ((0 : ℝ) • u))) := by
      rw [zero_smul, hψ0]; exact he₀_reg.1.hasMFDerivAt
    exact (h2.comp 0 h1).congr_mfderiv (ContinuousLinearMap.comp_zero _)
  have hbase_eq : u.1.val = c0 • γ.point.val.snd := by
    have hLHS : curveVelocity IB (fun t : ℝ ↦ (σ (t • u)).val.proj) 0 = u.1.val := by
      have hproj_diff : MDifferentiableAt
          𝓘(ℝ, ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ ×
               ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace IB γ.point.val.proj)))ᗮ)
          IB (fun w ↦ (σ w).val.proj) ((0 : ℝ) • u) := by
        rw [zero_smul]
        exact ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp 0 hσ_diff
      have hc := hproj_diff.curveVelocity_comp_mfderiv hray_diff
      change curveVelocity IB (fun t : ℝ ↦ (σ (t • u)).val.proj) 0 = _ at hc
      rw [hc, zero_smul]
      exact hσhoriz u
    rw [← hLHS]
    exact sprayFlow_curve_proj_velocity g γ.point.val c0 (fun t ↦ (σ (t • u)).val)
      (fun t ↦ χ (t • u)) (fun t ↦ (e₀.slice (ψ (t • u))).val)
      (by simp [zero_smul, hχ0]) (by simp [zero_smul, hψ0, e₀.slice_zero]) hχ_ray hsl_md hsplit_ev
  have hc0 : c0 = 0 := by
    have horth : inner ℝ γ.point.val.snd u.1.val = 0 :=
      Submodule.mem_orthogonal_singleton_iff_inner_right.mp u.1.property
    rw [hbase_eq, inner_smul_right, real_inner_self_eq_norm_sq, γ.point.property,
      one_pow, mul_one] at horth
    exact horth
  have hu1 : u.1 = 0 := Subtype.ext (by rw [hbase_eq, hc0, zero_smul]; rfl)
  have hu2 : u.2 = 0 := by
    apply Subtype.ext
    rw [← hσvert u]
    exact sprayFlow_curve_alongCurve_zero g (fun t ↦ (σ (t • u)).val) (fun t ↦ χ (t • u))
      (fun t ↦ (e₀.slice (ψ (t • u))).val) (hc0 ▸ hχ_ray) hsl_md hsplit_ev
  exact Prod.ext hu1 hu2

omit [Fact (finrank ℝ B = 2)] in
/-- Local conjugacy between the return map `Pmap` on a transverse section `σ` and the
flow-box Poincaré map `e₀.poincare γ.period` via `ψ = e₀.project ∘ σ`. -/
private theorem poincare_local_conjugacy
    {N : Type*} [TopologicalSpace N] [Zero N]
    (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory)
    (e₀ : FlowCoordinates g.flow γ.point P)
    (σ : N → g.Sphere) (Pmap : N → N) (δ : N → ℝ)
    (hσ_cont : Tendsto σ (𝓝 0) (𝓝 γ.point))
    (hδ_tend : Tendsto δ (𝓝 0) (𝓝 γ.period))
    (hψ_tend : Tendsto (fun u ↦ e₀.project (σ u)) (𝓝 0) (𝓝 (0 : P)))
    (hχ_tend : Tendsto (fun u ↦ e₀.clock (σ u)) (𝓝 0) (𝓝 (0 : ℝ)))
    (hhit : ∀ᶠ u in 𝓝 0, σ (Pmap u) = g.flow (δ u) (σ u)) :
    (fun u ↦ e₀.project (σ (Pmap u))) =ᶠ[𝓝 0]
      (fun u ↦ e₀.poincare γ.period (e₀.project (σ u))) := by
  let ψ := fun u ↦ e₀.project (σ u)
  let χ := fun u ↦ e₀.clock (σ u)
  let s := fun u ↦ δ u + χ u - γ.period
  have hs_tend : Tendsto s (𝓝 0) (𝓝 (0 : ℝ)) := by
    simpa [s] using (hδ_tend.add hχ_tend).sub (tendsto_const_nhds (x := γ.period))
  let w := fun u ↦ g.flow γ.period (e₀.slice (ψ u))
  have hw_tend : Tendsto w (𝓝 0) (𝓝 γ.point) := (e₀.end_tendsto γ.apply_period).comp hψ_tend
  have hclk_w : Tendsto (fun u ↦ e₀.clock (w u)) (𝓝 0) (𝓝 (0 : ℝ)) :=
    (show Tendsto e₀.clock (𝓝 γ.point) (𝓝 0) by
      simpa using e₀.continuousAt_clock.tendsto).comp hw_tend
  have hpoinc_w : Tendsto (fun u ↦ e₀.poincare γ.period (ψ u)) (𝓝 0) (𝓝 (0 : P)) :=
    (e₀.poincare_tendsto γ.apply_period).comp hψ_tend
  have hpair_tend :
      Tendsto (fun u ↦ (s u + e₀.clock (w u), e₀.poincare γ.period (ψ u))) (𝓝 0) (𝓝 (0 : ℝ × P)) :=
    (show Tendsto (fun u ↦ s u + e₀.clock (w u)) (𝓝 0) (𝓝 (0 : ℝ)) by
      simpa using hs_tend.add hclk_w).prodMk_nhds hpoinc_w
  filter_upwards [hhit, hσ_cont.eventually e₀.flow_slice, hw_tend.eventually e₀.flow_slice,
    hpair_tend.eventually e₀.time,
    hpair_tend (e₀.toOpenPartialHomeomorph.open_target.mem_nhds e₀.target_zero)]
    with u hu_hit hu_sl hu_w hu_time hu_tgt
  have h1 :
      σ (Pmap u) = g.flow (s u + e₀.clock (w u)) (e₀.slice (e₀.poincare γ.period (ψ u))) := by
    calc σ (Pmap u)
        = g.flow (δ u) (σ u) := hu_hit
      _ = g.flow (δ u) (g.flow (χ u) (e₀.slice (ψ u))) := congrArg (g.flow (δ u)) hu_sl.symm
      _ = g.flow (δ u + χ u) (e₀.slice (ψ u)) := (g.flow.map_add _ _ _).symm
      _ = g.flow (s u + γ.period) (e₀.slice (ψ u)) := by
          rw [show δ u + χ u = s u + γ.period by dsimp [s]; ring]
      _ = g.flow (s u) (w u) := g.flow.map_add _ _ _
      _ = g.flow (s u) (g.flow (e₀.clock (w u)) (e₀.slice (e₀.project (w u)))) :=
          congrArg (g.flow (s u)) hu_w.symm
      _ = g.flow (s u + e₀.clock (w u)) (e₀.slice (e₀.poincare γ.period (ψ u))) :=
          (g.flow.map_add _ _ _).symm
  have h2 :
      σ (Pmap u) = e₀.toOpenPartialHomeomorph.symm
        (s u + e₀.clock (w u), e₀.poincare γ.period (ψ u)) :=
    h1.trans hu_time.symm
  change e₀.project (σ (Pmap u)) = e₀.poincare γ.period (ψ u)
  rw [h2]
  unfold FlowCoordinates.project
  rw [e₀.toOpenPartialHomeomorph.right_inv hu_tgt]

/-- From the Option B external stub `GrassmannianYangyang.externalSymplecticReturn`,
derive `GrassmannianEquidistribution.External.SymplecticReturn B M` by
constructing a smooth regular flow box internally and conjugating `D_0 P`. -/
theorem symplecticReturn_of_external
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] :
    GrassmannianEquidistribution.External.SymplecticReturn B M := by
  intro g γ
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨e₀, Fp, Fc, he₀_reg, hFp, hFp_ev, hFc, hFc_ev, hpoinc_diff, hret_diff⟩ :=
    exists_surface_flowBox g γ
  obtain ⟨U, σ, Pmap, δ, Qmap, hUopen, h0U, hσ0, hσsmooth, hσhoriz, hσvert,
    hP0, hPdiff_ev, hQ0, hQdiff_ev, hQP, hPQ, hδ0, hδdiff_ev, hhit, hsymp, _⟩ :=
    externalSymplecticReturn B M g γ
  have hσ_diff : MDifferentiableAt
      𝓘(ℝ, ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ ×
           ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ)
      (𝓘(ℝ, B)).tangent (fun u ↦ (σ u).val) 0 :=
    (hσsmooth 0 h0U).contMDiffAt (hUopen.mem_nhds h0U) |>.mdifferentiableAt (by simp)
  have hσ_cont : Tendsto σ (𝓝 0) (𝓝 γ.point) := by
    have hc : ContinuousAt (fun u ↦ (σ u).val) 0 := hσ_diff.continuousAt
    have hind : Topology.IsInducing (Subtype.val : g.Sphere → TangentBundle 𝓘(ℝ, B) M) := ⟨rfl⟩
    have hc' : ContinuousAt σ 0 := hind.continuousAt_iff.mpr hc
    simpa [hσ0] using hc'.tendsto
  let ψ := fun u ↦ e₀.project (σ u)
  let χ := fun u ↦ e₀.clock (σ u)
  have hψ0 : ψ 0 = 0 := by simp [ψ, hσ0]
  have hχ0 : χ 0 = 0 := by simp [χ, hσ0]
  have hψ_diff : DifferentiableAt ℝ ψ 0 := by
    have hc := hFp.comp_of_eq 0 hσ_diff (by rw [hσ0])
    exact mdifferentiableAt_iff_differentiableAt.mp
      (hc.congr_of_eventuallyEq (hσ_cont.eventually hFp_ev))
  have hχ_diff : DifferentiableAt ℝ χ 0 := by
    have hc := hFc.comp_of_eq 0 hσ_diff (by rw [hσ0])
    exact mdifferentiableAt_iff_differentiableAt.mp
      (hc.congr_of_eventuallyEq (hσ_cont.eventually hFc_ev))
  have hψ_inj : Function.Injective (fderiv ℝ ψ 0) :=
    psi_fderiv_injective g γ e₀ he₀_reg σ hσ0 hσ_diff hσ_cont hψ_diff hχ_diff hσhoriz hσvert
  have hdim_V : finrank ℝ
      ↥(Submodule.span ℝ ({γ.point.val.snd} :
        Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ = 1 := by
    have h1 := Submodule.finrank_add_finrank_orthogonal
      (Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))
    have hspan_dim : finrank ℝ
        (Submodule.span ℝ ({γ.point.val.snd} :
          Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj))) = 1 := by
      apply finrank_span_singleton
      intro h0
      have := γ.point.property
      rw [h0, norm_zero] at this
      norm_num at this
    have htot : finrank ℝ (TangentSpace 𝓘(ℝ, B) γ.point.val.proj) = 2 := by
      rw [TauCeti.finrank_tangentSpace, (Fact.out : finrank ℝ B = 2)]
    omega
  have hdim_Nθ : finrank ℝ
      (↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ ×
       ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ) =
      finrank ℝ P := by
    simp [finrank_prod, hdim_V]
  have hψ_bij : Function.Bijective (fderiv ℝ ψ 0) :=
    ⟨hψ_inj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim_Nθ).mp hψ_inj⟩
  let Lψ := (LinearEquiv.ofBijective (fderiv ℝ ψ 0).toLinearMap hψ_bij).toContinuousLinearEquiv
  have hconj_ev : (fun u ↦ ψ (Pmap u)) =ᶠ[𝓝 0] (fun u ↦ e₀.poincare γ.period (ψ u)) :=
    poincare_local_conjugacy g γ e₀ σ Pmap δ hσ_cont
      (by simpa [hδ0] using hδdiff_ev.self_of_nhds.continuousAt.tendsto)
      (by simpa [hψ0] using hψ_diff.continuousAt.tendsto)
      (by simpa [hχ0] using hχ_diff.continuousAt.tendsto) hhit
  have hconj_deriv : ∀ w,
      Lψ (fderiv ℝ Pmap 0 w) = fderiv ℝ (e₀.poincare γ.period) 0 (Lψ w) := by
    intro w
    have hc : fderiv ℝ (ψ ∘ Pmap) 0 = fderiv ℝ (e₀.poincare γ.period ∘ ψ) 0 :=
      hconj_ev.fderiv_eq (𝕜 := ℝ)
    have hL := fderiv_comp 0 (by rw [hP0]; exact hψ_diff) hPdiff_ev.self_of_nhds
    have hR := fderiv_comp 0 (by rw [hψ0]; exact hpoinc_diff) hψ_diff
    rw [hL, hR, hP0, hψ0] at hc
    exact DFunLike.congr_fun hc w
  have _ : Nontrivial
      ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ :=
    Module.nontrivial_of_finrank_pos (by rw [hdim_V]; exact zero_lt_one)
  exact ⟨e₀, e₀.poincare γ.period, e₀.returnTime γ.period, he₀_reg, e₀.poincare_zero γ.apply_period,
    hpoinc_diff, e₀.returnTime_zero γ.apply_period, hret_diff, e₀.poincare_flow γ.apply_period,
    pullbackSymplecticForm Lψ, pullbackSymplecticForm_ne_zero Lψ,
    pullbackSymplecticForm_pres Lψ (fderiv ℝ Pmap 0) (fderiv ℝ (e₀.poincare γ.period) 0)
      hconj_deriv hsymp⟩

end SurfaceFlowBox

end GrassmannianYangyang.Library.Dynamics
