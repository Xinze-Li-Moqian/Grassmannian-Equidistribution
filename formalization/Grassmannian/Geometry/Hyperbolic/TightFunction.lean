module

public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Real
public import Mathlib.Order.ConditionallyCompleteLattice.Indexed

/-!
# Tight functions on a metric space

The vocabulary for the Morse tracking proof follows Sébastien Gouëzel's AFP
entry `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
The extension uses Lang, arXiv:1107.5971, §3.
-/

@[expose] public noncomputable section

open Set

namespace Grassmannian.Surfaces.Hyperbolic

/-- Tight functions on a metric space. -/
def IsTightFunction {X : Type*} [MetricSpace X] (f : X → ℝ) : Prop :=
  (∀ x y : X, dist x y ≤ f x + f y) ∧
    ∀ x : X, (⨆ y : X, dist x y - f y) = f x

end Grassmannian.Surfaces.Hyperbolic
