module

public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Real

/-!
# Unit-speed parametrization of a geodesic segment

The vocabulary for the Morse tracking proof follows Sébastien Gouëzel's AFP
entry `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace Grassmannian.Surfaces.Hyperbolic

/-- Unit-speed parametrization of a geodesic segment. -/
def SegmentMap {X : Type*} [MetricSpace X] (c : ℝ → X) (x y : X) : Prop :=
  c 0 = x ∧ c (dist x y) = y ∧
    ∀ s t : ℝ, s ∈ Icc 0 (dist x y) → t ∈ Icc 0 (dist x y) →
      dist (c s) (c t) = |s - t|

end Grassmannian.Surfaces.Hyperbolic
