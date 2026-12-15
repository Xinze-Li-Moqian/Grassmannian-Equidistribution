module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import GrassmannianYangyang.Library.Hyperbolic.TriangleSide

/-!
# TriangleSide

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Gromov_Hyperbolicity.thy, dist_triangle_side_middle, infdist_triangle_side, dist_le_max_dist_triangle.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The center lies at product distance from the segment’s initial endpoint. -/
theorem triangleSideBounds {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z : X} {c : ℝ → X} (hc : SegmentMap c x y) :
    let G : Set X := c '' Icc 0 (dist x y)
    (dist z (c (Metric.gromovProduct x z y)) ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (Metric.gromovProduct z x y ≤ Metric.infDist z G ∧
      Metric.infDist z G ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (∀ m : X, m ∈ G → dist m z ≤ max (dist x z) (dist y z) + δ) :=
  GrassmannianYangyang.Library.Hyperbolic.triangleSideBounds hδ hc

end GrassmannianYangyang.Hyperbolic
