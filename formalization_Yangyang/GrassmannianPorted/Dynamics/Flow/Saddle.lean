-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/Saddle.lean (last changed 7f9e95840, sha256 199eff273f5e46de393cfa260c03dd8214ecff21643132ea7c9f3be414c67d8f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-! # Planar saddles in stable and unstable coordinates -/

@[expose] public noncomputable section

open Set Filter Metric
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

local notation "P" => ℝ × ℝ

/-- The order is stable, unstable. Neither multiplier is assumed positive. -/
def DiagonalSaddle (F : P → P) : Prop :=
  ∃ a b : ℝ, 0 < |a| ∧ |a| < 1 ∧ 1 < |b| ∧
    ∀ v : P, fderiv ℝ F 0 v = (a * v.1,b * v.2)

/-- The local (not global) stable set in the closed max-norm ball. -/
def trappedStable (F : P → P) (r : ℝ) : Set P :=
  {y | (∀ n : ℕ, ‖F^[n] y‖ ≤ r) ∧ Tendsto (fun n : ℕ ↦ F^[n] y) atTop (𝓝 0)}

theorem trappedStable.mono {F : P → P} {r s : ℝ} (hrs : r ≤ s) :
    trappedStable F r ⊆ trappedStable F s :=
  fun _ hy ↦ ⟨fun i ↦ (hy.1 i).trans hrs,hy.2⟩

theorem trappedStable.mapsTo {F : P → P} {r : ℝ} :
    MapsTo F (trappedStable F r) (trappedStable F r) := by
  intro y hy
  refine ⟨fun n ↦ ?_,?_⟩
  · exact (Function.iterate_succ_apply F n y) ▸ hy.1 (n+1)
  · exact (hy.2.comp (tendsto_add_atTop_nat 1)).congr fun n ↦
      Function.iterate_succ_apply F n y

theorem DiagonalSaddle.derivEquiv {F : P → P} (h : DiagonalSaddle F) (hf : AnalyticAt ℝ F 0) :
    ∃ L : P ≃L[ℝ] P, HasFDerivAt F (L : P →L[ℝ] P) 0 := by
  obtain ⟨a,b,ha,_,hb,hL⟩ := h
  have hi : Function.Injective (fderiv ℝ F 0) := by
    intro x y he
    rw [hL,hL,Prod.mk.injEq] at he
    exact Prod.ext (mul_left_cancel₀ (abs_pos.mp ha) he.1)
      (mul_left_cancel₀ (abs_pos.mp (lt_trans zero_lt_one hb)) he.2)
  let L := (LinearEquiv.ofBijective (fderiv ℝ F 0).toLinearMap
    ⟨hi,(LinearMap.injective_iff_surjective (f := (fderiv ℝ F 0).toLinearMap)).mp hi⟩).toContinuousLinearEquiv
  exact ⟨L,hf.differentiableAt.hasFDerivAt⟩

end GrassmannianEquidistribution
