module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Potential for the forward Morse induction

The vocabulary for the Morse tracking proof follows Sébastien Gouëzel's AFP
entry `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace Grassmannian.Surfaces.Hyperbolic

/-- Potential for the forward Morse induction. -/
def morsePotential (η L C t : ℝ) : ℝ :=
  L ^ 2 * (83 * η + 11 * C / 2) - 2 * η +
    (3200 * L ^ 2 * η * Real.exp (- (459 / 50 : ℝ) * Real.log 2) / Real.log 2) *
      (1 - Real.exp (- (11 * Real.log 2 / (2000 * η * L)) * t))

end Grassmannian.Surfaces.Hyperbolic
