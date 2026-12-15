module

public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
import GrassmannianYangyang.Library.Hyperbolic.ThickProjection

/-!
# ThickProjection

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Isometries.thy, proj_set_geodesic_same_basepoint and proj_set_thickening'.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The closed-ball thickening is the union over all centers in G. -/
theorem thickProjection {X : Type*} [MetricSpace X] {G : Set X} {x p : X}
    (hp : IsProjection G x p) {c : ℝ → X} (hc : SegmentMap c p x)
    {D E : ℝ} (hD : 0 ≤ D) (hDE : D ≤ E) (hE : E ≤ dist p x) :
    IsProjection (⋃ g ∈ G, Metric.closedBall g D) (c E) (c D) ∧
      Metric.infDist (c E) (⋃ g ∈ G, Metric.closedBall g D) = E - D :=
  GrassmannianYangyang.Hyperbolic.Provider.thickProjection hp hc hD hDE hE

end GrassmannianYangyang.Hyperbolic
