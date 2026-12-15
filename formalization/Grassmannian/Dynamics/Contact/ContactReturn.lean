module

public import Grassmannian.Dynamics.Contact.SymplecticReturnCriterion
import TauCeti.Geometry.Manifold.VectorBundle.GramSchmidt
import Grassmannian.Dynamics.Contact.Pullback
import Grassmannian.Geometry.Surface.Polar
import Grassmannian.Geometry.Surface.JointAction
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity

/-!
# Area of a transverse return

An angular arc over a short transverse base curve gives a patch on which
the exterior derivative of the contact form is nonzero. Transport to the
section and then around the orbit preserves this two-form.
-/

@[expose] public noncomputable section
open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold Topology RealInnerProductSpace
open Grassmannian Grassmannian.Surface
open scoped Grassmannian.SmoothMetric
namespace Grassmannian.Surfaces.Dynamics
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ

/-- Vary the base in the normal direction and turn the fibre angle independently. -/
private theorem contact_patch (g : SmoothMetric B M) (p : g.Sphere) :
    ∃ φ : P → g.Sphere, φ 0 = p ∧
      ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun w ↦ (φ w).val) 0 ∧
      contactArea g φ 0 = -1 := by
  classical
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨U, hU, hp, v, hv, hvo⟩ :=
    TauCeti.exists_isLocalFrameOn_orthonormal (I := IB) (F := B)
      (V := fun x : M ↦ TangentSpace IB x) (n := ∞) p.val.proj
  let e : Fin 2 ≃ Fin (finrank ℝ B) := finCongr (Fact.out (p := finrank ℝ B = 2)).symm
  let s := fun i x ↦ v (e i) x
  have ho (x) (hx : x ∈ U) : Orthonormal ℝ (fun k : Fin 2 ↦ s k x) :=
    (hvo x hx).comp _ e.injective
  have hs : IsLocalFrameOn IB B ∞ s U := by
    refine ⟨fun hx ↦ (hv.linearIndependent hx).comp _ e.injective, fun {x} hx ↦ ?_,
      fun k ↦ hv.contMDiffOn (e k)⟩
    have hr : Set.range (fun k : Fin 2 ↦ s k x) = Set.range (fun j ↦ v j x) := by
      ext y; simp only [Set.mem_range, s]
      exact ⟨fun ⟨k, hk⟩ ↦ ⟨e k, hk⟩, fun ⟨j, hj⟩ ↦ ⟨e.symm j, by simpa using hj⟩⟩
    rw [hr]; exact hv.generating hx
  obtain ⟨θ, hθ⟩ := exists_direction hs hp (ho _ hp) p.property
  let n := normal s p.val.proj θ
  have hn : ‖n‖ = 1 := (direction_inner (ho _ hp) θ).2.1
  let q : g.Sphere := ⟨⟨p.val.proj, n⟩, hn⟩
  let c := fun x ↦ g.base (g.flow x q)
  obtain ⟨⟨hc, _⟩, hv⟩ := unitLine_of_flow g q
  have h0 : liftedCurve c 0 = q.val := by rw [show liftedCurve c 0 = _ from hv 0, Flow.map_zero_apply]
  have hx : c 0 = p.val.proj := by exact (congrArg (fun z : TM ↦ z.proj) h0 : (liftedCurve c 0).proj = q.val.proj)
  have hm : c 0 ∈ U := hx.symm ▸ hp
  let b := fun w : P ↦ c w.1
  let ψ : P → TM := fun w ↦ ⟨b w, direction s (b w) (θ+w.2)⟩
  let φ : P → g.Sphere := fun w ↦ if h : b w ∈ U then
      ⟨ψ w, (direction_inner (ho (b w) h) _).1⟩ else p
  have hb : ContMDiffAt 𝓘(ℝ, P) IB 2 b 0 :=
    (hc 0).comp (f := (Prod.fst : P → ℝ)) 0 (contDiff_fst.contDiffAt.contMDiffAt)
  have he : (fun w ↦ (φ w).val) =ᶠ[𝓝 0] ψ := by
    filter_upwards [hb.continuousAt (hU.mem_nhds hm)] with w hw
    simp [φ, show b w ∈ U from hw]
  refine ⟨φ, Subtype.ext (he.self_of_nhds.trans ?_), ?_, ?_⟩
  · change TotalSpace.mk' B (c 0) (direction s (c 0) (θ+0)) = p.val
    rw [hx, add_zero, hθ]
  · have hsi (i : Fin 2) : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2
        (fun y ↦ TotalSpace.mk' B (b y) (s i (b y))) 0 :=
      ((hs.contMDiffAt hU hm i).of_le (by norm_num : (2 : WithTop ℕ∞) ≤ ∞)).comp (f := b) 0 hb
    have ht : ContDiffAt ℝ 2 (fun w : P ↦ θ + w.2) 0 := contDiffAt_const.add contDiffAt_snd
    apply ContMDiffAt.congr_of_eventuallyEq _ he
    exact ContMDiffAt.add_sectionAlong (b := b)
      (s := fun y ↦ Real.cos (θ+y.2) • s 0 (b y))
      (t := fun y ↦ Real.sin (θ+y.2) • s 1 (b y))
      (ht.cos.contMDiffAt.smul_totalSpace (hsi 0))
      (ht.sin.contMDiffAt.smul_totalSpace (hsi 1))
  · have hform (v : P) : (fun w ↦ contactOneForm g φ w v) =ᶠ[𝓝 0]
        fun w ↦ inner ℝ (ψ w).snd (mfderiv 𝓘(ℝ) IB c w.1 v.1) := by
      filter_upwards [he.eventually_nhds] with u hu
      have hp' : (fun x ↦ (φ x).val.proj) =ᶠ[𝓝 u] b :=
        hu.mono fun x h ↦ (congrArg TotalSpace.proj h : (φ x).val.proj = (ψ x).proj)
      have hdf : mfderiv 𝓘(ℝ,P) IB b u v = mfderiv 𝓘(ℝ) IB c u.1 v.1 := by
        unfold b; change mfderiv 𝓘(ℝ,P) IB (c ∘ Prod.fst) u v = _
        rw [mfderiv_comp u ((hc u.1).mdifferentiableAt (by norm_num))
          (differentiableAt_fst.mdifferentiableAt), mfderiv_eq_fderiv, fderiv_fst]
        rfl
      unfold contactOneForm
      have hh := hp'.mfderiv_eq (I := 𝓘(ℝ,P)) (I' := IB)
      rw [hh]
      have h₀ := congrArg (fun w : TangentSpace IB (b u) ↦
        inner ℝ (φ u).val.snd (tangentSpaceCast IB (b u) (φ u).val.proj w)) hdf
      refine h₀.trans ?_
      exact congrArg (fun z : TM ↦ inner ℝ z.snd
        (tangentSpaceCast IB (b u) z.proj (mfderiv 𝓘(ℝ) IB c u.1 v.1))) hu.self_of_nhds
    have h₁ : (fun x ↦ contactOneForm g φ (x,0) (0,1)) =ᶠ[𝓝 0] fun _ ↦ 0 := by
      have ht : Tendsto (fun x : ℝ ↦ (x,(0:ℝ))) (𝓝 0) (𝓝 (0:P)) :=
        tendsto_id.prodMk_nhds tendsto_const_nhds
      filter_upwards [ht.eventually (hform (0,1))] with x h
      refine h.trans ?_
      change inner ℝ (ψ (x,0)).snd (mfderiv 𝓘(ℝ) IB c x (0 : TangentSpace 𝓘(ℝ) x)) = 0
      rw [map_zero, inner_zero_right]
    have h₂ : (fun y ↦ contactOneForm g φ (0,y) (1,0)) =ᶠ[𝓝 0]
        fun y ↦ inner ℝ (direction s p.val.proj (θ+y)) n := by
      have ht : Tendsto (fun y : ℝ ↦ ((0:ℝ),y)) (𝓝 0) (𝓝 (0:P)) :=
        tendsto_const_nhds.prodMk_nhds tendsto_id
      filter_upwards [ht.eventually (hform (1,0))] with y h
      refine h.trans ?_
      exact congrArg (fun z : TM ↦ inner ℝ (direction s z.proj (θ+y)) z.snd) h0
    have hd : HasDerivAt (fun y ↦ direction s p.val.proj (θ+y)) n 0 := by
      simpa [n, Function.comp_def] using (direction_derivative s p.val.proj (θ+0)).scomp 0
        ((hasDerivAt_const (0:ℝ) θ).add (hasDerivAt_id' (0:ℝ)))
    change deriv (fun x ↦ contactOneForm g φ (x,0) (0,1)) 0 -
      deriv (fun y ↦ contactOneForm g φ (0,y) (1,0)) 0 = -1
    rw [h₁.deriv_eq, h₂.deriv_eq, (hd.inner ℝ (hasDerivAt_const 0 n)).deriv]
    simp [hn]

variable (B M) in
/-- The pullback of the contact form by a variable-time flow differs by the
differential of the travel time. Its exterior derivative is therefore preserved. -/
theorem symplecticReturn :
    Grassmannian.External.SymplecticReturn B M := by
  intro g γ
  obtain ⟨e₀, Fp₀, Fc₀, hsl₀, hFp₀, hFp₀_ev, hFc₀, hFc₀_ev⟩ :=
    exists_smooth_surface_flowBox g γ.point
  obtain ⟨φ_c, hφ_c0, hφ_c_cd, hca_φc⟩ := contact_patch g γ.point
  let T₀ : P → P := fun w ↦ e₀.project (φ_c w); let τ₀ : P → ℝ := fun w ↦ e₀.clock (φ_c w)
  have hT₀0 : T₀ 0 = 0 := by simp [T₀, hφ_c0]
  have hφ_c_cont : Tendsto φ_c (𝓝 (0 : P)) (𝓝 γ.point) := by
    simpa only [hφ_c0] using
      ((show Topology.IsInducing (Subtype.val : g.Sphere → TM) from ⟨rfl⟩).continuousAt_iff.mpr
        hφ_c_cd.continuousAt).tendsto
  have hT₀_cd : ContDiffAt ℝ 2 T₀ 0 :=
    (contMDiffAt_iff_contDiffAt.mp
      ((hFp₀.self_of_nhds.of_le (by norm_num : (2 : WithTop ℕ∞) ≤ ∞)).comp_of_eq hφ_c_cd
        (congrArg Subtype.val hφ_c0))).congr_of_eventuallyEq (hφ_c_cont.eventually hFp₀_ev)
  have hτ₀_cd : ContDiffAt ℝ 2 τ₀ 0 :=
    (contMDiffAt_iff_contDiffAt.mp
      ((hFc₀.self_of_nhds.of_le (by norm_num : (2 : WithTop ℕ∞) ≤ ∞)).comp_of_eq hφ_c_cd
        (congrArg Subtype.val hφ_c0))).congr_of_eventuallyEq (hφ_c_cont.eventually hFc₀_ev)
  have hca_e0_ne : contactArea g e₀.slice 0 ≠ 0 := by
    have hpb := contactArea_pullback g e₀.slice φ_c T₀ τ₀ 0
      (by simpa [hT₀0] using hsl₀.self_of_nhds.of_le (by norm_num)) (hT₀_cd.of_le (by norm_num))
      (hτ₀_cd.of_le (by norm_num)) ((hφ_c_cont.eventually e₀.flow_slice).mono fun _ h ↦ h.symm)
    rw [hca_φc, hT₀0] at hpb; intro h0; rw [h0, mul_zero] at hpb; norm_num at hpb
  have hreg : e₀.Regular (IB).tangent (fun w ↦ (w.val : TM)) := by
    exact ⟨hsl₀.self_of_nhds.mdifferentiableAt (by simp), Fp₀,
      hFp₀.self_of_nhds.mdifferentiableAt (by simp), hFp₀_ev⟩
  let R := e₀.poincare γ.period
  let δ := e₀.returnTime γ.period
  obtain ⟨hr, hδ⟩ := contDiffAt_poincare_of_smooth_flowBox g γ.apply_period e₀
    hsl₀ hFp₀ hFp₀_ev hFc₀ hFc₀_ev
  have hz : R 0 = 0 := e₀.poincare_zero γ.apply_period
  have hhit := e₀.poincare_flow γ.apply_period
  have hpb₁ := contactArea_pullback g e₀.slice (e₀.slice ∘ R) R (fun _ ↦ 0) 0
    (by rw [hz]; exact hsl₀.self_of_nhds.of_le (by norm_num))
    (hr.self_of_nhds.of_le (by norm_num)) contDiffAt_const
    (Eventually.of_forall fun v ↦ by simp [(g.flow).map_zero'])
  have hpb₂ := contactArea_pullback g e₀.slice (e₀.slice ∘ R) id δ 0
    (hsl₀.self_of_nhds.of_le (by norm_num)) contDiffAt_id (hδ.self_of_nhds.of_le (by norm_num)) hhit
  have hdet : LinearMap.det (fderiv ℝ R 0).toLinearMap = 1 := by
    rw [hz] at hpb₁
    rw [fderiv_id, show (ContinuousLinearMap.id ℝ P).toLinearMap = LinearMap.id from rfl,
      LinearMap.det_id, one_mul] at hpb₂
    exact mul_right_cancel₀ hca_e0_ne (hpb₁.symm.trans (hpb₂.trans (one_mul _).symm))
  let b := Basis.finTwoProd ℝ
  refine ⟨e₀, R, δ, hreg, hz, hr.self_of_nhds.differentiableAt (by simp),
    e₀.returnTime_zero γ.apply_period, hδ.self_of_nhds.differentiableAt (by simp), hhit,
    b.det, ?_, ?_⟩
  · exact (b.det.map_basis_ne_zero_iff b).mp (by rw [Basis.det_self]; exact one_ne_zero)
  · intro v
    exact (b.det_comp (fderiv ℝ R 0).toLinearMap v).trans (by rw [hdet, one_mul])
end Grassmannian.Surfaces.Dynamics
