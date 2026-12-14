-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/HittingCycle.lean (last changed 7f9e95840, sha256 4d5094ea413105ba5dcccc0c696c90a03e21eea01c408e974e48ea0142fbeba5).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.ReturnGerm
public import Mathlib.Analysis.Calculus.FDeriv.Add
public import Mathlib.Analysis.Calculus.FDeriv.Equiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic

/-! # Periods and derivatives for a cycle of a variable-time section -/

@[expose] public noncomputable section

open Set Filter Function
open scoped Topology

namespace GrassmannianEquidistribution.FlowCoordinates

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N}
  {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : E → E} {σ : E → N} {δ : E → ℝ} {n : ℕ} {x : E}

/-- Compose the actual positive leg times. The iterate need not be a
first return and its time need not be the primitive period. -/
theorem iterate_hitting (h : ∀ k < n, DifferentiableAt ℝ F (F^[k] x) ∧
    0 < δ (F^[k] x) ∧ ContinuousAt δ (F^[k] x) ∧
    ∀ᶠ y in 𝓝 (F^[k] x), σ (F y) = φ (δ y) (σ y)) :
    DifferentiableAt ℝ (F^[n]) x ∧ ∃ τ : E → ℝ, 0 ≤ τ x ∧ (0 < n → 0 < τ x) ∧
      ContinuousAt τ x ∧ ∀ᶠ y in 𝓝 x, σ (F^[n] y) = φ (τ y) (σ y) := by
  induction n with
  | zero => exact ⟨differentiableAt_id,fun _ ↦ 0,le_rfl,fun h ↦ False.elim (lt_irrefl _ h),
      continuousAt_const,Eventually.of_forall fun y ↦ by simp⟩
  | succ n ih =>
    obtain ⟨hd,τ,hτ,_,hc,hh⟩ := ih fun k hk ↦ h k (by omega)
    obtain ⟨hf,hp,ht,he⟩ := h n (by omega)
    rw [iterate_succ']
    have hpos := add_pos_of_pos_of_nonneg hp hτ
    refine ⟨hf.comp x hd,fun y ↦ δ (F^[n] y) + τ y,hpos.le,fun _ ↦ hpos,
      (ht.comp hd.continuousAt).add hc,?_⟩
    filter_upwards [hd.continuousAt.eventually he,hh] with y hy hy'
    rw [comp_apply,hy,hy',φ.map_add]

/-- Transport the derivative by the linear coordinate identification L.
The translation to the new centre has derivative the identity. -/
theorem centered_return (d : FlowCoordinates φ (σ x) B) (L : E ≃L[ℝ] B)
    (hs : ∀ a, d.slice a = σ (L.symm a + x)) (hn : 0 < n) (hx : F^[n] x = x)
    (h : ∀ k < n, DifferentiableAt ℝ F (F^[k] x) ∧
      0 < δ (F^[k] x) ∧ ContinuousAt δ (F^[k] x) ∧
      ∀ᶠ y in 𝓝 (F^[k] x), σ (F y) = φ (δ y) (σ y)) :
    ∃ T : ℝ, 0 < T ∧ φ T (σ x) = σ x ∧ DifferentiableAt ℝ (d.poincare T) 0 ∧
      (fderiv ℝ (d.poincare T) 0).toLinearMap =
        L.toLinearEquiv.conj (fderiv ℝ (F^[n]) x).toLinearMap := by
  obtain ⟨hd,τ,_,hp,hτ,he⟩ := iterate_hitting h
  have hT : φ (τ x) (σ x) = σ x := by rw [← he.self_of_nhds,hx]
  let P : B → E := fun y ↦ L.symm y + x
  have hp0 : P 0 = x := by simp [P]
  have hP : HasFDerivAt P L.symm.toContinuousLinearMap 0 := L.symm.hasFDerivAt.add_const x
  have hPt : Tendsto P (𝓝 0) (𝓝 x) := hp0 ▸ hP.continuousAt.tendsto
  let G : B → B := fun y ↦ L (F^[n] (P y) - x)
  have hh : DifferentiableAt ℝ (F^[n]) (P 0) := hp0.symm ▸ hd
  have hG := L.hasFDerivAt.comp 0 ((hh.hasFDerivAt.comp 0 hP).sub_const x)
  have hG0 : G 0 = 0 := by simp [G,hp0,hx]
  have hg : Tendsto G (𝓝 0) (𝓝 0) := by
    have hc : ContinuousAt G 0 := hG.continuousAt
    simpa only [hG0] using hc.tendsto
  have hr : G =ᶠ[𝓝 0] d.poincare (τ x) := by
    refine d.return_eq_of_hitting hT hg (hτ.tendsto.comp hPt) ?_
    filter_upwards [hPt.eventually he] with y hy
    rw [hs,hs]
    simp only [G,L.symm_apply_apply,sub_add_cancel,comp_apply]
    exact hy
  refine ⟨τ x,hp hn,hT,hG.differentiableAt.congr_of_eventuallyEq hr.symm,?_⟩
  rw [← hr.fderiv_eq,show fderiv ℝ G 0 = _ from hG.fderiv,hp0]
  rfl

end GrassmannianEquidistribution.FlowCoordinates
