-- Ported from formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean (last changed 7f9e95840, sha256 86a64919af324d97709020562c8ac23baeab914e3453e72239ff587e3b936cdc).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Herglotz
public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.LocalExpansion
public import Mathlib.Probability.Kernel.MeasurableIntegral
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Distributional Abel limit in a frame chart (`lem:herglotz`)

We pair F−1 with the local test density. Phase 2's angular series
numbers the strictly positive frequencies by k+1. The test is compactly
supported, the angular probabilities can be singular and may vary
merely measurably in the base.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory TopologicalSpace ProbabilityTheory Real
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution
open Microlocal

local notation "Θ" => AddCircle (2 * π)

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {e : (B × ℝ) ≃L[ℝ] E}

/-- Positive modes of F−1 in an orthonormal frame. -/
def positiveCoefficients (κ : Kernel B Θ) (k : ℕ) (x : B) : ℂ :=
  2 * angularMoment (κ x) (k+1)

variable (κ : Kernel B Θ)

theorem measurable_positiveCoefficients (k : ℕ) :
    AEStronglyMeasurable (positiveCoefficients κ k) volume :=
  (stronglyMeasurable_const.mul
    ((AddCircle.fourier (-((k : ℤ) + 1)) (T := 2 * π)).continuous.stronglyMeasurable.integral_kernel
      (κ := κ))).aestronglyMeasurable

variable [IsMarkovKernel κ]

omit [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [BorelSpace B] in
theorem positiveCoefficients_le (k : ℕ) (x : B) :
    ‖positiveCoefficients κ k x‖ ≤ 2 := by
  rw [positiveCoefficients, norm_mul, RCLike.norm_ofNat]
  exact mul_le_of_le_one_right (by norm_num) (norm_angularMoment_le _ _)

theorem positiveCoefficients_expansion (Ω : Opens E) (he : MeasurePreserving e volume volume) :
    HasPositiveAngularExpansion (angularSeries Ω e (positiveCoefficients κ)) e
      (positiveCoefficients κ) :=
  angularSeries_expansion Ω he (measurable_positiveCoefficients κ) (by norm_num : (0 : ℝ) ≤ 2)
    fun k ↦ Eventually.of_forall (positiveCoefficients_le κ k)

theorem mode_eq_power (k : ℕ) (t : ℝ) : mode k t = angularVector (t : Θ) ^ (k + 1) := by
  rw [mode, angularVector_coe, ← Complex.exp_natCast_mul]
  push_cast
  congr 1
  ring

omit [FiniteDimensional ℝ B] [BorelSpace B] [FiniteDimensional ℝ E] [MeasurableSpace E]
  [BorelSpace E] in
/-- Pointwise formula in an arbitrary frame, before passage to distributions. -/
theorem angular_abel_eq (e : (B × ℝ) ≃L[ℝ] E) (r : ℝ) (hr : 0 ≤ r) (hu : r < 1) (z : E) :
    ((∫ φ, radialHerglotz r ((angleCoord e z : Θ) - φ) ∂κ (baseCoord e z)) - 1) =
      ∑' k : ℕ, (r : ℂ) ^ (k+1) * angularTerm e (positiveCoefficients κ) k z := by
  rw [herglotz_integral _ r hr hu, add_sub_cancel_left, ← tsum_mul_left]
  apply tsum_congr
  intro k
  rw [angularTerm, positiveCoefficients, mode_eq_power, mul_pow]
  ring

theorem angular_abel_pairing (he : MeasurePreserving e volume volume)
    (r : ℝ) (hr : 0 ≤ r) (hu : r < 1) (ψ : 𝓓(Ω, ℂ)) :
    (∫ z, ((∫ φ, radialHerglotz r ((angleCoord e z : Θ) - φ) ∂κ (baseCoord e z)) - 1) * ψ z) =
      ∑' k : ℕ, (r : ℂ) ^ (k+1) * (∫ z, angularTerm e (positiveCoefficients κ) k z * ψ z) := by
  let F (k : ℕ) (z : E) := (r : ℂ) ^ (k+1) * angularTerm e (positiveCoefficients κ) k z
  have hm := angularTerm_measurable he (measurable_positiveCoefficients κ)
  have hF (k : ℕ) (z : E) : ‖F k z‖ ≤ r ^ (k+1) * 2 := by
    simp only [F, angularTerm, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hr,
      norm_mode, mul_one]
    exact mul_le_mul_of_nonneg_left (positiveCoefficients_le _ _ _) (by positivity)
  have hsum : Summable (fun k : ℕ ↦ r ^ (k+1) * 2) :=
    (((summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one hr hu))).mul_right _
  have hi : Integrable (fun z ↦ ∑' k : ℕ, r ^ (k+1) * 2 * ‖ψ z‖) := by
    simp_rw [tsum_mul_right]
    exact (ψ.continuous.integrable_of_hasCompactSupport ψ.hasCompactSupport).norm.const_mul _
  have h := hasSum_integral_of_dominated_convergence
    (F := fun k z ↦ F k z * ψ z) (f := fun z ↦ (∑' k, F k z) * ψ z)
    (fun k z ↦ r ^ (k+1) * 2 * ‖ψ z‖)
    (fun k ↦ (aestronglyMeasurable_const.mul (hm k)).mul ψ.continuous.aestronglyMeasurable)
    (fun k ↦ Eventually.of_forall fun z ↦ by
      rw [norm_mul]; exact mul_le_mul_of_nonneg_right (hF k z) (norm_nonneg _))
    (Eventually.of_forall fun _ ↦ hsum.mul_right _) hi
    (Eventually.of_forall fun z ↦
      (Summable.of_norm_bounded hsum (fun k ↦ hF k z)).hasSum.mul_right (ψ z))
  simp_rw [angular_abel_eq κ e r hr hu]
  simpa only [F, mul_assoc, integral_const_mul] using h.tsum_eq.symm

theorem angular_abel_limit (he : MeasurePreserving e volume volume) (ψ : 𝓓(Ω, ℂ)) :
    Tendsto (fun r : ℝ ↦ ∫ z,
      ((∫ φ, radialHerglotz r ((angleCoord e z : Θ) - φ) ∂κ (baseCoord e z)) - 1) * ψ z)
      (𝓝[<] 1) (𝓝 ((angularSeries Ω e (positiveCoefficients κ)).complexPairing ψ)) := by
  have ha := hasSum_angularSeries he (measurable_positiveCoefficients κ)
    (fun k ↦ Eventually.of_forall (positiveCoefficients_le κ k)) ψ
  have ht := (abel_limit_of_hasSum ha).mul
    ((Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left (nhdsWithin_le_nhds (s := Iio 1)))
  rw [Complex.ofReal_one, mul_one] at ht
  refine ht.congr' ?_
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (Ioi_mem_nhds (zero_lt_one' ℝ))] with r hr hr'
  rw [angular_abel_pairing κ he r (le_of_lt hr') hr, ← tsum_mul_right]
  apply tsum_congr
  intro k
  rw [pow_succ]
  ring

end GrassmannianEquidistribution
