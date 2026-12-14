-- Ported from formalization/GrassmannianEquidistribution/Analysis/Analytic/Growth.lean (last changed d40ad8a47, sha256 70b6b9b164a99979f7fa17bdf41b88f19713a70d800cc5cfb64610253fdfe852).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith.Frontend
import Mathlib.Tactic.Positivity.Basic
import Mathlib.Tactic.Ring.RingNF

/-!
# Absorbing a fixed shift in an analytic growth estimate
-/

public section

namespace GrassmannianEquidistribution.Microlocal

theorem analytic_growth_shift (q : ℕ) {A B : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ N : ℕ, 1 ≤ N →
      A * (B * ((N : ℝ) + q)) ^ (N + q) ≤ C * (C * N) ^ N := by
  let D := B * (1 + (q : ℝ))
  have hD : 0 ≤ D := by unfold D; positivity
  let C := max 1 (max (A * D ^ q) (D * 2 ^ q))
  have hC : 1 ≤ C := le_max_left _ _
  refine ⟨C, hC, fun N hN ↦ ?_⟩
  have h₁ : A * D ^ q ≤ C := (le_max_left _ _).trans (le_max_right _ _)
  have h₂ : D * 2 ^ q ≤ C := (le_max_right _ _).trans (le_max_right _ _)
  have hn : (N : ℝ) ^ q ≤ (2 ^ q : ℝ) ^ N := by
    rw [← pow_mul, Nat.mul_comm, pow_mul]
    exact pow_le_pow_left₀ (by positivity) (by exact_mod_cast N.lt_two_pow_self.le) _
  have hNr : 1 ≤ (N : ℝ) := by exact_mod_cast hN
  have h : B * ((N : ℝ) + q) ≤ D * N := by
    unfold D
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hB
    nlinarith [mul_le_mul_of_nonneg_left hNr (Nat.cast_nonneg (α := ℝ) q)]
  calc
    _ ≤ A * (D * N) ^ (N + q) := by gcongr
    _ = A * D ^ q * ((D * N) ^ N * (N : ℝ) ^ q) := by rw [pow_add, mul_pow D _ q]; ring
    _ ≤ A * D ^ q * ((D * N) ^ N * (2 ^ q : ℝ) ^ N) := by gcongr
    _ = A * D ^ q * (D * 2 ^ q * N) ^ N := by simp only [mul_pow]; ring
    _ ≤ _ := by gcongr

end GrassmannianEquidistribution.Microlocal
