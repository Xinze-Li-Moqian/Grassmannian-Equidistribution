module

public import Grassmannian.Dynamics.Flow.DifferentiableSection
import Mathlib.LinearAlgebra.Dual.Lemmas

/-! # Invariant covectors from a degenerate return

A fixed vector of the return derivative gives a fixed linear functional
on the transverse space. Pulling it back by the flow-box projection gives
a nonzero covector on the full phase space. It annihilates the velocity
and is fixed by the dual of the derivative of the given time map.
-/

@[expose] public noncomputable section

open Filter
open scoped Topology

namespace Grassmannian.FlowCoordinates

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [FiniteDimensional ℝ P]

/-- A nonzero element of the annihilator of the range of A − I is
a fixed point of the dual operator. -/
private theorem fixed_functional (A : P →L[ℝ] P) (hv : ∃ v, v ≠ 0 ∧ A v = v) :
    ∃ F : P →L[ℝ] ℝ, F ≠ 0 ∧ ∀ v, F (A v) = F v := by
  let D := A.toLinearMap - (LinearMap.id : P →ₗ[ℝ] P)
  have hproper : LinearMap.range D ≠ ⊤ := by
    intro h
    have hinj := LinearMap.injective_iff_surjective.mpr (LinearMap.range_eq_top.mp h)
    obtain ⟨v, hn, he⟩ := hv
    apply hn
    apply hinj
    rw [map_zero]
    exact sub_eq_zero.mpr he
  obtain ⟨f, hf, hn⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (mt Submodule.dualAnnihilator_eq_bot_iff.mp hproper)
  refine ⟨f.toContinuousLinearMap, ?_, fun v ↦ ?_⟩
  · intro h
    apply hn
    ext v
    exact DFunLike.congr_fun h v
  · have h := ((LinearMap.range D).mem_dualAnnihilator f).mp hf (D v) ⟨v, rfl⟩
    change f (A v - v) = 0 at h
    rw [map_sub, sub_eq_zero] at h
    exact h

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : ℝ} {X : E}

/-- Local coordinates a identify the derivative of the time map on the
full phase space. The return map is taken in the fixed transverse box e. -/
theorem invariant_covector (e : FlowCoordinates φ p P) (a : OpenPartialHomeomorph N E)
    (ha : p ∈ a.source) (hT : φ T p = p)
    (hp : DifferentiableAt ℝ (e.project ∘ a.symm) (a p))
    (hs : DifferentiableAt ℝ (a ∘ e.slice) 0)
    (ht : DifferentiableAt ℝ (fun y ↦ a (φ T (a.symm y))) (a p))
    (hx : HasDerivAt (fun t ↦ a (φ t p)) X 0)
    (hr : DifferentiableAt ℝ (e.poincare T) 0)
    (hv : ∃ v, v ≠ 0 ∧ fderiv ℝ (e.poincare T) 0 v = v) :
    ∃ ξ : E →L[ℝ] ℝ, ξ ≠ 0 ∧ ξ X = 0 ∧
      ∀ v, ξ (fderiv ℝ (fun y ↦ a (φ T (a.symm y))) (a p) v) = ξ v := by
  let Y := e.project ∘ a.symm
  let Z := (a : N → E) ∘ e.slice
  let G := fun y ↦ a (φ T (a.symm y))
  have hy : Y (a p) = 0 := by simp only [Y, Function.comp_apply, a.left_inv ha, e.project_center]
  have hz : Z 0 = a p := by simp [Z]
  have hg : G (a p) = a p := by rw [show G (a p) = a (φ T (a.symm (a p))) from rfl,
    a.left_inv ha, hT]
  have ha' : Tendsto a.symm (𝓝 (a p)) (𝓝 p) := by
    simpa only [a.left_inv ha] using (a.symm.continuousAt (a.map_source ha)).tendsto
  obtain ⟨F, hn, hf⟩ := fixed_functional _ hv
  let L := fderiv ℝ Y (a p)
  refine ⟨F.comp L, ?_, ?_, ?_⟩
  · have hid : Y ∘ Z =ᶠ[𝓝 0] id := by
      filter_upwards [e.slice_tendsto.eventually (a.open_source.eventually_mem ha),
        e.project_slice] with y hm hy'
      change e.project (a.symm (a (e.slice y))) = y
      rwa [a.left_inv hm]
    have he := hid.fderiv_eq (𝕜 := ℝ)
    rw [fderiv_comp _ (show DifferentiableAt ℝ Y (Z 0) by rwa [hz]) hs, hz, fderiv_id] at he
    intro h
    apply hn
    ext v
    have hv' : L (fderiv ℝ Z 0 v) = v := DFunLike.congr_fun he v
    exact (congrArg F hv'.symm).trans (DFunLike.congr_fun h (fderiv ℝ Z 0 v))
  · have hc : (fun t ↦ Y (a (φ t p))) =ᶠ[𝓝 0] fun _ ↦ e.project p := by
      have htime : Tendsto (fun t ↦ φ t p) (𝓝 0) (𝓝 p) := by
        have hc' : Continuous (fun t ↦ φ t p) := φ.continuous continuous_id continuous_const
        simpa only [φ.map_zero_apply] using hc'.tendsto (0 : ℝ)
      have hpair : Tendsto (fun t ↦ (t, p)) (𝓝 (0 : ℝ)) (𝓝 (0, p)) :=
        tendsto_id.prodMk_nhds tendsto_const_nhds
      filter_upwards [htime.eventually (a.open_source.eventually_mem ha),
        hpair.eventually e.project_shift] with t ht' he
      change e.project (a.symm (a (φ t p))) = _
      rw [a.left_inv ht']
      exact he
    have hd : DifferentiableAt ℝ Y (a (φ 0 p)) := by rw [φ.map_zero_apply]; exact hp
    have hh := ((hd.hasFDerivAt.comp_hasDerivAt 0 hx).congr_of_eventuallyEq hc.symm).unique
      (hasDerivAt_const _ _)
    rw [φ.map_zero_apply] at hh
    exact (congrArg F hh).trans (map_zero F)
  · have hc : Y ∘ G =ᶠ[𝓝 (a p)] e.poincare T ∘ Y := by
      have ht' : Tendsto (fun y ↦ φ T (a.symm y)) (𝓝 (a p)) (𝓝 p) := by
        simpa only [hT, Function.comp_def] using ((φ.continuous_toFun T).tendsto p).comp ha'
      filter_upwards [ht'.eventually (a.open_source.eventually_mem ha),
        ha'.eventually (e.project_remove e hT)] with y hm hr'
      change e.project (a.symm (a (φ T (a.symm y)))) = _
      rw [a.left_inv hm]
      exact hr'.symm
    have he := hc.fderiv_eq (𝕜 := ℝ)
    rw [fderiv_comp _ (show DifferentiableAt ℝ Y (G (a p)) by rwa [hg]) ht, hg,
      fderiv_comp _ (show DifferentiableAt ℝ (e.poincare T) (Y (a p)) by rwa [hy]) hp, hy] at he
    exact fun v ↦ (congrArg F (DFunLike.congr_fun he v)).trans (hf (L v))

end Grassmannian.FlowCoordinates
