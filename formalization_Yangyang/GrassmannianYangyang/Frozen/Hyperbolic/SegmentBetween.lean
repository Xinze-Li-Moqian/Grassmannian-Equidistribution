module

public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap

/-!
# SegmentBetween

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Isometries.thy, geodesic_segment_between.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Use the exact image of a total segment map on the interval [0,d(x,y)]. -/
def SegmentBetween {X : Type*} [MetricSpace X] (G : Set X) (x y : X) : Prop :=
  ∃ c : ℝ → X, SegmentMap c x y ∧ G = c '' Icc 0 (dist x y)

end GrassmannianYangyang.Hyperbolic
