module

public import GrassmannianEquidistribution.Dynamics.Iteration.Approximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform approximation of iterates by an integrable model -/

@[expose] public section

open Filter Function Metric Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E]

/-- Error little-o of the reciprocal of the number of steps, uniformly
on every bounded ball, suffices for all partial iterates. -/
theorem uniform_iteration {F G : ℕ → E → E}
    (h0 : ∀ n, G n 0 = 0)
    (hl : ∀ R : ℝ, 0 < R → ∃ K : ℝ, 0 < K ∧ ∀ (n : ℕ), 0 < n →
      ∀ m ≤ n, ∀ x : E, ‖x‖ ≤ R → ∀ y : E, ‖y‖ ≤ R →
        dist ((G n)^[m] x) ((G n)^[m] y) ≤ K * dist x y)
    (herr : ∀ R : ℝ, 0 < R → ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ x : E,
      ‖x‖ ≤ R → (n : ℝ) * dist (F n x) (G n x) ≤ ε)
    (r : ℝ) (hr : 0 < r) :
    ∃ R : ℝ, 0 < R ∧ ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ x : E, ‖x‖ ≤ r → ∀ m ≤ n,
      dist ((F n)^[m] x) ((G n)^[m] x) ≤ ε ∧ ‖(F n)^[m] x‖ ≤ R := by
  have bound (A : ℝ) (hA : 0 < A) :
      ∃ B : ℝ, 0 < B ∧ ∀ n : ℕ, 0 < n → ∀ m ≤ n, ∀ x : E, ‖x‖ ≤ A → ‖(G n)^[m] x‖ ≤ B := by
    obtain ⟨K,hK,h⟩ := hl A hA
    refine ⟨K*A,mul_pos hK hA,fun n hn m hm x hx ↦ ?_⟩
    have hs := h n hn m hm x hx 0 (by simpa using hA.le)
    rw [Function.iterate_fixed (h0 n),dist_zero_right,dist_zero_right] at hs
    exact hs.trans (mul_le_mul_of_nonneg_left hx hK.le)
  obtain ⟨A,hA,hb⟩ := bound r hr
  let R := A+1
  have hR : 0 < R := by unfold R; linarith
  obtain ⟨B,hB,hg⟩ := bound R hR
  obtain ⟨K,hK,hL⟩ := hl (B+1) (by linarith)
  refine ⟨R,hR,?_⟩
  intro ε hε
  let η := min 1 (min ε 1 / K)
  have hη : 0 < η := lt_min zero_lt_one (div_pos (lt_min hε zero_lt_one) hK)
  filter_upwards [herr R hR η hη,eventually_ge_atTop 1] with n he hn
  have hn' : 1 ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : 0 < (n : ℝ) := by linarith
  let δ := η / n
  have hd : 0 ≤ δ := (div_pos hη hn0).le
  have hd1 : δ ≤ 1 := (div_le_iff₀ hn0).mpr (by rw [one_mul]; exact (min_le_left _ _).trans hn')
  have he' : n * (K * δ) ≤ min ε 1 := by
    rw [mul_left_comm,show (n : ℝ) * δ = η by exact mul_div_cancel₀ _ hn0.ne',mul_comm K]
    exact (le_div_iff₀ hK).mp (min_le_right _ _)
  have hstep (y : E) (hy : ‖y‖ ≤ R) (k : ℕ) (hk : k < n) :
      dist ((G n)^[k] (F n y)) ((G n)^[k] (G n y)) ≤ K * δ := by
    have hg' : ‖G n y‖ ≤ B := hg n hn 1 hn y hy
    have hu : dist (F n y) (G n y) ≤ δ :=
      (le_div_iff₀ hn0).mpr (by rw [mul_comm]; exact he y hy)
    have hf : ‖F n y‖ ≤ B+1 := by
      have ht := norm_sub_norm_le (F n y) (G n y)
      rw [← dist_eq_norm_sub] at ht
      linarith
    exact (hL n hn k hk.le _ hf _ (by linarith : ‖G n y‖ ≤ B+1)).trans
      (mul_le_mul_of_nonneg_left hu hK.le)
  intro x hx m hm
  have hb' : ∀ k ≤ n, ‖(G n)^[k] x‖ ≤ A := fun k h ↦ hb n hn k h x hx
  obtain ⟨hc,hx'⟩ := compare_iterations hb' hd hK.le
    (show n * (K * δ) ≤ R - A by unfold R; linarith [he'.trans (min_le_right _ _)]) hstep m hm
  refine ⟨hc.trans ?_,hx'⟩
  exact (mul_le_mul_of_nonneg_right (by exact_mod_cast hm : (m : ℝ) ≤ n)
    (mul_nonneg hK.le hd)).trans (he'.trans (min_le_left _ _))

end GrassmannianEquidistribution

