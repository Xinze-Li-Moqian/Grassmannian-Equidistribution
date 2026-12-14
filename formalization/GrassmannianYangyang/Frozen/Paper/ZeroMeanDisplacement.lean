module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Provider.Paper.ZeroMeanDisplacement

@[expose] public noncomputable section

open Filter Set Real
open scoped Topology ContDiff
namespace GrassmannianYangyang
local notation "Plane" => ℝ × ℝ

/-- GE-S3-action. Exactness along the resonance graph. -/
theorem zeroMeanDisplacement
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
    let graph := fun (G : Plane → Plane) (m : ℤ) (h : ℝ → ℝ) ↦
      ContDiff ℝ ∞ h ∧ Function.Periodic h (2*π) ∧ (∀ t : ℝ, h t ∈ ann) ∧
      ∀ t s : ℝ, s ∈ ann → ((G (t,s)).1 = t + 2*π*m ↔ s = h t) ∧
        0 < b * deriv (fun y ↦ (G (t,y)).1) s
    ∀ᶠ q : ℕ in atTop, ∀ G : Plane → Plane, lift q large G →
      ∀ (m : ℤ) (h : ℝ → ℝ), graph (G^[q]) m h →
        (∫ t in (0:ℝ)..2*π, (G^[q] (t,h t)).2 - h t) = 0 :=
  Provider.zeroMeanDisplacement F a b D hd hz hb ha hj hs

end GrassmannianYangyang
