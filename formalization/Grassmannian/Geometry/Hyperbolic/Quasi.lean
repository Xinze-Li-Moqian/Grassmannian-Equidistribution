module

public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Real

/-!
# Interval-local quasi-geodesic inequalities

The vocabulary for the Morse tracking proof follows Sébastien Gouëzel's AFP
entry `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace Grassmannian.Surfaces.Hyperbolic

/-- Interval-local quasi-geodesic inequalities. -/
def QuasiGeodesicOn {X : Type*} [MetricSpace X] (a b L C : ℝ)
    (f : ℝ → X) : Prop :=
  a ≤ b ∧ 1 ≤ L ∧ 0 ≤ C ∧
    ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b →
      |s - t| / L - C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L * |s - t| + C

end Grassmannian.Surfaces.Hyperbolic
