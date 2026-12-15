module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import GrassmannianYangyang.Library.Hyperbolic.ThinPolygons

/-!
# ThinPolygons

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Gromov_Hyperbolicity.thy, thin_triangles1, thin_triangles and thin_quadrilaterals.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Each side is a specified segment. -/
theorem thinPolygons {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y z u : X, ∀ A B C : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C x z → u ∈ C →
      Metric.infDist u (A ∪ B) ≤ 4 * δ) ∧
    (∀ x y z t u : X, ∀ A B C D : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C z t →
      SegmentBetween D x t → u ∈ D → Metric.infDist u (A ∪ B ∪ C) ≤ 8 * δ) :=
  GrassmannianYangyang.Library.Hyperbolic.thinPolygons hδ hX

end GrassmannianYangyang.Hyperbolic
