module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import GrassmannianYangyang.Library.Hyperbolic.TightRetraction

/-!
# TightRetraction

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Lang §3, Prop.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Admissible means d(x,y)≤f(x)+f(y) for all pairs. -/
theorem existsTightRetraction {X : Type*} [MetricSpace X] [Nonempty X] :
    let A : (X → ℝ) → Prop := fun f => ∀ x y : X, dist x y ≤ f x + f y
    ∃ P : (X → ℝ) → (X → ℝ),
      (∀ f : X → ℝ, A f → IsTightFunction (P f)) ∧
      (∀ f : X → ℝ, IsTightFunction f → P f = f) ∧
      ∀ f g : X → ℝ, ∀ r : ℝ, A f → A g →
        (∀ x : X, |f x - g x| ≤ r) → ∀ x : X, |P f x - P g x| ≤ r :=
  GrassmannianYangyang.Library.Hyperbolic.existsTightRetraction

end GrassmannianYangyang.Hyperbolic
