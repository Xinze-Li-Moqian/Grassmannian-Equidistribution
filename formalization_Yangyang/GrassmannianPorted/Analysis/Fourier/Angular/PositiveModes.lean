-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean (last changed d40ad8a47, sha256 e5e8aa68d71a85b29a440f0ec916bde52e0f4c99f1018f9333fb35d19145b425).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.PSeries

/-!
# Positive angular modes in a negative frequency cone

The angular frequency is the linear functional τ. The summation index
starts at zero, so the angular mode is k + 1. The estimate uses two extra powers
to sum the modes. It does not require a uniform bound on derivatives in the base.
-/

public section

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A negative direction lies in an open cone separated from the equator. -/
theorem exists_negative_cone {τ : E →L[ℝ] ℝ} {ξ : E} (hξ : τ ξ < 0) :
    ∃ c : ℝ, 0 < c ∧ c ≤ 1 ∧ ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧
      (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧ ∀ η ∈ Γ, τ η ≤ -c * ‖η‖ := by
  have hn : 0 < ‖ξ‖ := norm_pos_iff.mpr (by rintro rfl; simp at hξ)
  obtain ⟨c, hc, h⟩ := exists_between
    (show 0 < min 1 (-τ ξ / ‖ξ‖) from lt_min one_pos (div_pos (neg_pos.mpr hξ) hn))
  obtain ⟨hc₁, hξc⟩ := lt_min_iff.mp h
  refine ⟨c, hc, hc₁.le, {η | τ η < -c * ‖η‖},
    isOpen_lt τ.continuous (continuous_const.mul continuous_norm), ?_, ?_, fun _ hη ↦ hη.le⟩
  · change τ ξ < -c * ‖ξ‖
    linarith [(lt_div_iff₀ hn).mp hξc]
  · intro t ht η hη
    change τ η < -c * ‖η‖ at hη
    change τ (t • η) < -c * ‖t • η‖
    rw [map_smul, smul_eq_mul, norm_smul, Real.norm_eq_abs, abs_of_pos ht, mul_left_comm]
    exact mul_lt_mul_of_pos_left hη ht

private theorem summable_shifted :
    Summable (fun k : ℕ ↦ 1 / ((k : ℝ) + 1) ^ 2) := by
  simpa only [Nat.cast_add, Nat.cast_one] using
    (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by decide : 1 < 2))

/-- The negative-cone estimate for a single Fourier sum. The hypothesis is the
termwise estimate after N + 2 integrations by parts in the angle. -/
theorem norm_sum_positive_modes {N : ℕ} {c r t B : ℝ} {a : ℕ → ℂ} {z : ℂ}
    (hc : 0 < c) (hc₁ : c ≤ 1) (hr : 0 ≤ r) (ht : t ≤ -c * r)
    (hs : HasSum a z)
    (ha : ∀ k : ℕ, (1 + |t - ((k : ℝ) + 1)|) ^ (N + 2) * ‖a k‖ ≤ B) :
    (1 + r) ^ N * ‖z‖ ≤
      (B / c ^ N) * ∑' k : ℕ, 1 / ((k : ℝ) + 1) ^ 2 := by
  rw [mul_comm, ← le_div_iff₀ (by positivity), mul_comm (B / c ^ N),
    mul_div_assoc]
  apply hs.norm_le_of_bounded
    (summable_shifted.hasSum.mul_right (B / c ^ N / (1 + r) ^ N))
  intro k
  have hdist : c * r + ((k : ℝ) + 1) ≤ |t - ((k : ℝ) + 1)| := by
    linarith [neg_le_abs (t - ((k : ℝ) + 1))]
  have h₁ : c * (1 + r) ≤ 1 + |t - ((k : ℝ) + 1)| := by
    linarith [Nat.cast_nonneg (α := ℝ) k]
  have h₂ : (k : ℝ) + 1 ≤ 1 + |t - ((k : ℝ) + 1)| := by
    linarith [mul_nonneg hc.le hr]
  have hprod := mul_le_mul (pow_le_pow_left₀ (by positivity) h₁ N)
    (pow_le_pow_left₀ (by positivity) h₂ 2) (by positivity) (by positivity)
  rw [one_div, inv_mul_eq_div, le_div_iff₀ (by positivity),
    le_div_iff₀ (by positivity), le_div_iff₀ (by positivity)]
  calc
    _ = (c * (1 + r)) ^ N * ((k : ℝ) + 1) ^ 2 * ‖a k‖ := by rw [mul_pow]; ring
    _ ≤ _ := (mul_le_mul_of_nonneg_right hprod (norm_nonneg _)).trans
      (by rw [← pow_add]; exact ha k)

/-- The uniform estimate (3.3) for a separated expansion. Here A bounds the
localized base transforms, b N is the angular transform of the Nth cutoff,
and U N is the transform of the resulting localized distribution.

Both the cone and D are chosen before N. This proves the estimate, without
asserting the existence of the cutoffs or analytic elliptic regularity. -/
theorem analytic_estimate_of_positive_modes {τ : E →L[ℝ] ℝ} {ξ : E} (hξ : τ ξ < 0)
    {a : ℕ → E → ℂ} {b : ℕ → ℝ → ℂ} {U : ℕ → E → ℂ} {A C : ℝ}
    (hA : 0 ≤ A) (hC : 0 < C) (ha : ∀ k η, ‖a k η‖ ≤ A)
    (hb : ∀ N : ℕ, 1 ≤ N → ∀ t : ℝ,
      (1 + |t|) ^ (N + 2) * ‖b N t‖ ≤ C * (C * N) ^ N)
    (hs : ∀ N : ℕ, 1 ≤ N → ∀ η,
      HasSum (fun k : ℕ ↦ a k η * b N (τ η - ((k : ℝ) + 1))) (U N η)) :
    ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧ (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
      ∃ D : ℝ, 0 < D ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
        (1 + ‖η‖) ^ N * ‖U N η‖ ≤ D * (D * N) ^ N := by
  obtain ⟨c, hc, hc₁, Γ, hΓ, hξΓ, hcone, hneg⟩ := exists_negative_cone hξ
  let Z := ∑' k : ℕ, 1 / ((k : ℝ) + 1) ^ 2
  let D := max (A * C * Z) (C / c)
  have hD : C / c ≤ D := le_max_right _ _
  have hDpos := lt_of_lt_of_le (div_pos hC hc) hD
  refine ⟨Γ, hΓ, hξΓ, hcone, D, hDpos, fun N hN η hη ↦ ?_⟩
  have ht (k : ℕ) : (1 + |τ η - ((k : ℝ) + 1)|) ^ (N + 2) *
      ‖a k η * b N (τ η - ((k : ℝ) + 1))‖ ≤ A * (C * (C * N) ^ N) := by
    rw [norm_mul, mul_left_comm]
    exact mul_le_mul (ha k η) (hb N hN _) (by positivity) hA
  calc
    _ ≤ A * (C * (C * N) ^ N) / c ^ N * Z :=
      norm_sum_positive_modes hc hc₁ (norm_nonneg η) (hneg η hη) (hs N hN η) ht
    _ = A * C * Z * (C / c * N) ^ N := by
      rw [mul_pow (C / c), div_pow, mul_pow C]
      ring
    _ ≤ D * (D * N) ^ N :=
      mul_le_mul (le_max_left _ _)
        (pow_le_pow_left₀ (by positivity) (mul_le_mul_of_nonneg_right hD (Nat.cast_nonneg N)) N)
        (by positivity) hDpos.le

end GrassmannianEquidistribution.Microlocal
