import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! A telescoping majorant for all positive modes at once. -/
open Finset
namespace PhasePrototype

private theorem telescope {x : ℝ} (hx : 1 ≤ x) (n : ℕ) :
    1 / x ^ (n + 2) ≤ 2 * (1 / x ^ (n + 1) - 1 / (x+1) ^ (n+1)) := by
  have hx' : 0 < x := by linarith
  have h : 1 / (x+1) ^ (n+1) ≤ (1 / x ^ n) / (x+1) := by
    rw [pow_succ, div_mul_eq_div_div]
    gcongr
    exact le_add_of_nonneg_right zero_le_one
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (sub_le_sub_left h _) (by norm_num))
  rw [pow_succ, pow_succ]
  field_simp
  linarith

/-- Write the angular order as n+2 and number positive modes from zero.
The estimate applies to the actual integrals and gives absolute convergence. -/
theorem sum_modes (a : ℕ → ℂ) {r M : ℝ} (hr : 0 ≤ r) (hM : 0 ≤ M)
    (n : ℕ) (ha : ∀ k : ℕ, (k+1+r)^(n+2) * ‖a k‖ ≤ M) :
    Summable (fun k ↦ ‖a k‖) ∧ ‖∑' k, a k‖ ≤ 2 * M / (1+r)^(n+1) := by
  let F (k : ℕ) := 2 * M / (k+1+r)^(n+1)
  have bound (k : ℕ) : ‖a k‖ ≤ F k - F (k+1) := by
    have hp : 0 < (k+1+r)^(n+2) := by positivity
    have h := (le_div_iff₀ hp).mpr ((mul_comm _ _).trans_le (ha k))
    refine h.trans ?_
    rw [← mul_one_div]
    refine (mul_le_mul_of_nonneg_left (telescope (x := k+1+r) (by linarith [Nat.cast_nonneg (α := ℝ) k]) n) hM).trans_eq ?_
    unfold F
    rw [Nat.cast_succ, show (k:ℝ)+1+1+r=k+1+r+1 by ring]
    ring
  have sums (N : ℕ) : ∑ k ∈ range N, ‖a k‖ ≤ 2 * M / (1+r)^(n+1) := by
    refine (sum_le_sum (fun k _ ↦ bound k)).trans ?_
    rw [sum_range_sub']
    exact (sub_le_self _ (show 0 ≤ F N by unfold F; positivity)).trans_eq (by simp [F])
  have hs := summable_of_sum_range_le (fun k ↦ norm_nonneg (a k)) sums
  exact ⟨hs, (norm_tsum_le_tsum_norm hs).trans (hs.tsum_le_of_sum_range_le sums)⟩

end PhasePrototype
#print axioms PhasePrototype.sum_modes
