module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Provider.Paper.AnnularIteration

@[expose] public noncomputable section

open Filter Set Real
open scoped Topology ContDiff
namespace GrassmannianYangyang
local notation "Plane" => ℝ × ℝ

/-- GE-S3-iterate. Control of every prefix and the final C¹ error. -/
theorem annularIteration
    (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let chart := fun (q : ℕ) (p : Plane) ↦
      (√(2*p.2/q) : ℂ) * Complex.exp (Complex.I*p.1)
    let lift := fun (q : ℕ) (J : Set ℝ) (G : Plane → Plane) ↦
      ∀ p : Plane, p.2 ∈ J → chart q p ∈ D ∧ chart q (G p) = F (chart q p) ∧
        0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p
    let ann := Icc (π/|b|) (5*π/|b|)
    let large := Icc (π/(2*|b|)) (6*π/|b|)
    let close := fun (G H : Plane → Plane) (J : Set ℝ) (r : ℝ) ↦
      ∀ p : Plane, p.2 ∈ J → ‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ r
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ q : ℕ in atTop, ∀ G : Plane → Plane, lift q large G →
      (∀ p : Plane, p.2 ∈ ann → ∀ j : ℕ, j ≤ q → (G^[j] p).2 ∈ large) ∧
      close (G^[q]) (fun p ↦ (p.1+q*a+b*p.2,p.2)) ann (C/√q) :=
  Provider.annularIteration F a b D hd hz hb ha hj hs

end GrassmannianYangyang
