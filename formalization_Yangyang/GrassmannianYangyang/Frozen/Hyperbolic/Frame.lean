module

public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import Mathlib.Topology.MetricSpace.GromovProduct

/-!
# Frame

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, geometric setup.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The connector starts at f(z). -/
def MorseFrame {X : Type*} [MetricSpace X] (η u l z r v : ℝ)
    (f p : ℝ → X) (H : Set X) (m : X) : Prop :=
  l ∈ Icc u z ∧ r ∈ Icc z v ∧ SegmentBetween H (f z) m ∧
    (∀ t : ℝ, t ∈ Icc u v → IsProjection H (f t) (p t)) ∧
    14 * η ≤ dist (p u) (p l) ∧ 14 * η ≤ dist (p v) (p r) ∧
    (∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc r v → dist (p s) (p t) ≤ 20 * η) ∧
    ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc r v →
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η

end GrassmannianYangyang.Hyperbolic
