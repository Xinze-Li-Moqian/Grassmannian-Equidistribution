-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/IteratedReturn.lean (last changed 7f9e95840, sha256 8d5601697c99f4411cf7e3f56147b1becdca845e71917b70a323bf877481f477).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.DifferentiableSection

/-! # Iteration on a fixed transverse disk -/

@[expose] public noncomputable section

open Filter
open scoped Topology

namespace GrassmannianEquidistribution.FlowCoordinates

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {T : ℝ} (e : FlowCoordinates φ p B)

/-- Only equality of return germs is needed for the chain rule. -/
theorem return_power (ht : φ T p = p) (hd : DifferentiableAt ℝ (e.poincare T) 0)
    (n : ℕ) :
    DifferentiableAt ℝ (e.poincare (n * T)) 0 ∧
    (fderiv ℝ (e.poincare (n * T)) 0).toLinearMap =
      (fderiv ℝ (e.poincare T) 0).toLinearMap ^ n := by
  induction n with
  | zero =>
    have h : e.poincare 0 =ᶠ[𝓝 0] id := by
      simpa only [poincare,φ.map_zero_apply,Filter.EventuallyEq,id] using e.project_slice
    rw [Nat.cast_zero,zero_mul,h.fderiv_eq,fderiv_id,pow_zero]
    exact ⟨differentiableAt_id.congr_of_eventuallyEq h,rfl⟩
  | succ n ih =>
    have hn : φ (n * T) p = p := by
      clear ih
      induction n with
      | zero => simp
      | succ k hik => rw [Nat.cast_succ,add_mul,one_mul,φ.map_add,ht,hik]
    have h : e.poincare (↑n * T + T) =ᶠ[𝓝 0] e.poincare (↑n * T) ∘ e.poincare T :=
      e.poincare_add ht hn
    have hf : DifferentiableAt ℝ (e.poincare (n * T)) (e.poincare T 0) :=
      (e.poincare_zero ht).symm ▸ ih.1
    rw [Nat.cast_succ,add_mul,one_mul]
    refine ⟨(hf.comp 0 hd).congr_of_eventuallyEq h,?_⟩
    rw [h.fderiv_eq,fderiv_comp _ hf hd,e.poincare_zero ht,pow_succ,← ih.2]
    rfl

end GrassmannianEquidistribution.FlowCoordinates

