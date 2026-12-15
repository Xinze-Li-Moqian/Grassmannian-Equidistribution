module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Frame
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import GrassmannianYangyang.Frozen.Hyperbolic.Potential
import GrassmannianYangyang.Library.Hyperbolic.PotentialGain

/-!
# PotentialGain

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.2, local A/B/C.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Either the existing product already meets the target or the replacement pair loses at least η/(4λ) in span while the potential drop covers the possible product error. -/
theorem morsePotentialGain {X : Type*} [MetricSpace X] {δ η L C u l z r v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f p : ℝ → X} {H : Set X} {m : X} (hf : QuasiGeodesicOn u v L C f)
    (hcont : ContinuousOn f (Icc u v)) (hF : MorseFrame η u l z r v f p H m) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u) ∨
    ∃ s t : ℝ, s ∈ Icc u z ∧ t ∈ Icc z v ∧
      t-s + η / (4*L) ≤ v-u ∧
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η ∧
      morsePotential η L C (t-s) + 22 * η ≤ morsePotential η L C (v-u) :=
  GrassmannianYangyang.Hyperbolic.Provider.morsePotentialGain hδ hX hη hf hcont hF

end GrassmannianYangyang.Hyperbolic
