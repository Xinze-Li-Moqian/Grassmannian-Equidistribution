module

public import Grassmannian.Dynamics.Planar.Nondegenerate
public import Grassmannian.Dynamics.StableManifold.Existence
public import Grassmannian.Dynamics.StableManifold.Variation
import TauCeti.Analysis.Calculus.ImplicitFunction.FixedPoint
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps

/-! # Continuation of a nondegenerate periodic return

The central section comes from a smooth flow box. We solve for a fixed
point of the projected time map on a nearby section, then subtract the
clock coordinate to recover the actual period. The inverse function
condition stays open along the continued orbit.
-/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace Grassmannian

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P

namespace EmbeddedFlow

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

/-- A flow box for the central flow supplies a common transverse disk.
Only germs of the ambient coordinate extensions enter the construction. -/
theorem section_of_flowCoordinates (F : EmbeddedFlow I j φ) {p : N}
    (e : FlowCoordinates (φ 0) p P) (A : Z → W)
    (ha : ContMDiffAt I 𝓘(ℝ,W) 1 A (j p))
    (he : e.toOpenPartialHomeomorph =ᶠ[𝓝 p] (A ∘ j))
    (hs : ContMDiffAt 𝓘(ℝ,P) I 1 (j ∘ e.slice) 0) :
    ∃ D : SectionFamily F, D.slice 0 0 = p := by
  let U := e.source ∩ {x | e.toOpenPartialHomeomorph x = A (j x)}
  have hu : U ∈ 𝓝 p := inter_mem (e.open_source.mem_nhds e.mem) he
  have hi : InjOn (A ∘ j) U := by
    intro x hx y hy h
    exact e.toOpenPartialHomeomorph.injOn hx.1 hy.1 (hx.2.trans (h.trans hy.2.symm))
  refine F.section_of_disk A ha hu hi (ContinuousLinearEquiv.refl ℝ W) ?_
    e.slice e.slice_zero hs ?_
  · have ht : Tendsto (fun t : ℝ ↦ (t,(0 : P))) (𝓝 0) (𝓝 0) :=
      tendsto_id.prodMk_nhds tendsto_const_nhds
    have hp : Tendsto (fun t : ℝ ↦ φ 0 t p) (𝓝 0) (𝓝 p) := by
      have hc : Continuous (fun t : ℝ ↦ φ 0 t p) := by fun_prop
      simpa only [Flow.map_zero_apply] using hc.tendsto 0
    have hd : HasDerivAt (fun t : ℝ ↦ (t,(0 : P))) (1,0) (0 : ℝ) :=
      (hasDerivAt_id' (0 : ℝ)).prodMk (hasDerivAt_const (0 : ℝ) (0 : P))
    apply hd.congr_of_eventuallyEq
    filter_upwards [ht.eventually e.time,
      ht (e.open_target.mem_nhds e.target_zero), hp.eventually he] with t ht' ht0 hp'
    change e.toOpenPartialHomeomorph.symm (t,0) = φ 0 t (e.slice 0) at ht'
    rw [e.slice_zero] at ht'
    exact hp'.symm.trans (by rw [← ht', e.toOpenPartialHomeomorph.right_inv ht0])
  · have ht : Tendsto (fun y : P ↦ ((0 : ℝ),y)) (𝓝 0) (𝓝 0) :=
      tendsto_const_nhds.prodMk_nhds tendsto_id
    have hA : A (j p) = 0 := he.self_of_nhds.symm.trans e.center_eq
    filter_upwards [ht (e.open_target.mem_nhds e.target_zero),
      e.slice_tendsto.eventually he] with y hy hy'
    rw [hA, zero_add]
    exact hy'.symm.trans (e.toOpenPartialHomeomorph.right_inv hy)

namespace SectionFamily

variable {F : EmbeddedFlow I j φ} {D : SectionFamily F}

/-- Continue a specified positive return. The period can be a multiple
of the prime period. The only spectral condition concerns this return. -/
theorem continue_nondegenerate {t : ℝ} (ht : 0 < t)
    (h0 : φ 0 t (D.slice 0 0) = D.slice 0 0)
    (hd : ¬ Planar.Multiplier
      (fderiv ℝ (D.returns (fun _ ↦ t) 0) 0).toLinearMap 1) :
    ∃ (C : SectionFamily F) (T : ℝ → ℝ), C.slice 0 0 = D.slice 0 0 ∧ T 0 = t ∧
      C.Periodic T ∧ ∀ᶠ s in 𝓝 0,
        ¬ Planar.Multiplier (fderiv ℝ (C.returns T s) 0).toLinearMap 1 := by
  let R := D.returns (fun _ ↦ t)
  have hr : R 0 0 = 0 := by
    change (D.coords 0 (φ 0 t (D.slice 0 0))).2 = 0
    rw [h0, D.coords_center]
    rfl
  have hs : ContDiffAt ℝ 1 (Function.uncurry R) 0 := D.smooth_returns contDiffAt_const h0
  have hD : HasFDerivAt (R 0)
      (fderiv ℝ (Function.uncurry R) 0 ∘L ContinuousLinearMap.inr ℝ ℝ P) 0 :=
    (hs.differentiableAt one_ne_zero).hasFDerivAt.comp
      (f := ContinuousLinearMap.inr ℝ ℝ P) (0 : P) (ContinuousLinearMap.hasFDerivAt _)
  have hi := (Planar.no_one_iff_invertible (fderiv ℝ (R 0) 0)).mp hd
  rw [hD.fderiv] at hi
  obtain ⟨c, hc0, hc, hg⟩ :=
    hs.exists_contDiffAt_and_eventually_apply_eq_iff one_ne_zero hr hi
  change c 0 = 0 at hc0
  let C := D.change (ContinuousLinearEquiv.refl ℝ P) c hc hc0
  have he (s : ℝ) : C.slice s 0 = D.slice s (c s) := D.change_center _ _ _ _ s
  have he0 : C.slice 0 0 = D.slice 0 0 := by rw [he, hc0]
  let q := fun s ↦ φ s t (D.slice s (c s))
  let T := fun s ↦ t - (D.coords s (q s)).1
  have hq : q 0 = D.slice 0 0 := by simp [q, hc0, h0]
  have ht0 : T 0 = t := by simp [T, hq, D.coords_center]
  have h1 : ContDiffAt ℝ 1 (fun s ↦ (s,c s)) 0 := contDiffAt_id.prodMk hc
  have h2 : ContMDiffAt 𝓘(ℝ) I 1 (j ∘ q) 0 := by
    refine F.smooth_comp (x := fun s ↦ D.slice s (c s)) contMDiffAt_id contMDiffAt_const ?_
    exact D.smooth_slice.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr h1) (by simp [hc0])
  have h3 := D.smooth_read.comp_of_eq (contMDiffAt_id.prodMk h2) (by simp [hq])
  have h4 : ContDiffAt ℝ 1 T 0 :=
    contDiffAt_const.sub (contMDiffAt_iff_contDiffAt.mp h3).fst
  have hp : C.Periodic T := by
    refine ⟨h4, by rwa [ht0], ?_⟩
    have ht' := h1.continuousAt.tendsto
    simp only [hc0, Prod.mk_zero_zero] at ht'
    have htq : Tendsto q (𝓝 0) (𝓝 (D.slice 0 0)) := by
      rw [← hq]
      exact F.embedding.tendsto_nhds_iff.mpr h2.continuousAt.tendsto
    filter_upwards [ht'.eventually hg, (tendsto_id.prodMk_nhds htq).eventually D.decode]
      with s hs' hdec
    have hy : (D.coords s (q s)).2 = c s := hs'.mpr rfl
    change φ s (D.coords s (q s)).1 (D.slice s (D.coords s (q s)).2) = q s at hdec
    rw [hy] at hdec
    rw [he, show T s = -(D.coords s (q s)).1 + t from by unfold T; ring, (φ s).map_add]
    change φ s _ (q s) = _
    refine (congrArg (φ s (-(D.coords s (q s)).1)) hdec.symm).trans ?_
    rw [← (φ s).map_add, neg_add_cancel, Flow.map_zero_apply]
  refine ⟨C, T, he0, ht0, hp, ?_⟩
  have heq : C.returns T 0 = R 0 := by
    funext y
    unfold R returns
    rw [ht0]
    simp [C, coords, change, hc0]
  have hinv : (ContinuousLinearMap.id ℝ P - fderiv ℝ (C.returns T 0) 0).IsInvertible := by
    rw [heq, hD.fderiv]
    exact hi
  have hv := (tendsto_const_nhds (x := ContinuousLinearMap.id ℝ P)).sub hp.tendsto_derivative
  filter_upwards [hv.eventually hinv.eventually_nhds] with s hs'
  exact (Planar.no_one_iff_invertible _).mpr hs'

end SectionFamily
end EmbeddedFlow
end Grassmannian
