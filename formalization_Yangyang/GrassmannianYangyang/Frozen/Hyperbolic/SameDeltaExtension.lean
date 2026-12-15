module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import Mathlib.Topology.MetricSpace.Isometry
import GrassmannianYangyang.Library.Hyperbolic.SameDeltaExtension

/-!
# SameDeltaExtension

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Lang Prop.
-/

@[expose] public noncomputable section

open Set

universe u

namespace GrassmannianYangyang.Hyperbolic

/-- Nonemptiness is used to form the tight span and is supplied by f(a) in the paper theorem. -/
theorem sameDeltaGeodesicExtension (X : Type u) [MetricSpace X] [Nonempty X]
    {δ : ℝ} (hδ : ProductBound X δ) :
    ∃ Y : Type u, ∃ m : MetricSpace Y,
      letI : MetricSpace Y := m
      ∃ i : X → Y, Isometry i ∧ ProductBound Y δ ∧ HasSegments Y :=
  GrassmannianYangyang.Hyperbolic.Provider.sameDeltaGeodesicExtension X hδ

end GrassmannianYangyang.Hyperbolic
