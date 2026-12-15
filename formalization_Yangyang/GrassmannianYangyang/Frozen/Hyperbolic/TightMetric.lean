module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import GrassmannianYangyang.Library.Hyperbolic.TightMetric

/-!
# TightMetric

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Lang §3, (3.1)–(3.2).
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- D is the sup distance on tight functions, which is finite by the shared basepoint bound. -/
theorem tightMetricBounds {X : Type*} [MetricSpace X] [Nonempty X] :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    (∀ x : X, IsTightFunction (dist x)) ∧
    (∀ f : X → ℝ, IsTightFunction f → ∀ x : X, D f (dist x) = f x) ∧
    (∀ f g : X → ℝ, IsTightFunction f → IsTightFunction g →
      BddAbove (Set.range (fun x : X => |f x - g x|)) ∧
      ∀ r : ℝ, (D f g ≤ r ↔ ∀ x : X, |f x - g x| ≤ r) ∧
        (D f g ≤ r ↔ ∀ x y : X, dist x y - f x - g y ≤ r)) :=
  GrassmannianYangyang.Library.Hyperbolic.tightMetricBounds

end GrassmannianYangyang.Hyperbolic
