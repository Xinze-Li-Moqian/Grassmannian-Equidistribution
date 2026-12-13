module

public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr

/-! # Error bounds for long iterates on bounded sets

The comparison maps may rotate by a large angle. The estimate uses
Lipschitz bounds on their iterates, without multiplying a fixed error
factor at every step. Intermediate containment is part of the proof.
-/

@[expose] public section

open Filter Function Metric Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E]

/-- Uniform control up to a varying number of iterates. -/
theorem compare_iterations {F G : E → E} {n : ℕ} {x : E} {A R K δ : ℝ}
    (hb : ∀ m ≤ n, ‖G^[m] x‖ ≤ A)
    (hd : 0 ≤ δ) (hk : 0 ≤ K) (he : n * (K * δ) ≤ R - A)
    (hstep : ∀ y : E, ‖y‖ ≤ R → ∀ k < n,
      dist (G^[k] (F y)) (G^[k] (G y)) ≤ K * δ) :
    ∀ m ≤ n, dist (F^[m] x) (G^[m] x) ≤ m * (K * δ) ∧ ‖F^[m] x‖ ≤ R := by
  have aux : ∀ m k : ℕ, k + m ≤ n →
      dist (G^[k] (F^[m] x)) (G^[k+m] x) ≤ m * (K * δ) := by
    intro m
    induction m with
    | zero => intro k _; simp
    | succ m ih =>
      intro k h
      have hm : m ≤ n := by omega
      have ht := ih 0 (by omega)
      rw [zero_add,iterate_zero_apply] at ht
      have hle : (m : ℝ) * (K * δ) ≤ n * (K * δ) :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast hm) (mul_nonneg hk hd)
      have hR : ‖F^[m] x‖ ≤ R := by
        have h' := norm_sub_norm_le (F^[m] x) (G^[m] x)
        rw [← dist_eq_norm_sub] at h'
        linarith [hb m hm]
      have ha := hstep _ hR k (by omega)
      have hp := ih (k+1) (by omega)
      rw [iterate_succ_apply G k] at hp
      rw [iterate_succ_apply',show k + (m+1) = k+1+m by omega]
      refine (dist_triangle _ _ _).trans ((add_le_add ha hp).trans ?_)
      rw [Nat.cast_succ,add_mul,one_mul,add_comm]
  intro m hm
  have ht := aux m 0 (by omega)
  rw [zero_add,iterate_zero_apply] at ht
  refine ⟨ht,?_⟩
  have hle : (m : ℝ) * (K * δ) ≤ n * (K * δ) :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast hm) (mul_nonneg hk hd)
  have h' := norm_sub_norm_le (F^[m] x) (G^[m] x)
  rw [← dist_eq_norm_sub] at h'
  linarith [hb m hm]

end GrassmannianEquidistribution

