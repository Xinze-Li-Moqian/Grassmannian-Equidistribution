module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Moments
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Fourier expansion of the absolute sine

The period here is π. On the full angular circle the corresponding
frequencies are precisely the even integers.
-/

@[expose] public noncomputable section

open MeasureTheory Real
open scoped ComplexConjugate

namespace GrassmannianEquidistribution

local notation "Θ" => AddCircle (2 * π)

/-- Complex Fourier coefficient of |sin| at frequency 2n. -/
def absoluteSineCoeff (n : ℤ) : ℝ := (2 / π) / (1 - 4 * (n : ℝ) ^ 2)

private theorem square_ge_one {n : ℤ} (h : n ≠ 0) : 1 ≤ (n : ℝ) ^ 2 := by
  have h' : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs h
  nlinarith [sq_abs (n : ℝ)]

theorem absoluteSineCoeff_neg {n : ℤ} (hn : n ≠ 0) : absoluteSineCoeff n < 0 :=
  div_neg_of_pos_of_neg (by positivity) (by linarith [square_ge_one hn])

theorem summable_absoluteSineCoeff : Summable absoluteSineCoeff := by
  refine Summable.of_norm_bounded_eventually
    ((Real.summable_one_div_int_pow.mpr (by decide : 1 < (2 : ℕ))).mul_left (2 / π)) ?_
  filter_upwards [Filter.eventually_cofinite_ne (0 : ℤ)] with n hn
  rw [Real.norm_eq_abs, abs_of_neg (absoluteSineCoeff_neg hn), absoluteSineCoeff,
    ← div_neg, mul_one_div]
  have h := square_ge_one hn
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)

private theorem absSin_periodic :
    Function.Periodic (fun t : ℝ ↦ ((|Real.sin t| : ℝ) : ℂ)) π := by
  intro x
  simp [Real.sin_add_pi]

private def absSin : C(AddCircle π, ℂ) where
  toFun := absSin_periodic.lift
  continuous_toFun := by
    rw [isQuotientMap_quotient_mk'.continuous_iff]
    exact Complex.continuous_ofReal.comp Real.continuous_sin.abs

private theorem phase (n : ℤ) (x : ℝ) :
    AddCircle.fourier (-n) (x : AddCircle π) =
      Complex.exp ((-2 * n * Complex.I) * x) := by
  rw [AddCircle.fourier_coe_apply]
  congr 1
  push_cast
  field_simp

private theorem primitive (c : ℂ) (x : ℝ) :
    HasDerivAt (fun t : ℝ ↦ (c * Real.sin t - Real.cos t) * Complex.exp (c * t))
      ((1 + c ^ 2) * (Complex.exp (c * x) * Real.sin x)) x := by
  convert! ((((Real.hasDerivAt_sin x).ofReal_comp.const_mul c).sub
    (Real.hasDerivAt_cos x).ofReal_comp).mul
    (((hasDerivAt_id' x).ofReal_comp.const_mul c).cexp)) using 1
  simp only [Pi.sub_apply]
  push_cast
  ring

local instance : Fact (0 < π) := ⟨Real.pi_pos⟩

private theorem fourierCoeff_absoluteSine (n : ℤ) :
    AddCircle.fourierCoeff absSin n = (absoluteSineCoeff n : ℂ) := by
  let c : ℂ := -2 * n * Complex.I
  have hd : 1 + c ^ 2 = ((1 - 4 * (n : ℝ) ^ 2 : ℝ) : ℂ) := by
    dsimp [c]
    push_cast
    rw [mul_pow, Complex.I_sq]
    ring
  have hne : (1 - 4 * (n : ℝ) ^ 2 : ℝ) ≠ 0 := by
    rcases eq_or_ne n 0 with rfl | hn
    · norm_num
    · linarith [square_ge_one hn]
  have he : Complex.exp (c * π) = 1 := by
    rw [show Complex.exp (c * π) = _ from (phase n π).symm, AddCircle.coe_period,
      AddCircle.fourier_eval_zero]
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := 0) (b := π) (fun t _ ↦ primitive c t)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [intervalIntegral.integral_const_mul, hd, he] at h
  simp only [sin_pi, cos_pi, sin_zero, cos_zero, Complex.ofReal_zero, Complex.ofReal_neg,
    Complex.ofReal_one, mul_zero, Complex.exp_zero, zero_sub, neg_neg, mul_one] at h
  rw [AddCircle.fourierCoeff_eq_intervalIntegral _ _ 0, zero_add]
  have h' : (∫ x in (0 : ℝ)..π, AddCircle.fourier (-n) (x : AddCircle π) •
      absSin (x : AddCircle π)) = ∫ x in (0 : ℝ)..π, Complex.exp (c * x) * Real.sin x := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [Set.uIcc_of_le pi_pos.le] at hx
    change AddCircle.fourier (-n) (x : AddCircle π) * ((|Real.sin x| : ℝ) : ℂ) = _
    rw [abs_of_nonneg (sin_nonneg_of_mem_Icc hx), phase]
  rw [h', Complex.real_smul, absoluteSineCoeff]
  have hn' : ((1 - 4 * (n : ℝ) ^ 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hne
  rw [(eq_div_iff hn').mpr ((mul_comm _ _).trans h)] -- express the integral by its endpoint values
  push_cast
  ring

/-- Both orientations occur. This is the two-sided complex form of
the absolutely convergent series for |sin t|. -/
theorem hasSum_absoluteSine (t : Θ) :
    HasSum (fun n : ℤ ↦ (absoluteSineCoeff n : ℂ) * AddCircle.fourier (2*n) t)
      ((|(angularVector t).im| : ℝ) : ℂ) := by
  induction t using QuotientAddGroup.induction_on with
  | _ x =>
    have hs : Summable (AddCircle.fourierCoeff absSin) :=
      (Complex.summable_ofReal.mpr summable_absoluteSineCoeff).congr fun n ↦
        (fourierCoeff_absoluteSine n).symm
    have e (n : ℤ) : AddCircle.fourier (2 * n) (x : Θ) =
        AddCircle.fourier n (x : AddCircle π) := by
      rw [AddCircle.fourier_coe_apply, AddCircle.fourier_coe_apply]
      congr 1
      push_cast
      field_simp
    rw [angularVector_coe, Complex.exp_ofReal_mul_I_im]
    simp_rw [e, ← fourierCoeff_absoluteSine]
    exact AddCircle.hasSum_fourier_series_apply_of_summable (f := absSin) hs (x : AddCircle π)

end GrassmannianEquidistribution
