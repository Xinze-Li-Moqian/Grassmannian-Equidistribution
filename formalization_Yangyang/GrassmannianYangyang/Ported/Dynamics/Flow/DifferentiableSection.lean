-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/DifferentiableSection.lean (last changed 7f9e95840, sha256 45093509d346c3e6966987da7da49fdcc589a04f1e079c15337bf63b38e3005d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.ReturnConjugacy
public import Mathlib.Geometry.Manifold.MFDeriv.FDeriv

/-! # Differentiability and linear equivalence of transverse coordinates

The inclusion j permits us to use an embedded phase space. A slice
needs a differentiable parametrization, and the projection along flow
lines must have a differentiable local extension to the ambient chart.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution.FlowCoordinates

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z] {j : N → Z}
  {e d : FlowCoordinates φ p B}

def Regular (e : FlowCoordinates φ p B) (I : ModelWithCorners ℝ E H) (j : N → Z) : Prop :=
  MDifferentiableAt 𝓘(ℝ,B) I (j ∘ e.slice) 0 ∧
  ∃ F : Z → B, MDifferentiableAt I 𝓘(ℝ,B) F (j p) ∧ e.project =ᶠ[𝓝 p] F ∘ j

theorem Regular.transition (he : e.Regular I j) (hd : d.Regular I j) :
    DifferentiableAt ℝ (e.transition d) 0 := by
  obtain ⟨F,hF,h⟩ := hd.2
  have hm := hF.comp_of_eq (0 : B) he.1 (by rw [Function.comp_apply,e.slice_zero])
  apply mdifferentiableAt_iff_differentiableAt.mp
  exact hm.congr_of_eventuallyEq (e.slice_tendsto.eventually h)

theorem Regular.transition_deriv (he : e.Regular I j) (hd : d.Regular I j) :
    Function.LeftInverse (fderiv ℝ (d.transition e) 0) (fderiv ℝ (e.transition d) 0) := by
  have h : d.transition e ∘ e.transition d =ᶠ[𝓝 0] id := e.transition_left d
  have hc := h.fderiv_eq (𝕜 := ℝ)
  have hh : DifferentiableAt ℝ (d.transition e) (e.transition d 0) := by
    rw [transition_zero]; exact hd.transition he
  rw [fderiv_comp _ hh (he.transition hd),transition_zero,fderiv_id] at hc
  exact fun y ↦ DFunLike.congr_fun hc y

theorem Regular.transition_equiv (he : e.Regular I j) (hd : d.Regular I j) :
    ∃ L : B ≃L[ℝ] B, ∀ v, L v = fderiv ℝ (e.transition d) 0 v := by
  let L := fderiv ℝ (e.transition d) 0
  let K := fderiv ℝ (d.transition e) 0
  let u : B ≃ₗ[ℝ] B :=
    { L.toLinearMap with
      invFun := K
      left_inv := he.transition_deriv hd
      right_inv := hd.transition_deriv he }
  exact ⟨⟨u,L.continuous,K.continuous⟩,fun _ ↦ rfl⟩

theorem Regular.deriv_commutes (he : e.Regular I j) (hd : d.Regular I j)
    {T : ℝ} (ht : φ T p = p)
    (h₁ : DifferentiableAt ℝ (e.poincare T) 0) (h₂ : DifferentiableAt ℝ (d.poincare T) 0)
    (v : B) :
    fderiv ℝ (e.transition d) 0 (fderiv ℝ (e.poincare T) 0 v) =
      fderiv ℝ (d.poincare T) 0 (fderiv ℝ (e.transition d) 0 v) := by
  have h : e.transition d ∘ e.poincare T =ᶠ[𝓝 0] d.poincare T ∘ e.transition d :=
    e.transition_commutes d ht
  have hc := h.fderiv_eq (𝕜 := ℝ)
  have ha : DifferentiableAt ℝ (e.transition d) (e.poincare T 0) := by
    rw [e.poincare_zero ht]; exact he.transition hd
  have hb : DifferentiableAt ℝ (d.poincare T) (e.transition d 0) := by
    rw [transition_zero]; exact h₂
  rw [fderiv_comp _ ha h₁,fderiv_comp _ hb (he.transition hd),e.poincare_zero ht,
    transition_zero] at hc
  exact DFunLike.congr_fun hc v

end GrassmannianEquidistribution.FlowCoordinates
