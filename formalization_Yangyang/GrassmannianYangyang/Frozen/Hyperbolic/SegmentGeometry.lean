module

public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
import GrassmannianYangyang.Library.Hyperbolic.SegmentGeometry

/-!
# SegmentGeometry

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Isometries.thy, geodesic_segment_dist, geodesic_subsegment_exists, geodesic_segment_topology.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The subsegment is oriented from the first stated point to the second. -/
theorem segmentGeometry {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    IsCompact G ∧ x ∈ G ∧ y ∈ G ∧
    (∀ u v : X, u ∈ G → v ∈ G →
      dist u v = |dist x u - dist x v| ∧
        ∃ H : Set X, H ⊆ G ∧ SegmentBetween H u v) :=
  GrassmannianYangyang.Library.Hyperbolic.segmentGeometry hG

end GrassmannianYangyang.Hyperbolic
