module

public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# An attained nearest point

The vocabulary for the Morse tracking proof follows Sébastien Gouëzel's AFP
entry `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace Grassmannian.Surfaces.Hyperbolic

/-- An attained nearest point. -/
def IsProjection {X : Type*} [MetricSpace X] (G : Set X) (x p : X) : Prop :=
  p ∈ G ∧ dist x p = Metric.infDist x G

end Grassmannian.Surfaces.Hyperbolic
