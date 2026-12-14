module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront

@[expose] public noncomputable section

open Set Filter Module TopologicalSpace
open scoped ContDiff RealInnerProductSpace Topology
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
local notation "Func" => (E → ℂ) →ₗ[ℂ] H

/-- Strohmaier–Witten B.1 and B.2, using linear extensions read on the indicated tests. -/
theorem externalWaveCriterion (u : Func) (p ξ : E) (hne : ξ ≠ 0) :
    let test := fun (U : Set E) (f : E → ℂ) ↦
      ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧ tsupport f ⊆ U
    let bound := fun (K : Set E) (m : ℕ) (C : ℝ) (v : Func) (f : E → ℂ) ↦
      ∀ b : ℝ, 0 ≤ b → (∀ j : ℕ, j ≤ m → ∀ x : E, x ∈ K →
        ‖iteratedFDeriv ℝ j f x‖ ≤ b) → ‖v f‖ ≤ C*b
    let cone := fun Γ : Set E ↦ IsOpen Γ ∧ ξ ∈ Γ ∧ 0 ∉ Γ ∧
      ∀ t : ℝ, 0 < t → ∀ y : E, y ∈ Γ → t • y ∈ Γ
    (∀ K : Set E, IsCompact K → ∃ (m : ℕ) (C : ℝ), 0 < C ∧
      ∀ f : E → ℂ, test K f → bound K m C u f) →
    ((∃ (χ : E → ℂ) (W Γ : Set E) (C δ : ℝ), test univ χ ∧ (∀ᶠ x in 𝓝 p, χ x = 1) ∧
      IsOpen W ∧ p ∈ W ∧ cone Γ ∧ 0 < C ∧ 0 < δ ∧ ∀ x η : E, x ∈ W → η ∈ Γ →
        ‖u (fun y ↦ χ y * Complex.exp ((-‖η‖/2 * ‖x-y‖^2 : ℝ) -
          Complex.I * (⟪y-x,η⟫ : ℂ)))‖ ≤ C * Real.exp (-δ*‖η‖)) ↔
      ∃ (W K Γ : Set E) (v : ℕ → Func) (m : ℕ) (C : ℝ),
        IsOpen W ∧ p ∈ W ∧ IsCompact K ∧ cone Γ ∧ 0 < C ∧
        ∀ n : ℕ, 1 ≤ n → (∀ f : E → ℂ, ContDiff ℝ ∞ f → bound K m C (v n) f) ∧
          (∀ f : E → ℂ, test W f → v n f = u f) ∧ ∀ y : E, y ∈ Γ →
          ‖y‖^n * ‖((2*Real.pi) ^ (-(finrank ℝ E : ℝ)/2)) •
            v n (fun x ↦ Complex.exp (-Complex.I * (⟪x,y⟫ : ℂ)))‖ ≤
            C * (C*(n+1))^n) := by sorry

end GrassmannianYangyang
