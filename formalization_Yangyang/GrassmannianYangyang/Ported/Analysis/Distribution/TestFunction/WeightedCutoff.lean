-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/TestFunction/WeightedCutoff.lean (last changed d40ad8a47, sha256 a7fe4767b9fea28c24133c1ed3eeeaf4340f220e7b8c9537f3da1f9cdad926ef).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.CutoffSequence

/-!
# Weighted estimates for derivatives of cutoffs
-/

@[expose] public section

open TopologicalSpace
open scoped Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {p : E}

/-- A cutoff family with controlled derivatives through N plus any fixed
number of additional orders. Constants may depend on the fixed excess. -/
def CutoffSequence.Weighted (s : CutoffSequence Ω p) : Prop :=
  ∀ m : ℕ, ∃ C : ℝ, 1 ≤ C ∧ ∀ N : ℕ, 1 ≤ N → ∀ i ≤ N + m, ∀ x,
    ‖iteratedFDeriv ℝ i (s.φ N : E → ℂ) x‖ ≤ C * (C * N) ^ min i N

/-- Choose the radius of the derivative weight after specifying the
analytic bound of the coefficients and the fixed excess of derivatives. -/
theorem CutoffSequence.Weighted.scaled {s : CutoffSequence Ω p} (h : s.Weighted)
    {C : ℝ} (hC : 0 ≤ C) (q : ℕ) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ N : ℕ, 1 ≤ N →
      2 * C * (↑(N + q) : ℝ) ≤ D * N ∧
      ∀ j ≤ N + q, ∀ x, ‖iteratedFDeriv ℝ j (s.φ N : E → ℂ) x‖ ≤ D * (D * N) ^ j := by
  obtain ⟨B, hB, hb⟩ := h q
  let D := max B (2 * C * (1 + (q : ℝ)))
  have hBD : B ≤ D := le_max_left _ _
  have hD := hB.trans hBD
  refine ⟨D, hD, fun N hN ↦ ?_⟩
  have hNr : 1 ≤ (N : ℝ) := by exact_mod_cast hN
  constructor
  · push_cast
    calc
      _ ≤ 2 * C * ((1 + (q : ℝ)) * N) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        nlinarith [mul_le_mul_of_nonneg_left hNr (Nat.cast_nonneg (α := ℝ) q)]
      _ ≤ _ := by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)
  · intro j hj x
    refine (hb N hN j hj x).trans ?_
    have hBN := one_le_mul_of_one_le_of_one_le hB hNr
    exact mul_le_mul hBD ((pow_le_pow_right₀ hBN (min_le_left j N)).trans
      (pow_le_pow_left₀ (zero_le_one.trans hBN) (mul_le_mul_of_nonneg_right hBD
        (Nat.cast_nonneg _)) j)) (by positivity) (zero_le_one.trans hD)

end GrassmannianEquidistribution.Microlocal
