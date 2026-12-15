module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
import GrassmannianYangyang.Library.Hyperbolic.ProjectionFirstCrossing

/-!
# ProjectionFirstCrossing

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, both quasi_convex_projection_small_gaps lemmas.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The nearest-point selection p need not be continuous. -/
theorem projectionFirstCrossing {X : Type*} [MetricSpace X] {δ η K a b d : ℝ}
    (hδ : ProductBound X δ) (hη : δ < η) {G : Set X} (hG : IsQuasiconvex K G)
    {f p : ℝ → X} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hp : ∀ t : ℝ, t ∈ Icc a b → IsProjection G (f t) (p t))
    (hd : d ∈ Icc (4 * η + 2 * K) (dist (p a) (p b))) :
    ∃ t : ℝ, t ∈ Icc a b ∧ dist (p a) (p t) ∈ Icc (d - 4 * η - 2 * K) d ∧
      ∀ s : ℝ, s ∈ Icc a t → dist (p a) (p s) ≤ d :=
  GrassmannianYangyang.Library.Hyperbolic.projectionFirstCrossing hδ hη hG hab hf hp hd

end GrassmannianYangyang.Hyperbolic
