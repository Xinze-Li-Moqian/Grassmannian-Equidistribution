-- Ported from formalization/GrassmannianEquidistribution/Analysis/Calculus/SeparatedBumps.lean (last changed 7f9e95840, sha256 f95f43f955bc79b299195cec6704f7c4336284bdcc69ab392d13e7735037e391).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.SpecificLimits.Basic

/-! # Pairwise disjoint time cutoffs accumulating at zero -/

@[expose] public section

open Filter Set Metric
open scoped ContDiff Topology

namespace GrassmannianEquidistribution

theorem separated_time_cutoffs :
    ∃ (s : ℕ → ℝ) (β : ℕ → ℝ → ℝ), Tendsto s atTop (𝓝 0) ∧
      (∀ i, ContDiff ℝ ∞ (β i)) ∧ (∀ i t, β i t ∈ Icc (0 : ℝ) 1) ∧
      (∀ i, β i 0 = 0) ∧ (∀ i, β i (s i) = 1) ∧
      ∀ t i j, β i t ≠ 0 → β j t ≠ 0 → i = j := by
  let s := fun i : ℕ ↦ (1/2 : ℝ)^i
  have hp (i) : 0 < s i := by unfold s; positivity
  let β (i : ℕ) : ContDiffBump (s i) := ⟨s i / 8, s i / 4, by linarith [hp i],
    by linarith [hp i]⟩
  have bound {t : ℝ} {i : ℕ} (hi : β i t ≠ 0) : |t - s i| < s i / 4 :=
    lt_of_not_ge fun h ↦ hi ((β i).zero_of_le_dist (by rw [Real.dist_eq]; exact h))
  have dis {t : ℝ} {i j : ℕ} (h : i < j) (hi : β i t ≠ 0) (hj : β j t ≠ 0) : False := by
    have hle : s j ≤ s i / 2 := by
      have hz : s j ≤ s (i+1) := pow_le_pow_of_le_one (by norm_num) (by norm_num) h
      simpa [s,pow_succ,div_eq_mul_inv,mul_comm] using hz
    linarith [(abs_lt.mp (bound hi)).1,(abs_lt.mp (bound hj)).2,hp i]
  refine ⟨s,fun i ↦ β i,tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num),
    fun i ↦ (β i).contDiff, fun i t ↦ ⟨(β i).nonneg, (β i).le_one⟩,?_,?_,?_⟩
  · intro i
    apply (β i).zero_of_le_dist
    rw [Real.dist_eq,zero_sub,abs_neg,abs_of_pos (hp i)]
    change s i / 4 ≤ s i
    linarith [hp i]
  · exact fun i ↦ (β i).one_of_mem_closedBall (mem_closedBall_self (β i).rIn_pos.le)
  · intro t i j hi hj
    exact le_antisymm (le_of_not_gt fun h ↦ dis h hj hi) (le_of_not_gt fun h ↦ dis h hi hj)

end GrassmannianEquidistribution
