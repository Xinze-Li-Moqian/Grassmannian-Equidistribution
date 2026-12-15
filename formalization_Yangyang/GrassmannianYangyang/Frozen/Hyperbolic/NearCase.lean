module

public import GrassmannianYangyang.Frozen.Hyperbolic.Frame
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import GrassmannianYangyang.Frozen.Hyperbolic.Potential
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.GromovProduct
import GrassmannianYangyang.Library.Hyperbolic.NearCase

/-!
# NearCase

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.1 (1544–1612).
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The two supplied parameters in the outer intervals have distance at most 55η+4C from the connector. -/
theorem morseNearCase {X : Type*} [MetricSpace X] {η L C u l z r v s t : ℝ}
    (hη : 0 < η) {f p : ℝ → X} {H : Set X} {m : X}
    (hf : QuasiGeodesicOn u v L C f) (hF : MorseFrame η u l z r v f p H m)
    (hs : s ∈ Icc u l) (ht : t ∈ Icc r v)
    (hsH : Metric.infDist (f s) H ≤ 55 * η + 4 * C)
    (htH : Metric.infDist (f t) H ≤ 55 * η + 4 * C) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u) :=
  GrassmannianYangyang.Library.Hyperbolic.morseNearCase hη hf hF hs ht hsH htH

end GrassmannianYangyang.Hyperbolic
