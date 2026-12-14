module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Provider.Paper.LocalHyperbolicCycle

@[expose] public noncomputable section

open Filter Set Real
open scoped Topology ContDiff
namespace GrassmannianYangyang
local notation "Plane" => ℝ × ℝ

/-- GE-L3-local. Hyperbolicity by the area-one real trace criterion. -/
theorem localHyperbolicCycle
    (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let closes := fun (n : ℕ) (x : ℂ) ↦
      0 < n ∧ F^[n] x = x ∧ ∀ j : ℕ, j < n → F^[j] x ∈ D
    (∀ (n : ℕ) (x : ℂ), closes n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0) →
      ∀ U : Set ℂ, U ∈ 𝓝 (0 : ℂ) → ∃ (q : ℕ) (x : ℂ), x ≠ 0 ∧ closes q x ∧
        (∀ j : ℕ, j < q → F^[j] x ∈ U) ∧
        2 < |LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap| :=
  Provider.localHyperbolicCycle F a b D hd hz hb ha hj hs

end GrassmannianYangyang
