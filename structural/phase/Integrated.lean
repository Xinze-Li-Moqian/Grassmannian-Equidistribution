import Substitution
import Summation

/-! Integrate over the base before summing. No exchange of a conditionally
convergent series with an integral is used. -/
open Filter Set MeasureTheory
open scoped ContDiff
namespace PhasePrototype
noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [FiniteDimensional ℝ E] {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    [CompleteSpace Y] {X : Type*} [MeasurableSpace X]

def mode (p : E × ℝ → ℝ) (R : E × ℝ → Y) (B : Y → ℂ)
    (J : Set ℝ) (r : ℝ) (a : ℕ → X → ℂ) (u : ℕ → X → E) (k : ℕ) (x : X) :=
  a k x * ∫ θ in J,
    Complex.exp (↑(((k:ℝ)+1+r) * p (u k x,θ)) * Complex.I) * B (R (u k x,θ))

/-- The parameter includes the base point and the normalized frequencies.
The base measure absorbs the density in the angular chart. -/
theorem integrated_modes {p : E × ℝ → ℝ} {R : E × ℝ → Y} {K : Set (E × ℝ)}
    (hK : IsCompact K) (hp : AnalyticOnNhd ℝ p K) (hR : AnalyticOnNhd ℝ R K)
    (hpos : ∀ z ∈ K, 0 < slope p z) (μ : Measure X) [IsFiniteMeasure μ] :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (B : Y → ℂ), ContDiff ℝ ∞ B →
      ∀ M D : ℝ, 0 ≤ M → 1 ≤ D → ∀ n : ℕ,
      (∀ z ∈ K, ∀ j ≤ n+2, ‖iteratedFDeriv ℝ j B (R z)‖ ≤ M * (D*(n+2:ℕ)) ^ j) →
      ∀ J : Set ℝ, IsOpen J → Convex ℝ J →
      ∀ r A : ℝ, 0 ≤ r → 0 ≤ A → ∀ (a : ℕ → X → ℂ) (u : ℕ → X → E),
      (∀ k, ∀ᵐ x ∂μ, ‖a k x‖ ≤ A ∧ (∀ θ ∈ J, (u k x,θ) ∈ K) ∧
        ∃ L : Set ℝ, IsCompact L ∧ L ⊆ J ∧
          ∀ θ ∈ J, B (R (u k x,θ)) ≠ 0 → θ ∈ L) →
      (∀ k, Integrable (mode p R B J r a u k) μ) →
      let T := fun k ↦ ∫ x, mode p R B J r a u k x ∂μ
      let H := 2 * (C * M * ((2 * C * D * Real.exp 1) ^ (n+2) * (n+2).factorial)) *
          volume.real (p '' K)
      Summable (fun k ↦ ‖T k‖) ∧
        ‖∑' k, T k‖ ≤ 2 * (μ.real univ * (A * H)) / (1+r)^(n+1) := by
  obtain ⟨C,hC,h⟩ := phase_integral hK hp hR hpos
  refine ⟨C,hC,?_⟩
  intro B hB M D hM hD n hb J ho hj r A hr hA a u ha hi T H
  have hH : 0 ≤ H := by
    have := zero_le_one.trans hC
    have := zero_le_one.trans hD
    unfold H
    positivity
  apply sum_modes T hr (mul_nonneg measureReal_nonneg (mul_nonneg hA hH)) n
  intro k
  let W := ((k:ℝ)+1+r)^(n+2)
  have hW : 0 < W := by unfold W; positivity
  have bd : ∀ᵐ x ∂μ, ‖mode p R B J r a u k x‖ ≤ A * H / W := by
    filter_upwards [ha k] with x hx
    obtain ⟨ha', hu, L, hL, hs, he⟩ := hx
    have hv := h B hB M D hM hD (n+2) hb _ J ho hj hu L hL hs he ((k:ℝ)+1+r)
    rw [abs_of_pos (by positivity)] at hv
    unfold mode
    rw [norm_mul, le_div_iff₀ hW, mul_assoc, mul_comm _ W]
    exact mul_le_mul ha' hv (by positivity) hA
  have hbound := norm_integral_le_of_norm_le
    (integrable_const (μ := μ) (A * H / W)) bd
  rw [integral_const, smul_eq_mul, ← mul_div_assoc] at hbound
  exact (mul_comm _ _).trans_le ((le_div_iff₀ hW).mp hbound)

end
end PhasePrototype
#print axioms PhasePrototype.integrated_modes
