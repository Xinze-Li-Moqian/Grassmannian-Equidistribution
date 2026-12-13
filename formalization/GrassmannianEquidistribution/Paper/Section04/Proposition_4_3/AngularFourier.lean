module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.AbsoluteSine
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `prop:angular`, angular Fourier identity and its equality case

The identity for two different laws is used before taking the diagonal
limit. Equality for a single law needs antipodal invariance.
-/

@[expose] public noncomputable section

open MeasureTheory Real
open scoped ComplexConjugate

namespace GrassmannianEquidistribution

local notation "Θ" => AddCircle (2 * π)

/-- Average of the absolute sine of the angular difference. -/
def sineAverage (ν ρ : Measure Θ) : ℝ :=
  ∫ θ, ∫ φ, |(angularVector (θ - φ)).im| ∂ρ ∂ν

private theorem termwise_angular (ν : Measure Θ) [IsProbabilityMeasure ν]
    {F : ℤ → Θ → ℂ} {f : Θ → ℂ} (hc : ∀ n, Continuous (F n))
    (hb : ∀ n θ, ‖F n θ‖ ≤ ‖absoluteSineCoeff n‖)
    (hs : ∀ θ, HasSum (fun n ↦ F n θ) (f θ)) :
    HasSum (fun n ↦ ∫ θ, F n θ ∂ν) (∫ θ, f θ ∂ν) :=
  hasSum_integral_of_dominated_convergence (fun n _ ↦ ‖absoluteSineCoeff n‖)
    (fun n ↦ (hc n).aestronglyMeasurable) (fun n ↦ Filter.Eventually.of_forall (hb n))
    (Filter.Eventually.of_forall fun _ ↦ summable_absoluteSineCoeff.norm)
    (integrable_const _) (Filter.Eventually.of_forall hs)

private theorem character_sub (n : ℤ) (θ φ : Θ) :
    AddCircle.fourier n (θ - φ) =
      AddCircle.fourier n θ * AddCircle.fourier (-n) φ := by
  rw [sub_eq_add_neg, fourier_translate, AddCircle.fourier_apply (x := -φ),
    AddCircle.fourier_apply (n := -n), smul_neg, neg_smul]

private theorem character_norm (n : ℤ) (θ : Θ) : ‖AddCircle.fourier n θ‖ = 1 :=
  Circle.norm_coe _

variable (ν ρ : Measure Θ) [IsProbabilityMeasure ν] [IsProbabilityMeasure ρ]

private theorem hasSum_sine_integral (θ : Θ) :
    HasSum (fun n : ℤ ↦ (absoluteSineCoeff n : ℂ) * AddCircle.fourier (2*n) θ *
      angularMoment ρ (2*n))
      ((∫ φ, |(angularVector (θ - φ)).im| ∂ρ : ℝ) : ℂ) := by
  have h := termwise_angular ρ
    (F := fun n φ ↦ (absoluteSineCoeff n : ℂ) * AddCircle.fourier (2*n) (θ - φ))
    (fun _ ↦ by fun_prop) (fun n φ ↦ by
      rw [norm_mul, character_norm, mul_one, Complex.norm_real])
    (fun φ ↦ hasSum_absoluteSine (θ - φ))
  simp only [character_sub, ← mul_assoc, integral_const_mul, integral_complex_ofReal] at h
  exact h

/-- Two-sided version of the Fourier expansion in `eq:sine` integrated in
the two angles. The measures need not be absolutely continuous. -/
theorem hasSum_sineAverage :
    HasSum (fun n : ℤ ↦ absoluteSineCoeff n *
      (conj (angularMoment ν (2*n)) * angularMoment ρ (2*n)).re)
      (sineAverage ν ρ) := by
  have h := termwise_angular ν
    (F := fun n θ ↦ (absoluteSineCoeff n : ℂ) * AddCircle.fourier (2*n) θ *
      angularMoment ρ (2*n))
    (fun _ ↦ by fun_prop) (fun n θ ↦ by
      rw [norm_mul, norm_mul, character_norm, mul_one, Complex.norm_real]
      exact mul_le_of_le_one_right (norm_nonneg _) (norm_angularMoment_le _ _))
    (fun θ ↦ hasSum_sine_integral ρ θ)
  have id (n : ℤ) : (∫ θ, AddCircle.fourier n θ ∂ν) = conj (angularMoment ν n) := by
    rw [← angularMoment_neg, angularMoment, neg_neg]
  simp only [integral_mul_const, integral_const_mul, integral_complex_ofReal, id, mul_assoc] at h
  simpa only [Complex.reCLM_apply, Complex.ofReal_re, Complex.re_ofReal_mul, sineAverage] using
    Complex.reCLM.hasSum h

/-- The two nonzero terms at n and -n give
`-4 |ν̂(2n)|² / (π (4n²-1))` for each positive n. -/
theorem hasSum_sineAverage_self :
    HasSum (fun n : ℤ ↦ absoluteSineCoeff n * Complex.normSq (angularMoment ν (2*n)))
      (sineAverage ν ν) := by
  simpa only [Complex.conj_mul', ← Complex.ofReal_pow, Complex.ofReal_re,
    Complex.normSq_eq_norm_sq] using hasSum_sineAverage ν ν

private theorem sine_defect (n : ℤ) :
    0 ≤ (if n = 0 then 2 / π else 0) -
      absoluteSineCoeff n * Complex.normSq (angularMoment ν (2*n)) := by
  rcases eq_or_ne n 0 with rfl | hn
  · simp [absoluteSineCoeff, angularMoment_zero]
  · rw [ite_eq_right hn]
    exact sub_nonneg.mpr (mul_nonpos_of_nonpos_of_nonneg
      (absoluteSineCoeff_neg hn).le (Complex.normSq_nonneg _))

theorem sineAverage_le : sineAverage ν ν ≤ 2 / π := by
  have h := (hasSum_ite_eq (0 : ℤ) (2 / π)).sub (hasSum_sineAverage_self ν)
  exact sub_nonneg.mp (h.nonneg (sine_defect ν))

theorem angularMeasure_eq_haar_of_sineAverage
    (hR : ν.map (fun θ ↦ θ + (π : Θ)) = ν) (he : 2 / π ≤ sineAverage ν ν) :
    ν = AddCircle.haarAddCircle := by
  have h := (hasSum_ite_eq (0 : ℤ) (2 / π)).sub (hasSum_sineAverage_self ν)
  apply angularMeasure_eq_haar
  intro k hk
  rcases Int.even_or_odd k with ⟨n, rfl⟩ | hodd
  · have hn : n ≠ 0 := by omega
    have eq := le_antisymm
      ((le_hasSum h n (fun i _ ↦ sine_defect ν i)).trans (sub_nonpos.mpr he))
      (sine_defect ν n)
    rw [ite_eq_right hn, sub_eq_zero, eq_comm, mul_eq_zero, or_iff_right
      (absoluteSineCoeff_neg hn).ne, Complex.normSq_eq_zero] at eq
    rwa [← two_mul]
  · exact angularMoment_of_antipodal ν hR hodd

end GrassmannianEquidistribution
