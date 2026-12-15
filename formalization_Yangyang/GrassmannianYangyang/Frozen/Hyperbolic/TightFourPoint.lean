module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import GrassmannianYangyang.Library.Hyperbolic.TightFourPoint

/-!
# TightFourPoint

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Lang Prop.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Transfer the four-point inequality with its additive parameter K unchanged. -/
theorem tightFourPoint {X : Type*} [MetricSpace X] [Nonempty X] {K : ℝ}
    (hX : ∀ x y z w : X, dist x z + dist y w ≤
      max (dist x y + dist z w) (dist x w + dist y z) + K)
    {f g h j : X → ℝ}
    (hf : IsTightFunction f) (hg : IsTightFunction g) (hh : IsTightFunction h)
    (hj : IsTightFunction j) :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    D f h + D g j ≤ max (D f g + D h j) (D f j + D g h) + K :=
  GrassmannianYangyang.Library.Hyperbolic.tightFourPoint hX hf hg hh hj

end GrassmannianYangyang.Hyperbolic
