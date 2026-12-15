module

public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.MetricSpace.GromovProduct

/-!
# The four-point Gromov product bound

The vocabulary for the Morse tracking proof follows Sébastien Gouëzel's AFP
entry `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace Grassmannian.Surfaces.Hyperbolic

/-- The four-point Gromov product bound. -/
def ProductBound (X : Type*) [MetricSpace X] (δ : ℝ) : Prop :=
  0 ≤ δ ∧ ∀ x y z w : X,
    min (Metric.gromovProduct w x y) (Metric.gromovProduct w y z) - δ ≤
      Metric.gromovProduct w x z

end Grassmannian.Surfaces.Hyperbolic
