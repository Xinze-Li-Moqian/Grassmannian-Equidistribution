module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
import GrassmannianYangyang.Library.Hyperbolic.FourPoint

/-!
# FourPoint

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Gromov_Hyperbolicity.thy, hyperb_quad_ineq and Gromov_hyperbolic_subsetI2.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The product predicate includes nonnegativity. -/
theorem productBound_iff_fourPoint {X : Type*} [MetricSpace X] (δ : ℝ)
    (hδ : 0 ≤ δ) :
    ProductBound X δ ↔ ∀ x y z w : X,
      dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ :=
  GrassmannianYangyang.Library.Hyperbolic.productBound_iff_fourPoint δ hδ

end GrassmannianYangyang.Hyperbolic
