-- Ported from formalization/GrassmannianEquidistribution/Analysis/Analytic/TaylorCriterion.lean (last changed d40ad8a472, sha256 2df6c1677e1f04e6622f55a6a256b6e3f14e281eafc322573c5e757d36441e1e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.ContDiff.Basic
import TauCeti.Analysis.Calculus.Taylor.Integral

/-!
# From derivative bounds to real analyticity

The power series is constructed using the Fréchet derivatives. The
multivariate Taylor remainder estimate from Tau Ceti identifies its sum.
-/

public section

open Filter Metric
open scoped ContDiff Topology NNReal ENNReal

namespace GrassmannianEquidistribution.Microlocal

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {f : E → F} {p : E}

/-- A uniform estimate in a neighborhood, with n^n growth. -/
theorem analyticAt_of_derivative_growth (hf : ContDiff ℝ ∞ f)
    {A B : ℝ} (hA : 0 ≤ A) (hB : 0 < B)
    (h : ∀ᶠ x in 𝓝 p, ∀ n : ℕ,
      ‖iteratedFDeriv ℝ n f x‖ ≤ A * (B * n) ^ n) :
    AnalyticAt ℝ f p := by
  let C := B * Real.exp 1
  have hC : 0 < C := by unfold C; positivity
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp h
  have hb (n : ℕ) : A * (B * n) ^ n / n.factorial ≤ A * C ^ n := by
    have hn : (n : ℝ) ^ n / n.factorial ≤ Real.exp 1 ^ n := by
      rw [← Real.exp_natCast_mul, mul_one]
      exact Real.pow_div_factorial_le_exp _ (Nat.cast_nonneg _) n
    unfold C
    rw [mul_pow, ← mul_assoc, mul_div_assoc, mul_pow, ← mul_assoc]
    exact mul_le_mul_of_nonneg_left hn (by positivity)
  let P : FormalMultilinearSeries ℝ E F := fun n ↦
    (n.factorial : ℝ)⁻¹ • iteratedFDeriv ℝ n f p
  let r : ℝ≥0 := ⟨min δ C⁻¹, (lt_min hδ (inv_pos.mpr hC)).le⟩
  have hr : 0 < r := lt_min hδ (inv_pos.mpr hC)
  have hrC : C * r ≤ 1 := by
    rw [mul_comm, ← le_div_iff₀ hC, one_div]
    exact min_le_right _ _
  have hrP : (r : ℝ≥0∞) ≤ P.radius := by
    refine P.le_radius_of_bound A fun n ↦ ?_
    have hn : ‖P n‖ ≤ A * C ^ n := by
      simp only [P, norm_smul, Real.norm_eq_abs, abs_inv, Nat.abs_cast,
        inv_mul_eq_div]
      exact (div_le_div_of_nonneg_right (h.self_of_nhds n) (Nat.cast_nonneg _)).trans (hb n)
    refine (mul_le_mul_of_nonneg_right hn (by positivity)).trans ?_
    rw [mul_assoc, ← mul_pow]
    exact mul_le_of_le_one_right hA (pow_le_one₀ (by positivity) hrC)
  refine ⟨P, r, hrP, by exact_mod_cast hr, fun {y} hy ↦ ?_⟩
  have hs := P.hasSum (Metric.eball_subset_eball hrP hy)
  have hy' : ‖y‖ < (r : ℝ) := by simpa [Metric.eball_coe, mem_ball] using hy
  have hline (t : ℝ) (ht : t ∈ Set.Ioo (0 : ℝ) 1) : p + t • y ∈ ball p δ := by
    rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos ht.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) ht.2.le).trans_lt
      (hy'.trans_le (min_le_left _ _))
  have hCy : C * ‖y‖ < 1 := (mul_lt_mul_of_pos_left hy' hC).trans_le hrC
  have hlim := (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hCy).comp
    (tendsto_add_atTop_nat 1)
  have hzero : Tendsto (fun n : ℕ ↦ A * (C * ‖y‖) ^ (n + 1)) atTop (𝓝 0) := by
    simpa [Function.comp_def] using hlim.const_mul A
  have hsum : Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range (n + 1), P k (fun _ ↦ y))
      atTop (𝓝 (f (p + y))) := by
    refine tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero
      (fun _ ↦ norm_nonneg _) (fun n ↦ ?_) hzero)
    rw [norm_sub_rev]
    have hrem := TauCeti.norm_map_add_sub_sum_iteratedFDeriv_le (f := f)
      (x := p) (y := y) (n := n) (M := A * (B * (↑(n + 1) : ℝ)) ^ (n + 1))
      (fun _ _ ↦ hf.contDiffAt.of_le (by simp)) (fun t ht ↦ hd (hline t ht) _)
    refine hrem.trans ?_
    rw [mul_div_right_comm, mul_pow C, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right (hb (n + 1)) (by positivity)
  have he : P.sum y = f (p + y) :=
    tendsto_nhds_unique (hs.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)) hsum
  rwa [← he]

end GrassmannianEquidistribution.Microlocal
