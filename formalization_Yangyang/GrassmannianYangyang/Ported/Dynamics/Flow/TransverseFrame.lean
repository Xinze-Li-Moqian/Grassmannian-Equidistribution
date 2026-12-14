-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/TransverseFrame.lean (last changed 7f9e95840, sha256 bd88ca71ba3f7727ffe2bc72ee1aec08c6feefad0efd75844903759fca460c36).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! # A transverse complement in a three-dimensional flow chart -/

@[expose] public noncomputable section

open Set Module

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

theorem transverse_frame (hd : finrank ℝ E = 3)
    {X H V : E} (h : Submodule.span ℝ ({X,H,V} : Set E) = ⊤) :
    ∃ L : (ℝ × ℝ × ℝ) ≃L[ℝ] E, L (1,0) = X := by
  let m : (ℝ × ℝ × ℝ) →ₗ[ℝ] E :=
    { toFun := fun v ↦ v.1 • X + v.2.1 • H + v.2.2 • V
      map_add' := fun v w ↦ by simp only [Prod.fst_add,Prod.snd_add,add_smul]; abel
      map_smul' := fun r v ↦ by simp [smul_add,smul_smul] }
  have hx : m (1,0) = X := by simp [m]
  have hh : m (0,1,0) = H := by simp [m]
  have hv : m (0,0,1) = V := by simp [m]
  have hr : LinearMap.range m = ⊤ := by
    apply top_unique
    rw [← h]
    apply Submodule.span_le.mpr
    intro y hy
    simp only [mem_insert_iff,mem_singleton_iff] at hy
    rcases hy with rfl|rfl|rfl
    · exact ⟨_,hx⟩
    · exact ⟨_,hh⟩
    · exact ⟨_,hv⟩
  have hs := LinearMap.range_eq_top.mp hr
  have hdim : finrank ℝ (ℝ × ℝ × ℝ) = finrank ℝ E := by simp [finrank_prod,hd]
  have hi := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mpr hs
  exact ⟨(LinearEquiv.ofBijective m ⟨hi,hs⟩).toContinuousLinearEquiv,hx⟩

end GrassmannianEquidistribution
