module

public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap

/-!
# Geodesic

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Isometries.thy, geodesic_space.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Every ordered pair, including a coincident pair, admits a segment parametrization. -/
def HasSegments (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y : X, ∃ c : ℝ → X, SegmentMap c x y

end GrassmannianYangyang.Hyperbolic
