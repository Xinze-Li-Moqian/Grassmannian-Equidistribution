module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
import Mathlib.Analysis.Complex.AbelLimit

/-!
# Weak Abel limit for the positive projection

On a test only convergence of the ordinary partial sums is used.
No absolute convergence assumption on the distribution is necessary.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory Real Finset
open scoped Topology

namespace GrassmannianEquidistribution
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y} [IsFiniteMeasure ν] {τ : Y → Θ} {F : Y → ℂ}

theorem hasSum_herglotz_positive (t : Θ) (r : ℝ) (hr : 0 ≤ r) (hr' : r < 1) :
    HasSum (fun k : ℕ ↦ (r : ℂ) ^ (k+1) * (2 * AddCircle.fourier ((k : ℤ)+1) t))
      (radialHerglotz r t - 1) := by
  have h := hasSum_herglotz (Measure.dirac 0) r hr hr' t
  simp only [angularMoment, integral_dirac, sub_zero, AddCircle.fourier_apply,
    smul_zero, AddCircle.fourier_zero', mul_one] at h
  have hs := (hasSum_nat_add_iff' 1).mpr h
  simp only [sum_range_one, pow_zero, mul_one] at hs
  convert! hs using 1
  · funext k
    rw [fourier_radians, ← Nat.cast_one (R := ℤ), ← Nat.cast_add, zpow_natCast, mul_pow]
    ring
  · ring

variable [CompactSpace Y]

theorem integral_herglotz_positive (hτ : Continuous τ) (hF : Continuous F)
    (r : ℝ) (hr : 0 ≤ r) (hr' : r < 1) :
    (∫ y, (radialHerglotz r (τ y) - 1) * F y ∂ν) =
      (∑' k : ℕ, (2 * ∫ y, AddCircle.fourier ((k : ℤ)+1) (τ y) * F y ∂ν) *
        (r : ℂ) ^ k) * r := by
  let G := fun (k : ℕ) y ↦ (r : ℂ) ^ (k+1) *
    (2 * AddCircle.fourier ((k : ℤ)+1) (τ y)) * F y
  obtain ⟨C,hC⟩ := isCompact_univ.exists_bound_of_continuousOn hF.continuousOn
  have hb (k : ℕ) (y : Y) : ‖G k y‖ ≤ r ^ (k+1) * 2 * C := by
    have hc : ‖AddCircle.fourier ((k : ℤ)+1) (τ y)‖ = 1 := Circle.norm_coe _
    simp only [G, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hr, hc,
      mul_one, Complex.norm_ofNat]
    exact mul_le_mul_of_nonneg_left (hC y trivial) (by positivity)
  have hsum := hasSum_integral_of_dominated_convergence (μ := ν) (F := G)
    (fun k _ ↦ r ^ (k+1) * 2 * C)
    (fun k ↦ (show Continuous (G k) by unfold G; fun_prop).aestronglyMeasurable)
    (fun k ↦ Eventually.of_forall (hb k))
    (Eventually.of_forall fun _ ↦
      (((summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one hr hr')).mul_right 2).mul_right C)
    (integrable_const _) (Eventually.of_forall fun y ↦
      (hasSum_herglotz_positive (τ y) r hr hr').mul_right (F y))
  rw [← hsum.tsum_eq, ← tsum_mul_right]
  refine tsum_congr fun k ↦ ?_
  unfold G
  simp_rw [mul_assoc, integral_const_mul, pow_succ]
  ring

theorem weak_abel_limit (hτ : Continuous τ) (hF : Continuous F) {v : ℂ}
    (h : Tendsto (fun n : ℕ ↦ ∑ k ∈ range n,
        2 * ∫ y, AddCircle.fourier ((k : ℤ)+1) (τ y) * F y ∂ν) atTop (𝓝 v)) :
    Tendsto (fun r : ℝ ↦ ∫ y, (radialHerglotz r (τ y) - 1) * F y ∂ν)
      (𝓝[<] 1) (𝓝 v) := by
  have ha := tendsto_map'_iff.mp (Complex.tendsto_tsum_powerSeries_nhdsWithin_lt h)
  have ht := ha.mul ((Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left
    (nhdsWithin_le_nhds (s := Iio 1)))
  rw [Complex.ofReal_one, mul_one] at ht
  apply ht.congr'
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (Ioi_mem_nhds (show (0 : ℝ) < 1 by norm_num))] with r hr hr'
  exact (integral_herglotz_positive (ν := ν) hτ hF r (le_of_lt hr') hr).symm

end GrassmannianEquidistribution
