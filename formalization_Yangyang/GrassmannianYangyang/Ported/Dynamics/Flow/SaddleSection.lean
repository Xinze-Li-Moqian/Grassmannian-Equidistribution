-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/SaddleSection.lean (last changed 7f9e95840c, sha256 addcead4729c2620ab4affbdc8afb8ae4ec1f68d40db98dcd1d8019f1aea0739).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.DifferentiableSection
public import GrassmannianYangyang.Ported.Dynamics.Flow.LinearChange
public import GrassmannianYangyang.Ported.Dynamics.Flow.Saddle

/-! # The saddle property is independent of the transverse section -/

@[expose] public noncomputable section

open Filter Set
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z] {j : N → Z}
local notation "P" => ℝ × ℝ

theorem DiagonalSaddle.differentiableAt {F : P → P} (h : DiagonalSaddle F) :
    DifferentiableAt ℝ F 0 := by
  obtain ⟨a,b,ha,_,_,hf⟩ := h
  by_contra hn
  have h0 := congrArg Prod.fst (hf (1,0))
  rw [fderiv_zero_of_not_differentiableAt hn] at h0
  exact (abs_pos.mp ha) (by simpa using h0.symm)

namespace FlowCoordinates

variable {e d : FlowCoordinates φ p P} {T : ℝ}

theorem Regular.linearChange (he : e.Regular I j) (L : P ≃L[ℝ] P) :
    (e.linearChange L).Regular I j := by
  obtain ⟨hm,f,hf,hh⟩ := he
  refine ⟨hm.comp_of_eq (0 : P) (mdifferentiableAt_iff_differentiableAt.mpr
    L.differentiableAt) (map_zero L), L.symm ∘ f,
    (mdifferentiableAt_iff_differentiableAt.mpr L.symm.differentiableAt).comp _ hf,?_⟩
  filter_upwards [hh] with z hz
  exact congrArg L.symm hz

/-- Given any regular section d, change only its linear parameters so
that the prescribed stable and unstable eigenvalues are the diagonal. -/
theorem Regular.diagonalize (he : e.Regular I j) (hd : d.Regular I j)
    (ht : φ T p = p) (h₁ : DiagonalSaddle (e.poincare T))
    (h₂ : DifferentiableAt ℝ (d.poincare T) 0) :
    ∃ L : P ≃L[ℝ] P, DiagonalSaddle ((d.linearChange L).poincare T) := by
  obtain ⟨L,hL⟩ := he.transition_equiv hd
  have hc := he.deriv_commutes hd ht h₁.differentiableAt h₂
  obtain ⟨a,b,ha,ha',hb,hder⟩ := h₁
  refine ⟨L,a,b,ha,ha',hb,fun v ↦ ?_⟩
  rw [linearChange_deriv _ _ h₂, L.symm_apply_eq, hL, hL,← hc,hder]

end FlowCoordinates
end GrassmannianEquidistribution
