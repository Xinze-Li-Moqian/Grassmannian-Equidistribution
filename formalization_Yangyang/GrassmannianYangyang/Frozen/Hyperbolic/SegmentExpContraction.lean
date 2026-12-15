module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import GrassmannianYangyang.Library.Hyperbolic.SegmentExpContraction

/-!
# SegmentExpContraction

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The path hypothesis is only an upper quasi-geodesic estimate. -/
theorem segmentExpContraction {X : Type*} [MetricSpace X] {δ η a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + C / 2 ≤ D)
    {G : Set X} {g₀ g₁ pa pb : X} (hG : SegmentBetween G g₀ g₁)
    {f : ℝ → X} (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - C / 2) * Real.log 2 / (5 * η))) :=
  GrassmannianYangyang.Hyperbolic.Provider.segmentExpContraction hδ hX hη hab hL hC hD hG hpa hpb hf hfar

end GrassmannianYangyang.Hyperbolic
