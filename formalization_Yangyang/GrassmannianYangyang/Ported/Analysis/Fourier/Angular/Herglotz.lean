-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Herglotz.lean (last changed 7f9e95840, sha256 8ed9b9e89af5dcd8b98def5ea5363feafd3268bda4f3c4ea1aad8a20aa7a666d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Moments
public import Mathlib.Analysis.Complex.Poisson
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Angular Abel means and the Herglotz formula

The Fourier variable is measured in radians. A boundary law may have atoms.
-/

@[expose] public noncomputable section

open MeasureTheory Real
open scoped ComplexConjugate

namespace GrassmannianEquidistribution

local notation "Θ" => AddCircle (2 * π)

open Filter
open scoped Topology

/-- Herglotz kernel as a function of the relative angle. -/
def radialHerglotz (r : ℝ) (t : Θ) : ℂ :=
  herglotzRieszKernel 0 (r * angularVector t) 1

theorem radialHerglotz_eq (r : ℝ) (t : Θ) :
    radialHerglotz r t = (1 + r * angularVector t) / (1 - r * angularVector t) := by
  simp [radialHerglotz, herglotzRieszKernel_def]

theorem angularVector_sub (θ φ : Θ) :
    angularVector (θ - φ) = angularVector θ * conj (angularVector φ) := by
  change (AddCircle.toCircle (θ - φ) : ℂ) = _
  rw [sub_eq_add_neg, AddCircle.toCircle_add, AddCircle.toCircle_neg, Circle.coe_mul,
    Circle.coe_inv_eq_conj]
  rfl

private theorem hasSum_kernel (r : ℝ) (hr : 0 ≤ r) (hr' : r < 1) (θ φ : Θ) :
    HasSum (fun k : ℕ ↦ 2 * ((r : ℂ) * angularVector (θ - φ)) ^ k)
      (radialHerglotz r (θ - φ) + 1) := by
  let z := (r : ℂ) * angularVector (θ - φ)
  have hz : ‖z‖ < 1 := by
    simpa only [z, norm_mul, angularVector_norm, mul_one, Complex.norm_real,
      Real.norm_of_nonneg hr] using hr'
  have h : 1 - z ≠ 0 := sub_ne_zero.mpr (fun he ↦ (ne_of_lt hz) (he ▸ norm_one))
  convert! (hasSum_geometric_of_norm_lt_one hz).mul_left 2 using 1
  rw [radialHerglotz_eq]
  change (1 + z) / (1 - z) + 1 = 2 * (1 - z)⁻¹
  field_simp
  ring

theorem hasSum_herglotz (ν : Measure Θ) [IsProbabilityMeasure ν]
    (r : ℝ) (hr : 0 ≤ r) (hr' : r < 1) (θ : Θ) :
    HasSum (fun k : ℕ ↦ 2 * ((r : ℂ) * angularVector θ) ^ k * angularMoment ν k)
      ((∫ φ, radialHerglotz r (θ - φ) ∂ν) + 1) := by
  let F (k : ℕ) (φ : Θ) := 2 * ((r : ℂ) * angularVector (θ - φ)) ^ k
  have h := hasSum_integral_of_dominated_convergence (μ := ν) (F := F)
    (fun n _ ↦ 2 * r ^ n) (fun n ↦ (show Continuous (F n) by unfold F; fun_prop).aestronglyMeasurable)
    (fun n ↦ Eventually.of_forall fun φ ↦ by
      simp [F, norm_pow, angularVector_norm, Real.norm_of_nonneg hr])
    (Eventually.of_forall fun _ ↦ (summable_geometric_of_lt_one hr hr').mul_left 2)
    (integrable_const _) (Eventually.of_forall (hasSum_kernel r hr hr' θ))
  have hcont : Continuous (fun φ ↦ radialHerglotz r (θ - φ)) := by
    simp_rw [radialHerglotz_eq]
    refine Continuous.div (by fun_prop) (by fun_prop) ?_
    intro φ
    apply sub_ne_zero.mpr
    intro e
    have he := congrArg norm e
    simp [angularVector_norm, Real.norm_of_nonneg hr] at he
    linarith
  have hF (k : ℕ) (φ : Θ) :
      F k φ = 2 * ((r : ℂ) * angularVector θ) ^ k * AddCircle.fourier (-(k : ℤ)) φ := by
    rw [AddCircle.fourier_neg, fourier_radians, zpow_natCast, map_pow]
    unfold F
    rw [angularVector_sub, ← mul_assoc, mul_pow, mul_assoc]
  simp only [hF, integral_const_mul,
    integral_add (hcont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (integrable_const _), integral_const, probReal_univ, one_smul] at h
  exact h

theorem herglotz_integral (ν : Measure Θ) [IsProbabilityMeasure ν]
    (r : ℝ) (hr : 0 ≤ r) (hr' : r < 1) (θ : Θ) :
    (∫ φ, radialHerglotz r (θ - φ) ∂ν) = 1 + 2 *
      ∑' k : ℕ, ((r : ℂ) * angularVector θ) ^ (k+1) * angularMoment ν (k+1) := by
  have hs := hasSum_herglotz ν r hr hr' θ
  have h := hs.tsum_eq
  rw [hs.summable.tsum_eq_zero_add] at h
  simp only [pow_zero, mul_one, Nat.cast_zero, angularMoment_zero, Nat.cast_add,
    Nat.cast_one, mul_assoc, tsum_mul_left] at h
  linear_combination -h

/-- Abel convergence after pairing with a fixed test. Absolute summability
follows from unconditional complex summability. -/
theorem abel_limit_of_hasSum {a : ℕ → ℂ} {c : ℂ} (h : HasSum a c) :
    Tendsto (fun r : ℝ ↦ ∑' k, (r : ℂ) ^ k * a k) (𝓝[<] 1) (𝓝 c) := by
  rw [← h.tsum_eq]
  apply tendsto_tsum_of_dominated_convergence h.summable.norm
  · intro k
    simpa using (((Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left
      nhdsWithin_le_nhds).pow k).mul_const (a k)
  · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
        (Ioi_mem_nhds (show (0 : ℝ) < 1 by norm_num))] with r hr hr' k
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (le_of_lt hr')]
    exact mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (le_of_lt hr') (le_of_lt hr))

end GrassmannianEquidistribution
