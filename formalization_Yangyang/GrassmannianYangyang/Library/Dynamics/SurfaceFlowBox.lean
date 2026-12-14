module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Oriented
import GrassmannianEquidistribution.Dynamics.Flow.FlowBoxDerivative
import GrassmannianEquidistribution.Dynamics.Flow.TransverseFrame
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.JointAction

/-! # Smooth flow boxes on closed oriented surfaces

Constructs a `C^∞` regular flow box `FlowCoordinates` around any periodic unit
tangent vector on a closed oriented smooth surface, yielding `C^∞` Poincaré
return maps (forward and backward) and return times without any external input.
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology
open GrassmannianEquidistribution GrassmannianEquidistribution.Surface

namespace GrassmannianYangyang.Library.Dynamics

section FlowBoxInverse

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace B]
  {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}

private theorem smooth_flowBox_inv (L : (ℝ × B) ≃L[ℝ] E)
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

private theorem smooth_flowCoords (a : OpenPartialHomeomorph N E)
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
  obtain ⟨b, hb, hx, hf', hi⟩ := smooth_flowBox_inv L (F := F) hf hg h0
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

end FlowBoxInverse

section OrientedSurface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "P" => ℝ × ℝ

omit [Fact (finrank ℝ B = 2)] in
/-- Smoothness of `e₀.poincare T` and `e₀.returnTime T` at `0` for any period `T`
of `p` given `C^∞` slice, ambient projection, and ambient clock extensions. -/
private theorem contDiffAt_poincare_returnTime (g : SmoothMetric B M)
    {p : g.Sphere} {T : ℝ} (hT : g.flow T p = p)
    (e₀ : FlowCoordinates g.flow p P) {Fp : TM → P} {Fc : TM → ℝ}
    (hsl : ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun y ↦ (e₀.slice y).val) 0)
    (hFp : ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp p.val)
    (hFp_ev : e₀.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val))
    (hFc : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc p.val)
    (hFc_ev : e₀.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val)) :
    ContDiffAt ℝ ∞ (e₀.poincare T) 0 ∧ ContDiffAt ℝ ∞ (e₀.returnTime T) 0 := by
  have hspray : ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun y ↦ (g.flow T (e₀.slice y)).val) 0 := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have h1 : ContMDiffAt 𝓘(ℝ, P) (𝓘(ℝ).prod (IB).tangent) ∞
        (fun y ↦ (T, (e₀.slice y).val)) 0 :=
      contMDiffAt_const.prodMk hsl
    have h2 : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) (IB).tangent ∞
        (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (T, (e₀.slice 0).val) :=
      UnitTangent.smooth_sprayFlow (I := IB) (M := M) _
    change ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞
      ((fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) ∘
        fun y ↦ (T, (e₀.slice y).val)) 0
    exact h2.comp 0 h1
  have hpoinc : ContDiffAt ℝ ∞ (e₀.poincare T) 0 := by
    have hcomp := hFp.comp_of_eq hspray (by rw [e₀.slice_zero, hT])
    have hev : e₀.poincare T =ᶠ[𝓝 0] (fun y ↦ Fp (g.flow T (e₀.slice y)).val) :=
      (e₀.end_tendsto hT).eventually hFp_ev
    exact contMDiffAt_iff_contDiffAt.mp (hcomp.congr_of_eventuallyEq hev)
  have hret : ContDiffAt ℝ ∞ (e₀.returnTime T) 0 := by
    have hcomp := hFc.comp_of_eq hspray (by rw [e₀.slice_zero, hT])
    have hev : (fun y ↦ e₀.clock (g.flow T (e₀.slice y))) =ᶠ[𝓝 0]
        (fun y ↦ Fc (g.flow T (e₀.slice y)).val) :=
      (e₀.end_tendsto hT).eventually hFc_ev
    have hclk : ContDiffAt ℝ ∞ (fun y ↦ e₀.clock (g.flow T (e₀.slice y))) 0 :=
      contMDiffAt_iff_contDiffAt.mp (hcomp.congr_of_eventuallyEq hev)
    exact contDiffAt_const.sub hclk
  exact ⟨hpoinc, hret⟩

/-- On any closed oriented smooth surface `(M, g)` (`finrank ℝ B = 2`), build a
`C^∞` regular flow box `e₀` at any periodic unit tangent vector `γ.point`, with
`C^∞` forward and backward Poincaré maps and return times. -/
theorem exists_oriented_surface_flowBox
    (o : Orientation IB M (Fin 2)) (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) :
    ∃ e₀ : FlowCoordinates g.flow γ.point P,
      g.ReturnChart γ.period e₀ ∧
      ContDiffAt ℝ ∞ (e₀.poincare γ.period) 0 ∧
      ContDiffAt ℝ ∞ (e₀.returnTime γ.period) 0 ∧
      ContDiffAt ℝ ∞ (e₀.poincare (-γ.period)) 0 ∧
      ContDiffAt ℝ ∞ (e₀.returnTime (-γ.period)) 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨c, hp, _, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o γ.point
  let e : (B × ℝ) ≃L[ℝ] (B × ℝ) := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  have hx : c.chart e γ.point ∈ c.target e := c.read_mem e hp
  have hdim : finrank ℝ (B × ℝ) = 3 := by
    rw [finrank_prod, (Fact.out : finrank ℝ B = 2), finrank_self]
  have hspan :
      Submodule.span ℝ
        ({c.X e (c.chart e γ.point), c.H e (c.chart e γ.point), e (0, 1)} : Set (B × ℝ)) = ⊤ :=
    (c.frame_equations_of_le e le_rfl hx).frame_span
  obtain ⟨L, hL⟩ := transverse_frame hdim hspan
  have hvel : HasDerivAt (fun t ↦ c.chart e (g.flow t γ.point)) (L (1, 0)) (0 : ℝ) := by
    rw [hL]
    have h := c.hasDerivAt_orbit_of_le e le_rfl (show g.flow 0 γ.point ∈ c.source by simpa using hp)
    rw [Flow.map_zero_apply] at h
    exact h
  have hjoint : ContDiffAt ℝ ∞
      (fun v : ℝ × (B × ℝ) ↦ c.chart e (g.flow v.1 ((c.chart e).symm v.2)))
      (0, c.chart e γ.point) := by
    refine c.joint_flow e c le_rfl (p := (0, c.chart e γ.point)) hx ?_
    change g.flow 0 ((c.chart e).symm (c.chart e γ.point)) ∈ c.source
    rw [(c.chart e).left_inv hp, Flow.map_zero_apply]
    exact hp
  obtain ⟨e₀, σ, prj, clk, h0, hσ, hprj, hclk, hds, hdp, hdc⟩ :=
    smooth_flowCoords (φ := g.flow) (c.chart e) L hp hjoint hvel
  have hsl : ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun y ↦ (e₀.slice y).val) 0 := by
    have hd := (c.analytic_decode e hx).comp_of_eq hσ.contMDiffAt h0
    apply hd.congr_of_eventuallyEq
    have ht : Tendsto σ (𝓝 0) (𝓝 (c.chart e γ.point)) := by
      simpa only [h0] using hσ.continuousAt.tendsto
    filter_upwards [ht ((c.chart e).open_target.mem_nhds hx)] with y hy
    rw [Function.comp_apply, hds, Function.comp_apply, c.chart_symm_val e hy]
  have hFp : ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ (prj ∘ c.read e) γ.point.val :=
    hprj.contMDiffAt.comp γ.point.val (c.analytic_read e hp)
  have hFc : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ (clk ∘ c.read e) γ.point.val :=
    hclk.contMDiffAt.comp γ.point.val (c.analytic_read e hp)
  have hFp_ev : e₀.project =ᶠ[𝓝 γ.point] (fun w ↦ (prj ∘ c.read e) w.val) := by
    rw [hdp]; exact EventuallyEq.rfl
  have hFc_ev : e₀.clock =ᶠ[𝓝 γ.point] (fun w ↦ (clk ∘ c.read e) w.val) := by
    rw [hdc]; exact EventuallyEq.rfl
  have hnegT : g.flow (-γ.period) γ.point = γ.point := by
    have h1 := congrArg (g.flow (-γ.period)) γ.apply_period.symm
    rw [← g.flow.map_add, neg_add_cancel, Flow.map_zero_apply] at h1
    exact h1
  obtain ⟨hp_pos, hr_pos⟩ :=
    contDiffAt_poincare_returnTime g γ.apply_period e₀ hsl hFp hFp_ev hFc hFc_ev
  obtain ⟨hp_neg, hr_neg⟩ :=
    contDiffAt_poincare_returnTime g hnegT e₀ hsl hFp hFp_ev hFc hFc_ev
  have hreg : e₀.Regular (IB).tangent (fun w ↦ w.val) :=
    ⟨hsl.mdifferentiableAt (by simp), prj ∘ c.read e, hFp.mdifferentiableAt (by simp), hFp_ev⟩
  exact ⟨e₀, ⟨hreg, hp_pos.differentiableAt (by simp)⟩, hp_pos, hr_pos, hp_neg, hr_neg⟩

end OrientedSurface

end GrassmannianYangyang.Library.Dynamics
