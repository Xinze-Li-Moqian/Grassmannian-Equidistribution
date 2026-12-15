module

public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Dynamics.Flow.Saddle
import Grassmannian.External.StableGraph
import Grassmannian.Geometry.OrientationCover.Equivariance
import Grassmannian.Dynamics.Contact.ContactReturn
import Grassmannian.Geometry.Surface.AnalyticAction
import Grassmannian.Geometry.Manifold.AnalyticFlow
import Grassmannian.Dynamics.Flow.AnalyticBox
import Grassmannian.Dynamics.Flow.TransverseFrame
import Grassmannian.Dynamics.Flow.SaddleSection
import Grassmannian.Dynamics.Planar.Diagonalization
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The local analytic stable chart

An analytic flow box can be built on the orientation cover and projected to the
surface. Its return is a saddle by symplecticity. The stable graph is then
straightened by a transverse change of coordinates that preserves flow time.
-/

@[expose] public noncomputable section

open Bundle Filter Metric Module Set TauCeti TauCeti.Manifold
open Grassmannian Grassmannian.Surface
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

section TangentInverse

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M N : Type*} [TopologicalSpace M] [ChartedSpace B M] [TopologicalSpace N] [ChartedSpace B N]
  [IsManifold 𝓘(ℝ, B) ω M] [IsManifold 𝓘(ℝ, B) ω N]

local notation "IB" => 𝓘(ℝ, B)

/-- The tangent of a local analytic inverse is analytic and inverts the tangent map. -/
private theorem stable_analytic_tangent_inverse {f : M → N} (hf : IsLocalDiffeomorph IB IB ω f)
    (p : TangentBundle IB M) :
    ∃ Q : TangentBundle IB N → TangentBundle IB M,
      ContMDiffAt (IB).tangent (IB).tangent ω Q (tangentMap IB IB f p) ∧
      ∀ᶠ z in 𝓝 p, Q (tangentMap IB IB f z) = z := by
  have h := hf p.proj
  let e := h.localInverse
  have hd (x : M) (hx : x ∈ e.target) : ContMDiffAt IB IB ω e (f x) := by
    have he : f x ∈ e.source := by
      have hm := e.map_target hx
      have hn : f (e (e.invFun x)) = e.invFun x := h.localInverse_right_inv hm
      rw [show e (e.invFun x) = x from e.right_inv hx] at hn
      rwa [hn]
    exact e.contMDiffOn_toFun.contMDiffAt (e.open_source.mem_nhds he)
  have hp : p.proj ∈ e.target := h.localInverse_mem_target
  refine ⟨tangentMap IB IB e,
    (hd _ hp).contMDiffAt_tangentMap (X := tangentMap IB IB f p) (m := ω) (by simp), ?_⟩
  have hc : Continuous (fun z : TangentBundle IB M ↦ z.proj) :=
    FiberBundle.continuous_proj B (TangentSpace IB)
  filter_upwards [hc.continuousAt.preimage_mem_nhds (e.open_target.mem_nhds hp)] with z hz
  have h₁ := (hd _ hz).mdifferentiableAt (by simp)
  have h₂ := (hf.contMDiff z.proj).mdifferentiableAt (by simp)
  rw [← tangentMap_comp_at z h₁ h₂]
  have hu : UniqueMDiffWithinAt IB e.target z.proj := e.open_target.uniqueMDiffOn _ hz
  calc
    tangentMap IB IB (e ∘ f) z = tangentMapWithin IB IB (e ∘ f) e.target z :=
      (tangentMapWithin_eq_tangentMap hu (h₁.comp _ h₂)).symm
    _ = tangentMapWithin IB IB id e.target z :=
      tangentMapWithin_congr (fun _ hx ↦ h.localInverse_eqOn_left hx) z hz
    _ = z := (tangentMapWithin_eq_tangentMap hu mdifferentiableAt_id).trans
      (congrFun tangentMap_id z)

end TangentInverse

section AnalyticBox

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "Plane" => ℝ × ℝ
local notation "E" => B × ℝ
local notation "ε" => ContinuousLinearEquiv.refl ℝ E

/-- Build a box on an oriented surface with analytic ambient projection and time maps. -/
private theorem stable_oriented_box (g : SmoothMetric B M) (ha : g.IsAnalytic)
    (o : Orientation IB M (Fin 2)) (p : g.Sphere) :
    ∃ (d : FlowCoordinates g.flow p Plane) (Fp : TM → Plane),
      ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) ω Fp p.val ∧
      d.project =ᶠ[𝓝 p] (fun z ↦ Fp z.val) ∧
      ∀ t : ℝ, ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun y ↦ (g.flow t (d.slice y)).val) 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x) := ha.bundle
  let _ := AngularFrame.chartedSpace o ε
  have _ := AngularFrame.isManifold o ε
  let c := AngularFrame.atPoint o p
  have hp : p ∈ c.source := AngularFrame.mem_atPoint o p
  have hx : c.chart ε p ∈ c.target ε := c.read_mem ε hp
  have hdim : finrank ℝ E = 3 := by
    rw [finrank_prod, (Fact.out : finrank ℝ B = 2), finrank_self]
  obtain ⟨L, hL⟩ := transverse_frame hdim (c.span_XHV ε hx)
  have hvel : HasDerivAt (fun t ↦ c.chart ε (g.flow t p)) (L (1, 0)) (0 : ℝ) := by
    rw [hL]
    have h := c.hasDerivAt_orbit ε (show g.flow 0 p ∈ c.source by simpa using hp)
    rwa [Flow.map_zero_apply] at h
  obtain ⟨d, σ, prj, h0, hσ, hprj, hds, hdp⟩ :=
    analytic_flowCoordinates (φ := g.flow) (c.chart ε) L hp (c.analytic_timeMap_zero ε hx) hvel
  have hca : c.chart ε ∈ atlas E g.Sphere := ⟨c, rfl⟩
  have hinv : ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, E) ω (c.chart ε).symm (c.chart ε p) :=
    contMDiffAt_symm_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hca) hx
  have hsl : ContMDiffAt 𝓘(ℝ, Plane) 𝓘(ℝ, E) ω d.slice 0 := by
    rw [hds]
    exact hinv.comp_of_eq hσ.contDiffAt.contMDiffAt h0
  have hval (w : g.Sphere) : ContMDiffAt 𝓘(ℝ, E) (IB).tangent ω
      (fun z : g.Sphere ↦ z.val) w := by
    let a := AngularFrame.atPoint o w
    have hw : w ∈ a.source := AngularFrame.mem_atPoint o w
    have hay : a.chart ε w ∈ a.target ε := a.read_mem ε hw
    have haa : a.chart ε ∈ atlas E g.Sphere := ⟨a, rfl⟩
    have hchart : ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, E) ω (a.chart ε) w :=
      contMDiffAt_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas haa) hw
    apply ((a.analytic_decode ε hay).comp w hchart).congr_of_eventuallyEq
    filter_upwards [a.open_source.eventually_mem hw] with z hz
    rw [Function.comp_apply, ← a.chart_symm_val ε ((a.chart ε).map_source hz),
      (a.chart ε).left_inv hz]
  refine ⟨d, prj ∘ c.read ε, ?_, ?_, ?_⟩
  · exact hprj.contDiffAt.contMDiffAt.comp p.val (c.analytic_read ε hp)
  · rw [hdp]
    exact EventuallyEq.rfl
  · intro t
    have hflow := analytic_flow_maps (φ := g.flow) (AngularFrame.analytic_action_zero o ε) t
    exact (hval (g.flow t (d.slice 0))).comp 0 (hflow.contMDiffAt.comp 0 hsl)

open OrientationLift in
/-- Descend an analytic box through the local inverse of the orientation cover. -/
private theorem stable_analytic_return (g : SmoothMetric B M) (ha : g.IsAnalytic)
    (a : MarkedOrbit g) :
    ∃ e : FlowCoordinates g.flow a.point Plane, g.ReturnChart a.period e ∧
      AnalyticAt ℝ (e.poincare a.period) 0 ∧
      ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun x ↦ (e.slice x).val) 0 := by
  let gu := metric g
  let πg := sphereProjection g
  let TP := tangentMap IB IB (projection B M)
  obtain ⟨p, hp⟩ := (Grassmannian.OrientationLift.sphereTwoSheeted g).surjective a.point
  obtain ⟨d, Fp, hFp, hFpeq, hEnd⟩ := stable_oriented_box gu ha.lift (canonical B M) p
  obtain ⟨Q, hQ, hQinv⟩ := stable_analytic_tangent_inverse
    (f := projection B M) (OrientationCover.isLocalDiffeomorph_proj (n := ω)) p.val
  have hinv : ∀ᶠ z in 𝓝 p, Q (TP z.val) = z.val :=
    continuous_subtypeVal.continuousAt.tendsto.eventually hQinv
  obtain ⟨h, hpSource, hh⟩ := Grassmannian.Surfaces.Dynamics.local_sphereProjection g p
  have hπ (z : gu.Sphere) : πg z = h z := congrFun hh z
  have hpTarget : a.point ∈ h.target := by rw [← hp, hπ]; exact h.map_source hpSource
  have hcenter : h.symm a.point = p := by rw [← hp, hπ, h.left_inv hpSource]
  let e : FlowCoordinates g.flow a.point Plane :=
    { toOpenPartialHomeomorph := h.symm.trans d.toOpenPartialHomeomorph
      mem := ⟨hpTarget, by change h.symm a.point ∈ d.source; rw [hcenter]; exact d.mem⟩
      center := by
        change d.toOpenPartialHomeomorph (h.symm a.point) = 0
        rw [hcenter]
        exact d.center
      time := by
        have hInv : Tendsto (fun x : ℝ × Plane ↦ d.toOpenPartialHomeomorph.symm x) (𝓝 0) (𝓝 p) := by
          simpa only [show d.toOpenPartialHomeomorph.symm 0 = p from d.slice_zero] using
            (d.toOpenPartialHomeomorph.symm.continuousAt d.target_zero).tendsto
        have hSlice : Tendsto (fun x : ℝ × Plane ↦ d.slice x.2) (𝓝 0) (𝓝 p) :=
          d.slice_tendsto.comp continuousAt_snd.tendsto
        filter_upwards [d.time, hInv (h.open_source.mem_nhds hpSource),
          hSlice (h.open_source.mem_nhds hpSource)] with x hx hx' hx''
        change h (d.invFun x) = g.flow x.1 (h (d.invFun (0, x.2)))
        rw [hx, ← hπ, ← hπ, Grassmannian.OrientationLift.sphereProjection_flow g] }
  have hTP : ContMDiff (IB).tangent (IB).tangent ω TP :=
    (OrientationCover.contMDiff_proj (I := IB) (M := M) (n := ω)).contMDiff_tangentMap (by simp)
  have hAnalyticEnd (t : ℝ) : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω
      (fun y ↦ (g.flow t (e.slice y)).val) 0 := by
    apply ((hTP _).comp 0 (hEnd t)).congr_of_eventuallyEq
    filter_upwards [d.slice_tendsto (h.open_source.mem_nhds hpSource)] with y hy
    change (g.flow t (h (d.slice y))).val = TP (gu.flow t (d.slice y)).val
    rw [← hπ, ← Grassmannian.OrientationLift.sphereProjection_flow g]
    rfl
  have hLift : Tendsto h.symm (𝓝 a.point) (𝓝 p) := by
    simpa only [hcenter] using (h.symm.continuousAt hpTarget).tendsto
  have hQsymm : ∀ᶠ w in 𝓝 a.point, Q w.val = (h.symm w).val := by
    filter_upwards [hLift hinv, h.open_target.mem_nhds hpTarget] with w hw hw'
    have hv : TP (h.symm w).val = w.val := by
      change (πg (h.symm w)).val = w.val
      rw [hπ, h.right_inv hw']
    rw [← hv]
    exact hw
  have hQcenter : Q a.point.val = p.val := by simpa only [hcenter] using hQsymm.self_of_nhds
  have hProj : ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) ω (Fp ∘ Q) a.point.val :=
    hFp.comp_of_eq (by rw [← hp]; exact hQ) hQcenter
  have hProjEq : e.project =ᶠ[𝓝 a.point] (fun w ↦ (Fp ∘ Q) w.val) := by
    filter_upwards [hLift hFpeq, hQsymm] with w hw hw'
    change d.project (h.symm w) = Fp (Q w.val)
    rw [hw']
    exact hw
  have hSlice : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun x ↦ (e.slice x).val) 0 := by
    simpa only [Flow.map_zero_apply] using hAnalyticEnd 0
  have hPoincare : AnalyticAt ℝ (e.poincare a.period) 0 := by
    have hcomp := hProj.comp_of_eq (hAnalyticEnd a.period) (by rw [e.slice_zero, a.apply_period])
    have hev : e.poincare a.period =ᶠ[𝓝 0] (fun y ↦ (Fp ∘ Q) (g.flow a.period (e.slice y)).val) :=
      (e.end_tendsto a.apply_period).eventually hProjEq
    exact (contMDiffAt_iff_contDiffAt.mp (hcomp.congr_of_eventuallyEq hev)).analyticAt
  exact ⟨e, ⟨⟨hSlice.mdifferentiableAt (by simp), Fp ∘ Q, hProj.mdifferentiableAt (by simp),
    hProjEq⟩, hPoincare.differentiableAt⟩, hPoincare, hSlice⟩

end AnalyticBox

section StableGraph

local notation "Plane" => ℝ × ℝ

/-- Restrict the analytic return to a partial homeomorphism and use its diagonal splitting. -/
private theorem stable_graph_of_diagonal {F : Plane → Plane} (hF : AnalyticAt ℝ F 0)
    (hF0 : F 0 = 0) (hs : DiagonalSaddle F) :
    ∃ (r : ℝ) (w : ℝ → ℝ), 0 < r ∧ ContDiffOn ℝ ω w (closedBall 0 r) ∧
      w 0 = 0 ∧ fderiv ℝ w 0 = 0 ∧
      ∀ u : Plane, u.1 ∈ closedBall 0 r ∧ u.2 = w u.1 ↔ u ∈ trappedStable F r := by
  obtain ⟨L, hL⟩ := hs.derivEquiv hF
  have hdiff : ContDiffAt ℝ ω F 0 := hF.contDiffAt
  have hn : (ω : ℕ∞ω) ≠ 0 := by simp
  let p := hdiff.toOpenPartialHomeomorph F hL hn
  have hp0 : (0 : Plane) ∈ p.source := hdiff.mem_toOpenPartialHomeomorph_source hL hn
  have hpinv : AnalyticAt ℝ p.symm (F 0) := (hdiff.to_localInverse hL hn).analyticAt
  obtain ⟨U, hsub, hU, hU0⟩ := _root_.mem_nhds_iff.mp
    (inter_mem (p.open_source.mem_nhds hp0) (inter_mem hF.eventually_analyticAt
      (hF.continuousAt.eventually hpinv.eventually_analyticAt)))
  let f := p.restrOpen U hU
  have hfcoe : (f : Plane → Plane) = F :=
    (OpenPartialHomeomorph.coe_restrOpen p hU).trans (hdiff.toOpenPartialHomeomorph_coe hL hn)
  have hf : ContDiffOn ℝ ω f f.source := fun u hu ↦ ((hsub hu.2).2.1).contDiffAt.contDiffWithinAt
  have hi : ContDiffOn ℝ ω f.symm f.target := by
    intro u hu
    have ha : AnalyticAt ℝ p.symm (F (p.symm u)) := (hsub hu.2).2.2
    rw [show F (p.symm u) = u from p.right_inv hu.1] at ha
    exact ha.contDiffAt.contDiffWithinAt
  obtain ⟨α, β, hα, hαlt, hβ, hd⟩ := hs
  have hαne : α ≠ 0 := abs_pos.mp hα
  have hβne : β ≠ 0 := abs_pos.mp (zero_lt_one.trans hβ)
  let a : ℝ ≃L[ℝ] ℝ := ContinuousLinearEquiv.smulLeft (Units.mk0 α hαne)
  let b : ℝ ≃L[ℝ] ℝ := ContinuousLinearEquiv.smulLeft (Units.mk0 β hβne)
  have hαap (x : ℝ) : a x = α * x := rfl
  have hβap (x : ℝ) : b x = β * x := rfl
  have hβinv (x : ℝ) : b.symm x = β⁻¹ * x := by
    apply b.injective
    rw [b.apply_symm_apply, hβap, ← mul_assoc, mul_inv_cancel₀ hβne, one_mul]
  have hAnorm : ‖a.toContinuousLinearMap‖ < 1 :=
    (a.toContinuousLinearMap.opNorm_le_bound (abs_nonneg α)
      (fun x ↦ by simp only [ContinuousLinearEquiv.coe_coe, hαap, Real.norm_eq_abs,
        abs_mul, le_refl])).trans_lt
      hαlt
  have hBnorm : ‖b.symm.toContinuousLinearMap‖ < 1 := by
    refine (b.symm.toContinuousLinearMap.opNorm_le_bound (abs_nonneg β⁻¹) (fun x ↦ ?_)).trans_lt ?_
    · simp only [ContinuousLinearEquiv.coe_coe, hβinv, Real.norm_eq_abs, abs_mul, le_refl]
    · rw [abs_inv]
      exact inv_lt_one_of_one_lt₀ hβ
  have hdiag (u : Plane) : fderiv ℝ f 0 u = (a u.1, b u.2) := hd u
  obtain ⟨r, hr, hgraph⟩ := Grassmannian.Surfaces.externalStableGraph ω (by simp) f
    ⟨hp0, hU0⟩ hF0 hf hi a b hdiag hAnorm hBnorm
  obtain ⟨-, w, hw, hw0, hdw, hchar⟩ := hgraph r ⟨hr, le_rfl⟩
  refine ⟨r, w, hr, hw, hw0, hdw, fun u ↦ ?_⟩
  simpa only [hfcoe, trappedStable, mem_ofPred_eq, mem_closedBall, dist_zero_right] using hchar u

/-- Extend the graph continuously by evaluating it at the nearest point of the interval. -/
private theorem stable_graph_extension {r : ℝ} (hr : 0 < r) {w : ℝ → ℝ}
    (hw : ContDiffOn ℝ ω w (closedBall 0 r)) :
    ∃ v : ℝ → ℝ, Continuous v ∧ EqOn v w (closedBall 0 r) ∧ AnalyticAt ℝ v 0 := by
  let clip := fun x : ℝ ↦ max (-r) (min r x)
  have hc : Continuous clip := continuous_const.max (continuous_const.min continuous_id)
  have hm (x : ℝ) : clip x ∈ closedBall 0 r := by
    rw [mem_closedBall, Real.dist_eq, sub_zero, abs_le]
    exact ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
  have hco : Continuous (w ∘ clip) := continuousOn_univ.mp
    (hw.continuousOn.comp hc.continuousOn fun x _ ↦ hm x)
  have he : EqOn (w ∘ clip) w (closedBall 0 r) := by
    intro x hx
    rw [mem_closedBall, Real.dist_eq, sub_zero, abs_le] at hx
    change w (max (-r) (min r x)) = w x
    rw [min_eq_right hx.2, max_eq_right hx.1]
  refine ⟨w ∘ clip, hco, he, ?_⟩
  have hrn := closedBall_mem_nhds (0 : ℝ) hr
  exact (hw.contDiffAt hrn).analyticAt.congr (Filter.Eventually.mono hrn fun _ hx ↦ (he hx).symm)

/-- The vertical shear sends the horizontal axis to the stable graph. -/
private def stable_shear (w : ℝ → ℝ) (hw : Continuous w) : Plane ≃ₜ Plane where
  toFun u := (u.1, u.2 + w u.1)
  invFun u := (u.1, u.2 - w u.1)
  left_inv _ := Prod.ext rfl (add_sub_cancel_right _ _)
  right_inv _ := Prod.ext rfl (sub_add_cancel _ _)
  continuous_toFun := continuous_fst.prodMk (continuous_snd.add (hw.comp continuous_fst))
  continuous_invFun := continuous_fst.prodMk (continuous_snd.sub (hw.comp continuous_fst))

/-- Compose the transverse part of a flow box with a homeomorphism fixing the origin. -/
private def stable_change_box {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
    (d : FlowCoordinates φ p Plane) (S : Plane ≃ₜ Plane) (hS : S 0 = 0) :
    FlowCoordinates φ p Plane where
  toOpenPartialHomeomorph := d.toOpenPartialHomeomorph.transHomeomorph
    ((Homeomorph.refl ℝ).prodCongr S.symm)
  mem := d.mem
  center := by
    change ((d.toOpenPartialHomeomorph p).1, S.symm (d.toOpenPartialHomeomorph p).2) = 0
    rw [d.center_eq]
    refine Prod.ext rfl ?_
    change S.symm 0 = 0
    exact (congrArg S.symm hS.symm).trans (S.symm_apply_apply 0)
  time := by
    have hcont : Continuous (fun u : ℝ × Plane ↦ (u.1, S u.2)) :=
      continuous_fst.prodMk (S.continuous.comp continuous_snd)
    have h0 : ((0 : ℝ × Plane).1, S (0 : ℝ × Plane).2) = 0 := Prod.ext rfl hS
    have ht := hcont.continuousAt (x := (0 : ℝ × Plane)).tendsto
    rw [h0] at ht
    exact ht.eventually d.time

/-- A scalar map fixing zero with derivative of modulus less than one contracts near zero. -/
private theorem stable_local_contraction {A : ℝ → ℝ} {α : ℝ} (hA : HasDerivAt A α 0)
    (hA0 : A 0 = 0) (hα : |α| < 1) :
    ∃ c : ℝ, 0 < c ∧ c < 1 ∧ ∀ᶠ x in 𝓝 (0 : ℝ), |A x| ≤ c * |x| := by
  obtain ⟨c, hc, hc₁⟩ := exists_between hα
  refine ⟨c, (abs_nonneg α).trans_lt hc, hc₁, ?_⟩
  filter_upwards [hA.isLittleO.bound (sub_pos.mpr hc)] with x hx
  simp only [hA0, sub_zero, smul_eq_mul, Real.norm_eq_abs] at hx
  calc
    |A x| = |A x - x * α + x * α| := by rw [sub_add_cancel]
    _ ≤ |A x - x * α| + |x * α| := abs_add_le _ _
    _ ≤ (c - |α|) * |x| + |x * α| := add_le_add hx le_rfl
    _ = c * |x| := by rw [abs_mul]; ring

/-- A contracting axis consists of trapped and convergent points near the origin. -/
private theorem stable_axis_trapped {G : Plane → Plane} {A : ℝ → ℝ} {c r : ℝ}
    (hc : 0 < c) (hc₁ : c < 1) (hr : 0 < r)
    (haxis : ∀ᶠ x in 𝓝 (0 : ℝ), G (x, 0) = (A x, 0))
    (hcontract : ∀ᶠ x in 𝓝 (0 : ℝ), |A x| ≤ c * |x|) :
    ∀ᶠ x in 𝓝 (0 : ℝ), (x, 0) ∈ trappedStable G r := by
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp (inter_mem haxis hcontract)
  let ε := min δ r
  have hε : 0 < ε := lt_min hδ hr
  filter_upwards [ball_mem_nhds (0 : ℝ) hε] with x hx
  have hx' : |x| < ε := by simpa only [mem_ball, dist_zero_right, Real.norm_eq_abs] using hx
  have hit (n : ℕ) : G^[n] (x, 0) = (A^[n] x, 0) ∧ |A^[n] x| ≤ c ^ n * |x| := by
    induction n with
    | zero => simp only [Function.iterate_zero, id_eq, pow_zero, one_mul, le_refl, and_self]
    | succ n ih =>
        have hbound : c ^ n * |x| ≤ |x| :=
          mul_le_of_le_one_left (abs_nonneg _) (pow_le_one₀ hc.le hc₁.le)
        have hmem : A^[n] x ∈ ball 0 δ := by
          rw [mem_ball, dist_zero_right, Real.norm_eq_abs]
          exact (ih.2.trans hbound).trans_lt (hx'.trans_le (min_le_left _ _))
        obtain ⟨hmap, hle⟩ := hsub hmem
        simp only [Function.iterate_succ_apply', ih.1, pow_succ]
        refine ⟨hmap, hle.trans ?_⟩
        calc
          c * |A^[n] x| ≤ c * (c ^ n * |x|) := mul_le_mul_of_nonneg_left ih.2 hc.le
          _ = c ^ n * c * |x| := by ring
  have hnorm (n : ℕ) : ‖G^[n] (x, 0)‖ ≤ c ^ n * |x| := by
    rw [(hit n).1, Prod.norm_def, norm_zero, max_eq_left (norm_nonneg _), Real.norm_eq_abs]
    exact (hit n).2
  refine ⟨fun n ↦ (hnorm n).trans ?_, ?_⟩
  · exact (mul_le_of_le_one_left (abs_nonneg _) (pow_le_one₀ hc.le hc₁.le)).trans
      (hx'.le.trans (min_le_right _ _))
  · apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply squeeze_zero (fun _ ↦ norm_nonneg _) hnorm
    simpa only [zero_mul] using
      (tendsto_pow_atTop_nhds_zero_of_lt_one hc.le hc₁).mul_const |x|

/-- The straightened return has exactly the axis as its local trapped stable set. -/
private theorem stable_shear_trapping {F : Plane → Plane} (hF : AnalyticAt ℝ F 0)
    (hF0 : F 0 = 0) (hs : DiagonalSaddle F) {R : ℝ} (hR : 0 < R)
    (v : ℝ → ℝ) (hv : Continuous v) (hv0 : v 0 = 0) (hvd : HasDerivAt v 0 0)
    (hgraph : ∀ u : Plane, u.1 ∈ closedBall 0 R ∧ u.2 = v u.1 ↔ u ∈ trappedStable F R) :
    let S := stable_shear v hv
    let G := S.symm ∘ F ∘ S
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ᶠ u in 𝓝 (0 : Plane), u ∈ trappedStable G r ↔ u.2 = 0 := by
  intro S G
  have hS0 : S 0 = 0 := Prod.ext rfl (by change 0 + v 0 = 0; rw [hv0, add_zero])
  obtain ⟨ρ, hρ, hball⟩ := Metric.mem_nhds_iff.mp
    (S.continuous.continuousAt.preimage_mem_nhds (by rw [hS0]; exact ball_mem_nhds 0 hR))
  filter_upwards [Ioo_mem_nhdsGT hρ] with r hr
  have hmaps (u : Plane) (hu : ‖u‖ ≤ r) : ‖S u‖ ≤ R := by
    have hm : u ∈ ball 0 ρ := by
      rw [mem_ball, dist_zero_right]
      exact hu.trans_lt hr.2
    exact le_of_lt (by simpa only [mem_preimage, mem_ball, dist_zero_right] using hball hm)
  have hit (u : Plane) (n : ℕ) : F^[n] (S u) = S (G^[n] u) := by
    induction n with
    | zero => rfl
    | succ n ih =>
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
        exact (S.apply_symm_apply _).symm
  let A : ℝ → ℝ := fun x ↦ (F (S (x, 0))).1
  have hA0 : A 0 = 0 := by
    change (F (S 0)).1 = 0
    rw [hS0, hF0]
    rfl
  obtain ⟨α, β, -, hα, -, hD⟩ := hs
  have hA : HasDerivAt A α 0 := by
    have hparam : HasDerivAt (fun x : ℝ ↦ S (x, 0)) (1, 0) 0 := by
      simpa only [show (fun x : ℝ ↦ S (x, 0)) = fun x ↦ (x, v x) from
        funext (fun x ↦ Prod.ext rfl (zero_add _))] using (hasDerivAt_id' 0).prodMk hvd
    have hcomp := hF.differentiableAt.hasFDerivAt.comp_hasDerivAt_of_eq 0 hparam hS0.symm
    have hfst := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt 0 hcomp
    rw [hD] at hfst
    change HasDerivAt A (α * 1) 0 at hfst
    simpa only [mul_one] using hfst
  obtain ⟨c, hc, hc₁, hb⟩ := stable_local_contraction hA hA0 hα
  have haxis : ∀ᶠ x in 𝓝 (0 : ℝ), G (x, 0) = (A x, 0) := by
    filter_upwards [closedBall_mem_nhds (0 : ℝ) hR] with x hx
    have hstable : S (x, 0) ∈ trappedStable F R :=
      (hgraph _).mp ⟨hx, by change 0 + v x = v x; exact zero_add _⟩
    have hy := ((hgraph _).mpr (trappedStable.mapsTo hstable)).2
    exact Prod.ext rfl (sub_eq_zero.mpr hy)
  have hback := stable_axis_trapped hc hc₁ hr.1 haxis hb
  have ht : Tendsto (fun u : Plane ↦ u.1) (𝓝 0) (𝓝 0) := continuousAt_fst
  filter_upwards [ht.eventually hback] with u hu
  constructor
  · intro htrap
    have htransported : S u ∈ trappedStable F R := by
      refine ⟨fun n ↦ ?_, ?_⟩
      · rw [hit]
        exact hmaps _ (htrap.1 n)
      · have ht := S.continuous.continuousAt.tendsto.comp htrap.2
        rw [hS0] at ht
        exact ht.congr fun n ↦ (hit u n).symm
    have hy := ((hgraph (S u)).mpr htransported).2
    change u.2 + v u.1 = v u.1 at hy
    linarith only [hy]
  · intro hu0
    have heq : (u.1, (0 : ℝ)) = u := Prod.ext rfl hu0.symm
    exact heq ▸ hu

end StableGraph

section StableChart

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Plane" => ℝ × ℝ

/-- The analytic return of a hyperbolic marked orbit can be straightened at all small trapping radii
with the same coordinates. -/
theorem stableChart_all_small [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
    (ha : g.IsAnalytic) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period) :
    ∃ e : FlowCoordinates (geodesicFlow g) a.point Plane,
      g.ReturnChart a.period e ∧ AnalyticAt ℝ (e.poincare a.period) 0 ∧
      ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun x ↦ (e.slice x).val) 0 ∧
      ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ᶠ x in 𝓝 (0 : Plane), x ∈ trappedStable (e.poincare a.period) r ↔
        x.2 = 0 := by
  obtain ⟨d, hd, hda, hds⟩ := stable_analytic_return g ha a
  have hdet := g.det_return (Grassmannian.Surfaces.Dynamics.symplecticReturn B M) a hd
  obtain ⟨L, α, β, hα, hαlt, hβ, hL⟩ :=
    Planar.diagonalize hdet (fun z hz ↦ hh z ⟨d, hd, hz⟩)
  let e := d.linearChange L
  let F := e.poincare a.period
  have hreg := hd.1.linearChange L
  have hF : AnalyticAt ℝ F 0 := d.analytic_linearChange L hda
  have hF0 : F 0 = 0 := e.poincare_zero a.apply_period
  have hs : DiagonalSaddle F := by
    refine ⟨α, β, hα, hαlt, hβ, fun u ↦ ?_⟩
    rw [show fderiv ℝ F 0 u = L.symm (fderiv ℝ (d.poincare a.period) 0 (L u)) from
      d.linearChange_deriv L hd.2 u]
    exact L.symm_apply_eq.mpr (hL u)
  have hSlice : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun x ↦ (e.slice x).val) 0 :=
    hds.comp_of_eq L.contDiff.contDiffAt.contMDiffAt (map_zero L)
  obtain ⟨R, w, hR, hw, hw0, hwd, hgraph⟩ := stable_graph_of_diagonal hF hF0 hs
  obtain ⟨v, hv, hveq, hva⟩ := stable_graph_extension hR hw
  have hBall := closedBall_mem_nhds (0 : ℝ) hR
  have hvw : v =ᶠ[𝓝 0] w := Filter.Eventually.mono hBall fun _ hx ↦ hveq hx
  have hv0 : v 0 = 0 := hvw.self_of_nhds.trans hw0
  have hvd : HasDerivAt v 0 0 := by
    have hzero : (0 : ℝ →L[ℝ] ℝ) 1 = 0 := by simp
    simpa only [← fderiv_apply_one_eq_deriv, hvw.fderiv_eq, hwd, hzero] using
      hva.differentiableAt.hasDerivAt
  have hvg (u : Plane) : u.1 ∈ closedBall 0 R ∧ u.2 = v u.1 ↔ u ∈ trappedStable F R := by
    rw [← hgraph u]
    exact and_congr_right fun hu ↦ by rw [hveq hu]
  let S := stable_shear v hv
  have hS0 : S 0 = 0 := Prod.ext rfl (by change 0 + v 0 = 0; rw [hv0, add_zero])
  have hvfst : AnalyticAt ℝ (fun u : Plane ↦ v u.1) 0 :=
    hva.comp_of_eq (show AnalyticAt ℝ (fun u : Plane ↦ u.1) 0 from analyticAt_fst) rfl
  have hS : AnalyticAt ℝ (S : Plane → Plane) 0 :=
    analyticAt_fst.prod (analyticAt_snd.add hvfst)
  have hSinv : AnalyticAt ℝ (S.symm : Plane → Plane) 0 :=
    analyticAt_fst.prod (analyticAt_snd.sub hvfst)
  let e' := stable_change_box e S hS0
  have hF' : AnalyticAt ℝ (e'.poincare a.period) 0 := by
    change AnalyticAt ℝ (S.symm ∘ F ∘ S) 0
    exact hSinv.comp_of_eq (hF.comp_of_eq hS hS0) (by rw [Function.comp_apply, hS0, hF0])
  have hSlice' : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun x ↦ (e'.slice x).val) 0 :=
    hSlice.comp_of_eq hS.contDiffAt.contMDiffAt hS0
  obtain ⟨-, prj, hprj, hprjEq⟩ := hreg
  have hprj0 : prj a.point.val = 0 := hprjEq.self_of_nhds.symm.trans e.project_center
  have hPr : MDifferentiableAt (IB).tangent 𝓘(ℝ, Plane) (S.symm ∘ prj) a.point.val :=
    (hSinv.differentiableAt.mdifferentiableAt).comp_of_eq a.point.val hprj hprj0
  refine ⟨e', ⟨⟨hSlice'.mdifferentiableAt (by simp), S.symm ∘ prj, hPr, ?_⟩,
    hF'.differentiableAt⟩, hF', hSlice', stable_shear_trapping hF hF0 hs hR v hv hv0 hvd hvg⟩
  exact hprjEq.mono fun _ hz ↦ congrArg S.symm hz

/-- The analytic return of a hyperbolic marked orbit can be straightened along its stable axis. -/
theorem stableChart [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
    (ha : g.IsAnalytic) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period) :
    ∃ e : FlowCoordinates (geodesicFlow g) a.point Plane,
      g.ReturnChart a.period e ∧ AnalyticAt ℝ (e.poincare a.period) 0 ∧
      ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ω (fun x ↦ (e.slice x).val) 0 ∧
      ∃ r : ℝ, 0 < r ∧ ∀ᶠ x in 𝓝 (0 : Plane), x ∈ trappedStable (e.poincare a.period) r ↔
        x.2 = 0 := by
  obtain ⟨e, he, hF, hs, ht⟩ := stableChart_all_small g ha a hh
  obtain ⟨r, hr, h⟩ := (ht.and self_mem_nhdsWithin).exists
  exact ⟨e, he, hF, hs, r, h, hr⟩

end StableChart

end Grassmannian.Surfaces
