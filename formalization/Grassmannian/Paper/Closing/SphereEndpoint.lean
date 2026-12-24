module

public import Grassmannian.Paper.Closing.ConformalFlow
import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox
import Grassmannian.Paper.Preliminaries.RadialTransfer

/-! Restriction of the endpoint equation to a smooth chart of the unit sphere. -/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric Filter Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "TM" => TangentBundle IBm M
local notation "E" => ℝ × ℝ × ℝ
local notation "IE" => 𝓘(ℝ, E)

set_option maxHeartbeats 1200000 in
/-- A smooth ambient endpoint map that preserves unit rays near a return
can be used in the ray implicit-function theorem if its three parameter
derivatives are independent in the tangent bundle. -/
theorem conformal_move_of_ambient_endpoint
    (h : SmoothMetric B M) (d : h.Sphere)
    (p : E) (k : E → h.conformalClass) (τ : E → ℝ)
    (hk : Tendsto k (𝓝 p) (𝓝 ⟨h, h.mem_conformalClass_self⟩))
    (ht : ∀ᶠ q in 𝓝 p, 0 < τ q)
    (F : E × TM → TM)
    (hF : ContMDiffAt ((IE).prod (IBm).tangent) (IBm).tangent ∞ F (p, d.val))
    (h₀ : F (p, d.val) = d.val)
    (hF_eq : ∀ᶠ z : E × h.Sphere in 𝓝 (p, d),
      F (z.1, z.2.val) = (h.radialFlow (k z.1).val (τ z.1) z.2).val)
    (hrank : Function.Injective (mfderiv IE (IBm).tangent (fun q ↦ F (q, d.val)) p))
    (W : Set h.conformalClass) (hW : W ∈ 𝓝 ⟨h, h.mem_conformalClass_self⟩) :
    {z : h.Sphere | ∃ j ∈ W, z ∈ periodicRays h j.val} ∈ 𝓝 d := by
  obtain ⟨e, A₂, A₁, hs, hA₂, hread₂, hA₁, hread₁⟩ :=
    Surfaces.Dynamics.exists_smooth_surface_flowBox h d
  let A := fun w : TM ↦ (A₁ w, A₂ w)
  let S := fun y : E ↦ (e.toOpenPartialHomeomorph.symm y).val
  have hA : ContMDiffAt (IBm).tangent IE ∞ A d.val :=
    hA₁.self_of_nhds.prodMk_space hA₂.self_of_nhds
  have hread : ∀ᶠ z in 𝓝 d, A z.val = e.toOpenPartialHomeomorph z := by
    filter_upwards [hread₁, hread₂] with z hz₁ hz₂
    exact Prod.ext hz₁.symm hz₂.symm
  have hS₀ : S 0 = d.val := congrArg Subtype.val e.slice_zero
  have hS : ContMDiffAt IE (IBm).tangent ∞ S 0 := by
    let U := fun y : E ↦ metricSprayFlow h y.1 (e.slice y.2).val
    have hg : ContMDiffAt ((IR).prod (IBm).tangent) (IBm).tangent ∞
        (fun q : ℝ × TM ↦ metricSprayFlow h q.1 q.2) (0, d.val) := by
      have hg' := (smooth_metricSprayFlow (isSmoothMetricFamilyOn_const h univ)).contMDiffAt
        (x := ((0 : ℝ), (0 : ℝ), d.val))
      exact hg'.comp (0, d.val) (contMDiffAt_const.prodMk contMDiffAt_id)
    have hinput : ContMDiffAt IE ((IR).prod (IBm).tangent) ∞
        (fun y : E ↦ (y.1, (e.slice y.2).val)) 0 :=
      contDiff_fst.contMDiff.contMDiffAt.prodMk
        (hs.self_of_nhds.comp_of_eq contDiff_snd.contMDiff.contMDiffAt rfl)
    have hU : ContMDiffAt IE (IBm).tangent ∞ U 0 :=
      hg.comp_of_eq hinput (by simp)
    apply hU.congr_of_eventuallyEq
    filter_upwards [e.time] with y hy
    change (e.toOpenPartialHomeomorph.symm y).val = metricSprayFlow h y.1 (e.slice y.2).val
    exact congrArg Subtype.val hy
  let G := fun q : E ↦ A (F (q, d.val))
  let J := fun q : E ↦ F (q, d.val)
  have hJ : ContMDiffAt IE (IBm).tangent ∞ J p :=
    hF.comp p (contMDiffAt_id.prodMk contMDiffAt_const)
  have hG : ContDiffAt ℝ ∞ G p :=
    contMDiffAt_iff_contDiffAt.mp (hA.comp_of_eq hJ h₀)
  have hG₀ : G p = 0 := by
    change A (F (p, d.val)) = 0
    rw [h₀, hread.self_of_nhds, e.center_eq]
  let R := fun q : E ↦ h.radialFlow (k q).val (τ q) d
  have hR_eq : ∀ᶠ q in 𝓝 p, J q = (R q).val :=
    (tendsto_id.prodMk_nhds tendsto_const_nhds).eventually hF_eq
  have hR : Tendsto R (𝓝 p) (𝓝 d) := by
    rw [tendsto_subtype_rng]
    simpa only [J, h₀] using hJ.continuousAt.tendsto.congr' hR_eq
  have hleft : S ∘ G =ᶠ[𝓝 p] J := by
    filter_upwards [hR_eq, hR.eventually hread,
      hR.eventually (e.open_source.mem_nhds e.mem)] with q he hr hsrc
    change (e.toOpenPartialHomeomorph.symm (A (J q))).val = J q
    rw [he, hr, e.toOpenPartialHomeomorph.left_inv hsrc]
  have hG' : Function.Injective (fderiv ℝ G p) := by
    have hd : HasMFDerivAt IE IE G p (fderiv ℝ G p) :=
      (hG.differentiableAt (by simp)).hasFDerivAt.hasMFDerivAt
    have hm := mfderiv_comp p ((hG₀ ▸ hS).mdifferentiableAt (by simp))
      hd.mdifferentiableAt
    rw [hleft.mfderiv_eq, hd.mfderiv] at hm
    intro x y he
    apply hrank
    let C := tangentSpaceCast (IBm).tangent (J p) ((S ∘ G) p)
    apply C.injective
    calc
      C (mfderiv IE (IBm).tangent J p x) =
          mfderiv IE (IBm).tangent S (G p) (fderiv ℝ G p x) :=
        congrArg (fun f : E →L[ℝ] B × B ↦ f x) hm
      _ = mfderiv IE (IBm).tangent S (G p) (fderiv ℝ G p y) :=
        congrArg (fun w : E ↦ mfderiv IE (IBm).tangent S (G p) w) he
      _ = C (mfderiv IE (IBm).tangent J p y) :=
        congrArg (fun f : E →L[ℝ] B × B ↦ f y) hm.symm
  let D := fun q : E × E ↦ A (F (q.2, S q.1)) - q.1
  have hD : ContDiffAt ℝ ∞ D (0, p) := by
    apply contMDiffAt_iff_contDiffAt.mp
    have hDinput : ContMDiffAt 𝓘(ℝ, E × E) ((IE).prod (IBm).tangent) ∞
        (fun q : E × E ↦ (q.2, S q.1)) (0, p) :=
      contDiff_snd.contMDiff.contMDiffAt.prodMk
        (hS.comp_of_eq contDiff_fst.contMDiff.contMDiffAt rfl)
    have hDF := hF.comp_of_eq hDinput (congrArg (p, ·) hS₀)
    exact (hA.comp_of_eq hDF (by simpa only [Function.comp_apply, hS₀] using h₀)).sub
      contDiff_fst.contMDiff.contMDiffAt
  have hD' := (hD.of_le (show (1 : ℕ∞ω) ≤ ∞ from by simp)).hasStrictFDerivAt_fderiv one_ne_zero
  have hcomp : fderiv ℝ D (0, p) ∘L ContinuousLinearMap.inr ℝ E E = fderiv ℝ G p := by
    have hin : HasFDerivAt (fun q : E ↦ ((0 : E), q)) (ContinuousLinearMap.inr ℝ E E) p :=
      (hasFDerivAt_const (c := (0 : E)) p).prodMk (hasFDerivAt_id p)
    have h := hD'.hasFDerivAt.comp p hin
    have hfun : (D ∘ fun q : E ↦ ((0 : E), q)) = G := by
      funext q
      simp only [Function.comp_apply, D, hS₀, sub_zero, G]
    rw [← h.fderiv, hfun]
  have hinvert : (fderiv ℝ D (0, p) ∘L ContinuousLinearMap.inr ℝ E E).IsInvertible := by
    rw [hcomp]
    let L := (fderiv ℝ G p).toLinearMap.linearEquivOfInjective hG' rfl
    change ((L.toContinuousLinearEquiv : E ≃L[ℝ] E) : E →L[ℝ] E).IsInvertible
    exact ContinuousLinearMap.isInvertible_equiv
  refine conformal_move_of_endpoint_submersion h d e.toOpenPartialHomeomorph e.mem
    p k τ hk ht D (fderiv ℝ D (0, p)) (e.center_eq.symm ▸ hD')
    (e.center_eq.symm ▸ ?_) hinvert (e.center_eq.symm ▸ ?_) W hW
  · change A (F (p, S 0)) - 0 = 0
    rw [hS₀, sub_zero]
    exact hG₀
  have htgt : Tendsto e.toOpenPartialHomeomorph.symm (𝓝 (0 : E)) (𝓝 d) := by
    have hh := (e.toOpenPartialHomeomorph.symm.continuousAt e.target_zero).tendsto
    change Tendsto _ _ (𝓝 (e.slice 0)) at hh
    simpa only [e.slice_zero] using hh
  have hpair : Tendsto (fun z : E × E ↦ (z.2, e.toOpenPartialHomeomorph.symm z.1))
      (𝓝 (0, p)) (𝓝 (p, d)) :=
    continuous_snd.continuousAt.tendsto.prodMk_nhds (htgt.comp continuous_fst.continuousAt.tendsto)
  let R' := fun z : E × E ↦ h.radialFlow (k z.2).val (τ z.2) (e.toOpenPartialHomeomorph.symm z.1)
  have hR'_eq : ∀ᶠ z in 𝓝 (0, p), F (z.2, S z.1) = (R' z).val :=
    hpair.eventually hF_eq
  have hR' : Tendsto R' (𝓝 (0, p)) (𝓝 d) := by
    rw [tendsto_subtype_rng]
    have hfst : Tendsto (Prod.fst : E × E → E) (𝓝 (0, p)) (𝓝 0) :=
      continuous_fst.continuousAt.tendsto
    have hsnd : Tendsto (Prod.snd : E × E → E) (𝓝 (0, p)) (𝓝 p) :=
      continuous_snd.continuousAt.tendsto
    have hinput : Tendsto (fun q : E × E ↦ (q.2, S q.1)) (𝓝 (0, p)) (𝓝 (p, d.val)) := by
      simpa only [hS₀, Function.comp_apply] using hsnd.prodMk_nhds (hS.continuousAt.tendsto.comp hfst)
    simpa only [h₀] using (hF.continuousAt.tendsto.comp hinput).congr' hR'_eq
  filter_upwards [hR'_eq, hR'.eventually hread, hR'.eventually (e.open_source.mem_nhds e.mem)]
    with z hz hr hs'
  intro hzero
  have heq : e.toOpenPartialHomeomorph (R' z) = z.1 := by
    change A (F (z.2, S z.1)) - z.1 = 0 at hzero
    rw [hz, hr] at hzero
    exact sub_eq_zero.mp hzero
  have hclose : R' z = e.toOpenPartialHomeomorph.symm z.1 := by
    rw [← heq, e.toOpenPartialHomeomorph.left_inv hs']
  exact (h.radial_forward (k z.2).val (τ z.2) (e.toOpenPartialHomeomorph.symm z.1)).symm.trans
    (congrArg (h.radial (k z.2).val) hclose)

end Grassmannian
