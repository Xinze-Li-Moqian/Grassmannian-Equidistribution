-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Witness.lean (last changed d40ad8a47, sha256 eccdcf26f3fb0878f85388fb89fe3b36a5335cb0da21455759fd7a28ee99bb46).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Analytic.Growth
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.BoundedFamily
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Passing between angular frequency and cycles per unit length

Uniform polynomial growth holds even outside the cone. On the cone we
may spend a fixed additional number of orders of decay by shifting the
index of the witnessing sequence.
-/

public section

open Filter Set TopologicalSpace TestFunction
open scoped Distributions Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}

theorem UniformlySupported.polynomial_bound {K : Compacts E} {v : ℕ → 𝓓'(Ω, ℂ)}
    (hb : UniformlySupported v K) (χ : 𝓓(Ω, ℂ)) :
    ∃ (A : ℝ) (k : ℕ), 0 ≤ A ∧ ∀ n η,
      ‖(v n).localFourier χ η‖ ≤ A * (1 + ‖η‖) ^ k := by
  obtain ⟨A, k, h⟩ := Distribution.exists_norm_localFourier_le_of_bddAbove hb.pointwise_bounded χ
  exact ⟨|A|, k, abs_nonneg _, fun n η ↦ (h _ (mem_range_self n) η).trans
    (mul_le_mul_of_nonneg_right (le_abs_self _) (by positivity))⟩

variable [FiniteDimensional ℝ E]

/-- The cutoff can also be arranged to equal one near p, even if p lies
outside the common support. The resulting cone and constants work for all N. -/
theorem IsAnalyticDirection.exists_shifted_witness (h : IsAnalyticDirection u p ξ) (q : ℕ) :
    ∃ (W : Opens E) (v : ℕ → 𝓓'(Ω, ℂ)) (χ : 𝓓(Ω, ℂ)),
      W ≤ Ω ∧ p ∈ W ∧ (∀ᶠ x in 𝓝 p, χ x = 1) ∧
      (∀ n, (Distribution.restrictCLM (v n) : 𝓓'(W, ℂ)) = Distribution.restrictCLM u) ∧
      (∃ (A : ℝ) (k : ℕ), 0 ≤ A ∧ ∀ n η,
        ‖(v n).localFourier χ η‖ ≤ A * (1 + ‖η‖) ^ k) ∧
      ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧ (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
      ∃ D : ℝ, 1 ≤ D ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
        (1 + ‖η‖) ^ (N + q) * ‖(v (N + q)).localFourier χ η‖ ≤ D * (D * N) ^ N := by
  obtain ⟨W, K, v, ψ, hW, hp, hb, hr, hψ, Γ, ho, hξ, hc, C, hC, hd⟩ := h
  obtain ⟨χ, hχ, -⟩ := exists_complex_cutoff_tsupport_subset (Ω := Ω) (n := ⊤)
    (K.isCompact.insert p) Ω.isOpen (insert_subset (hW hp) hb.subset) subset_rfl
  have hχK := hχ.filter_mono (nhdsSet_mono (subset_insert p (K : Set E)))
  have hχp := hχ.filter_mono (nhds_le_nhdsSet (mem_insert p (K : Set E)))
  obtain ⟨A, k, hA, ha⟩ := hb.polynomial_bound χ
  let M := max C (A * 2 ^ k)
  let B := max (2 * C) 2
  have hM : 0 ≤ M := hC.le.trans (le_max_left _ _)
  have hB : 0 ≤ B := le_trans (by norm_num) (le_max_right _ _)
  obtain ⟨D, hD, hbound⟩ := analytic_growth_shift q hM hB
  refine ⟨W, v, χ, hW, hp, hχp, hr, ⟨A, k, hA, ha⟩, Γ, ho, hξ, hc, D, hD, fun N hN η hη ↦ ?_⟩
  refine le_trans ?_ (hbound N hN)
  set m := N + q
  have hm : 1 ≤ m := by omega
  have hmr : 1 ≤ (m : ℝ) := by exact_mod_cast hm
  rw [← Nat.cast_add]
  by_cases hη₁ : 1 ≤ ‖η‖
  · have hπ : 0 < 2 * Real.pi := by positivity
    have hbig : 1 + ‖η‖ ≤ ‖(2 * Real.pi) • η‖ := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos hπ]
      nlinarith [Real.pi_gt_three]
    have ht := hd m hm _ (hc _ hπ η hη)
    rw [cutoffFourier_independent (hb.support _) hψ hχK, cutoffFourier,
      inv_smul_smul₀ hπ.ne'] at ht
    have hb' : C * (m + 1 : ℝ) ≤ B * m := by
      have h₂ : 2 * C ≤ B := le_max_left _ _
      nlinarith [mul_le_mul_of_nonneg_right h₂ (Nat.cast_nonneg m)]
    exact (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) hbig m)
      (norm_nonneg _)).trans (ht.trans (mul_le_mul (le_max_left _ _)
        (pow_le_pow_left₀ (by positivity) hb' _) (by positivity) hM))
  · have hb' : 1 + ‖η‖ ≤ 2 := by linarith
    have h₂ : 2 ≤ B * m := le_trans (le_max_right _ _) (le_mul_of_one_le_right hB hmr)
    rw [mul_comm]
    refine mul_le_mul ((ha m η).trans ?_) (pow_le_pow_left₀ (by positivity)
      (hb'.trans h₂) _) (by positivity) hM
    exact (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hb' k) hA).trans
      (le_max_right _ _)

omit [FiniteDimensional ℝ E] in
theorem hasAnalyticCutoffs_of_localFourier (s : CutoffSequence Ω p) {Γ : Set E}
    (ho : IsOpen Γ) (hξ : ξ ∈ Γ) (hc : ∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ)
    {A : ℝ} (hA : 0 < A) (h : ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
      (1 + ‖η‖) ^ N * ‖u.localFourier (s.φ N) η‖ ≤ A * (A * N) ^ N) :
    HasAnalyticCutoffs u p ξ := by
  have hπ : 0 < 2 * Real.pi := by positivity
  let B := 2 * Real.pi * A
  have hB : A ≤ B := le_mul_of_one_le_left hA.le (by linarith [Real.pi_gt_three])
  refine ⟨s, Γ, ho, hξ, hc, B, hA.trans_le hB, fun N hN η hη ↦ ?_⟩
  have hh := h N hN _ (hc _ (inv_pos.mpr hπ) η hη)
  have ht : 1 + ‖η‖ ≤ 2 * Real.pi * (1 + ‖(2 * Real.pi)⁻¹ • η‖) := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hπ), mul_add, mul_one,
      mul_inv_cancel_left₀ hπ.ne']
    linarith [Real.pi_gt_three]
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) ht N)
    (norm_nonneg _)).trans ?_
  rw [cutoffFourier, mul_pow, mul_assoc]
  refine (mul_le_mul_of_nonneg_left hh (by positivity)).trans ?_
  rw [mul_left_comm, ← mul_pow, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right hB (by positivity)

end GrassmannianEquidistribution.Microlocal
