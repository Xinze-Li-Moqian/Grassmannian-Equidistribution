module

public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Quasiconvex

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, quasiconvex.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- For each pair in G at least one witness segment stays within infimum distance K of G. -/
def IsQuasiconvex {X : Type*} [MetricSpace X] (K : ℝ) (G : Set X) : Prop :=
  0 ≤ K ∧ ∀ x y : X, x ∈ G → y ∈ G →
    ∃ H : Set X, SegmentBetween H x y ∧ ∀ z : X, z ∈ H → Metric.infDist z G ≤ K

end GrassmannianYangyang.Hyperbolic
