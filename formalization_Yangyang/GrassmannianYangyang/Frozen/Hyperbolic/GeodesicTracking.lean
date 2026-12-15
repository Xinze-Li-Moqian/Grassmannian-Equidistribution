module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import GrassmannianYangyang.Library.Hyperbolic.GeodesicTracking

/-!
# GeodesicTracking

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, Morse_Gromov_theorem.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The input map is arbitrary with the interval-local quasi-geodesic bounds. -/
theorem geodesicMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92 * L^2 * (C+δ) :=
  GrassmannianYangyang.Hyperbolic.Provider.geodesicMorseTracking hδ hX hf hc

end GrassmannianYangyang.Hyperbolic
