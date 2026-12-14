module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Fourier sine series for `|sin t|`

Rewritten standalone proof of the uniform absolutely convergent cosine series
for `|sin t|` on `ℝ` (`GE-S4-sine`, `paper/sections/04-currents.tex:342-346`).
-/

public noncomputable section

open MeasureTheory Real
namespace GrassmannianYangyang.Provider

/-- Two-sided complex Fourier coefficient of `|sin t|` on `ℝ / πℤ`. -/
private def absSinCoeff (n : ℤ) : ℝ :=
  (2 / π) / (1 - 4 * (n : ℝ) ^ 2)

private theorem one_le_sq_of_ne_zero {n : ℤ} (hn : n ≠ 0) : (1 : ℝ) ≤ (n : ℝ) ^ 2 := by
  have h : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn
  nlinarith [sq_abs (n : ℝ)]

private theorem one_le_nat_succ_sq (n : ℕ) : (1 : ℝ) ≤ (n + 1 : ℝ) ^ 2 := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith

private theorem absSinCoeff_neg {n : ℤ} (hn : n ≠ 0) : absSinCoeff n < 0 :=
  div_neg_of_pos_of_neg (by positivity) (by linarith [one_le_sq_of_ne_zero hn])

private theorem summable_absSinCoeff : Summable absSinCoeff := by
  refine Summable.of_norm_bounded_eventually
    ((Real.summable_one_div_int_pow.mpr (by decide : 1 < (2 : ℕ))).mul_left (2 / π)) ?_
  filter_upwards [Filter.eventually_cofinite_ne (0 : ℤ)] with n hn
  rw [Real.norm_eq_abs, abs_of_neg (absSinCoeff_neg hn), absSinCoeff, ← div_neg, mul_one_div]
  have hsq := one_le_sq_of_ne_zero hn
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)

private theorem absSin_periodic :
    Function.Periodic (fun t : ℝ ↦ ((|Real.sin t| : ℝ) : ℂ)) π := by
  intro x
  simp [Real.sin_add_pi]

private def absSinCircle : C(AddCircle π, ℂ) where
  toFun := absSin_periodic.lift
  continuous_toFun := by
    rw [isQuotientMap_quotient_mk'.continuous_iff]
    exact Complex.continuous_ofReal.comp Real.continuous_sin.abs

private theorem fourier_pi_eq_exp (n : ℤ) (x : ℝ) :
    AddCircle.fourier n (x : AddCircle π) =
      Complex.exp ((2 * (n : ℂ) * x) * Complex.I) := by
  rw [AddCircle.fourier_coe_apply]
  congr 1
  have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  field_simp [hpi]

private theorem fourier_pi_re (n : ℤ) (x : ℝ) :
    (AddCircle.fourier n (x : AddCircle π)).re = Real.cos (2 * (n : ℝ) * x) := by
  rw [fourier_pi_eq_exp]
  have harg : (2 * (n : ℂ) * x) * Complex.I = ((2 * (n : ℝ) * x : ℝ) : ℂ) * Complex.I := by
    push_cast
    ring
  rw [harg, Complex.exp_ofReal_mul_I_re]

private theorem exp_sin_primitive (c : ℂ) (x : ℝ) :
    HasDerivAt (fun t : ℝ ↦ (c * Real.sin t - Real.cos t) * Complex.exp (c * t))
      ((1 + c ^ 2) * (Complex.exp (c * x) * Real.sin x)) x := by
  convert! ((((Real.hasDerivAt_sin x).ofReal_comp.const_mul c).sub
    (Real.hasDerivAt_cos x).ofReal_comp).mul
    (((hasDerivAt_id' x).ofReal_comp.const_mul c).cexp)) using 1
  simp only [Pi.sub_apply]
  push_cast
  ring

local instance instFactZeroLtPi : Fact (0 < π) := ⟨Real.pi_pos⟩

private theorem fourierCoeff_absSinCircle (n : ℤ) :
    AddCircle.fourierCoeff absSinCircle n = (absSinCoeff n : ℂ) := by
  let c : ℂ := -2 * (n : ℂ) * Complex.I
  have hd : 1 + c ^ 2 = ((1 - 4 * (n : ℝ) ^ 2 : ℝ) : ℂ) := by
    dsimp [c]
    push_cast
    rw [mul_pow, Complex.I_sq]
    ring
  have hne : (1 - 4 * (n : ℝ) ^ 2 : ℝ) ≠ 0 := by
    rcases eq_or_ne n 0 with rfl | hn
    · norm_num
    · linarith [one_le_sq_of_ne_zero hn]
  have he : Complex.exp (c * π) = 1 := by
    have hphase : Complex.exp (c * π) = AddCircle.fourier (-n) (π : AddCircle π) := by
      rw [fourier_pi_eq_exp]
      congr 1
      dsimp [c]
      push_cast
      ring
    rw [hphase, AddCircle.coe_period, AddCircle.fourier_eval_zero]
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := 0) (b := π) (fun t _ ↦ exp_sin_primitive c t)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [intervalIntegral.integral_const_mul, hd, he] at hftc
  simp only [sin_pi, cos_pi, sin_zero, cos_zero, Complex.ofReal_zero, Complex.ofReal_neg,
    Complex.ofReal_one, mul_zero, Complex.exp_zero, zero_sub, neg_neg, mul_one] at hftc
  rw [AddCircle.fourierCoeff_eq_intervalIntegral _ _ 0, zero_add]
  have hint : (∫ x in (0 : ℝ)..π, AddCircle.fourier (-n) (x : AddCircle π) •
      absSinCircle (x : AddCircle π)) =
      ∫ x in (0 : ℝ)..π, Complex.exp (c * x) * Real.sin x := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [Set.uIcc_of_le Real.pi_pos.le] at hx
    change AddCircle.fourier (-n) (x : AddCircle π) * ((|Real.sin x| : ℝ) : ℂ) = _
    rw [abs_of_nonneg (Real.sin_nonneg_of_mem_Icc hx), fourier_pi_eq_exp]
    congr 2
    dsimp [c]
    push_cast
    ring
  rw [hint, Complex.real_smul, absSinCoeff]
  have hn' : ((1 - 4 * (n : ℝ) ^ 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hne
  rw [(eq_div_iff hn').mpr ((mul_comm _ _).trans hftc)]
  push_cast
  ring

private theorem summable_cosine_majorant :
    Summable (fun n : ℕ ↦ (4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1)) := by
  refine Summable.of_nonneg_of_le (fun n ↦ ?_) (fun n ↦ ?_)
    ((Real.summable_nat_pow_inv.mpr (by decide : 1 < 2)).comp_injective Nat.succ_injective
      |>.mul_left (4 / π))
  · have hpos : (0 : ℝ) < 4 * (n + 1 : ℝ) ^ 2 - 1 := by linarith [one_le_nat_succ_sq n]
    positivity
  · have h1 : (1 : ℝ) ≤ (n + 1 : ℝ) ^ 2 := one_le_nat_succ_sq n
    have hden : (n + 1 : ℝ) ^ 2 ≤ 4 * (n + 1 : ℝ) ^ 2 - 1 := by linarith
    have hpos : (0 : ℝ) < (n + 1 : ℝ) ^ 2 := by linarith
    have hle := div_le_div_of_nonneg_left (show (0 : ℝ) ≤ 4 / π by positivity) hpos hden
    simpa [Function.comp_apply, Nat.cast_succ, div_eq_mul_inv] using hle

/-- Uniformly absolutely convergent Fourier cosine series for `|sin t|`. -/
theorem sineSeries :
    let a := fun (n : ℕ) (t : ℝ) ↦ (4 / π) * Real.cos (2 * (n + 1) * t) / (4 * (n + 1 : ℝ) ^ 2 - 1)
    (∀ t : ℝ, HasSum (fun n ↦ a n t) (2 / π - |Real.sin t|)) ∧
    ∃ b : ℕ → ℝ, Summable b ∧ ∀ (n : ℕ) (t : ℝ), |a n t| ≤ b n := by
  let a := fun (n : ℕ) (t : ℝ) ↦ (4 / π) * Real.cos (2 * (n + 1) * t) / (4 * (n + 1 : ℝ) ^ 2 - 1)
  refine ⟨fun t ↦ ?_, fun n ↦ (4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1), summable_cosine_majorant,
    fun n t ↦ ?_⟩
  · have hs : Summable (AddCircle.fourierCoeff absSinCircle) :=
      (Complex.summable_ofReal.mpr summable_absSinCoeff).congr fun n ↦
        (fourierCoeff_absSinCircle n).symm
    have hsumC : HasSum (fun n : ℤ ↦ (absSinCoeff n : ℂ) * AddCircle.fourier n (t : AddCircle π))
        ((|Real.sin t| : ℝ) : ℂ) := by
      have h := AddCircle.hasSum_fourier_series_apply_of_summable (f := absSinCircle) hs
        (t : AddCircle π)
      simp_rw [smul_eq_mul, fourierCoeff_absSinCircle] at h
      simpa only [absSinCircle, ContinuousMap.coe_mk, Function.Periodic.lift_coe] using h
    let g : ℤ → ℝ := fun n ↦ absSinCoeff n * Real.cos (2 * (n : ℝ) * t)
    have hsumR : HasSum g |Real.sin t| := by
      have hre := Complex.reCLM.hasSum hsumC
      simpa only [g, Complex.reCLM_apply, Complex.ofReal_re, Complex.re_ofReal_mul,
        fourier_pi_re] using hre
    have hposInj : Function.Injective (fun n : ℕ ↦ (n + 1 : ℤ)) := fun x y hxy ↦ by
      dsimp at hxy
      omega
    have hnegInj : Function.Injective (fun n : ℕ ↦ -(n + 1 : ℤ)) := fun x y hxy ↦ by
      dsimp at hxy
      omega
    have hposSum : Summable (fun n : ℕ ↦ g (n + 1 : ℤ)) :=
      hsumR.summable.comp_injective hposInj
    have hnegSum : Summable (fun n : ℕ ↦ g (-(n + 1 : ℤ))) :=
      hsumR.summable.comp_injective hnegInj
    have hf0 : HasSum (fun z : ℤ ↦ if z = 0 then g 0 else 0) (g 0) :=
      hasSum_ite_eq (0 : ℤ) (g 0)
    have hf1 : HasSum (fun z : ℤ ↦ if 0 < z then g z else 0) (∑' n : ℕ, g (n + 1 : ℤ)) := by
      rw [← hposInj.hasSum_iff]
      · convert hposSum.hasSum using 1
        funext n
        have hlt : (0 : ℤ) < (n + 1 : ℤ) := by omega
        simp [Function.comp_apply, hlt]
      · intro z hz
        split_ifs with hlt
        · exfalso
          exact hz ⟨z.toNat - 1, by dsimp; omega⟩
        · rfl
    have hf2 : HasSum (fun z : ℤ ↦ if z < 0 then g z else 0) (∑' n : ℕ, g (-(n + 1 : ℤ))) := by
      rw [← hnegInj.hasSum_iff]
      · convert hnegSum.hasSum using 1
        funext n
        have hlt : -(n + 1 : ℤ) < (0 : ℤ) := by omega
        simp only [Function.comp_apply, hlt, ↓reduceIte]
      · intro z hz
        split_ifs with hlt
        · exfalso
          exact hz ⟨(-z).toNat - 1, by dsimp; omega⟩
        · rfl
    have htotal : HasSum g (g 0 + (∑' n : ℕ, g (n + 1 : ℤ)) + (∑' n : ℕ, g (-(n + 1 : ℤ)))) := by
      convert (hf0.add hf1).add hf2 using 1
      funext z
      by_cases h0 : z = 0
      · subst h0; simp
      · by_cases hpos : 0 < z
        · have hneg : ¬ z < 0 := by omega
          simp [h0, hpos, hneg]
        · have hneg : z < 0 := by omega
          simp [h0, hpos, hneg]
    have hpair : HasSum (fun n : ℕ ↦ g (n + 1 : ℤ) + g (-(n + 1 : ℤ))) (|Real.sin t| - g 0) := by
      have heq := hsumR.unique htotal
      have hadd := hposSum.hasSum.add hnegSum.hasSum
      rwa [show (∑' n : ℕ, g (n + 1 : ℤ)) + (∑' n : ℕ, g (-(n + 1 : ℤ))) = |Real.sin t| - g 0 by
        linarith] at hadd
    have hzero : g 0 = 2 / π := by
      simp [g, absSinCoeff]
    rw [hzero] at hpair
    have hneg := hpair.neg
    convert hneg using 1
    · funext n
      dsimp only [a, g, absSinCoeff]
      have hcos : Real.cos (2 * ((-(n + 1 : ℤ) : ℤ) : ℝ) * t) =
          Real.cos (2 * (((n + 1 : ℤ) : ℤ) : ℝ) * t) := by
        push_cast
        rw [show 2 * -(↑n + 1 : ℝ) * t = -(2 * (↑n + 1 : ℝ) * t) by ring, Real.cos_neg]
      rw [hcos]
      push_cast
      have hden : 4 * (n + 1 : ℝ) ^ 2 - 1 ≠ 0 := by linarith [one_le_nat_succ_sq n]
      have hden' : 1 - 4 * (n + 1 : ℝ) ^ 2 ≠ 0 := by linarith [one_le_nat_succ_sq n]
      field_simp [hden, hden']
      ring
    · ring
  · dsimp only [a]
    have hden : (0 : ℝ) < 4 * (n + 1 : ℝ) ^ 2 - 1 := by linarith [one_le_nat_succ_sq n]
    rw [abs_div, abs_mul, abs_of_pos (show (0 : ℝ) < 4 / π by positivity), abs_of_pos hden]
    have hcos : |Real.cos (2 * (↑n + 1) * t)| ≤ 1 := Real.abs_cos_le_one _
    calc (4 / π) * |Real.cos (2 * (↑n + 1) * t)| / (4 * (↑n + 1) ^ 2 - 1)
        ≤ (4 / π) * 1 / (4 * (↑n + 1) ^ 2 - 1) := by gcongr
      _ = (4 / π) / (4 * (↑n + 1) ^ 2 - 1) := by rw [mul_one]

end GrassmannianYangyang.Provider
