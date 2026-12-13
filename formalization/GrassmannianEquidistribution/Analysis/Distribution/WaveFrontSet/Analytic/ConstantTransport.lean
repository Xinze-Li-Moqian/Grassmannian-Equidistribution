module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.VectorField
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Smooth.Transport

/-!
# Constant transport in the physical frequency convention

We specialize the analytic characteristic inclusion to the model in the notes.
-/

public section

open LineDeriv TopologicalSpace
open scoped Distributions RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {Ω : Opens E}
  {u : 𝓓'(Ω, ℂ)} {v p ξ : E}

/-- Iterated integration by parts in the angular frequency convention. -/
theorem cutoffFourier_lineDeriv (hu : ∂_{v} u = 0) (φ : 𝓓(Ω, ℂ)) (η : E) (k : ℕ) :
    cutoffFourier u (∂^{fun _ : Fin k ↦ v} φ) η =
      (Complex.I * ⟪v, η⟫ : ℂ) ^ k * cutoffFourier u φ η := by
  rw [cutoffFourier, cutoffFourier, localFourier_cutoff_derivatives hu,
    real_inner_smul_right]
  congr 2
  push_cast
  have hp : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  field_simp

variable [FiniteDimensional ℝ E]

/-- Off the characteristic hyperplane, a solution of constant transport has a
bounded sequence of cutoffs with the analytic estimate. -/
theorem analyticCutoffs_of_lineDeriv_eq_zero (hu : ∂_{v} u = 0) (hp : p ∈ Ω)
    (hn : ⟪v, ξ⟫ ≠ 0) : HasAnalyticCutoffs u p ξ :=
  analyticCutoffs_of_transport (v := fun _ : Unit ↦ v) (a := fun _ _ ↦ 1)
    (fun _ ↦ contDiff_const) (by simpa using hu) hp
    (fun _ ↦ analyticAt_const) (by simpa using hn)

/-- Analytic characteristic inclusion in the constant-coefficient model. -/
theorem inner_eq_zero_of_analytic_transport (hu : ∂_{v} u = 0)
    (hw : (p, ξ) ∈ chartAnalyticWaveFrontSet u) : ⟪v, ξ⟫ = 0 :=
  by_contra fun hn ↦ hw.2.2
    ((analyticCutoffs_of_lineDeriv_eq_zero hu hw.1 hn).isAnalyticDirection hw.1)

end GrassmannianEquidistribution.Microlocal
