module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
import GrassmannianYangyang.Library.Hyperbolic.RadialContraction

/-!
# RadialContraction

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting_aux.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- G is a specified segment with endpoint witnesses g₀,g₁. -/
theorem radialContraction {X : Type*} [MetricSpace X] {δ η C M : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ ≤ η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ x y px py : X} (hG : SegmentBetween G g₀ g₁)
    (hx : IsProjection G x px) (hy : IsProjection G y py)
    {c d : ℝ → X} (hc : SegmentMap c px x) (hd : SegmentMap d py y)
    (hxy : dist x y ≤ 10 * η + C) (hM : 15 * η / 2 ≤ M)
    (hMx : M + 5 * η + C / 2 ≤ dist px x) (hMy : M + 5 * η + C / 2 ≤ dist py y) :
    dist (c M) (d M) ≤ 5 * η :=
  GrassmannianYangyang.Library.Hyperbolic.radialContraction hδ hX hη hC hG hx hy hc hd hxy hM hMx hMy

end GrassmannianYangyang.Hyperbolic
