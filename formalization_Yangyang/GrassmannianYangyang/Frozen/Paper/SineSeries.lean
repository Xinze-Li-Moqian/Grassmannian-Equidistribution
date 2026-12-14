module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.Real
import GrassmannianYangyang.Provider.Paper.SineSeries

@[expose] public noncomputable section

open Real
namespace GrassmannianYangyang

/-- GE-S4-sine. Uniform absolute convergence in radians. -/
theorem sineSeries
    : let a := fun (n : ℕ) (t : ℝ) ↦ (4/π)*Real.cos (2*(n+1)*t)/(4*(n+1:ℝ)^2-1)
      (∀ t : ℝ, HasSum (fun n ↦ a n t) (2/π - |Real.sin t|)) ∧
      ∃ b : ℕ → ℝ, Summable b ∧ ∀ (n : ℕ) (t : ℝ), |a n t| ≤ b n :=
  Provider.sineSeries

end GrassmannianYangyang
