module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
import GrassmannianYangyang.Library.Hyperbolic.ReplacementInterpolation

/-!
# ReplacementInterpolation

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Isometries.thy, quasi_geodesic_made_lipschitz (2381–2394, 2643–2696).
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The domain mesh is supplied, with strictly positive cell widths. -/
theorem existsReplacementInterpolation {X : Type*} [MetricSpace X] (hX : HasSegments X)
    (f : ℝ → X) (n : ℕ) (p : ℕ → ℝ) (hn : 0 < n)
    (hp : ∀ i : ℕ, i < n → 0 < p (i+1) - p i) :
    ∃ g : ℝ → X, (∀ i : ℕ, i ≤ n → g (p i) = f (p i)) ∧
      ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
        t ∈ Icc (p i) (p (i+1)) →
        dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t| :=
  GrassmannianYangyang.Library.Hyperbolic.existsReplacementInterpolation hX f n p hn hp

end GrassmannianYangyang.Hyperbolic
