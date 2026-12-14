module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.Dynamics.Flow.Saddle
import GrassmannianEquidistribution.Dynamics.StableManifold.StableSequences
import TauCeti.Analysis.Calculus.ImplicitFunction.FixedPoint
import TauCeti.Analysis.Normed.Operator.Banach
import Mathlib.Analysis.Calculus.FDeriv.Partial
import Mathlib.Analysis.Calculus.UniformLimitsDeriv

@[expose] public noncomputable section
open Set Filter GrassmannianEquidistribution Saddle Metric
open scoped Topology ContDiff
namespace GrassmannianYangyang.Provider
local notation "Plane" => ℝ × ℝ

open ContinuousLinearMap
local notation "D" => Plane →L[ℝ] Plane
variable {r : ℝ}

private abbrev B (r : ℝ) := ↥(closedBall (0 : Plane) r)

open scoped Classical in
private def pt (hr : 0 < r) (x : Plane) : B r :=
  if h : x ∈ closedBall (0 : Plane) r then ⟨x,h⟩ else ⟨0,mem_closedBall_self hr.le⟩

private theorem pt_eq (hr : 0 < r) {x : Plane} (hx : x ∈ closedBall (0 : Plane) r) :
    ↑(pt hr x) = x := by simp [pt,hx]

private local instance ballCompact (r : ℝ) : CompactSpace (B r) := inferInstance

/- Closed graph of differentiation on the interior, with continuous boundary data. -/
private def jets (hr : 0 < r) : Submodule ℝ (C(B r,Plane) × C(B r,D)) where
  carrier := {p | ∀ x ∈ ball (0 : Plane) r,
    HasFDerivAt (fun y ↦ p.1 (pt hr y)) (p.2 (pt hr x)) x}
  zero_mem' := fun _ _ ↦ hasFDerivAt_const _ _
  add_mem' := fun {_ _} h k x hx ↦ (h x hx).add (k x hx)
  smul_mem' := fun c _ h x hx ↦ (h x hx).const_smul c

private theorem jet_complete (hr : 0 < r) : CompleteSpace (jets hr) := by
  refine IsClosed.completeSpace_coe (hs := ?_)
  apply isSeqClosed_iff_isClosed.mp
  intro p j hp ht x hx
  have hu := ContinuousMap.tendsto_iff_tendstoUniformly.mp ht.snd_nhds
  exact hasFDerivAt_of_tendstoUniformlyOn (f := fun n y ↦ (p n).1 (pt hr y))
    (f' := fun n y ↦ (p n).2 (pt hr y)) (g' := fun y ↦ j.2 (pt hr y))
    isOpen_ball ((hu.comp (pt hr)).tendstoUniformlyOn)
    (fun n ↦ hp n) (fun y _ ↦ (ContinuousMap.tendsto_iff_tendstoUniformly.mp
      ht.fst_nhds).tendsto_at _) hx

section
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
private def ev (hr : 0 < r) (J : E →L[ℝ] (C(B r,Plane) × C(B r,D))) (x : Plane) : E →L[ℝ] Plane :=
  ContinuousMap.evalCLM ℝ (pt hr x) ∘L fst ℝ C(B r,Plane) C(B r,D) ∘L J

private theorem ev_cont (hr : 0 < r) (J : E →L[ℝ] (C(B r,Plane) × C(B r,D)))
    (hj : ∀ e, J e ∈ jets hr) (hb : ∀ e, ‖(J e).2‖ ≤ ‖e‖) : ContinuousOn (ev hr J) (ball 0 r) := by
  apply LipschitzOnWith.continuousOn (K := 1)
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  rw [dist_eq_norm,dist_eq_norm,NNReal.coe_one,one_mul]
  apply opNorm_le_bound _ (norm_nonneg _)
  intro p
  rw [mul_comm]
  exact (convex_ball (0 : Plane) r).norm_image_sub_le_of_norm_fderiv_le
    (f := fun z ↦ (J p).1 (pt hr z)) (fun z hz ↦ (hj p z hz).differentiableAt)
    (fun z hz ↦ by rw [(hj p z hz).fderiv]; exact
      ((J p).2.norm_coe_le_norm _).trans (hb p)) hy hx


private theorem smooth_ev (hr : 0 < r) (J : E →L[ℝ] (C(B r,Plane) × C(B r,D)))
    (hj : ∀ e, J e ∈ jets hr) (hb : ∀ e, ‖(J e).2‖ ≤ ‖e‖) :
    ContDiffOn ℝ 1 (fun z : E × Plane ↦ ev hr J z.2 z.1)
      (univ ×ˢ ball (0 : Plane) r) := by
  let V := (univ : Set (E)) ×ˢ ball (0 : Plane) r
  have ho : IsOpen V := isOpen_univ.prod isOpen_ball
  let L := fun (_ : E) (x : Plane) ↦ ev hr J x
  let M := fun (p : E) (x : Plane) ↦ (J p).2 (pt hr x)
  have hl (z : E × Plane) (hz : z ∈ V) : ContinuousAt (Function.uncurry L) z :=
    ((ev_cont hr J hj hb).continuousAt (isOpen_ball.mem_nhds hz.2)).comp continuousAt_snd
  have hm (z : E × Plane) (hz : z ∈ V) : ContinuousAt (Function.uncurry M) z := by
    have hp : ContinuousAt (pt hr) z.2 := by
      apply Topology.IsInducing.subtypeVal.continuousAt_iff.mpr
      apply continuousAt_id.congr
      filter_upwards [isOpen_ball.mem_nhds hz.2] with y hy
      exact (pt_eq hr (ball_subset_closedBall hy)).symm
    exact (J.continuous.comp continuous_fst).snd.continuousAt.eval
      (hp.comp continuousAt_snd)
  let H := fun z : E × Plane ↦ ev hr J z.2 z.1
  have hd (z : E × Plane) (hz : z ∈ V) :
      HasFDerivAt H ((L z.1 z.2).coprod (M z.1 z.2)) z :=
    (hasStrictFDerivAt_uncurry_coprod (f := fun p x ↦ ev hr J x p) (f₁ := L) (f₂ := M)
      (.of_forall fun v ↦ (ev hr J v.2).hasFDerivAt)
      (eventually_of_mem (ho.mem_nhds hz) fun v hv ↦ hj v.1 v.2 hv.2)
      (hl z hz) (hm z hz)).hasFDerivAt
  refine (contDiffOn_succ_iff_fderiv_of_isOpen (n := 0) ho).mpr
    ⟨fun z hz ↦ (hd z hz).differentiableAt.differentiableWithinAt, by simp,
      contDiffOn_zero.mpr ?_⟩
  apply ContinuousOn.congr (f := fun z ↦ (L z.1 z.2).coprod (M z.1 z.2))
  · intro z hz
    exact (((hl z hz).clm_comp (continuousAt_const (y := fst ℝ (E) Plane))).add
      ((hm z hz).clm_comp (continuousAt_const (y := snd ℝ (E) Plane)))).continuousWithinAt
  · exact fun z hz ↦ (hd z hz).fderiv

end

/- Adapted from Saddle.OrbitEquation and StableSequences. The parameter E is
the Banach space of perturbations of the map in the C¹ norm. -/
section
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
local notation "P" => ℝ × ℝ
local notation "K" => OnePoint ℕ
local notation "X" => C(K,P)
local notation "A" => E × ℝ
local notation "U" => (E × ℝ) × X
variable {R : E → (ℝ × ℝ) → ℝ × ℝ}

private def insertParam : (E × X) →L[ℝ] C(K,E × P) where
  toFun v := ⟨fun n ↦ (v.1,v.2 n),by fun_prop⟩
  map_add' a b := by ext n <;> rfl
  map_smul' c a := by ext n <;> rfl
  cont := ContinuousMap.continuous_of_continuous_uncurry _ (by
    change Continuous (fun p : (E × X) × K ↦ (p.1.1,p.1.2 p.2))
    fun_prop)

private theorem insertParam_apply (v : E × X) (n : K) :
    insertParam v n = (v.1,v.2 n) := rfl
private def stepOp (b : ℝ) (R : E → P → P) (u : U) : X :=
  update b (u.1.2, ContinuousMap.mkD (fun i ↦ R u.1.1 (u.2 i)) 0, u.2)

private theorem eval_maps (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ContDiffAt ℝ 1 (fun u : E × X ↦
      ContinuousMap.mkD (fun i ↦ R u.1 (u.2 i)) (0 : X)) 0 ∧
    ∀ᶠ u : E × X in 𝓝 0,
      ∀ i : K, ContinuousMap.mkD (fun i ↦ R u.1 (u.2 i)) (0 : X) i = R u.1 (u.2 i) := by
  obtain ⟨W,hW,ho,h0⟩ := _root_.mem_nhds_iff.mp (hR.eventually (by simp))
  have hs : ContDiffOn ℝ 1 (Function.uncurry R) W :=
    fun x hx ↦ (show ContDiffAt ℝ 1 (Function.uncurry R) x from hW hx).contDiffWithinAt
  have hw (i : K) : insertParam 0 i ∈ W := by rw [map_zero]; exact h0
  constructor
  · have h := (ContinuousMap.contDiffAt_mkD_comp 1 ho hs hw (0 : X)).comp
      (0 : E × X) (insertParam (E := E)).contDiff.contDiffAt
    simpa only [Function.comp_def,insertParam_apply,Function.uncurry_apply_pair] using! h
  · have hh := (insertParam (E := E)).continuous.continuousAt.eventually
      (ContinuousMap.eventually_mapsTo isCompact_univ ho (fun t _ ↦ hw t))
    filter_upwards [hh] with u hu i
    have hc : Continuous (fun i ↦ R u.1 (u.2 i)) := by
      simpa only [Function.comp_def,insertParam_apply,Function.uncurry_apply_pair] using
        hs.continuousOn.comp_continuous (insertParam u).continuous (fun i ↦ hu (mem_univ i))
    rw [ContinuousMap.mkD_apply_of_continuous hc]

private theorem step_smooth (b : ℝ) (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ContDiffAt ℝ 1 (stepOp b R) 0 := by
  have ht : ContDiffAt ℝ 1 (fun u : U ↦ (u.1.1,u.2)) 0 :=
    (contDiffAt_fst.fst).prodMk contDiffAt_snd
  have hc := (eval_maps hR).1.comp (0 : U) ht
  exact (update b).contDiff.contDiffAt.comp _ (contDiffAt_fst.snd.prodMk
    (hc.prodMk contDiffAt_snd))

private theorem step_pointwise (b : ℝ) (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ∀ᶠ u : U in 𝓝 0,
      (stepOp b R u (0 : ℕ)).1 = u.1.2 ∧
      (∀ n : ℕ, (stepOp b R u (n+1 : ℕ)).1 = (R u.1.1 (u.2 n)).1) ∧
      (∀ n : ℕ, (stepOp b R u n).2 =
        (u.2 n).2 + b⁻¹ * ((u.2 (n+1 : ℕ)).2 - (R u.1.1 (u.2 n)).2)) := by
  have h : Tendsto (fun u : U ↦ (u.1.1,u.2)) (𝓝 0) (𝓝 0) :=
    continuousAt_fst.fst.tendsto.prodMk_nhds continuousAt_snd.tendsto
  filter_upwards [h.eventually (eval_maps hR).2] with u hu
  refine ⟨update_fst_zero ..,fun n ↦ ?_,fun n ↦ ?_⟩
  · unfold stepOp
    rw [update_fst_succ,hu]
  · unfold stepOp
    rw [update_snd,hu]

private theorem step_fixed_iff {b : ℝ} (hb : b ≠ 0)
    (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ∀ᶠ u : U in 𝓝 0, stepOp b R u = u.2 ↔
      (u.2 (0 : ℕ)).1 = u.1.2 ∧ ∀ n : ℕ, u.2 (n+1 : ℕ) = R u.1.1 (u.2 n) := by
  filter_upwards [step_pointwise b hR] with u hu
  obtain ⟨h0,h1,h2⟩ := hu
  constructor
  · intro h
    rw [h] at h0 h1 h2
    refine ⟨h0,fun n ↦ Prod.ext (h1 n) ?_⟩
    have ht := h2 n
    exact sub_eq_zero.mp ((mul_eq_zero.mp
      (add_left_cancel (ht.symm.trans (add_zero _).symm))).resolve_left
      (inv_ne_zero hb))
  · rintro ⟨h,hh⟩
    refine ext_nat fun n ↦ Prod.ext ?_ ?_
    · cases n with
      | zero => exact h0.trans h.symm
      | succ n => exact (h1 n).trans (congrArg Prod.fst (hh n).symm)
    · rw [h2,hh n,sub_self,mul_zero,add_zero]

variable [CompleteSpace E]
private theorem continuePoint (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : R 0 0 = 0) (hd : DiagonalSaddle (R 0)) :
    ∃ c : E → P, c 0 = 0 ∧ ContDiffAt ℝ 1 c 0 ∧
      ∀ᶠ v : E × P in 𝓝 0, R v.1 v.2 = v.2 ↔ c v.1 = v.2 := by
  refine hR.exists_contDiffAt_and_eventually_apply_eq_iff one_ne_zero h0 ?_
  obtain ⟨a,b,_,ha,hb,h⟩ := hd
  let Lin := ContinuousLinearMap.id ℝ P -
    fderiv ℝ (Function.uncurry R) 0 ∘L ContinuousLinearMap.inr ℝ E P
  have hD : HasFDerivAt (R 0)
      (fderiv ℝ (Function.uncurry R) 0 ∘L ContinuousLinearMap.inr ℝ E P) 0 := by
    have h' : HasFDerivAt (ContinuousLinearMap.inr ℝ E P)
        (ContinuousLinearMap.inr ℝ E P) 0 := ContinuousLinearMap.hasFDerivAt _
    exact (hR.differentiableAt one_ne_zero).hasFDerivAt.comp
      (f := (ContinuousLinearMap.inr ℝ E P)) (0 : P) h'
  have hi : Function.Injective Lin := by
    intro x y he
    have hh : (x-y) - fderiv ℝ (R 0) 0 (x-y) = 0 := by
      rw [hD.fderiv]
      change Lin (x-y) = 0
      rw [map_sub,he,sub_self]
    rw [h] at hh
    have heq := sub_eq_zero.mp hh
    have ha' : 1 - a ≠ 0 := sub_ne_zero.mpr (ne_of_gt ((le_abs_self _).trans_lt ha))
    have hb' : 1 - b ≠ 0 := by
      intro he'
      rw [← sub_eq_zero.mp he',abs_one] at hb
      exact lt_irrefl _ hb
    apply sub_eq_zero.mp
    apply Prod.ext
    · apply mul_left_cancel₀ ha'
      rw [Prod.fst_zero,mul_zero,sub_mul,one_mul]
      exact sub_eq_zero.mpr (congrArg Prod.fst heq)
    · apply mul_left_cancel₀ hb'
      rw [Prod.snd_zero,mul_zero,sub_mul,one_mul]
      exact sub_eq_zero.mpr (congrArg Prod.snd heq)
  exact ContinuousLinearMap.isInvertible_iff_bijective.mpr
    ⟨hi,(LinearMap.injective_iff_surjective (f := Lin.toLinearMap)).mp hi⟩

omit [CompleteSpace E] in
private theorem step_partial_norm {a b : ℝ} (ha : |a| < 1) (hb : 1 < |b|)
    (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (hd : ∀ v : P, fderiv ℝ (R 0) 0 v = (a*v.1,b*v.2)) :
    ‖fderiv ℝ (stepOp b R) 0 ∘L inr ℝ A X‖ < 1 := by
  let T : ℝ → P → P := fun _ ↦ R 0
  have ht : ContDiffAt ℝ 1 (Function.uncurry T) 0 :=
    hR.comp (f := fun z : ℝ × P ↦ ((0 : E),z.2)) (0 : ℝ × P)
      (contDiffAt_const.prodMk contDiffAt_snd)
  have h₁ := ((step_smooth b hR).differentiableAt one_ne_zero).hasFDerivAt.comp
    (0 : X) (inr ℝ A X).hasFDerivAt
  have h₂ := ((operator_smooth b ht).differentiableAt one_ne_zero).hasFDerivAt.comp
    (0 : X) (inr ℝ P X).hasFDerivAt
  rw [h₁.unique h₂]
  exact operator_partial_norm ha hb ht hd

private theorem isolate (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : ∀ᶠ s in 𝓝 0, R s 0 = 0) (hd : DiagonalSaddle (R 0)) :
    ∀ᶠ v : E × P in 𝓝 0, R v.1 v.2 = v.2 → v.2 = 0 := by
  obtain ⟨c,_,_,hs⟩ := continuePoint hR h0.self_of_nhds hd
  have h : Tendsto (fun v : E × P ↦ (v.1,(0 : P))) (𝓝 0) (𝓝 0) :=
    continuousAt_fst.tendsto.prodMk_nhds tendsto_const_nhds
  filter_upwards [hs,h.eventually hs,continuousAt_fst.eventually h0] with v hv hw ht hr
  exact (hv.mp hr).symm.trans (hw.mp ht)

private theorem solveSeq (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : ∀ᶠ s in 𝓝 0, R s 0 = 0) (hd : DiagonalSaddle (R 0)) :
    ∃ W : A → X, W 0 = 0 ∧ ContDiffAt ℝ 1 W 0 ∧
      (∀ᶠ v : U in 𝓝 0, W v.1 = v.2 ↔
        (v.2 (0 : ℕ)).1 = v.1.2 ∧ ∀ n : ℕ, v.2 (n+1 : ℕ) = R v.1.1 (v.2 n)) ∧
      ∀ᶠ u : A in 𝓝 0, (W u (0 : ℕ)).1 = u.2 ∧
        (∀ n : ℕ, W u (n+1 : ℕ) = R u.1 (W u n)) ∧ W u OnePoint.infty = 0 := by
  have hi := isolate hR h0 hd
  obtain ⟨a,b,_,ha,hb,hd⟩ := hd
  have hf := step_fixed_iff (abs_pos.mp (zero_lt_one.trans hb)) hR
  have he : stepOp b R 0 = 0 := hf.self_of_nhds.mpr
    ⟨rfl,fun _ ↦ h0.self_of_nhds.symm⟩
  obtain ⟨W,hW,hc,hf'⟩ :=
    (step_smooth b hR).exists_contDiffAt_and_eventually_apply_eq_iff_of_norm_lt_one
      one_ne_zero he (step_partial_norm ha hb hR hd)
  change W 0 = 0 at hW
  change ContDiffAt ℝ 1 W 0 at hc
  have hu := (hf'.and hf).mono fun _ h ↦ h.1.symm.trans h.2
  refine ⟨W,hW,hc,hu,?_⟩
  have ht : Tendsto (fun u : A ↦ (u,W u)) (𝓝 0) (𝓝 0) := by
    simpa only [id_eq,hW,Prod.mk_zero_zero] using (tendsto_id (x := 𝓝 (0 : A))).prodMk_nhds
      hc.continuousAt.tendsto
  have hl : Tendsto (fun u : A ↦ (u.1,W u OnePoint.infty)) (𝓝 0) (𝓝 0) := by
    have hw := (ContinuousMap.evalCLM ℝ (M := P) (OnePoint.infty : K)).continuous.continuousAt.comp
      hc.continuousAt
    simpa only [Function.comp_def,hW,map_zero,Prod.fst_zero,Prod.mk_zero_zero] using!
      (continuousAt_fst.prodMk hw).tendsto
  filter_upwards [ht.eventually hu,hl.eventually hi,hl.eventually (hR.eventually (by simp))]
    with u hstep his hsu
  obtain ⟨hs,hr⟩ := hstep.mp rfl
  refine ⟨hs,hr,his ?_⟩
  have ht' := converges (W u)
  have hnext := ht'.comp (tendsto_add_atTop_nat 1)
  apply tendsto_nhds_unique _ hnext
  exact (hsu.continuousAt.tendsto.comp
    ((tendsto_const_nhds (x := u.1)).prodMk_nhds ht')).congr (fun n ↦ (hr n).symm)

private theorem limit_iterates {x : X} {F : P → P} {y : P}
    (hx : x (0 : ℕ) = y) (hr : ∀ n : ℕ, x (n+1 : ℕ) = F (x n))
    (hl : x OnePoint.infty = 0) :
    (∀ n : ℕ, F^[n] y = x n) ∧ Tendsto (fun n : ℕ ↦ F^[n] y) atTop (𝓝 0) := by
  have hi (n : ℕ) : F^[n] y = x n := by
    induction n with
    | zero => exact hx.symm
    | succ n ih => rw [Function.iterate_succ_apply',ih,hr]
  refine ⟨hi,?_⟩
  rw [← hl]
  exact (converges x).congr fun n ↦ (hi n).symm


private theorem smallGraph (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : ∀ᶠ s in 𝓝 0, R s 0 = 0) (hd : DiagonalSaddle (R 0))
    {d : ℝ} (hd' : 0 < d) :
    ∃ t : ℝ, 0 < t ∧ t < d ∧ ∃ w : A → ℝ, ContDiffAt ℝ 1 w 0 ∧
      ∀ᶠ v : E × P in 𝓝 0, ∀ H : P → P, EqOn H (R v.1) (closedBall 0 d) →
        (v.2 ∈ trappedStable H t ↔ v.2.2 = w (v.1,v.2.1)) := by
  obtain ⟨W,hW,hc,hu,hs⟩ := solveSeq hR h0 hd
  let w : A → ℝ := fun u ↦ (W u (0 : ℕ)).2
  have ht := (ContinuousMap.evalCLM ℝ (M := P) (↑(0 : ℕ) : K)).contDiff.contDiffAt.comp
    (0 : A) hc
  obtain ⟨δ,hδ,huni⟩ := Metric.eventually_nhds_iff_ball.mp hu
  obtain ⟨t,ht0,htd⟩ := exists_between (lt_min hδ hd')
  refine ⟨t,ht0,(lt_min_iff.mp htd).2,w,ht.snd,?_⟩
  have hl : Tendsto (fun v : E × P ↦ (v.1,v.2.1)) (𝓝 0) (𝓝 0) :=
    continuousAt_fst.tendsto.prodMk_nhds continuousAt_snd.fst.tendsto
  have hw : Tendsto W (𝓝 0) (𝓝 0) := hW ▸ hc.continuousAt.tendsto
  filter_upwards [hl.eventually hs,hl.eventually (ball_mem_nhds 0 hδ),
    (hw.comp hl).eventually (ball_mem_nhds 0 ht0)] with v hvs hv hvw H heq
  let u := (v.1,v.2.1)
  have he (x : P) (hx : ‖x‖ ≤ t) : H x = R v.1 x :=
    heq (mem_closedBall_zero_iff.mpr (hx.trans (lt_min_iff.mp htd).2.le))
  constructor
  · intro hy
    let x := OnePoint.continuousMapMkNat (fun n : ℕ ↦ H^[n] v.2) 0 hy.2
    have hx : ‖x‖ ≤ t := norm_le_of_nat ht0.le hy.1
    have hb : (u,x) ∈ ball (0 : U) δ := by
      rw [mem_ball_zero_iff,Prod.norm_def]
      exact max_lt (mem_ball_zero_iff.mp hv) (hx.trans_lt (lt_min_iff.mp htd).1)
    have hh : W u = x := (huni _ hb).mpr
      ⟨rfl,fun n ↦ (Function.iterate_succ_apply' H n v.2).trans (he _ (hy.1 n))⟩
    change _ = (W u (0 : ℕ)).2
    rw [hh]
    rfl
  · intro hy
    have hx : W u (0 : ℕ) = v.2 := Prod.ext hvs.1 hy.symm
    have hb (n : ℕ) : ‖W u n‖ ≤ t :=
      ((W u).norm_coe_le_norm _).trans (mem_ball_zero_iff.mp hvw).le
    obtain ⟨hi,ht'⟩ := limit_iterates (F := H) hx
      (fun n ↦ (hvs.2.1 n).trans (he _ (hb n)).symm) hvs.2.2
    exact ⟨fun n ↦ by rw [hi]; exact hb n,ht'⟩

omit [CompleteSpace E] [NormedSpace ℝ E] in
private theorem uniformSlice {Y : Type} [MetricSpace Y] (f : E × ℝ → Y)
    (h : ∀ x ∈ Icc (-r) r, ContinuousAt f (0,x))
    {p : ℕ → E} (hp : Tendsto p atTop (𝓝 0)) :
    TendstoUniformlyOn (fun n x ↦ f (p n,x)) (fun x ↦ f (0,x)) atTop (Ioo (-r) r) := by
  refine Metric.tendstoUniformlyOn_iff.mpr fun ε he ↦ ?_
  let s := {z : E × ℝ | dist (f (0,z.2)) (f z) < ε}
  have hs : ({0} : Set E) ×ˢ Icc (-r) r ⊆ interior s := by
    rintro ⟨e,x⟩ ⟨(rfl : e = 0),hx⟩
    apply mem_interior_iff_mem_nhds.mpr
    have hc : ContinuousAt (fun z : E × ℝ ↦ dist (f (0,z.2)) (f z)) (0,x) :=
      ((h x hx).comp (f := fun z : E × ℝ ↦ ((0 : E),z.2))
        (continuousAt_const.prodMk continuousAt_snd)).dist (h x hx)
    exact hc.eventually (gt_mem_nhds (by simpa using he))
  obtain ⟨u,v,hu,_,hu0,hv,hsub⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_Icc isOpen_interior hs
  filter_upwards [hp.eventually (hu.mem_nhds (hu0 (mem_singleton _)))] with n hn x hx
  exact interior_subset (hsub (show (p n,x) ∈ u ×ˢ v from ⟨hn,hv (Ioo_subset_Icc_self hx)⟩))

private theorem graphFamily (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : ∀ᶠ s in 𝓝 0, R s 0 = 0) (hd : DiagonalSaddle (R 0))
    {d : ℝ} (hd' : 0 < d) {p : ℕ → E} (hp : Tendsto p atTop (𝓝 0))
    {F : Plane → Plane} {G : ℕ → Plane → Plane}
    (hf : EqOn F (R 0) (closedBall 0 d))
    (hg : ∀ n, EqOn (G n) (R (p n)) (closedBall 0 d)) :
    ∃ t r : ℝ, 0 < r ∧ r < t ∧ ∃ (a : ℕ → ℝ → ℝ) (b : ℝ → ℝ),
      ContDiffOn ℝ 1 b (Ioo (-r) r) ∧ (∀ n : ℕ, ContDiffOn ℝ 1 (a n) (Ioo (-r) r)) ∧
      TendstoUniformlyOn a b atTop (Ioo (-r) r) ∧
      TendstoUniformlyOn (fun n ↦ fderiv ℝ (a n)) (fderiv ℝ b) atTop (Ioo (-r) r) ∧
      (∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable F t ↔ p.2 = b p.1)) ∧
      ∀ᶠ n in atTop, ∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable (G n) t ↔ p.2 = a n p.1) := by
  obtain ⟨t,ht,_,w,hw,hgph⟩ := smallGraph hR h0 hd hd'
  obtain ⟨δ,hδ,hs⟩ := Metric.eventually_nhds_iff_ball.mp (hw.eventually (by simp))
  obtain ⟨η,hη,hu⟩ := Metric.eventually_nhds_iff_ball.mp hgph
  obtain ⟨r,hr,hr'⟩ := exists_between (lt_min ht (lt_min hδ hη))
  obtain ⟨hrt,hrδ,hrη⟩ := (lt_min_iff.mp hr').imp_right lt_min_iff.mp
  let q := fun n ↦ if ‖p n‖ < r then p n else 0
  have hq (n) : ‖q n‖ < r := by unfold q; split <;> simp [*]
  have he : q =ᶠ[atTop] p := by
    filter_upwards [hp.eventually (ball_mem_nhds 0 hr)] with n hn
    exact ite_eq_left (mem_ball_zero_iff.mp hn)
  have hq' := hp.congr' he.symm
  have hw' (e : E) (he' : ‖e‖ < r) (x : ℝ) (hx : x ∈ Icc (-r) r) :
      ContDiffAt ℝ 1 w (e,x) := by
    apply hs
    rw [mem_ball_zero_iff,Prod.norm_def,Real.norm_eq_abs]
    exact max_lt (he'.trans hrδ) ((abs_le.mpr hx).trans_lt hrδ)
  have hz : ‖(0 : E)‖ < r := by simpa using hr
  have hslice (e : E) (he' : ‖e‖ < r) : ContDiffOn ℝ 1 (fun x ↦ w (e,x)) (Ioo (-r) r) :=
    fun x hx ↦ ((hw' e he' x (Ioo_subset_Icc_self hx)).comp x
      (contDiffAt_const.prodMk contDiffAt_id)).contDiffWithinAt
  let L := fun z : A ↦ fderiv ℝ w z ∘L inr ℝ E ℝ
  have hL (e : E) (he' : ‖e‖ < r) (x : ℝ) (hx : x ∈ Ioo (-r) r) :
      fderiv ℝ (fun y ↦ w (e,y)) x = L (e,x) :=
    (((hw' e he' x (Ioo_subset_Icc_self hx)).differentiableAt one_ne_zero).hasFDerivAt.comp
      x ((hasFDerivAt_const e x).prodMk (hasFDerivAt_id _))).fderiv
  have hgraph (e : E) (he' : ‖e‖ < r) (x : P) (hx : ‖x‖ < r) :=
    hu (e,x) (mem_ball_zero_iff.mpr (by
      rw [Prod.norm_def]; exact max_lt (he'.trans hrη) (hx.trans hrη)))
  refine ⟨t,r,hr,hrt,fun n x ↦ w (q n,x),fun x ↦ w (0,x),hslice 0 hz,
    fun n ↦ hslice _ (hq n),uniformSlice w (fun x hx ↦ (hw' 0 hz x hx).continuousAt) hq',
    ?_,fun x hx ↦ hgraph 0 hz x hx F hf,?_⟩
  · have htend := uniformSlice (r := r) L (fun x hx ↦
      ((hw' 0 hz x hx).continuousAt_fderiv one_ne_zero).clm_comp continuousAt_const) hq'
    refine Metric.tendstoUniformlyOn_iff.mpr fun ε hε ↦ ?_
    filter_upwards [Metric.tendstoUniformlyOn_iff.mp htend ε hε] with n hn x hx
    rw [hL 0 hz x hx,hL _ (hq n) x hx]
    exact hn x hx
  · filter_upwards [he] with n hn x hx
    apply hgraph _ (hq n) x hx
    rw [hn]
    exact hg n
end

private def toJet (hr : 0 < r) (H : Plane → Plane)
    (h : ∀ x ∈ closedBall (0 : Plane) r, ContDiffAt ℝ 1 H x) : jets hr := by
  let f : C(B r,Plane) := ⟨fun x ↦ H x,continuous_iff_continuousAt.mpr fun x ↦
    (h _ x.property).continuousAt.comp continuousAt_subtypeVal⟩
  let g : C(B r,D) := ⟨fun x ↦ fderiv ℝ H x,continuous_iff_continuousAt.mpr fun x ↦
    ((h _ x.property).continuousAt_fderiv one_ne_zero).comp continuousAt_subtypeVal⟩
  refine ⟨(f,g),?_⟩
  intro x hx
  change HasFDerivAt (fun y ↦ H (pt hr y)) (fderiv ℝ H (pt hr x)) x
  rw [pt_eq hr (ball_subset_closedBall hx)]
  have hd := (h x (ball_subset_closedBall hx)).differentiableAt one_ne_zero
  apply hd.hasFDerivAt.congr_of_eventuallyEq
  filter_upwards [isOpen_ball.mem_nhds hx] with y hy
  rw [pt_eq hr (ball_subset_closedBall hy)]

private theorem jet_limit (hr : 0 < r) (F : Plane → Plane) (G : ℕ → Plane → Plane)
    (hf : ∀ x ∈ closedBall (0 : Plane) r, ContDiffAt ℝ 1 F x)
    (hg : ∀ n, ∀ x ∈ closedBall (0 : Plane) r, ContDiffAt ℝ 1 (G n) x)
    (hc : TendstoUniformlyOn G F atTop (closedBall 0 r))
    (hc' : TendstoUniformlyOn (fun n ↦ fderiv ℝ (G n)) (fderiv ℝ F) atTop (closedBall 0 r)) :
    Tendsto (fun n ↦ toJet hr (G n) (hg n)) atTop (𝓝 (toJet hr F hf)) := by
  apply Topology.IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  apply Tendsto.prodMk_nhds
  · apply ContinuousMap.tendsto_iff_tendstoUniformly.mpr
    exact fun u hu ↦ (hc u hu).mono fun n hn x ↦ hn x x.property
  · apply ContinuousMap.tendsto_iff_tendstoUniformly.mpr
    exact fun u hu ↦ (hc' u hu).mono fun n hn x ↦ hn x x.property

private theorem perturbations {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (hr : 0 < r) (J : E →L[ℝ] (C(B r,Plane) × C(B r,D)))
    (hj : ∀ e, J e ∈ jets hr) (hb : ∀ e, ‖(J e).2‖ ≤ ‖e‖)
    (F : Plane → Plane) (G : ℕ → Plane → Plane) (hF : F 0 = 0) (hG : ∀ n, G n 0 = 0)
    (hd : DiagonalSaddle F) (hf : ContDiffAt ℝ 1 F 0)
    (p : ℕ → E) (hp : Tendsto p atTop (𝓝 0))
    (he : ∀ n, ∀ x ∈ closedBall (0 : Plane) r, ev hr J x (p n) = G n x - F x) :
    ∃ t r : ℝ, 0 < r ∧ r < t ∧ ∃ (a : ℕ → ℝ → ℝ) (b : ℝ → ℝ),
      ContDiffOn ℝ 1 b (Ioo (-r) r) ∧ (∀ n : ℕ, ContDiffOn ℝ 1 (a n) (Ioo (-r) r)) ∧
      TendstoUniformlyOn a b atTop (Ioo (-r) r) ∧
      TendstoUniformlyOn (fun n ↦ fderiv ℝ (a n)) (fderiv ℝ b) atTop (Ioo (-r) r) ∧
      (∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable F t ↔ p.2 = b p.1)) ∧
      ∀ᶠ n in atTop, ∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable (G n) t ↔ p.2 = a n p.1) := by
  let R := fun e x ↦ F x + ev hr J x e - ev hr J 0 e
  have hR : ContDiffAt ℝ 1 (Function.uncurry R) 0 := by
    have h := (smooth_ev hr J hj hb).contDiffAt
      ((isOpen_univ.prod isOpen_ball).mem_nhds
        (show (0 : E × Plane) ∈ univ ×ˢ ball (0 : Plane) r from
          ⟨mem_univ _,mem_ball_self hr⟩))
    exact ((hf.comp (0 : E × Plane) contDiffAt_snd).add h).sub
      ((ev hr J 0).contDiff.contDiffAt.comp _ contDiffAt_fst)
  have hzero : R 0 = F := by ext x <;> simp [R]
  have h0 : ∀ᶠ e in 𝓝 0, R e 0 = 0 := .of_forall fun e ↦ by simp [R,hF]
  refine graphFamily hR h0 (by rwa [hzero]) hr hp (by rw [hzero]; exact fun _ _ ↦ rfl) ?_
  intro n x hx
  simp only [R,he n x hx,he n 0 (mem_closedBall_self hr.le),hG,hF]
  abel
private theorem subLimit {E : Type} [NormedAddCommGroup E] {f : ℕ → E} {x : E}
    (h : Tendsto f atTop (𝓝 x)) : Tendsto (fun n ↦ f n - x) atTop (𝓝 0) := by
  simpa only [sub_self] using h.sub (tendsto_const_nhds (x := x))

/-- C¹ continuity of stable graphs for recentered planar saddles in a fixed eigenbasis.
The nearby derivatives need not be diagonal. Both squares use the product max norm.
The same statement applies to the inverse in coordinates with the two axes exchanged. -/
theorem stableGraphs
    (F : Plane → Plane) (G : ℕ → Plane → Plane) (hF : F 0 = 0) (hG : ∀ n : ℕ, G n 0 = 0)
    (hd : DiagonalSaddle F) (U : Set Plane) (hu : U ∈ 𝓝 0)
    (hf : ContDiffOn ℝ 1 F U) (hg : ∀ n : ℕ, ContDiffOn ℝ 1 (G n) U)
    (hc : TendstoUniformlyOn G F atTop U)
    (hc' : TendstoUniformlyOn (fun n ↦ fderiv ℝ (G n)) (fderiv ℝ F) atTop U) :
    ∃ R r : ℝ, 0 < r ∧ r < R ∧ ∃ (a : ℕ → ℝ → ℝ) (b : ℝ → ℝ),
      ContDiffOn ℝ 1 b (Ioo (-r) r) ∧ (∀ n : ℕ, ContDiffOn ℝ 1 (a n) (Ioo (-r) r)) ∧
      TendstoUniformlyOn a b atTop (Ioo (-r) r) ∧
      TendstoUniformlyOn (fun n ↦ fderiv ℝ (a n)) (fderiv ℝ b) atTop (Ioo (-r) r) ∧
      (∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable F R ↔ p.2 = b p.1)) ∧
      ∀ᶠ n in atTop, ∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable (G n) R ↔ p.2 = a n p.1) := by
  obtain ⟨r,hr,hsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (interior_mem_nhds.mpr hu)
  have h (x) (hx : x ∈ closedBall (0 : Plane) r) := mem_interior_iff_mem_nhds.mp (hsub hx)
  have h₁ := fun x hx ↦ hf.contDiffAt (h x hx)
  have h₂ := fun n x hx ↦ (hg n).contDiffAt (h x hx)
  have ht := jet_limit hr F G h₁ h₂ (hc.mono (hsub.trans interior_subset))
    (hc'.mono (hsub.trans interior_subset))
  let : CompleteSpace (jets hr) := jet_complete hr
  let : NormedSpace ℝ (jets hr) :=
    Submodule.normedSpace (𝕜 := ℝ) (R := ℝ) (E := C(B r,Plane) × C(B r,D)) (jets hr)
  let p := fun n ↦ toJet hr (G n) (h₂ n) - toJet hr F h₁
  have hp : Tendsto p atTop (𝓝 0) := by
    exact subLimit (E := jets hr) (f := fun n ↦ toJet hr (G n) (h₂ n)) (x := toJet hr F h₁) ht
  refine perturbations hr (jets hr).subtypeL (fun e ↦ e.property)
    (fun e ↦ _root_.norm_snd_le e.val) F G hF hG hd (hf.contDiffAt hu) p hp ?_
  intro n x hx
  change G n (pt hr x) - F (pt hr x) = _
  rw [pt_eq hr hx]

end GrassmannianYangyang.Provider
