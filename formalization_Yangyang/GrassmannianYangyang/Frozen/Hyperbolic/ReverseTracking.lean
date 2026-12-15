module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import GrassmannianYangyang.Library.Hyperbolic.ReverseTracking

/-!
# ReverseTracking

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2, reverse estimate.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- A continuous path with the same endpoints need only satisfy the specified one-sided bound. -/
theorem continuousReverseTracking {X : Type*} [MetricSpace X] {δ D a b : ℝ}
    (hδ : ProductBound X δ) (hD : 0 ≤ D) (hab : a ≤ b) {f c : ℝ → X}
    (hf : ContinuousOn f (Icc a b)) (hc : SegmentMap c (f a) (f b))
    (hnear : ∀ t : ℝ, t ∈ Icc a b → Metric.infDist (f t) (c '' Icc 0 (dist (f a) (f b))) ≤ D) :
    ∀ x : X, x ∈ c '' Icc 0 (dist (f a) (f b)) → Metric.infDist x (f '' Icc a b) ≤ D + δ :=
  GrassmannianYangyang.Library.Hyperbolic.continuousReverseTracking hδ hD hab hf hc hnear

end GrassmannianYangyang.Hyperbolic
