module

public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Parameter mesh for Lipschitz replacement

This is the mesh from `quasi_geodesic_made_lipschitz` in `Isometries.thy`, part of
Sébastien Gouëzel's AFP Gromov Hyperbolicity entry containing `Morse_Gromov_Theorem`.
The mesh is used in the quantitative Morse lemma of Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

namespace GrassmannianYangyang.Library.Hyperbolic

/-- Subdivide a sufficiently long real interval into steps of width `h` followed
by two equal steps with widths between `h` and `3 * h / 2`. -/
theorem existsReplacementMesh (a b h : ℝ) (hh : 0 < h) (hab : a + 2 * h < b) :
    ∃ n : ℕ, ∃ p : ℕ → ℝ, 0 < n ∧ p 0 = a ∧ p n = b ∧
      (∀ i : ℕ, i < n → h ≤ p (i + 1) - p i ∧ p (i + 1) - p i ≤ 3 * h / 2) ∧
      ∀ i : ℕ, i + 2 < n → p (i + 1) - p i = h := by
  let n := ⌊(b - a) / h⌋₊
  have ratio_gt : (2 : ℝ) < (b - a) / h := (lt_div_iff₀ hh).2 (by linarith only [hab])
  have hn : 2 ≤ n := Nat.le_floor ratio_gt.le
  let N := n - 2
  have hN : N + 2 = n := Nat.sub_add_cancel hn
  have hN_cast : (n : ℝ) = (N : ℝ) + 2 := by
    exact_mod_cast hN.symm
  have floor_le : (n : ℝ) ≤ (b - a) / h :=
    Nat.floor_le ((by norm_num : (0 : ℝ) ≤ 2).trans ratio_gt.le)
  have lt_floor_succ : (b - a) / h < (n : ℝ) + 1 := Nat.lt_floor_add_one _
  have length_lower := (le_div_iff₀ hh).1 floor_le
  have length_upper := (div_lt_iff₀ hh).1 lt_floor_succ
  rw [hN_cast] at length_lower length_upper
  let q (i : ℕ) := a + (i : ℝ) * h
  have half_tail : h ≤ (b - q N) / 2 ∧ (b - q N) / 2 ≤ 3 * h / 2 := by
    dsimp [q]
    constructor <;> linarith only [length_lower, length_upper]
  let p (i : ℕ) := if i ≤ N then q i else if i = N + 1 then (q N + b) / 2 else b
  have early_width (i : ℕ) (hi : i < N) : p (i + 1) - p i = h := by
    simp only [p, ite_eq_left (show i + 1 ≤ N by omega), ite_eq_left hi.le, q, Nat.cast_add,
      Nat.cast_one]
    ring
  have midpoint : p (N + 1) = (q N + b) / 2 := by
    simp [p, show ¬ N + 1 ≤ N by omega]
  have endpoint : p n = b := by
    simp [p, ← hN, show ¬ N + 2 ≤ N by omega]
  refine ⟨n, p, by omega, by simp [p, q], endpoint, ?_, ?_⟩
  · intro i hi
    by_cases hEarly : i < N
    · rw [early_width i hEarly]
      exact ⟨le_rfl, by linarith only [hh]⟩
    · have width : p (i + 1) - p i = (b - q N) / 2 := by
        have hTail : i = N ∨ i = N + 1 := by omega
        rcases hTail with rfl | rfl
        · rw [midpoint, show p N = q N by simp [p]]
          ring
        · rw [show N + 1 + 1 = n by omega, endpoint, midpoint]
          ring
      rw [width]
      exact half_tail
  · exact fun i hi => early_width i (by omega)

end GrassmannianYangyang.Library.Hyperbolic
