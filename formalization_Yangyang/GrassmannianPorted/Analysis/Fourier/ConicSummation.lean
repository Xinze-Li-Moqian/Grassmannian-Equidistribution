-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/ConicSummation.lean (last changed d40ad8a472, sha256 e534af0c2ee56b235d8bc218f23c6155ef98c59d9504a5ad8f1fa9f10db2f46c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum

/-!
# Summing a cone estimate with analytic constants

Inside the target cone we use decay of the distribution. Outside, or for
small target frequencies, it is the oscillatory coefficient that decays.
In both cases we keep a summable factor for the dual lattice.
-/

public section

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E]

theorem conic_product_estimate {Γ Γ' : Set E} {c : ℝ} (hc : 0 < c)
    {k q : ℕ} {A B M F : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B) (hM : 0 ≤ M) (hF : 0 ≤ F)
    {a : ℕ → E → E → ℂ} {b : ℕ → E → ℂ}
    (hb : ∀ (N : ℕ) (ζ : E), ‖b N ζ‖ ≤ A * (1 + ‖ζ‖) ^ k)
    (ha : ∀ (N : ℕ) (ζ η : E), ‖a N ζ η‖ ≤ M)
    (hdecay : ∀ N : ℕ, 1 ≤ N → ∀ ζ ∈ Γ,
      (1 + ‖ζ‖) ^ (N + q) * ‖b N ζ‖ ≤ F * (F * N) ^ N)
    (hsep : ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ', ∀ ζ : E, (ζ ∉ Γ ∨ ‖ζ‖ < c * ‖η‖) →
      (1 + ‖(ζ, η)‖) ^ (N + (q + k)) * ‖a N ζ η‖ ≤ B * (B * N) ^ N) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ', ∀ ζ : E,
      (1 + ‖ζ‖) ^ q * ((1 + ‖η‖) ^ N * (‖a N ζ η‖ * ‖b N ζ‖)) ≤ D * (D * N) ^ N := by
  let L := 1 + c⁻¹
  have hL : 0 ≤ L := by unfold L; positivity
  let D := max 1 (max (max (A * B) B) (max (M * F) (L * F)))
  have hD₁ : max (A * B) B ≤ D := (le_max_left _ _).trans (le_max_right _ _)
  have hD₂ : max (M * F) (L * F) ≤ D := (le_max_right _ _).trans (le_max_right _ _)
  refine ⟨D, le_max_left _ _, fun N hN η hη ζ ↦ ?_⟩
  by_cases hs : ζ ∉ Γ ∨ ‖ζ‖ < c * ‖η‖
  · have hζ' : ‖ζ‖ ≤ ‖(ζ, η)‖ := le_max_left _ _
    have hη' : ‖η‖ ≤ ‖(ζ, η)‖ := le_max_right _ _
    have h₁ := (le_max_left _ _).trans hD₁
    have h₂ := (le_max_right _ _).trans hD₁
    calc
      _ ≤ (1 + ‖(ζ, η)‖) ^ q * ((1 + ‖(ζ, η)‖) ^ N *
            (‖a N ζ η‖ * (A * (1 + ‖(ζ, η)‖) ^ k))) := by
          have ht := (hb N ζ).trans
            (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
              (add_le_add_right hζ' 1) k) hA)
          gcongr
      _ = A * ((1 + ‖(ζ, η)‖) ^ (N + (q + k)) * ‖a N ζ η‖) := by
          simp only [pow_add]; ring
      _ ≤ A * (B * (B * N) ^ N) := mul_le_mul_of_nonneg_left (hsep N hN η hη ζ hs) hA
      _ = A * B * (B * N) ^ N := (mul_assoc _ _ _).symm
      _ ≤ _ := by gcongr
  · push Not at hs
    have hη' : ‖η‖ ≤ c⁻¹ * ‖ζ‖ := (le_inv_mul_iff₀ hc).mpr hs.2
    have hle : 1 + ‖η‖ ≤ L * (1 + ‖ζ‖) := by
      unfold L
      nlinarith [inv_pos.mpr hc, norm_nonneg ζ]
    have h₁ := (le_max_left _ _).trans hD₂
    have h₂ := (le_max_right _ _).trans hD₂
    calc
      _ ≤ (1 + ‖ζ‖) ^ q * ((L * (1 + ‖ζ‖)) ^ N * (M * ‖b N ζ‖)) := by
          gcongr
          exact ha N ζ η
      _ = M * L ^ N * ((1 + ‖ζ‖) ^ (N + q) * ‖b N ζ‖) := by rw [pow_add, mul_pow]; ring
      _ ≤ M * L ^ N * (F * (F * N) ^ N) :=
        mul_le_mul_of_nonneg_left (hdecay N hN ζ hs.1) (by positivity)
      _ = M * F * (L * F * N) ^ N := by simp only [mul_pow]; ring
      _ ≤ _ := by gcongr

/-- The summation constant does not depend on the Fourier order. -/
theorem analytic_bound_of_hasSum {ι : Type*} (v : ι → E) {q : ℕ}
    (hv : Summable fun i ↦ ((1 + ‖v i‖) ^ q)⁻¹)
    {a : ℕ → E → E → ℂ} {b : ℕ → E → ℂ} {T : ℕ → E → ℂ} {κ : ℂ}
    {Γ : Set E} {D : ℝ} (hD : 1 ≤ D)
    (h : ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ, ∀ ζ : E,
      (1 + ‖ζ‖) ^ q * ((1 + ‖η‖) ^ N * (‖a N ζ η‖ * ‖b N ζ‖)) ≤ D * (D * N) ^ N)
    (hs : ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
      HasSum (fun i ↦ (κ * a N (v i) η) • b N (v i)) (T N η)) :
    ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
      (1 + ‖η‖) ^ N * ‖T N η‖ ≤ C * (C * N) ^ N := by
  let S := ∑' i, ((1 + ‖v i‖) ^ q)⁻¹
  have hS : 0 ≤ S := tsum_nonneg fun i ↦ by positivity
  let C := max D (S * ‖κ‖ * D)
  have hD' := zero_le_one.trans hD
  have hDC : D ≤ C := le_max_left _ _
  have hC : S * ‖κ‖ * D ≤ C := le_max_right _ _
  refine ⟨C, one_pos.trans_le (hD.trans hDC), fun N hN η hη ↦ ?_⟩
  let W := (1 + ‖η‖) ^ N
  have hW : 0 < W := by unfold W; positivity
  have hb : ‖T N η‖ ≤ S * (‖κ‖ * (D * (D * N) ^ N) / W) := by
    apply (hs N hN η hη).norm_le_of_bounded (hv.hasSum.mul_right _)
    intro i
    simp only [norm_smul, norm_mul]
    rw [le_inv_mul_iff₀ (by positivity), le_div_iff₀ hW]
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left (h N hN η hη (v i)) (norm_nonneg κ))
    unfold W
    ring
  calc
    _ ≤ W * (S * (‖κ‖ * (D * (D * N) ^ N) / W)) := mul_le_mul_of_nonneg_left hb hW.le
    _ = S * ‖κ‖ * D * (D * N) ^ N := by
      rw [mul_left_comm, mul_div_cancel₀ _ hW.ne']
      ring
    _ ≤ _ := by gcongr

end GrassmannianEquidistribution.Microlocal
