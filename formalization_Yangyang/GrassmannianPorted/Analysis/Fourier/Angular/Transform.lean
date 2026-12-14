-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Transform.lean (last changed d40ad8a472, sha256 8a2127ca410524c11763f4e24d20739e9289d1def66fc4b57846a6fa4a11fd41).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Fourier.FourierTransform

/-!
# Fourier transform in angular frequency
-/

@[expose] public section

noncomputable section

open Complex MeasureTheory
open scoped FourierTransform

namespace GrassmannianEquidistribution.Microlocal

/-- Fourier transform on the real line with phase exp(-i θ t). -/
def angularFourier (f : ℝ → ℂ) (t : ℝ) : ℂ :=
  𝓕 f ((2 * Real.pi)⁻¹ * t)

/-- The transform at angular frequency t, without a factor of 2π in the phase. -/
theorem angularFourier_eq_integral (f : ℝ → ℂ) (t : ℝ) :
    angularFourier f t = ∫ y : ℝ, exp (-I * t * y) * f y := by
  rw [angularFourier, Real.fourier_real_eq_integral_exp_smul]
  refine integral_congr_ae (.of_forall fun y ↦ ?_)
  beta_reduce
  rw [smul_eq_mul]
  congr 2
  push_cast
  have hp : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  field_simp

end GrassmannianEquidistribution.Microlocal
