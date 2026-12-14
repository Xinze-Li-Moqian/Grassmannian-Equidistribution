module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Provider.Paper.PositiveTrace

@[expose] public noncomputable section

open Filter Set Real
open scoped Topology ContDiff
namespace GrassmannianYangyang

/-- Large closing iterates of an irrational elliptic twist with trace strictly above two. -/
theorem positiveTrace (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let closes := fun (n : ℕ) (x : ℂ) ↦
      0 < n ∧ F^[n] x = x ∧ ∀ j : ℕ, j < n → F^[j] x ∈ D
    (∀ (n : ℕ) (x : ℂ), closes n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0) →
      ∃ C : ℝ, 0 < C ∧ ∀ᶠ q : ℕ in atTop, ∃ x : ℂ, x ≠ 0 ∧ closes q x ∧
        2 < LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap ∧
        ∀ j : ℕ, j < q → ‖F^[j] x‖ ≤ C/√q :=
  Provider.positiveTrace F a b D hd hz hb ha hj hs

end GrassmannianYangyang
