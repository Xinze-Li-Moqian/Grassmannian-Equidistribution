module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import GrassmannianYangyang.Provider.Paper.AngularCutoffs

@[expose] public noncomputable section

open Filter Set
open scoped ContDiff Topology
namespace GrassmannianYangyang

/-- GE-S3-cut. One compact support and common identity neighborhood. -/
theorem angularCutoffs
    (J : Set ℝ) (hj : IsOpen J) (x : ℝ) (hx : x ∈ J) :
    ∃ a b : ℝ, Icc a b ⊆ J ∧ ∃ C : ℝ, 0 < C ∧ ∃ ψ : ℕ → ℝ → ℝ,
    (∀ᶠ t in 𝓝 x, ∀ n : ℕ, ψ n t = 1) ∧ ∀ n : ℕ, 1 ≤ n →
      ContDiff ℝ ∞ (ψ n) ∧ tsupport (ψ n) ⊆ Icc a b ∧
      (∀ j : ℕ, j ≤ 2 → ∀ t : ℝ, |iteratedDeriv j (ψ n) t| ≤ C) ∧
      ∀ t : ℝ, |iteratedDeriv (n+2) (ψ n) t| ≤ C*(C*n)^n :=
  Provider.angularCutoffs J hj x hx

end GrassmannianYangyang
