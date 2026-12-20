module
public import Optimization.Clock
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr

/-!
# A single sequence with small positive discrepancies at every prefix
-/
@[expose] public noncomputable section
open Filter Finset TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Drift
variable {U : Type*} {L : U → ℝ} {d w : ℕ → U → ℝ}

variable (c : Clock L d w)

theorem Clock.run :
    ∃ u : ℕ → U, (∀ n, (c.k n : ℝ) < L (u n)) ∧
      (∀ n i, i ≤ c.k n → 1 ≤ w i (u n) * c.D n) ∧
      ∀ n i, i ≤ c.k n →
        (max 0 (∑ j ∈ range n, if i ≤ c.k j then d i (u j) else 0))^2 ≤
        (n : ℝ) * c.D n := by
  choose rule hr using fun n (x : ℕ → ℝ) ↦ c.step n (fun i ↦ max 0 (x i))
    (fun _ ↦ le_max_left _ _)
  let dx := fun (n : ℕ) (x : ℕ → ℝ) (i : ℕ) ↦ if i ≤ c.k n then d i (rule n x) else 0
  let x : ℕ → ℕ → ℝ := Nat.rec 0 fun n y ↦ y + dx n y
  have hnext (n : ℕ) : x (n+1) = x n + dx n (x n) := rfl
  have hdef (n i : ℕ) :
      x n i = ∑ j ∈ range n, if i ≤ c.k j then d i (rule j (x j)) else 0 := by
    induction n with
    | zero => simp [x]
    | succ n h => rw [hnext,Pi.add_apply,h,sum_range_succ]
  have hx (n i : ℕ) (h : ¬ i ≤ c.k n) : x (n+1) i = 0 := by
    rw [hdef (n+1) i]
    exact sum_eq_zero fun j hj ↦ ite_eq_right (fun hi ↦
      h (hi.trans (c.levels (Nat.le_of_lt_succ (mem_range.mp hj)))))
  have he (n : ℕ) : energy (c.k n) (x n) ≤ (n : ℝ) * c.D n := by
    induction n with
    | zero => simp [energy,x]
    | succ n ih =>
      have hs : active (c.k n) ⊆ active (c.k (n+1)) :=
        fun j hj ↦ mem_active.mpr ((mem_active.mp hj).trans (c.levels (Nat.le_succ n)))
      have heq : energy (c.k n) (x (n+1)) = energy (c.k (n+1)) (x (n+1)) :=
        sum_subset hs (fun i _ hi ↦ by simp [hx n i (mt mem_active.mpr hi)])
      have hE : energy (c.k n) (x (n+1)) ≤ energy (c.k n) (x n) + c.D n := by
        rw [hnext]
        apply update
        · exact le_trans (le_of_eq (sum_congr rfl (fun i hi ↦
            congrArg (fun t ↦ max 0 (x n i) * t) (show dx n (x n) i = d i (rule n (x n))
              from ite_eq_left (mem_active.mp hi))))) (hr n (x n)).2.1
        · exact le_trans (le_of_eq (sum_congr rfl (fun i hi ↦
            congrArg (fun t : ℝ ↦ t^2) (show dx n (x n) i = d i (rule n (x n))
              from ite_eq_left (mem_active.mp hi))))) (hr n (x n)).2.2.1
      rw [←heq]
      refine hE.trans ((add_le_add_left ih _).trans ?_)
      rw [Nat.cast_succ,← one_mul (c.D n),← mul_assoc,mul_one,← add_mul]
      exact mul_le_mul_of_nonneg_left (c.bounds (Nat.le_succ n)) (by positivity)
  refine ⟨fun n ↦ rule n (x n),fun n ↦ (hr n (x n)).1,
    fun n i hi ↦ (hr n (x n)).2.2.2 i (mem_active.mpr hi),?_⟩
  intro n i hi
  rw [← hdef]
  exact (single_le_sum (f := fun j ↦ (max 0 (x n j))^2) (fun _ _ ↦ sq_nonneg _)
    (mem_active.mpr hi)).trans (he n)

end Grassmannian.Optimization.Drift

