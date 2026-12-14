module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import GrassmannianYangyang.Provider.Paper.BumpIndex

@[expose] public noncomputable section

open Set
open scoped ContDiff

namespace GrassmannianYangyang

/-- The boundary term cancels for either common endpoint sign. A positive
curvature increment on an interior interval then makes the index negative. -/
theorem bumpIndex (T σ ε : ℝ) (hT : 0 < T) (hσ : σ = -1 ∨ σ = 1) (hε : 0 < ε)
    (y K χ : ℝ → ℝ) (hy : ContDiff ℝ ∞ y) (hK : Continuous K) (hχ : Continuous χ)
    (hinit : (y 0, deriv y 0) ≠ (0, 0))
    (hval : y T = σ * y 0) (hvel : deriv y T = σ * deriv y 0)
    (hode : ∀ t : ℝ, deriv (deriv y) t + K t * y t = 0)
    (hnn : ∀ t ∈ Icc 0 T, 0 ≤ χ t) (hpos : ∃ t ∈ Ioo 0 T, 0 < χ t) :
    (∫ t in (0 : ℝ)..T, (deriv y t) ^ 2 - (K t + ε * χ t) * y t ^ 2) =
      -ε * (∫ t in (0 : ℝ)..T, χ t * y t ^ 2) ∧
    -ε * (∫ t in (0 : ℝ)..T, χ t * y t ^ 2) < 0 :=
  Provider.bumpIndex T σ ε hT hσ hε y K χ hy hK hχ hinit hval hvel hode hnn hpos

end GrassmannianYangyang
