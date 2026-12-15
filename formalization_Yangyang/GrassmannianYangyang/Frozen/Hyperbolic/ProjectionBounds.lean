module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
import GrassmannianYangyang.Library.Hyperbolic.ProjectionBounds

/-!
# ProjectionBounds

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both proj_along_quasiconvex_contraction lemmas.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The set G can be arbitrary. -/
theorem projectionBounds {X : Type*} [MetricSpace X] {δ K : ℝ}
    (hδ : ProductBound X δ) {G : Set X} (hG : IsQuasiconvex K G)
    {x y px py : X} (hx : IsProjection G x px) (hy : IsProjection G y py) :
    (∀ q : X, q ∈ G → dist x px + dist px q ≤ dist x q + 4 * δ + 2 * K) ∧
    (dist px py ≤ dist x y + 4 * δ + 2 * K) ∧
    (dist px py ≤ max (5 * δ + 2 * K)
      (dist x y - dist x px - dist y py + 10 * δ + 4 * K)) :=
  GrassmannianYangyang.Library.Hyperbolic.projectionBounds hδ hG hx hy

end GrassmannianYangyang.Hyperbolic
