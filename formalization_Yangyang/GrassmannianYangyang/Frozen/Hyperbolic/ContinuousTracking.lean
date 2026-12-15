module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import GrassmannianYangyang.Library.Hyperbolic.ContinuousTracking

/-!
# ContinuousTracking

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The hypothesis is continuity on the compact interval. -/
theorem continuousMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤
      L ^ 2 * (11 * C / 2 + 92 * δ) :=
  GrassmannianYangyang.Hyperbolic.Provider.continuousMorseTracking hδ hX hf hcont hc

end GrassmannianYangyang.Hyperbolic
