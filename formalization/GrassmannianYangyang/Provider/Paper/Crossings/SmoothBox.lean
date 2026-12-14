module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Paper.ExternalSymplecticReturn
public import GrassmannianYangyang.Frozen.Paper.ExternalStableGraph
public import GrassmannianEquidistribution.Dynamics.Flow.Saddle
import GrassmannianEquidistribution.Dynamics.Flow.FlowBoxDerivative
import GrassmannianEquidistribution.Dynamics.Flow.TransverseFrame
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.JointAction
import GrassmannianYangyang.Library.Dynamics.OrientationCoverEquivariance
import GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.Geometry.Manifold.LocalDiffeomorph

/-!
# Smooth ambient extensions and local unstable graph (`GE-S3-transverse`, Steps 1–2)

Constructs `C^∞` ambient extensions of `e.project` and `e.clock` for any regular
smooth-slice `FlowCoordinates`, transfers `det DP(0) = 1` from
`GE-X-symplecticReturn` to obtain an eigenbasis diagonalizing `DP(0)`, and
applies `GE-X-abbondandoloMajer` (`externalStableGraph`) to the inverse return
germ to produce the local `C^2` unstable graph.
-/

@[expose] public noncomputable section

open Bundle Filter Metric Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology
open GrassmannianEquidistribution GrassmannianEquidistribution.Surface

namespace GrassmannianYangyang.Provider.Crossings

local notation "P" => ℝ × ℝ

section SmoothExtensions

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "Mc" => OrientationCover 𝓘(ℝ, B) M
local notation "TMc" => TangentBundle 𝓘(ℝ, B) (OrientationCover 𝓘(ℝ, B) M)

/-- Smooth local inverse of the flow box map in coordinates. -/
private theorem smooth_flowBox_inv {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (L : (ℝ × P) ≃L[ℝ] E) {x : E} {F : ℝ × E → E}
    (hf : ContDiffAt ℝ ∞ F (0, x))
    (ht : HasDerivAt (fun t ↦ F (t, x)) (L (1, 0)) (0 : ℝ))
    (h0 : ∀ᶠ y in 𝓝 x, F (0, y) = y) :
    ∃ b : OpenPartialHomeomorph (ℝ × P) E, 0 ∈ b.source ∧ b 0 = x ∧
      (∀ z, b z = F (z.1, x + L (0, z.2))) ∧ ContDiffAt ℝ ∞ b.symm x := by
  let K : ℝ × P → E := fun z ↦ F (z.1, x + L (0, z.2))
  have hx : F (0, x) = x := h0.self_of_nhds
  have hk : K 0 = x := by change F (0, x + L 0) = x; rw [map_zero, add_zero, hx]
  have ha : ContDiffAt ℝ ∞ K 0 := by
    have hg : ContDiffAt ℝ ∞ (fun z : ℝ × P ↦ (z.1, x + L (0, z.2))) 0 :=
      contDiffAt_fst.prodMk (contDiffAt_const.add
        (L.contDiff.contDiffAt.comp _ (contDiffAt_const.prodMk contDiffAt_snd)))
    have hg0 : ((0 : ℝ), x + L (0, 0)) = (0, x) := by
      change ((0 : ℝ), x + L 0) = (0, x); rw [map_zero, add_zero]
    exact (hg0 ▸ hf : ContDiffAt ℝ ∞ F ((0 : ℝ), x + L (0, 0))).comp 0 hg
  have hkt : HasDerivAt (fun t ↦ K (t, 0)) (L (1, 0)) (0 : ℝ) := by
    change HasDerivAt (fun t ↦ F (t, x + L 0)) _ _; simpa using ht
  have hks : ∀ᶠ y in 𝓝 (0 : P), K (0, y) = K 0 + L (0, y) := by
    have h : Tendsto (fun y : P ↦ x + L (0, y)) (𝓝 0) (𝓝 x) := by
      have hc : Continuous (fun y : P ↦ x + L (0, y)) := by fun_prop
      simpa only [show L (0, 0) = 0 from map_zero L, add_zero] using hc.tendsto 0
    rw [hk]
    exact h.eventually h0
  have hd := flowBox_derivative L (ha.differentiableAt (by simp)) hkt hks
  have hn : (∞ : ℕ∞ω) ≠ 0 := by simp
  refine ⟨ha.toOpenPartialHomeomorph K hd hn, ha.mem_toOpenPartialHomeomorph_source hd hn,
    hk, fun _ ↦ rfl, ?_⟩
  have hi := ha.to_localInverse hd hn
  rwa [hk] at hi

/-- Smooth flow coordinates on the orientation double cover with `C^∞` ambient extensions. -/
private theorem exists_cover_smoothBox (g : SmoothMetric B M)
    (p : (OrientationLift.metric g).Sphere) :
    let gu := OrientationLift.metric g
    ∃ (D : FlowCoordinates gu.flow p P) (Fp : TMc → P) (Fc : TMc → ℝ),
      ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun y ↦ (D.slice y).val) 0 ∧
      ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp p.val ∧
      D.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val) ∧
      ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc p.val ∧
      D.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val) := by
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
    rwa [Flow.map_zero_apply] at h
  have hjoint : ContDiffAt ℝ ∞
      (fun v : ℝ × (B × ℝ) ↦ c.chart e (gu.flow v.1 ((c.chart e).symm v.2)))
      (0, c.chart e p) :=
    c.joint_flow e c le_rfl (p := (0, c.chart e p)) hx (by
      change gu.flow 0 ((c.chart e).symm (c.chart e p)) ∈ c.source
      rw [(c.chart e).left_inv hp, Flow.map_zero_apply]; exact hp)
  have h0 : ∀ᶠ y in 𝓝 (c.chart e p),
      c.chart e (gu.flow 0 ((c.chart e).symm y)) = y := by
    filter_upwards [(c.open_target e).mem_nhds hx] with y hy
    rw [Flow.map_zero_apply, (c.chart e).right_inv hy]
  obtain ⟨b, hb, hbx, hbf, hbi⟩ := smooth_flowBox_inv L hjoint (by
    simpa only [(c.chart e).left_inv hp] using hvel) h0
  let v : P → B × ℝ := fun y ↦ c.chart e p + L (0, y)
  have hv : ContDiffAt ℝ ∞ v 0 :=
    contDiffAt_const.add (L.contDiff.contDiffAt.comp _ (contDiffAt_const.prodMk contDiffAt_id))
  have hv0 : v 0 = c.chart e p := by change c.chart e p + L 0 = _; rw [map_zero, add_zero]
  have hvt : Tendsto v (𝓝 0) (𝓝 (c.chart e p)) := by simpa only [hv0] using hv.continuousAt.tendsto
  have hs : ∀ᶠ y in 𝓝 (0 : P), b (0, y) = v y :=
    (hvt.eventually h0).mono fun y hy ↦ (hbf (0, y)).trans hy
  have hm : Tendsto (fun z : ℝ × P ↦ gu.flow z.1 ((c.chart e).symm (v z.2))) (𝓝 0) (𝓝 p) := by
    have h1 : Tendsto (fun z : ℝ × P ↦ (c.chart e).symm (v z.2)) (𝓝 0) (𝓝 p) := by
      have hc := ((c.chart e).symm.continuousAt hx).tendsto.comp hvt
      rw [(c.chart e).left_inv hp] at hc
      exact hc.comp (continuousAt_snd (p := (0 : ℝ × P))).tendsto
    have hh := gu.flow.cont'.continuousAt.tendsto (x := ((0 : ℝ), p))
    change Tendsto (Function.uncurry gu.flow.toFun) (𝓝 (0, p)) (𝓝 (gu.flow 0 p)) at hh
    rw [Flow.map_zero_apply] at hh
    exact hh.comp (continuousAt_fst.tendsto.prodMk_nhds h1)
  let D : FlowCoordinates gu.flow p P :=
    { toOpenPartialHomeomorph := (c.chart e).trans b.symm
      mem := ⟨hp, show c.chart e p ∈ b.target by rw [← hbx]; exact b.map_source hb⟩
      center := by change b.symm (c.chart e p) = 0; rw [← hbx, b.left_inv hb]
      time := by
        filter_upwards [hm ((c.chart e).open_source.mem_nhds hp),
          continuousAt_snd.eventually hs] with z hz hz'
        change (c.chart e).symm (b z) = gu.flow z.1 ((c.chart e).symm (b (0, z.2)))
        rw [hz', hbf, (c.chart e).left_inv hz] }
  have hσ : ContDiffAt ℝ ∞ (fun y : P ↦ b (0, y)) 0 := hv.congr_of_eventuallyEq hs
  refine ⟨D, (fun x ↦ (b.symm x).2) ∘ c.read e, (fun x ↦ (b.symm x).1) ∘ c.read e, ?_, ?_,
    EventuallyEq.rfl, ?_, EventuallyEq.rfl⟩
  · have hd := (c.analytic_decode e hx).comp_of_eq hσ.contMDiffAt hbx
    refine hd.congr_of_eventuallyEq ?_
    have hσ0 : b (0, (0 : P)) = c.chart e p := hbx
    have ht : Tendsto (fun y : P ↦ b (0, y)) (𝓝 0) (𝓝 (c.chart e p)) := by
      have := hσ.continuousAt.tendsto
      rwa [hσ0] at this
    filter_upwards [ht ((c.chart e).open_target.mem_nhds hx)] with y hy
    change (D.slice y).val = c.decode e (b (0, y))
    exact c.chart_symm_val e hy
  · exact (contDiffAt_snd.comp _ hbi).contMDiffAt.comp p.val (c.analytic_read e hp)
  · exact (contDiffAt_fst.comp _ hbi).contMDiffAt.comp p.val (c.analytic_read e hp)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
/-- Smooth local ambient inverse to `tangentMap IB IB (OrientationLift.projection B M)`. -/
private theorem smooth_ambient_inverse (g : SmoothMetric B M)
    (p : (OrientationLift.metric g).Sphere) :
    ∃ Q : TM → TMc,
      ContMDiffAt (IB).tangent (IB).tangent ∞ Q (OrientationLift.sphereProjection g p).val ∧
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
  refine ⟨tangentMap IB IB e,
    (hd _ hp).contMDiffAt_tangentMap (X := (OrientationLift.sphereProjection g p).val)
      (m := ∞) (by simp), ?_⟩
  have hc : Continuous (fun z : (OrientationLift.metric g).Sphere ↦ z.val.proj) :=
    (FiberBundle.continuous_proj B (TangentSpace IB)).comp continuous_subtypeVal
  filter_upwards [hc.continuousAt.preimage_mem_nhds (e.open_target.mem_nhds hp)] with z hz
  have h₁ := (hd _ hz).mdifferentiableAt (by simp)
  have h₂ := (hf.contMDiff z.val.proj).mdifferentiableAt (by simp)
  rw [← tangentMap_comp_at z.val h₁ h₂]
  have hu : UniqueMDiffWithinAt IB e.target z.val.proj := e.open_target.uniqueMDiffOn _ hz
  exact (tangentMapWithin_eq_tangentMap hu (h₁.comp _ h₂)).symm.trans
    ((tangentMapWithin_congr (fun _ h' ↦ h.localInverse_eqOn_left h') z.val hz).trans
      ((tangentMapWithin_eq_tangentMap hu mdifferentiableAt_id).trans
        (congrFun tangentMap_id z.val)))

/-- Smooth flow coordinates on `M` pushed down from the orientation double cover. -/
private theorem exists_surface_smoothBox (g : SmoothMetric B M) (p : UnitSphere g) :
    ∃ (e₀ : FlowCoordinates (geodesicFlow g) p P) (Fp : TM → P) (Fc : TM → ℝ),
      e₀.Regular (IB).tangent (fun w ↦ w.val) ∧
      ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp p.val ∧
      e₀.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val) ∧
      ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc p.val ∧
      e₀.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val) := by
  let πg := OrientationLift.sphereProjection g
  let TP := tangentMap IB IB (OrientationLift.projection B M)
  obtain ⟨phat, hphat⟩ := (Library.Dynamics.sphereTwoSheeted g).surjective p
  obtain ⟨D, Fp, Fc, hDsl, hFp, hFp_eq, hFc, hFc_eq⟩ := exists_cover_smoothBox g phat
  obtain ⟨Q, hQ, hQ_inv⟩ := smooth_ambient_inverse g phat
  obtain ⟨h, hphath, hheq⟩ := (Library.Dynamics.local_sphereProjection g) phat
  have hheq' : ∀ x, πg x = h x := congrFun hheq
  have hp_tgt : p ∈ h.target := by rw [← hphat, hheq']; exact h.map_source hphath
  have hsymm_p : h.symm p = phat := by rw [← hphat, hheq', h.left_inv hphath]
  let e₀ : FlowCoordinates (geodesicFlow g) p P :=
    { toOpenPartialHomeomorph := h.symm.trans D.toOpenPartialHomeomorph
      mem := ⟨hp_tgt, by change h.symm p ∈ D.source; rw [hsymm_p]; exact D.mem⟩
      center := by change D.toOpenPartialHomeomorph (h.symm p) = 0; rw [hsymm_p]; exact D.center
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
    change (h (D.slice y)).val = TP (D.slice y).val; rw [← hheq']; rfl
  have hTP := Library.Dynamics.tangent_projection B M
  have he₀_sl_diff : MDifferentiableAt 𝓘(ℝ, P) (IB).tangent (fun y ↦ (e₀.slice y).val) 0 :=
    ((hTP (D.slice 0).val).comp_of_eq 0 (hDsl.mdifferentiableAt (by simp))
      (by rw [D.slice_zero])).congr_of_eventuallyEq he₀_slice
  have hcont : Tendsto h.symm (𝓝 p) (𝓝 phat) := by
    simpa [hsymm_p] using (h.symm.continuousAt hp_tgt).tendsto
  have hQ_symm : ∀ᶠ w in 𝓝 p, Q w.val = (h.symm w).val := by
    filter_upwards [hcont hQ_inv, h.open_target.mem_nhds hp_tgt] with w hw hwt
    have hv : TP (h.symm w).val = w.val := by
      change (πg (h.symm w)).val = w.val; rw [hheq', h.right_inv hwt]
    rw [← hv]; exact hw
  have hQp : Q p.val = phat.val := by have := hQ_symm.self_of_nhds; rwa [hsymm_p] at this
  have hFp_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ (Fp ∘ Q) p.val :=
    hFp.comp_of_eq (by rw [← hphat]; exact hQ) hQp
  have hFc_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ (Fc ∘ Q) p.val :=
    hFc.comp_of_eq (by rw [← hphat]; exact hQ) hQp
  have hFp_ev : e₀.project =ᶠ[𝓝 p] (fun w ↦ (Fp ∘ Q) w.val) := by
    filter_upwards [hcont hFp_eq, hQ_symm] with w hw1 hw2
    change D.project (h.symm w) = Fp (Q w.val); rw [hw2]; exact hw1
  have hFc_ev : e₀.clock =ᶠ[𝓝 p] (fun w ↦ (Fc ∘ Q) w.val) := by
    filter_upwards [hcont hFc_eq, hQ_symm] with w hw1 hw2
    change D.clock (h.symm w) = Fc (Q w.val); rw [hw2]; exact hw1
  exact ⟨e₀, Fp ∘ Q, Fc ∘ Q, ⟨he₀_sl_diff, Fp ∘ Q, hFp_sm.mdifferentiableAt (by simp), hFp_ev⟩,
    hFp_sm, hFp_ev, hFc_sm, hFc_ev⟩

/-- Local time-shift equivariance of `clock` and invariance of `project` in any flow box. -/
private theorem flowCoords_shift {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
    (e₀ : FlowCoordinates φ p P) :
    ∀ᶠ q : ℝ × N in 𝓝 (0, p),
      e₀.clock (φ q.1 q.2) = q.1 + e₀.clock q.2 ∧ e₀.project (φ q.1 q.2) = e₀.project q.2 := by
  have hmap : Tendsto (fun q : ℝ × N ↦ (q.1 + e₀.clock q.2, e₀.project q.2)) (𝓝 (0, p)) (𝓝 0) := by
    have h1 : Tendsto (fun q : ℝ × N ↦ q.1 + e₀.clock q.2) (𝓝 (0, p)) (𝓝 0) := by
      have hc := continuousAt_fst.tendsto.add
        (e₀.continuousAt_clock.tendsto.comp (continuousAt_snd (p := (0, p))).tendsto)
      simpa [e₀.clock_center, Function.comp_def] using hc
    have h2 : Tendsto (fun q : ℝ × N ↦ e₀.project q.2) (𝓝 (0, p)) (𝓝 0) := by
      have hc := e₀.continuousAt_project.tendsto.comp (continuousAt_snd (p := ((0 : ℝ), p))).tendsto
      simpa [e₀.project_center, Function.comp_def] using hc
    exact h1.prodMk_nhds h2
  filter_upwards [hmap.eventually e₀.time,
    hmap (e₀.toOpenPartialHomeomorph.open_target.mem_nhds e₀.target_zero),
    continuousAt_snd.tendsto.eventually e₀.flow_slice] with q htime htgt hfs
  have heq : e₀.toOpenPartialHomeomorph.symm (q.1 + e₀.clock q.2, e₀.project q.2) = φ q.1 q.2 := by
    change e₀.invFun (q.1 + e₀.clock q.2, e₀.project q.2) = _
    rw [htime]
    change φ (q.1 + e₀.clock q.2) (e₀.slice (e₀.project q.2)) = _
    rw [φ.map_add, hfs]
  have hr : e₀.toOpenPartialHomeomorph (φ q.1 q.2) = (q.1 + e₀.clock q.2, e₀.project q.2) := by
    rw [← heq]
    exact e₀.toOpenPartialHomeomorph.right_inv htgt
  exact ⟨by simpa [FlowCoordinates.clock] using congrArg Prod.fst hr,
    by simpa [FlowCoordinates.project] using congrArg Prod.snd hr⟩

/-- Step 1: any regular `FlowCoordinates` with a smooth slice has `C^∞` ambient extensions of both
`e.project` and `e.clock` near `p`. -/
theorem smooth_ambient_extensions (g : SmoothMetric B M) (p : UnitSphere g)
    (e : FlowCoordinates (geodesicFlow g) p P)
    (he_reg : e.Regular (IB).tangent (fun w ↦ w.val))
    (he_slice : ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun x ↦ (e.slice x).val) 0) :
    ∃ (Ep : TM → P) (Ec : TM → ℝ),
      ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Ep p.val ∧
      ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Ec p.val ∧
      e.project =ᶠ[𝓝 p] (fun w ↦ Ep w.val) ∧
      e.clock =ᶠ[𝓝 p] (fun w ↦ Ec w.val) := by
  obtain ⟨e₀, Fp₀, Fc₀, he₀_reg, hFp₀, hFp₀_ev, hFc₀, hFc₀_ev⟩ := exists_surface_smoothBox g p
  let β : P → P := fun y ↦ Fp₀ (e.slice y).val
  let α : P → ℝ := fun y ↦ Fc₀ (e.slice y).val
  have hβ_sm : ContDiffAt ℝ ∞ β 0 :=
    (hFp₀.comp_of_eq he_slice (by rw [e.slice_zero])).contDiffAt
  have hα_sm : ContDiffAt ℝ ∞ α 0 :=
    (hFc₀.comp_of_eq he_slice (by rw [e.slice_zero])).contDiffAt
  have hβ_eq : β =ᶠ[𝓝 0] e.transition e₀ := by
    filter_upwards [e.slice_tendsto.eventually hFp₀_ev] with y hy
    exact hy.symm
  have hβ0 : β 0 = 0 := by rw [hβ_eq.self_of_nhds, e.transition_zero]
  obtain ⟨L, hL⟩ := he_reg.transition_equiv he₀_reg
  have hβ_deriv : HasFDerivAt β (L : P →L[ℝ] P) 0 := by
    have hfd : fderiv ℝ β 0 = (L : P →L[ℝ] P) := by
      apply ContinuousLinearMap.ext
      intro v
      rw [hβ_eq.fderiv_eq]
      exact (hL v).symm
    rw [← hfd]
    exact (hβ_sm.differentiableAt (by simp)).hasFDerivAt
  have hn : (∞ : ℕ∞ω) ≠ 0 := by simp
  let b := hβ_sm.toOpenPartialHomeomorph β hβ_deriv hn
  have hb0 : 0 ∈ b.source := hβ_sm.mem_toOpenPartialHomeomorph_source hβ_deriv hn
  have hbi : ContDiffAt ℝ ∞ b.symm 0 := by
    have h := hβ_sm.to_localInverse hβ_deriv hn; rwa [hβ0] at h
  let Ep : TM → P := fun v ↦ b.symm (Fp₀ v)
  let Ec : TM → ℝ := fun v ↦ Fc₀ v - α (b.symm (Fp₀ v))
  have hFp₀_p : Fp₀ p.val = 0 := (hFp₀_ev.self_of_nhds).symm.trans e₀.project_center
  have hEp_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Ep p.val :=
    hbi.contMDiffAt.comp_of_eq hFp₀ hFp₀_p
  have hEc_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Ec p.val := by
    have hb_symm0 : Ep p.val = 0 := by
      change b.symm (Fp₀ p.val) = 0
      rw [hFp₀_p]
      exact (congrArg b.symm hβ0.symm).trans (b.left_inv hb0)
    exact hFc₀.sub (hα_sm.contMDiffAt.comp_of_eq hEp_sm hb_symm0)
  have hproj_ev : Tendsto e.project (𝓝 p) (𝓝 0) := by
    simpa [e.project_center] using e.continuousAt_project.tendsto
  have hclk_ev : Tendsto e.clock (𝓝 p) (𝓝 0) := by
    simpa [e.clock_center] using e.continuousAt_clock.tendsto
  have hpair : Tendsto (fun w : UnitSphere g ↦ (e.clock w, e.slice (e.project w)))
      (𝓝 p) (𝓝 (0, p)) :=
    hclk_ev.prodMk_nhds (e.slice_tendsto.comp hproj_ev)
  have hEp_eq : e.project =ᶠ[𝓝 p] (fun w ↦ Ep w.val) := by
    filter_upwards [e.flow_slice, hFp₀_ev, hpair.eventually (flowCoords_shift e₀),
      hproj_ev (b.open_source.mem_nhds hb0),
      (e.slice_tendsto.comp hproj_ev).eventually hFp₀_ev] with w hfs hFp hsh hsrc hFp_sl
    have h1 : Fp₀ w.val = b (e.project w) := by
      have hFp' : e₀.project w = Fp₀ w.val := hFp
      have hFp_sl' : e₀.project (e.slice (e.project w)) = Fp₀ (e.slice (e.project w)).val := hFp_sl
      have h2 : e₀.project w = e₀.project (e.slice (e.project w)) := by
        conv_lhs => rw [← hfs]
        exact hsh.2
      exact hFp'.symm.trans (h2.trans hFp_sl')
    change e.project w = b.symm (Fp₀ w.val)
    rw [h1]
    exact (b.left_inv hsrc).symm
  have hEc_eq : e.clock =ᶠ[𝓝 p] (fun w ↦ Ec w.val) := by
    filter_upwards [e.flow_slice, hFc₀_ev, hEp_eq, hpair.eventually (flowCoords_shift e₀),
      (e.slice_tendsto.comp hproj_ev).eventually hFc₀_ev] with w hfs hFc hEp hsh hFc_sl
    have hFc' : e₀.clock w = Fc₀ w.val := hFc
    have hFc_sl' : e₀.clock (e.slice (e.project w)) = Fc₀ (e.slice (e.project w)).val := hFc_sl
    have h2 : e₀.clock w = e.clock w + e₀.clock (e.slice (e.project w)) := by
      conv_lhs => rw [← hfs]
      exact hsh.1
    change e.clock w = Fc₀ w.val - α (Ep w.val)
    rw [← hEp, ← hFc', h2, hFc_sl']
    change e.clock w = e.clock w + α (e.project w) - α (e.project w)
    ring
  exact ⟨Ep, Ec, hEp_sm, hEc_sm, hEp_eq, hEc_eq⟩

end SmoothExtensions

section DiagonalAndUnstable

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

/-- A `2 × 2` real endomorphism of determinant `1` with no unit-modulus complex multiplier is
diagonalizable over `ℝ` with distinct eigenvalues `0 < |λ| < 1 < |μ|`. -/
private theorem planar_saddle_eigenbasis (A : Module.End ℝ P)
    (hdet : LinearMap.det A = 1) (hhyp : ∀ z : ℂ, Planar.Multiplier A z → ‖z‖ ≠ 1) :
    ∃ (L : P ≃L[ℝ] P) (lam mu : ℝ), 0 < |lam| ∧ |lam| < 1 ∧ 1 < |mu| ∧
      ∀ v : P, L.symm (A (L v)) = (lam * v.1, mu * v.2) := by
  obtain ⟨z, hz⟩ := Planar.exists_multiplier A
  have hre : (z.re : ℂ) = z := hz.real_of_norm_ne hdet (hhyp z hz)
  have ha_eig : A.HasEigenvalue z.re := Planar.multiplier_ofReal.mp (hre ▸ hz)
  have ha_ne1 : |z.re| ≠ 1 := by
    have := hhyp z hz
    rwa [← hre, Complex.norm_real, Real.norm_eq_abs] at this
  have ha_char : z.re ^ 2 - LinearMap.trace ℝ P A * z.re + 1 = 0 := by
    have := (Planar.real_iff (A := A) z.re).mp ha_eig
    rwa [hdet] at this
  have ha_ne0 : z.re ≠ 0 := by intro h0; rw [h0] at ha_char; norm_num at ha_char
  have hinv_eig : A.HasEigenvalue (z.re)⁻¹ := by
    rw [Planar.real_iff, hdet]
    have hmul : (z.re)⁻¹ ^ 2 * (z.re ^ 2 - LinearMap.trace ℝ P A * z.re + 1) = 0 := by
      rw [ha_char, mul_zero]
    have hident : (z.re)⁻¹ ^ 2 - LinearMap.trace ℝ P A * (z.re)⁻¹ + 1 =
        (z.re)⁻¹ ^ 2 * (z.re ^ 2 - LinearMap.trace ℝ P A * z.re + 1) := by
      field_simp [ha_ne0]; ring
    rw [hident, hmul]
  have hchoose : ∃ lam mu : ℝ, 0 < |lam| ∧ |lam| < 1 ∧ 1 < |mu| ∧
      A.HasEigenvalue lam ∧ A.HasEigenvalue mu := by
    rcases lt_or_gt_of_ne ha_ne1 with hlt | hgt
    · refine ⟨z.re, (z.re)⁻¹, abs_pos.mpr ha_ne0, hlt, ?_, ha_eig, hinv_eig⟩
      rw [abs_inv]; exact (one_lt_inv₀ (abs_pos.mpr ha_ne0)).mpr hlt
    · refine ⟨(z.re)⁻¹, z.re, abs_pos.mpr (inv_ne_zero ha_ne0), ?_, hgt, hinv_eig, ha_eig⟩
      rw [abs_inv]; exact inv_lt_one_of_one_lt₀ hgt
  obtain ⟨lam, mu, hlam_pos, hlam_lt, hmu_gt, hlam_eig, hmu_eig⟩ := hchoose
  obtain ⟨v₁, hv₁_mem, hv₁_ne⟩ := hlam_eig.exists_hasEigenvector
  obtain ⟨v₂, hv₂_mem, hv₂_ne⟩ := hmu_eig.exists_hasEigenvector
  have hAv₁ : A v₁ = lam • v₁ := Module.End.mem_eigenspace_iff.mp hv₁_mem
  have hAv₂ : A v₂ = mu • v₂ := Module.End.mem_eigenspace_iff.mp hv₂_mem
  have hne_eig : lam ≠ mu := fun h ↦ by subst h; linarith
  let f : P →ₗ[ℝ] P :=
    { toFun := fun v ↦ v.1 • v₁ + v.2 • v₂
      map_add' := fun u v ↦ by simp only [Prod.fst_add, Prod.snd_add, add_smul]; abel
      map_smul' := fun r v ↦ by simp only [Prod.smul_fst, Prod.smul_snd, RingHom.id_apply,
        smul_eq_mul, smul_add, smul_smul] }
  have hfinj : Function.Injective f := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨c₁, c₂⟩ hc
    change c₁ • v₁ + c₂ • v₂ = 0 at hc
    have hA : (c₁ * lam) • v₁ + (c₂ * mu) • v₂ = 0 := by
      have h := congrArg A hc
      rw [map_zero, map_add, map_smul, map_smul, hAv₁, hAv₂, smul_smul, smul_smul] at h
      exact h
    have h1 : ((lam - mu) * c₁) • v₁ = 0 := by
      calc ((lam - mu) * c₁) • v₁
          = ((c₁ * lam) • v₁ + (c₂ * mu) • v₂) - mu • (c₁ • v₁ + c₂ • v₂) := by module
        _ = 0 := by rw [hA, hc, smul_zero, sub_zero]
    have hc₁ : c₁ = 0 := by
      have := (smul_eq_zero.mp h1).resolve_right hv₁_ne
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hne_eig)
    rw [hc₁, zero_smul, zero_add] at hc
    have hc₂ : c₂ = 0 := (smul_eq_zero.mp hc).resolve_right hv₂_ne
    exact Prod.ext hc₁ hc₂
  have hfbij : Function.Bijective f :=
    ⟨hfinj, (LinearMap.injective_iff_surjective (f := f)).mp hfinj⟩
  let L : P ≃L[ℝ] P := (LinearEquiv.ofBijective f hfbij).toContinuousLinearEquiv
  refine ⟨L, lam, mu, hlam_pos, hlam_lt, hmu_gt, fun v ↦ ?_⟩
  apply L.injective
  rw [L.apply_symm_apply]
  change A (v.1 • v₁ + v.2 • v₂) = (lam * v.1) • v₁ + (mu * v.2) • v₂
  rw [map_add, map_smul, map_smul, hAv₁, hAv₂]
  module

/-- A nonzero alternating 2-form preserved by a linear map `A` on `ℝ × ℝ` forces `det A = 1`. -/
private theorem det_eq_one_of_alternating_preserve (A : Module.End ℝ P)
    {Ω : P [⋀^Fin 2]→ₗ[ℝ] ℝ} (hΩ_ne : Ω ≠ 0)
    (hΩ_pres : ∀ v : Fin 2 → P, Ω (A ∘ v) = Ω v) :
    LinearMap.det A = 1 := by
  let e₀ : P := (1, 0)
  let e₁ : P := (0, 1)
  have h00 : Ω ![e₀, e₀] = 0 := Ω.map_eq_zero_of_eq ![e₀, e₀] (i := 0) (j := 1) rfl (by decide)
  have h11 : Ω ![e₁, e₁] = 0 := Ω.map_eq_zero_of_eq ![e₁, e₁] (i := 0) (j := 1) rfl (by decide)
  have h10 : Ω ![e₁, e₀] = -Ω ![e₀, e₁] := by
    have hs := Ω.map_swap ![e₀, e₁] (i := 0) (j := 1) (by decide)
    have hcomp : ![e₀, e₁] ∘ Equiv.swap (0 : Fin 2) 1 = ![e₁, e₀] := by
      funext i; fin_cases i <;> rfl
    rwa [hcomp] at hs
  have hform (u v : P) : Ω ![u, v] = (u.1 * v.2 - u.2 * v.1) * Ω ![e₀, e₁] := by
    have hu : u = u.1 • e₀ + u.2 • e₁ := Prod.ext (by simp [e₀, e₁]) (by simp [e₀, e₁])
    have hv : v = v.1 • e₀ + v.2 • e₁ := Prod.ext (by simp [e₀, e₁]) (by simp [e₀, e₁])
    have hstep1 (x y z : P) : Ω ![x + y, z] = Ω ![x, z] + Ω ![y, z] := by
      have h := Ω.map_update_add ![x, z] 0 x y
      have h1 : Function.update ![x, z] 0 (x + y) = ![x + y, z] := by funext i; fin_cases i <;> rfl
      have h2 : Function.update ![x, z] 0 x = ![x, z] := by funext i; fin_cases i <;> rfl
      have h3 : Function.update ![x, z] 0 y = ![y, z] := by funext i; fin_cases i <;> rfl
      rwa [h1, h2, h3] at h
    have hstep2 (x y z : P) : Ω ![x, y + z] = Ω ![x, y] + Ω ![x, z] := by
      have h := Ω.map_update_add ![x, y] 1 y z
      have h1 : Function.update ![x, y] 1 (y + z) = ![x, y + z] := by funext i; fin_cases i <;> rfl
      have h2 : Function.update ![x, y] 1 y = ![x, y] := by funext i; fin_cases i <;> rfl
      have h3 : Function.update ![x, y] 1 z = ![x, z] := by funext i; fin_cases i <;> rfl
      rwa [h1, h2, h3] at h
    have hsm1 (c : ℝ) (x z : P) : Ω ![c • x, z] = c * Ω ![x, z] := by
      have h := Ω.map_update_smul ![x, z] 0 c x
      have h1 : Function.update ![x, z] 0 (c • x) = ![c • x, z] := by funext i; fin_cases i <;> rfl
      have h2 : Function.update ![x, z] 0 x = ![x, z] := by funext i; fin_cases i <;> rfl
      rwa [h1, h2, smul_eq_mul] at h
    have hsm2 (c : ℝ) (x z : P) : Ω ![x, c • z] = c * Ω ![x, z] := by
      have h := Ω.map_update_smul ![x, z] 1 c z
      have h1 : Function.update ![x, z] 1 (c • z) = ![x, c • z] := by funext i; fin_cases i <;> rfl
      have h2 : Function.update ![x, z] 1 z = ![x, z] := by funext i; fin_cases i <;> rfl
      rwa [h1, h2, smul_eq_mul] at h
    conv_lhs => rw [hu, hv]
    rw [hstep1, hstep2, hstep2, hsm1, hsm1, hsm1, hsm1, hsm2, hsm2, hsm2, hsm2,
      h00, h11, h10]
    ring
  have hΩe_ne : Ω ![e₀, e₁] ≠ 0 := by
    intro h0
    apply hΩ_ne
    ext v
    have hv : v = ![v 0, v 1] := by funext i; fin_cases i <;> rfl
    rw [hv, hform, h0, mul_zero]
    rfl
  let b : Module.Basis (Fin 2) ℝ P :=
    Module.Basis.ofEquivFun (LinearEquiv.finTwoArrow ℝ ℝ).symm
  have hb0 : b 0 = e₀ := by
    apply b.repr.injective
    ext i; fin_cases i <;> simp [b, e₀]
  have hb1 : b 1 = e₁ := by
    apply b.repr.injective
    ext i; fin_cases i <;> simp [b, e₁]
  have hdet_eq : LinearMap.det A = (A e₀).1 * (A e₁).2 - (A e₀).2 * (A e₁).1 := by
    rw [← LinearMap.det_toMatrix b A, Matrix.det_fin_two]
    simp [LinearMap.toMatrix_apply, b, hb0, hb1]
    ring
  have hA_eq : A ∘ ![e₀, e₁] = ![A e₀, A e₁] := by funext i; fin_cases i <;> rfl
  have hpres := hΩ_pres ![e₀, e₁]
  rw [hA_eq, hform, ← hdet_eq] at hpres
  exact mul_right_cancel₀ hΩe_ne (hpres.trans (one_mul _).symm)

/-- Step 2a: transfer `det DP(0) = 1` from `GE-X-symplecticReturn` and diagonalize `DP(0)`. -/
theorem hyperbolic_saddle_diagonalization (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hh : g.HyperbolicReturn a.point a.period)
    (e : FlowCoordinates (geodesicFlow g) a.point P)
    (hrc : g.ReturnChart a.period e) :
    ∃ (L : P ≃L[ℝ] P) (lam mu : ℝ), 0 < |lam| ∧ |lam| < 1 ∧ 1 < |mu| ∧
      ∀ v : P, L.symm (fderiv ℝ (e.poincare a.period) 0 (L v)) = (lam * v.1, mu * v.2) := by
  obtain ⟨d, Q, δ, hd_reg, hQ0, hQ_diff, hδ0, hδ_diff, hQ_hit, Ω, hΩ_ne, hΩ_pres⟩ :=
    Library.Dynamics.symplecticReturn_of_external B M g a
  have hQ_eq : Q =ᶠ[𝓝 0] d.poincare a.period := by
    have hQ_cont : Tendsto Q (𝓝 0) (𝓝 0) := by
      simpa only [hQ0] using hQ_diff.continuousAt.tendsto
    have hdt : Tendsto (fun y : P ↦ (a.period - δ y, d.slice (Q y))) (𝓝 0) (𝓝 (0, a.point)) := by
      have h1 : Tendsto (fun y : P ↦ a.period - δ y) (𝓝 0) (𝓝 0) := by
        simpa only [hδ0, sub_self] using
          (tendsto_const_nhds (x := a.period)).sub hδ_diff.continuousAt.tendsto
      exact h1.prodMk_nhds (d.slice_tendsto.comp hQ_cont)
    filter_upwards [hQ_hit, hQ_cont.eventually d.project_slice,
      hdt.eventually (flowCoords_shift d)] with y hy hps hsh
    change Q y = d.project (geodesicFlow g a.period (d.slice y))
    have hflow : geodesicFlow g a.period (d.slice y) =
        geodesicFlow g (a.period - δ y) (d.slice (Q y)) := by
      rw [hy, ← (geodesicFlow g).map_add, sub_add_cancel]
    rw [hflow, hsh.2, hps]
  have hd_diff : DifferentiableAt ℝ (d.poincare a.period) 0 :=
    hQ_diff.congr_of_eventuallyEq hQ_eq.symm
  have hd_det : LinearMap.det (fderiv ℝ (d.poincare a.period) 0).toLinearMap = 1 := by
    have hfd : fderiv ℝ (d.poincare a.period) 0 = fderiv ℝ Q 0 := hQ_eq.symm.fderiv_eq
    rw [hfd]
    exact det_eq_one_of_alternating_preserve (fderiv ℝ Q 0).toLinearMap hΩ_ne hΩ_pres
  obtain ⟨T, hT⟩ := hrc.1.transition_equiv hd_reg
  have hconj : (T.toLinearEquiv : P →ₗ[ℝ] P) ∘ₗ (fderiv ℝ (e.poincare a.period) 0).toLinearMap ∘ₗ
      (T.toLinearEquiv.symm : P →ₗ[ℝ] P) = (fderiv ℝ (d.poincare a.period) 0).toLinearMap := by
    apply LinearMap.ext
    intro v
    change T (fderiv ℝ (e.poincare a.period) 0 (T.symm v)) = fderiv ℝ (d.poincare a.period) 0 v
    rw [hT, hrc.1.deriv_commutes hd_reg a.apply_period hrc.2 hd_diff, ← hT]
    change fderiv ℝ (d.poincare a.period) 0 (T (T.symm v)) = fderiv ℝ (d.poincare a.period) 0 v
    rw [T.apply_symm_apply]
  have hdet : LinearMap.det (fderiv ℝ (e.poincare a.period) 0).toLinearMap = 1 := by
    have h1 := congrArg LinearMap.det hconj
    rw [LinearMap.det_conj] at h1
    exact h1.trans hd_det
  have hhyp : ∀ z : ℂ, Planar.Multiplier (fderiv ℝ (e.poincare a.period) 0).toLinearMap z →
      ‖z‖ ≠ 1 := fun z hz ↦ hh z ((g.hasMultiplier_iff a.apply_period hrc).mpr hz)
  exact planar_saddle_eigenbasis (fderiv ℝ (e.poincare a.period) 0).toLinearMap hdet hhyp

/-- Near `0`, `e.poincare (-T)` is the local two-sided inverse of `e.poincare T`. -/
theorem poincare_neg_inverse {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N}
    (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point P) :
    (∀ᶠ y in 𝓝 (0 : P), e.poincare (-γ.period) (e.poincare γ.period y) = y) ∧
    (∀ᶠ y in 𝓝 (0 : P), e.poincare γ.period (e.poincare (-γ.period) y) = y) := by
  have hshift_zero : ∀ᶠ q : ℝ × P in 𝓝 (0 : ℝ × P), e.project (φ q.1 (e.slice q.2)) = q.2 := by
    have hcont : Tendsto (fun q : ℝ × P ↦ (q.1, e.slice q.2)) (𝓝 (0 : ℝ × P)) (𝓝 (0, γ.point)) :=
      continuousAt_fst.tendsto.prodMk_nhds (e.slice_tendsto.comp continuousAt_snd.tendsto)
    filter_upwards [hcont.eventually (flowCoords_shift e),
      continuousAt_snd.tendsto.eventually e.project_slice] with q hsh hps
    rw [hsh.2, hps]
  have hneg_per : φ (-γ.period) γ.point = γ.point := by
    have h := congrArg (φ (-γ.period)) γ.apply_period.symm
    simpa only [← φ.map_add, neg_add_cancel, φ.map_zero_apply] using h
  have hleft : ∀ᶠ y in 𝓝 (0 : P), e.poincare (-γ.period) (e.poincare γ.period y) = y := by
    have ht : Tendsto (fun y : P ↦ (-e.clock (φ γ.period (e.slice y)), y)) (𝓝 0) (𝓝 0) := by
      have h1 : Tendsto (fun y : P ↦ -e.clock (φ γ.period (e.slice y))) (𝓝 0) (𝓝 0) := by
        simpa [e.clock_center] using
          (e.continuousAt_clock.tendsto.comp (e.end_tendsto γ.apply_period)).neg
      exact h1.prodMk_nhds tendsto_id
    filter_upwards [e.poincare_flow γ.apply_period, ht.eventually hshift_zero] with y hpf hsh
    change e.project (φ (-γ.period) (e.slice (e.poincare γ.period y))) = y
    rw [hpf, ← φ.map_add]
    have hsum : -γ.period + e.returnTime γ.period y = -e.clock (φ γ.period (e.slice y)) := by
      unfold FlowCoordinates.returnTime; ring
    rw [hsum]
    exact hsh
  have hright : ∀ᶠ y in 𝓝 (0 : P), e.poincare γ.period (e.poincare (-γ.period) y) = y := by
    have ht : Tendsto (fun y : P ↦ (-e.clock (φ (-γ.period) (e.slice y)), y)) (𝓝 0) (𝓝 0) := by
      have h1 : Tendsto (fun y : P ↦ -e.clock (φ (-γ.period) (e.slice y))) (𝓝 0) (𝓝 0) := by
        simpa [e.clock_center] using
          (e.continuousAt_clock.tendsto.comp (e.end_tendsto hneg_per)).neg
      exact h1.prodMk_nhds tendsto_id
    filter_upwards [e.poincare_flow hneg_per, ht.eventually hshift_zero] with y hpf hsh
    change e.project (φ γ.period (e.slice (e.poincare (-γ.period) y))) = y
    rw [hpf, ← φ.map_add]
    have hsum : γ.period + e.returnTime (-γ.period) y = -e.clock (φ (-γ.period) (e.slice y)) := by
      unfold FlowCoordinates.returnTime; ring
    rw [hsum]
    exact hsh
  exact ⟨hleft, hright⟩

/-- Scalar multiplication equivalence on `ℝ` for a nonzero real number. -/
private def realScaleEquiv {c : ℝ} (hc : c ≠ 0) : ℝ ≃L[ℝ] ℝ where
  toFun := fun x ↦ c * x
  invFun := fun x ↦ c⁻¹ * x
  map_add' := mul_add c
  map_smul' := fun r x ↦ by simp [mul_left_comm]
  left_inv := inv_mul_cancel_left₀ hc
  right_inv := mul_inv_cancel_left₀ hc
  continuous_toFun := continuous_const.mul continuous_id
  continuous_invFun := continuous_const.mul continuous_id

/-- Build a `C^2` `OpenPartialHomeomorph` realizing the swapped inverse of a diagonal saddle
return germ, ready for `externalStableGraph`. -/
private theorem build_reversed_saddle_homeo {F G : P → P} {lam mu : ℝ}
    (hlam_pos : 0 < |lam|) (hmu_gt : 1 < |mu|)
    (hF0 : F 0 = 0) (hF_sm : ContDiffAt ℝ ∞ F 0)
    (hF_diag : ∀ v : P, fderiv ℝ F 0 v = (lam * v.1, mu * v.2))
    (hG_cont : Tendsto G (𝓝 0) (𝓝 0)) (hFG : ∀ᶠ v in 𝓝 (0 : P), F (G v) = v) :
    let sw : P ≃L[ℝ] P := ContinuousLinearEquiv.prodComm ℝ ℝ ℝ
    let a_lin : ℝ ≃L[ℝ] ℝ := realScaleEquiv (inv_ne_zero (abs_pos.mp (lt_trans zero_lt_one hmu_gt)))
    let b_lin : ℝ ≃L[ℝ] ℝ := realScaleEquiv (inv_ne_zero (abs_pos.mp hlam_pos))
    ∃ f_loc : OpenPartialHomeomorph P P,
      (0 : P) ∈ f_loc.source ∧ f_loc 0 = 0 ∧
      ContDiffOn ℝ 2 f_loc f_loc.source ∧ ContDiffOn ℝ 2 f_loc.symm f_loc.target ∧
      (∀ v : P, fderiv ℝ f_loc 0 v = (a_lin v.1, b_lin v.2)) ∧
      (∀ᶠ v in 𝓝 (0 : P), f_loc (sw v) = sw (G v)) := by
  intro sw a_lin b_lin
  let dF : P ≃L[ℝ] P :=
    (realScaleEquiv (abs_pos.mp hlam_pos)).prodCongr
      (realScaleEquiv (abs_pos.mp (lt_trans zero_lt_one hmu_gt)))
  have hF_deriv : HasFDerivAt F (dF : P →L[ℝ] P) 0 := by
    have hfd : fderiv ℝ F 0 = (dF : P →L[ℝ] P) :=
      ContinuousLinearMap.ext fun v ↦ (hF_diag v).trans (Prod.ext rfl rfl)
    rw [← hfd]; exact (hF_sm.differentiableAt (by simp)).hasFDerivAt
  have hn : (∞ : ℕ∞ω) ≠ 0 := by simp
  let f_fwd := hF_sm.toOpenPartialHomeomorph F hF_deriv hn
  have hf_src : (0 : P) ∈ f_fwd.source := hF_sm.mem_toOpenPartialHomeomorph_source hF_deriv hn
  have hf_tgt : (0 : P) ∈ f_fwd.target := by rw [← hF0]; exact f_fwd.map_source hf_src
  have hf_inv_sm : ContDiffAt ℝ ∞ f_fwd.symm 0 := by
    have h := hF_sm.to_localInverse hF_deriv hn; rwa [hF0] at h
  have hG_eq : f_fwd.symm =ᶠ[𝓝 0] G := by
    filter_upwards [hG_cont (f_fwd.open_source.mem_nhds hf_src), hFG] with v hv hfg
    conv_lhs => rw [← hfg]
    exact f_fwd.left_inv hv
  let f_rev : OpenPartialHomeomorph P P :=
    (sw.toHomeomorph.transOpenPartialHomeomorph f_fwd.symm).transHomeomorph sw.toHomeomorph
  have hrev_src : (0 : P) ∈ f_rev.source := by change sw 0 ∈ f_fwd.target; simp [hf_tgt]
  have hrev_0 : f_rev 0 = 0 := by
    have hs0 : f_fwd.symm 0 = 0 := by
      have h : f_fwd.symm (F 0) = 0 := f_fwd.left_inv hf_src; rwa [hF0] at h
    change sw (f_fwd.symm (sw 0)) = 0; simp [hs0]
  have hrev_sm : ContDiffAt ℝ 2 f_rev 0 :=
    (sw.contDiff.contDiffAt.comp 0
      (((show sw 0 = 0 from map_zero sw) ▸ hf_inv_sm).comp 0 sw.contDiff.contDiffAt)).of_le
      (by norm_num)
  have hrev_symm_sm : ContDiffAt ℝ 2 f_rev.symm 0 :=
    (sw.contDiff.contDiffAt.comp 0
      (((show sw 0 = 0 from map_zero sw) ▸ hF_sm).comp 0 sw.contDiff.contDiffAt)).of_le
      (by norm_num)
  obtain ⟨U₁, hU₁_mem, hU₁_sm⟩ := hrev_sm.contDiffOn (m := 2) le_rfl (by simp)
  obtain ⟨U₂, hU₂_mem, hU₂_sm⟩ := hrev_symm_sm.contDiffOn (m := 2) le_rfl (by simp)
  have hmem : f_rev.source ∩ U₁ ∩ f_rev ⁻¹' (f_rev.target ∩ U₂) ∈ 𝓝 (0 : P) := by
    refine inter_mem (inter_mem (f_rev.open_source.mem_nhds hrev_src) hU₁_mem) ?_
    have hc := (f_rev.continuousAt hrev_src).tendsto
    rw [hrev_0] at hc
    exact hc (inter_mem (f_rev.open_target.mem_nhds (hrev_0 ▸ f_rev.map_source hrev_src)) hU₂_mem)
  obtain ⟨U, hU_sub', hU_open, h0U⟩ := _root_.mem_nhds_iff.mp hmem
  let f_loc : OpenPartialHomeomorph P P := f_rev.restr U
  have hloc_src : (0 : P) ∈ f_loc.source := by
    rw [OpenPartialHomeomorph.restr_source, hU_open.interior_eq]; exact ⟨(hU_sub' h0U).1.1, h0U⟩
  have hloc_sm : ContDiffOn ℝ 2 f_loc f_loc.source := by
    rw [OpenPartialHomeomorph.restr_source, hU_open.interior_eq]
    exact hU₁_sm.mono fun x hx ↦ (hU_sub' hx.2).1.2
  have hloc_symm_sm : ContDiffOn ℝ 2 f_loc.symm f_loc.target := by
    rw [OpenPartialHomeomorph.restr_target, hU_open.interior_eq]
    refine hU₂_sm.mono fun y hy ↦ ?_
    simpa [f_rev.right_inv hy.1] using (hU_sub' hy.2).2.2
  have hloc_deriv : ∀ v : P, fderiv ℝ f_loc 0 v = (a_lin v.1, b_lin v.2) := by
    have hsy0 : f_rev.symm 0 = 0 := by change sw (F (sw 0)) = 0; simp [hF0]
    have hcomp : f_loc ∘ f_rev.symm =ᶠ[𝓝 0] id := by
      have h0 : Tendsto f_rev.symm (𝓝 0) (𝓝 0) := by
        simpa only [hsy0] using hrev_symm_sm.continuousAt.tendsto
      filter_upwards [h0 (f_rev.open_source.mem_nhds hrev_src),
        sw.continuous.continuousAt.preimage_mem_nhds (f_fwd.open_source.mem_nhds hf_src)]
        with v _ hv2
      change sw (f_fwd.symm (sw (sw (f_fwd (sw v))))) = v
      have hsw2 : ∀ w : P, sw (sw w) = w := fun _ ↦ Prod.ext rfl rfl
      rw [hsw2, f_fwd.left_inv hv2, hsw2]
    have hd_symm : HasFDerivAt f_rev.symm
        ((sw : P →L[ℝ] P).comp ((dF : P →L[ℝ] P).comp (sw : P →L[ℝ] P))) 0 :=
      sw.hasFDerivAt.comp 0 (((show sw 0 = 0 from map_zero sw) ▸ hF_deriv).comp 0 sw.hasFDerivAt)
    have hd_loc : DifferentiableAt ℝ f_loc 0 :=
      (hloc_sm.contDiffAt (f_loc.open_source.mem_nhds hloc_src)).differentiableAt (by norm_num)
    have hchain := hcomp.fderiv_eq (𝕜 := ℝ)
    rw [fderiv_comp 0 (by simpa only [hsy0] using hd_loc) hd_symm.differentiableAt,
      hd_symm.fderiv, fderiv_id] at hchain
    have happly (w : P) : fderiv ℝ f_loc 0 (mu * w.1, lam * w.2) = w := by
      simpa [hsy0, dF, sw, realScaleEquiv, ContinuousLinearMap.comp_apply, Prod.swap] using
        congrArg (fun T : P →L[ℝ] P ↦ T w) hchain
    intro v
    have hmu_ne : mu ≠ 0 := abs_pos.mp (lt_trans zero_lt_one hmu_gt)
    have hlam_ne : lam ≠ 0 := abs_pos.mp hlam_pos
    simpa [a_lin, b_lin, realScaleEquiv, mul_inv_cancel_left₀ hmu_ne,
      mul_inv_cancel_left₀ hlam_ne] using happly (mu⁻¹ * v.1, lam⁻¹ * v.2)
  refine ⟨f_loc, hloc_src, hrev_0, hloc_sm, hloc_symm_sm, hloc_deriv, ?_⟩
  filter_upwards [hG_eq] with v hv
  change sw (f_fwd.symm (sw (sw v))) = sw (G v)
  rw [show sw (sw v) = v from Prod.ext rfl rfl, hv]

/-- Step 2b: apply `externalStableGraph` (`GE-X-abbondandoloMajer`) to the inverse return germ
to construct the local `C^2` unstable graph in eigenbasis coordinates. -/
theorem unstable_graph_of_hyperbolic (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hh : g.HyperbolicReturn a.point a.period)
    (e : FlowCoordinates (geodesicFlow g) a.point P)
    (hrc : g.ReturnChart a.period e)
    (hPan : AnalyticAt ℝ (e.poincare a.period) 0) :
    ∃ (L : P ≃L[ℝ] P) (r₀ : ℝ), 0 < r₀ ∧
      ∀ r ∈ Ioc 0 r₀,
        ∃ w : ℝ → ℝ, ContDiffOn ℝ 2 w (closedBall 0 r) ∧ w 0 = 0 ∧
          ∀ u : P, (u.2 ∈ closedBall 0 r ∧ u.1 = w u.2) ↔
            u ∈ trappedStable (fun v ↦ L.symm (e.poincare (-a.period) (L v))) r := by
  obtain ⟨L, lam, mu, hlam_pos, hlam_lt, hmu_gt, hdiag⟩ :=
    hyperbolic_saddle_diagonalization g a hh e hrc
  let F : P → P := fun v ↦ L.symm (e.poincare a.period (L v))
  let G : P → P := fun v ↦ L.symm (e.poincare (-a.period) (L v))
  have hF0 : F 0 = 0 := by simp [F, e.poincare_zero a.apply_period]
  have hF_sm : ContDiffAt ℝ ∞ F 0 := by
    have hL0 : L 0 = 0 := map_zero L
    have hc : ContDiffAt ℝ ∞ (e.poincare a.period ∘ L) 0 :=
      (hL0 ▸ hPan.contDiffAt).comp 0 L.contDiff.contDiffAt
    exact L.symm.contDiff.contDiffAt.comp 0 hc
  have hF_diag : ∀ v : P, fderiv ℝ F 0 v = (lam * v.1, mu * v.2) := by
    have h0 : L 0 = 0 := map_zero L
    have h1 : HasFDerivAt (e.poincare a.period ∘ L)
        ((fderiv ℝ (e.poincare a.period) 0).comp (L : P →L[ℝ] P)) 0 := by
      have ha' : HasFDerivAt (e.poincare a.period) (fderiv ℝ (e.poincare a.period) 0) (L 0) := by
        rw [h0]; exact hrc.2.hasFDerivAt
      exact ha'.comp 0 L.hasFDerivAt
    have h2 : HasFDerivAt F
        ((L.symm : P →L[ℝ] P).comp ((fderiv ℝ (e.poincare a.period) 0).comp (L : P →L[ℝ] P))) 0 :=
      L.symm.hasFDerivAt.comp 0 h1
    intro v
    rw [h2.fderiv]
    exact hdiag v
  have hneg_per : geodesicFlow g (-a.period) a.point = a.point := by
    have h := congrArg (geodesicFlow g (-a.period)) a.apply_period.symm
    simpa only [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply] using h
  have hG_cont : Tendsto G (𝓝 0) (𝓝 0) := by
    have hL0 : Tendsto L (𝓝 0) (𝓝 0) := by simpa using L.continuous.tendsto 0
    have hLs0 : Tendsto L.symm (𝓝 0) (𝓝 0) := by simpa using L.symm.continuous.tendsto 0
    exact hLs0.comp ((e.poincare_tendsto hneg_per).comp hL0)
  have hFG : ∀ᶠ v in 𝓝 (0 : P), F (G v) = v := by
    have hL0 : Tendsto L (𝓝 0) (𝓝 0) := by simpa using L.continuous.tendsto 0
    filter_upwards [hL0.eventually (poincare_neg_inverse a e).2] with v hv
    simp [F, G, hv]
  obtain ⟨f_loc, hloc_src, hloc_0, hloc_sm, hloc_symm_sm, hloc_deriv, hloc_eq⟩ :=
    build_reversed_saddle_homeo hlam_pos hmu_gt hF0 hF_sm hF_diag hG_cont hFG
  let sw : P ≃L[ℝ] P := ContinuousLinearEquiv.prodComm ℝ ℝ ℝ
  let a_lin : ℝ ≃L[ℝ] ℝ := realScaleEquiv (inv_ne_zero (abs_pos.mp (lt_trans zero_lt_one hmu_gt)))
  let b_lin : ℝ ≃L[ℝ] ℝ := realScaleEquiv (inv_ne_zero (abs_pos.mp hlam_pos))
  have ha_norm : ‖a_lin.toContinuousLinearMap‖ < 1 := by
    have h1 : ‖a_lin.toContinuousLinearMap‖ ≤ |mu⁻¹| :=
      ContinuousLinearMap.opNorm_le_bound _ (abs_nonneg _) fun x ↦ by
        change |mu⁻¹ * x| ≤ |mu⁻¹| * |x|
        rw [abs_mul]
    exact h1.trans_lt (by rw [abs_inv]; exact inv_lt_one_of_one_lt₀ hmu_gt)
  have hb_norm : ‖b_lin.symm.toContinuousLinearMap‖ < 1 := by
    have h1 : ‖b_lin.symm.toContinuousLinearMap‖ ≤ |lam| :=
      ContinuousLinearMap.opNorm_le_bound _ (abs_nonneg _) fun x ↦ by
        change |(lam⁻¹)⁻¹ * x| ≤ |lam| * |x|
        rw [inv_inv, abs_mul]
    exact h1.trans_lt hlam_lt
  obtain ⟨r₁, hr₁, hgraph⟩ := GrassmannianYangyang.externalStableGraph 2 (by norm_num) f_loc
    hloc_src hloc_0 hloc_sm hloc_symm_sm a_lin b_lin hloc_deriv ha_norm hb_norm
  obtain ⟨r₂, hr₂, hr₂_eq⟩ := Metric.eventually_nhds_iff.mp hloc_eq
  refine ⟨L, min r₁ (r₂ / 2), lt_min hr₁ (half_pos hr₂), fun r hr ↦ ?_⟩
  obtain ⟨_, w, hw_sm, hw0, _, hw_iff⟩ := hgraph r ⟨hr.1, hr.2.trans (min_le_left _ _)⟩
  refine ⟨w, hw_sm, hw0, fun u ↦ ?_⟩
  have hsw_norm (v : P) : ‖sw v‖ = ‖v‖ := by simp [sw, Prod.norm_def, max_comm]
  have hsw2 (v : P) : sw (sw v) = v := Prod.ext rfl rfl
  have hstep : ∀ v : P, ‖v‖ ≤ r → f_loc (sw v) = sw (G v) := fun v hv ↦
    hr₂_eq (by rw [dist_zero_right]; have := hv.trans (hr.2.trans (min_le_right _ _)); linarith)
  have hiter (v : P) (hbd : ∀ n : ℕ, ‖f_loc^[n] (sw v)‖ ≤ r) :
      ∀ n : ℕ, f_loc^[n] (sw v) = sw (G^[n] v) := by
    intro n; induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      exact hstep _ (by rw [← hsw_norm, ← ih]; exact hbd n)
  have hiter' (v : P) (hbd : ∀ n : ℕ, ‖G^[n] v‖ ≤ r) :
      ∀ n : ℕ, f_loc^[n] (sw v) = sw (G^[n] v) := by
    intro n; induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      exact hstep _ (hbd n)
  have htr_iff : ((∀ n : ℕ, f_loc^[n] (sw u) ∈ closedBall 0 r) ∧
      Tendsto (fun n ↦ f_loc^[n] (sw u)) atTop (𝓝 0)) ↔ u ∈ trappedStable G r := by
    constructor
    · rintro ⟨hbd, hlim⟩
      have hbd' : ∀ n : ℕ, ‖f_loc^[n] (sw u)‖ ≤ r := fun n ↦ mem_closedBall_zero_iff.mp (hbd n)
      refine ⟨fun n ↦ by rw [← hsw_norm, ← hiter u hbd' n]; exact hbd' n, ?_⟩
      have h1 := (sw.continuous.tendsto 0).comp hlim
      simp only [map_zero] at h1
      exact h1.congr fun n ↦ by simp [hiter u hbd' n, hsw2]
    · rintro ⟨hbd, hlim⟩
      refine ⟨fun n ↦ by rw [mem_closedBall_zero_iff, hiter' u hbd n, hsw_norm]; exact hbd n, ?_⟩
      have h1 := (sw.continuous.tendsto 0).comp hlim
      simp only [map_zero] at h1
      exact h1.congr fun n ↦ by simp [hiter' u hbd n]
  simpa [sw] using (hw_iff (sw u)).trans htr_iff

/-- Step 2c: apply `externalStableGraph` (`GE-X-abbondandoloMajer`) to the forward return germ
in diagonalized coordinates to obtain the local `C^2` stable graph. -/
theorem stable_graph_of_hyperbolic (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hh : g.HyperbolicReturn a.point a.period)
    (e : FlowCoordinates (geodesicFlow g) a.point P)
    (hrc : g.ReturnChart a.period e)
    (hPan : AnalyticAt ℝ (e.poincare a.period) 0) :
    ∃ (L : P ≃L[ℝ] P) (lam mu r₀ : ℝ), 0 < |lam| ∧ |lam| < 1 ∧ 1 < |mu| ∧ 0 < r₀ ∧
      (∀ v : P, L.symm (fderiv ℝ (e.poincare a.period) 0 (L v)) = (lam * v.1, mu * v.2)) ∧
      ∀ r ∈ Ioc 0 r₀,
        ∃ w : ℝ → ℝ, ContDiffOn ℝ 2 w (closedBall 0 r) ∧ w 0 = 0 ∧
          ∀ u : P, (u.1 ∈ closedBall 0 r ∧ u.2 = w u.1) ↔
            u ∈ trappedStable (fun v ↦ L.symm (e.poincare a.period (L v))) r := by
  obtain ⟨L, lam, mu, hlam_pos, hlam_lt, hmu_gt, hdiag⟩ :=
    hyperbolic_saddle_diagonalization g a hh e hrc
  let F : P → P := fun v ↦ L.symm (e.poincare a.period (L v))
  have hF0 : F 0 = 0 := by simp [F, e.poincare_zero a.apply_period]
  have hF_sm : ContDiffAt ℝ ∞ F 0 :=
    L.symm.contDiff.contDiffAt.comp 0
      (((show L 0 = 0 from map_zero L) ▸ hPan.contDiffAt).comp 0 L.contDiff.contDiffAt)
  let a_lin : ℝ ≃L[ℝ] ℝ := realScaleEquiv (abs_pos.mp hlam_pos)
  let b_lin : ℝ ≃L[ℝ] ℝ := realScaleEquiv (abs_pos.mp (lt_trans zero_lt_one hmu_gt))
  let dF : P ≃L[ℝ] P := a_lin.prodCongr b_lin
  have hF_deriv : HasFDerivAt F (dF : P →L[ℝ] P) 0 := by
    have hL0 : L 0 = 0 := map_zero L
    have ha' : HasFDerivAt (e.poincare a.period) (fderiv ℝ (e.poincare a.period) 0) (L 0) := by
      rw [hL0]; exact hrc.2.hasFDerivAt
    have h1 : HasFDerivAt (e.poincare a.period ∘ L)
        ((fderiv ℝ (e.poincare a.period) 0).comp (L : P →L[ℝ] P)) 0 := ha'.comp 0 L.hasFDerivAt
    have h2 := L.symm.hasFDerivAt.comp 0 h1
    have heq : (L.symm : P →L[ℝ] P).comp ((fderiv ℝ (e.poincare a.period) 0).comp (L : P →L[ℝ] P)) =
        (dF : P →L[ℝ] P) :=
      ContinuousLinearMap.ext fun v ↦ (hdiag v).trans (Prod.ext rfl rfl)
    rwa [heq] at h2
  have hn : (∞ : ℕ∞ω) ≠ 0 := by simp
  let f_fwd := hF_sm.toOpenPartialHomeomorph F hF_deriv hn
  have hf_src : (0 : P) ∈ f_fwd.source := hF_sm.mem_toOpenPartialHomeomorph_source hF_deriv hn
  have hf_inv_sm : ContDiffAt ℝ ∞ f_fwd.symm 0 := by
    have h := hF_sm.to_localInverse hF_deriv hn; rwa [hF0] at h
  obtain ⟨U₁, hU₁_mem, hU₁_sm⟩ := (hF_sm.of_le (by norm_num)).contDiffOn (m := 2) le_rfl (by simp)
  obtain ⟨U₂, hU₂_mem, hU₂_sm⟩ :=
    (hf_inv_sm.of_le (by norm_num)).contDiffOn (m := 2) le_rfl (by simp)
  have hmem : f_fwd.source ∩ U₁ ∩ f_fwd ⁻¹' (f_fwd.target ∩ U₂) ∈ 𝓝 (0 : P) := by
    refine inter_mem (inter_mem (f_fwd.open_source.mem_nhds hf_src) hU₁_mem) ?_
    have hc := (f_fwd.continuousAt hf_src).tendsto
    have hf0 : f_fwd 0 = 0 := hF0
    rw [hf0] at hc
    exact hc (inter_mem (f_fwd.open_target.mem_nhds (hf0 ▸ f_fwd.map_source hf_src)) hU₂_mem)
  obtain ⟨U, hU_sub, hU_open, h0U⟩ := _root_.mem_nhds_iff.mp hmem
  let f_loc : OpenPartialHomeomorph P P := f_fwd.restr U
  have hloc_src : (0 : P) ∈ f_loc.source := by
    rw [OpenPartialHomeomorph.restr_source, hU_open.interior_eq]; exact ⟨(hU_sub h0U).1.1, h0U⟩
  have hloc_sm : ContDiffOn ℝ 2 f_loc f_loc.source := by
    rw [OpenPartialHomeomorph.restr_source, hU_open.interior_eq]
    exact hU₁_sm.mono fun x hx ↦ (hU_sub hx.2).1.2
  have hloc_symm_sm : ContDiffOn ℝ 2 f_loc.symm f_loc.target := by
    rw [OpenPartialHomeomorph.restr_target, hU_open.interior_eq]
    exact hU₂_sm.mono fun y hy ↦ by simpa [f_fwd.right_inv hy.1] using (hU_sub hy.2).2.2
  have ha_norm : ‖a_lin.toContinuousLinearMap‖ < 1 :=
    (ContinuousLinearMap.opNorm_le_bound _ (abs_nonneg _) fun x ↦ by
      change |lam * x| ≤ |lam| * |x|; rw [abs_mul]).trans_lt hlam_lt
  have hb_norm : ‖b_lin.symm.toContinuousLinearMap‖ < 1 :=
    (ContinuousLinearMap.opNorm_le_bound _ (abs_nonneg _) fun x ↦ by
      change |mu⁻¹ * x| ≤ |mu⁻¹| * |x|; rw [abs_mul]).trans_lt
      (by rw [abs_inv]; exact inv_lt_one_of_one_lt₀ hmu_gt)
  obtain ⟨r₁, hr₁, hgraph⟩ := GrassmannianYangyang.externalStableGraph 2 (by norm_num) f_loc
    hloc_src hF0 hloc_sm hloc_symm_sm a_lin b_lin
    (fun v ↦ by
      have heq : (f_loc : P → P) = F := rfl
      rw [heq, hF_deriv.fderiv]; rfl)
    ha_norm hb_norm
  refine ⟨L, lam, mu, r₁, hlam_pos, hlam_lt, hmu_gt, hr₁, hdiag, fun r hr ↦ ?_⟩
  obtain ⟨_, w, hw_sm, hw0, _, hw_iff⟩ := hgraph r hr
  exact ⟨w, hw_sm, hw0, fun u ↦ (hw_iff u).trans (by simp [trappedStable, f_loc, f_fwd, F])⟩

end DiagonalAndUnstable

end GrassmannianYangyang.Provider.Crossings
