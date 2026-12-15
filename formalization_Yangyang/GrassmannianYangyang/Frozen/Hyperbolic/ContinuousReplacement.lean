module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Lipschitz
import GrassmannianYangyang.Library.Hyperbolic.ContinuousReplacement

/-!
# ContinuousReplacement

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Isometries.thy, quasi_geodesic_made_lipschitz.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The conclusion with image loss 2C is separate from the pointwise loss 4C. -/
theorem continuousReplacement {X : Type*} [MetricSpace X] (hX : HasSegments X)
    {a b L C : ℝ} {f : ℝ → X} (hf : QuasiGeodesicOn a b L C f)
    (hsep : 2*C ≤ dist (f a) (f b)) :
    ∃ g : ℝ → X, ContinuousOn g (Icc a b) ∧ g a = f a ∧ g b = f b ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      QuasiGeodesicOn a b L (4*C) g ∧ LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C :=
  GrassmannianYangyang.Hyperbolic.Provider.continuousReplacement hX hf hsep

end GrassmannianYangyang.Hyperbolic
