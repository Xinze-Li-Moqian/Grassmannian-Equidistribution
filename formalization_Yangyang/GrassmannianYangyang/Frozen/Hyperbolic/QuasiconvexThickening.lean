module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import GrassmannianYangyang.Library.Hyperbolic.QuasiconvexThickening

/-!
# QuasiconvexThickening

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Use exactly the union of closed balls, including radius zero. -/
theorem quasiconvexThickening {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y : X, ∀ G : Set X, SegmentBetween G x y → IsQuasiconvex 0 G) ∧
    (∀ K r : ℝ, ∀ G : Set X, IsQuasiconvex K G → 0 ≤ r →
      IsQuasiconvex (K + 8 * δ) (⋃ g ∈ G, Metric.closedBall g r)) :=
  GrassmannianYangyang.Library.Hyperbolic.quasiconvexThickening hδ hX

end GrassmannianYangyang.Hyperbolic
