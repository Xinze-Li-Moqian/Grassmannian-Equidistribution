module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import GrassmannianYangyang.Library.Hyperbolic.CylinderSearch

/-!
# CylinderSearch

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Ind_k in case 2.2.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The path is on the oriented outer interval [u,l]. -/
theorem morseCylinderSearch {X : Type*} [MetricSpace X] {δ η L C u l d : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hL : 1 ≤ L) (hC : 0 ≤ C) (hul : u ≤ l) (hd : 55 * η + 4 * C ≤ d)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁) {f p : ℝ → X}
    (hf : ContinuousOn f (Icc u l))
    (hup : ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc u l → dist (f s) (f t) ≤ L * |s-t| + C)
    (hp : ∀ t : ℝ, t ∈ Icc u l → IsProjection G (f t) (p t))
    (hfar : ∀ t : ℝ, t ∈ Icc u l → d ≤ Metric.infDist (f t) G)
    (hgap : 14 * η ≤ dist (p u) (p l)) :
    ∃ k : ℕ, ∃ s t : ℝ, s ∈ Icc u t ∧ t ∈ Icc u l ∧
      Metric.infDist (f s) G ≤ ((2 : ℝ) ^ (k+2) - 1) * d ∧
      5 * η ≤ 4 * Real.exp (Real.log 2 / 2) * L * (t-s) *
        Real.exp (-((2 : ℝ) ^ k * d - C / 2 - (if k = 0 then 0 else 8 * η)) *
          Real.log 2 / (5 * η)) :=
  GrassmannianYangyang.Library.Hyperbolic.morseCylinderSearch hδ hX hη hL hC hul hd hG hf hup hp hfar hgap

end GrassmannianYangyang.Hyperbolic
