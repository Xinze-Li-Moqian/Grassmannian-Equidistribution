module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
import GrassmannianYangyang.Library.Hyperbolic.DyadicContraction

/-!
# DyadicContraction

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting, local Main.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- There are exactly 2^k links, so the indexed points range from 0 through 2^k inclusive. -/
theorem dyadicContraction {X : Type*} [MetricSpace X] {δ η C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁)
    (k : ℕ) (g p : ℕ → X)
    (hp : ∀ i : ℕ, i ≤ 2 ^ k → IsProjection G (g i) (p i))
    (hfar : ∀ i : ℕ, i ≤ 2 ^ k → 5 * η * (k : ℝ) + 15 * η / 2 + C / 2 ≤ dist (p i) (g i))
    (hstep : ∀ i : ℕ, i < 2 ^ k → dist (g i) (g (i + 1)) ≤ 10 * η + C) :
    dist (p 0) (p (2 ^ k)) ≤ 5 * δ :=
  GrassmannianYangyang.Library.Hyperbolic.dyadicContraction hδ hX hη hC hG k g p hp hfar hstep

end GrassmannianYangyang.Hyperbolic
