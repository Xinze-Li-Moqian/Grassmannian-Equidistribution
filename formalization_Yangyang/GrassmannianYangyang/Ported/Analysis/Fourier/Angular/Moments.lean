-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Moments.lean (last changed 7f9e95840, sha256 e6979c034f7d4f47264166f833e26c5b6e9d18c3256b0cb78bfe3b4c833bcd2c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.CircleMeasure
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed

/-!
# Fourier coefficients of a measure on the circle

We use the character exp(-inθ) against the measure itself. In particular
the constant coefficient of a probability is one, without a second factor
of 1/(2π).
-/

@[expose] public noncomputable section

open MeasureTheory Real
open scoped ComplexConjugate

namespace GrassmannianEquidistribution

local notation "Θ" => AddCircle (2 * π)

/-- Fourier coefficient of a finite angular measure in radians. -/
def angularMoment (ν : Measure Θ) (n : ℤ) : ℂ :=
  ∫ θ, AddCircle.fourier (-n) θ ∂ν

theorem fourier_radians (n : ℤ) (θ : Θ) :
    AddCircle.fourier n θ = angularVector θ ^ n := by
  rw [AddCircle.fourier_apply, AddCircle.toCircle_zsmul, Circle.coe_zpow]
  rfl

theorem fourier_translate {T : ℝ} (n : ℤ) (x y : AddCircle T) :
    AddCircle.fourier n (x + y) = AddCircle.fourier n x * AddCircle.fourier n y := by
  simp only [AddCircle.fourier_apply, smul_add, AddCircle.toCircle_add, Circle.coe_mul]

theorem angularVector_add_pi (θ : Θ) :
    angularVector (θ + (π : Θ)) = -angularVector θ := by
  change (AddCircle.toCircle (θ + (π : Θ)) : ℂ) = _
  rw [AddCircle.toCircle_add, Circle.coe_mul]
  change angularVector θ * angularVector (π : Θ) = _
  rw [angularVector_coe, Complex.exp_pi_mul_I, mul_neg_one]

variable (ν : Measure Θ)

theorem angularMoment_neg (n : ℤ) :
    angularMoment ν (-n) = conj (angularMoment ν n) := by
  unfold angularMoment
  rw [← integral_conj]
  exact integral_congr_ae (Filter.Eventually.of_forall fun _ ↦ AddCircle.fourier_neg)

theorem angularMoment_of_antipodal
    (h : ν.map (fun θ ↦ θ + (π : Θ)) = ν) {n : ℤ} (hn : Odd n) :
    angularMoment ν n = 0 := by
  have e : angularMoment ν n = -angularMoment ν n := by
    unfold angularMoment
    conv_lhs => rw [← h, integral_map (by fun_prop : Measurable
      (fun θ : Θ ↦ θ + (π : Θ))).aemeasurable (AddCircle.fourier (-n)).continuous.aestronglyMeasurable]
    rw [← integral_neg]
    apply integral_congr_ae
    filter_upwards with θ
    rw [fourier_translate, fourier_radians (-n) (π : Θ), angularVector_coe,
      Complex.exp_pi_mul_I, hn.neg.neg_one_zpow, mul_neg_one]
  apply (mul_eq_zero.mp (show (2 : ℂ) * angularMoment ν n = 0 by
    rw [two_mul, ← eq_neg_iff_add_eq_zero]
    exact e)).resolve_left (by norm_num)

variable [IsProbabilityMeasure ν]

theorem angularMoment_zero : angularMoment ν 0 = 1 := by
  simp only [angularMoment, neg_zero, AddCircle.fourier_zero, integral_const, probReal_univ, one_smul]

theorem norm_angularMoment_le (n : ℤ) : ‖angularMoment ν n‖ ≤ 1 := by
  unfold angularMoment
  simpa only [probReal_univ, mul_one] using
    (norm_integral_le_of_norm_le_const (μ := ν) (f := AddCircle.fourier (-n)) (C := 1)
      (Filter.Eventually.of_forall fun θ ↦ (Circle.norm_coe _).le))

theorem angularMoment_haar (n : ℤ) (hn : n ≠ 0) :
    angularMoment AddCircle.haarAddCircle n = 0 := by
  have h := congrFun (AddCircle.fourierCoeff_fourier (T := 2 * π) 0) n
  simpa only [AddCircle.fourierCoeff, AddCircle.fourier_zero, smul_eq_mul, mul_one,
    Pi.single_eq_of_ne hn, angularMoment] using h

private def circleIntegral : C(Θ, ℂ) →L[ℂ] ℂ :=
  LinearMap.mkContinuous
    (⟨⟨fun f ↦ ∫ θ, f θ ∂ν, fun f g ↦ integral_add
      (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (g.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))⟩,
      fun c f ↦ integral_smul c f⟩ : C(Θ, ℂ) →ₗ[ℂ] ℂ) 1
    (fun f ↦ by
      change ‖∫ θ, f θ ∂ν‖ ≤ 1 * ‖f‖
      simpa only [one_mul, probReal_univ, mul_one] using
        (norm_integral_le_of_norm_le_const (μ := ν) (f := f)
          (Filter.Eventually.of_forall (ContinuousMap.norm_coe_le_norm f))))

theorem angularMeasure_ext (ρ : Measure Θ) [IsProbabilityMeasure ρ]
    (h : ∀ n, angularMoment ν n = angularMoment ρ n) : ν = ρ := by
  let D := circleIntegral ν - circleIntegral ρ
  have hz : Submodule.span ℂ (Set.range (@AddCircle.fourier (2 * π))) ≤ D.ker := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨n, rfl⟩
    apply LinearMap.mem_ker.mpr
    change (∫ θ, AddCircle.fourier n θ ∂ν) - (∫ θ, AddCircle.fourier n θ ∂ρ) = 0
    exact sub_eq_zero.mpr (by simpa only [angularMoment, neg_neg] using h (-n))
  have hall := Submodule.topologicalClosure_minimal _ hz D.isClosed_ker
  rw [AddCircle.span_fourier_closure_eq_top] at hall
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  let F : C(Θ, ℂ) := ⟨fun θ ↦ f θ, by fun_prop⟩
  have e := LinearMap.mem_ker.mp (hall (show F ∈ (⊤ : Submodule ℂ C(Θ, ℂ)) from Submodule.mem_top))
  change (∫ θ, (f θ : ℂ) ∂ν) - (∫ θ, (f θ : ℂ) ∂ρ) = 0 at e
  rw [integral_complex_ofReal, integral_complex_ofReal] at e
  exact Complex.ofReal_injective (sub_eq_zero.mp e)

theorem angularMeasure_eq_haar (h : ∀ n : ℤ, 0 < n → angularMoment ν n = 0) :
    ν = AddCircle.haarAddCircle := by
  apply angularMeasure_ext
  intro n
  rcases lt_trichotomy n 0 with hn | rfl | hn
  · rw [angularMoment_haar n hn.ne, ← neg_neg n, angularMoment_neg,
      h _ (neg_pos.mpr hn), map_zero]
  · rw [angularMoment_zero, angularMoment_zero]
  · rw [h n hn, angularMoment_haar n hn.ne']

end GrassmannianEquidistribution
