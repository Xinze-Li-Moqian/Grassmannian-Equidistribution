module

public import Mathlib.Topology.MetricSpace.Isometry
import Mathlib.Topology.Algebra.Order.Archimedean

public noncomputable section

namespace GrassmannianYangyang.Provider

/-- The distance along the distinguished orbit controls the displacement at any point.
The finite estimates follow by connecting the two orbits at both ends. -/
theorem displacement
    {Y : Type*} [MetricSpace Y] (d : Y ≃ᵢ Y) (x y : Y) (T L : ℝ)
    (hx : ∀ n : ℕ, dist x (d^[n] x) = n * T) (hy : dist y (d y) ≤ L) :
    (∀ n : ℕ, n * T ≤ 2 * dist x y + n * L) ∧ T ≤ L := by
  have iterDist (n : ℕ) (a b : Y) : dist (d^[n] a) (d^[n] b) = dist a b := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', d.dist_eq, ih]
  have competitorBound (n : ℕ) : dist y (d^[n] y) ≤ n * L := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply, Nat.cast_succ, add_mul, one_mul]
      calc
        dist y (d^[n] (d y)) ≤ dist y (d^[n] y) + dist (d^[n] y) (d^[n] (d y)) :=
          dist_triangle _ _ _
        _ ≤ n * L + L := by
          rw [iterDist]
          exact add_le_add ih hy
  have finiteBound (n : ℕ) : n * T ≤ 2 * dist x y + n * L := by
    calc
      n * T = dist x (d^[n] x) := (hx n).symm
      _ ≤ dist x y + dist y (d^[n] y) + dist (d^[n] y) (d^[n] x) := dist_triangle4 _ _ _ _
      _ ≤ dist x y + n * L + dist x y := by
        rw [iterDist, dist_comm y x]
        exact add_le_add (add_le_add le_rfl (competitorBound n)) le_rfl
      _ = 2 * dist x y + n * L := by rw [two_mul, add_right_comm]
  refine ⟨finiteBound, le_of_not_gt fun h ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * dist x y / (T - L))
  have large : 2 * dist x y < n * T - n * L := by
    simpa only [mul_sub] using (div_lt_iff₀ (sub_pos.mpr h)).mp hn
  exact (not_lt_of_ge ((sub_le_iff_le_add).mpr (finiteBound n))) large

end GrassmannianYangyang.Provider
