module

public import Mathlib.Analysis.Analytic.Basic
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import TauCeti.Analysis.Analytic.IteratedDeriv

/-!
# Analytic germ vanishing at accumulating crossings (`GE-S3-factor`)

Provides `GrassmannianYangyang.Provider.zeroGerm`: a complex-valued real-analytic
germ at the origin in `ℝ × ℝ` that vanishes on the axis `y = 0` and has off-axis
zeros accumulating at points `(x, 0)` arbitrarily close to `(0, 0)` vanishes on a
neighborhood of `(0, 0)`.

The proof follows Steps 1–3 of `GE-S3-factor`: on a small rectangle around `(0, 0)`
where `f` is real-analytic and vanishes on `y = 0`, if `f` is not identically zero
we take the least order `m ≥ 1` whose vertical derivative `A_m(x) = ∂_y^m f(x, 0)`
does not vanish identically on the horizontal interval, factor `f(x, y) = y^m B(x, y)`
via Taylor's integral remainder with `B` continuous at `(x, 0)` and
`B(x, 0) = A_m(x) / m!`, cancel `y^m` at off-axis zeros and pass to closure to force
`A_m(x) = 0` frequently as `x → 0` (`x ≠ 0`), contradicting 1D real-analytic uniqueness.
-/

noncomputable section

open Filter Set Metric MeasureTheory
open scoped Topology ContDiff

namespace GrassmannianYangyang.Provider

section Helpers

/-- Derivative of each Taylor summand along `u ↦ (1 - u)^k / k! * y^k • g^{(k)}(u y)`. -/
private theorem hasDerivAt_taylor_term {g : ℝ → ℂ} {d : ℝ} {y : ℝ}
    (hg : AnalyticOnNhd ℝ g (ball (0 : ℝ) d))
    (hmem : ∀ u ∈ uIcc (0 : ℝ) 1, u * y ∈ ball (0 : ℝ) d)
    (k : ℕ) {u : ℝ} (hu : u ∈ uIcc (0 : ℝ) 1) :
    HasDerivAt
      (fun s : ℝ ↦ (((1 - s) ^ k / (k.factorial : ℝ) * y ^ k) : ℝ) • iteratedDeriv k g (s * y))
      ((if k = 0 then (0 : ℂ) else
          -((((1 - u) ^ (k - 1) / ((k - 1).factorial : ℝ) * y ^ k) : ℝ) •
            iteratedDeriv k g (u * y))) +
        (((1 - u) ^ k / (k.factorial : ℝ) * y ^ (k + 1)) : ℝ) •
          iteratedDeriv (k + 1) g (u * y)) u := by
  have hderiv_g : HasDerivAt (fun s : ℝ ↦ iteratedDeriv k g (s * y))
      (y • iteratedDeriv (k + 1) g (u * y)) u := by
    have hdiff : DifferentiableAt ℝ (iteratedDeriv k g) (u * y) := by
      have ha : AnalyticAt ℝ (iteratedDeriv k g) (u * y) := by
        simpa only [iteratedDeriv_eq_iterate] using (hg (u * y) (hmem u hu)).iterated_deriv k
      exact ha.differentiableAt
    have h1 : HasDerivAt (iteratedDeriv k g) (iteratedDeriv (k + 1) g (u * y)) (u * y) := by
      rw [iteratedDeriv_succ]
      exact hdiff.hasDerivAt
    have h2 : HasDerivAt (fun s : ℝ ↦ s * y) y u := by
      simpa using (hasDerivAt_id u).mul_const y
    exact h1.scomp u h2
  have hsc : HasDerivAt (fun s : ℝ ↦ (1 - s) ^ k / (k.factorial : ℝ) * y ^ k)
      (if k = 0 then 0 else -((1 - u) ^ (k - 1) / ((k - 1).factorial : ℝ) * y ^ k)) u := by
    cases k with
    | zero => simp [hasDerivAt_const]
    | succ j =>
      have hsub : HasDerivAt (fun s : ℝ ↦ (1 : ℝ) - s) (-1) u := by
        simpa using (hasDerivAt_const u (1 : ℝ)).fun_sub (hasDerivAt_id u)
      have hpow : HasDerivAt (fun s : ℝ ↦ (1 - s) ^ (j + 1))
          (-((j + 1 : ℝ) * (1 - u) ^ j)) u := by
        simpa [mul_comm, mul_left_comm, mul_assoc] using hsub.fun_pow (j + 1)
      have hfact : ((j + 1).factorial : ℝ) = (j + 1 : ℝ) * (j.factorial : ℝ) := by
        rw [Nat.factorial_succ]; push_cast; ring
      have hdiv := (hpow.div_const ((j + 1).factorial : ℝ)).mul_const (y ^ (j + 1))
      convert hdiv using 1
      simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte,
        Nat.add_sub_cancel, hfact]
      field_simp
  have hsmul := hsc.fun_smul hderiv_g
  convert hsmul using 1
  cases k with
  | zero => simp [pow_zero]
  | succ j =>
    rw [add_comm]
    simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte,
      Nat.add_sub_cancel, neg_smul, smul_smul]
    congr 2
    ring

/-- Taylor's integral remainder in one real variable when derivatives of order `< n + 1` vanish
at `0`. -/
private theorem eq_pow_smul_taylor_remainder {g : ℝ → ℂ} {d : ℝ} (n : ℕ)
    (hg : AnalyticOnNhd ℝ g (ball (0 : ℝ) d))
    (hvan : ∀ k ≤ n, iteratedDeriv k g 0 = 0)
    {y : ℝ} (hy : y ∈ ball (0 : ℝ) d) :
    g y = (y ^ (n + 1) : ℝ) • (((n.factorial : ℝ)⁻¹ : ℝ) •
      ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • iteratedDeriv (n + 1) g (u * y)) := by
  have hy_abs : |y| < d := by simpa [Metric.mem_ball, Real.dist_eq] using hy
  have hmem (u : ℝ) (hu : u ∈ uIcc (0 : ℝ) 1) : u * y ∈ ball (0 : ℝ) d := by
    rw [uIcc_of_le zero_le_one] at hu
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_mul, abs_of_nonneg hu.1]
    exact (mul_le_of_le_one_left (abs_nonneg y) hu.2).trans_lt hy_abs
  let F (u : ℝ) : ℂ := ∑ k ∈ Finset.range (n + 1),
    (((1 - u) ^ k / (k.factorial : ℝ) * y ^ k) : ℝ) • iteratedDeriv k g (u * y)
  have hF_deriv (u : ℝ) (hu : u ∈ uIcc (0 : ℝ) 1) :
      HasDerivAt F
        ((((1 - u) ^ n / (n.factorial : ℝ) * y ^ (n + 1)) : ℝ) •
          iteratedDeriv (n + 1) g (u * y)) u := by
    have hsum := HasDerivAt.fun_sum (u := Finset.range (n + 1))
      fun k _ ↦ hasDerivAt_taylor_term hg hmem k hu
    convert hsum using 1
    let a (k : ℕ) : ℂ :=
      (((1 - u) ^ k / (k.factorial : ℝ) * y ^ (k + 1)) : ℝ) • iteratedDeriv (k + 1) g (u * y)
    have hsplit : ∀ N : ℕ, (∑ k ∈ Finset.range (N + 1),
        ((if k = 0 then (0 : ℂ) else
            -((((1 - u) ^ (k - 1) / ((k - 1).factorial : ℝ) * y ^ k) : ℝ) •
              iteratedDeriv k g (u * y))) + a k)) = a N := by
      intro N
      induction N with
      | zero => simp [a]
      | succ m ih => rw [Finset.sum_range_succ, ih]; simp [a]
    exact (hsplit n).symm
  have hcont_int : ContinuousOn (fun u : ℝ ↦
      (((1 - u) ^ n / (n.factorial : ℝ) * y ^ (n + 1)) : ℝ) •
        iteratedDeriv (n + 1) g (u * y)) (uIcc 0 1) := by
    refine ContinuousOn.smul
      (((((continuous_const.sub continuous_id).pow n).div_const _).mul_const _).continuousOn)
      fun u hu ↦ ?_
    have ha : AnalyticAt ℝ (iteratedDeriv (n + 1) g) (u * y) := by
      simpa only [iteratedDeriv_eq_iterate] using (hg (u * y) (hmem u hu)).iterated_deriv (n + 1)
    exact (ha.continuousAt.comp
      (f := fun s : ℝ ↦ s * y) (continuous_id.mul continuous_const).continuousAt).continuousWithinAt
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF_deriv hcont_int.intervalIntegrable
  have hF1 : F 1 = g y := by
    simp only [F, Finset.sum_range_succ']
    have hzero : ∑ k ∈ Finset.range n,
        (((1 - 1 : ℝ) ^ (k + 1) / ((k + 1).factorial : ℝ) * y ^ (k + 1)) : ℝ) •
          iteratedDeriv (k + 1) g (1 * y) = 0 :=
      Finset.sum_eq_zero fun k _ ↦ by simp [sub_self, zero_pow (Nat.succ_ne_zero k)]
    simp
  have hF0 : F 0 = 0 :=
    Finset.sum_eq_zero fun k hk ↦ by
      rw [zero_mul, hvan k (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)), smul_zero]
  rw [hF1, hF0, sub_zero] at hftc
  rw [← hftc]
  have hpull :
      (fun u : ℝ ↦ (((1 - u) ^ n / (n.factorial : ℝ) * y ^ (n + 1)) : ℝ) •
        iteratedDeriv (n + 1) g (u * y)) =
      fun u : ℝ ↦ (y ^ (n + 1) : ℝ) • (((n.factorial : ℝ)⁻¹ : ℝ) •
        (((1 - u) ^ n : ℝ) • iteratedDeriv (n + 1) g (u * y))) := by
    funext u; simp only [smul_smul]; congr 1; ring
  rw [hpull, intervalIntegral.integral_smul, intervalIntegral.integral_smul]

/-- Value of the integral factor at `y = 0`. -/
private theorem taylor_factor_at_zero (n : ℕ) (v : ℂ) :
    (((n.factorial : ℝ)⁻¹ : ℝ) • ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • v) =
    ((((n + 1).factorial : ℝ)⁻¹ : ℝ) • v) := by
  have hint : ∫ u in (0 : ℝ)..1, (1 - u) ^ n = ((n + 1 : ℝ))⁻¹ := by
    have hderiv (u : ℝ) (_ : u ∈ uIcc (0 : ℝ) 1) :
        HasDerivAt (fun s : ℝ ↦ -((1 - s) ^ (n + 1) / (n + 1 : ℝ))) ((1 - u) ^ n) u := by
      have hsub : HasDerivAt (fun s : ℝ ↦ (1 : ℝ) - s) (-1) u := by
        simpa using (hasDerivAt_const u (1 : ℝ)).fun_sub (hasDerivAt_id u)
      have hpow := ((hsub.fun_pow (n + 1)).div_const (n + 1 : ℝ)).fun_neg
      convert hpow using 1
      have hne : (n + 1 : ℝ) ≠ 0 := by positivity
      simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
      field_simp [hne]
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv
      (((continuous_const.sub continuous_id).pow n).intervalIntegrable 0 1)
    simp [hftc, zero_pow (Nat.succ_ne_zero n)]
  rw [intervalIntegral.integral_smul_const, hint, smul_smul]
  congr 1
  rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, mul_inv_rev]

/-- Continuity of the Taylor integral factor at any axis point `(x, 0)` inside the rectangle. -/
private theorem continuousAt_taylor_factor {G : ℝ × ℝ → ℂ} {r d : ℝ} (n : ℕ)
    (hG : ContinuousOn G (ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d))
    {x : ℝ} (hx : x ∈ ball (0 : ℝ) r) (hd : 0 < d) :
    ContinuousAt (fun p : ℝ × ℝ ↦ (((n.factorial : ℝ)⁻¹ : ℝ) •
      ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • G (p.1, u * p.2))) (x, (0 : ℝ)) := by
  rw [Metric.continuousAt_iff]
  intro ε hε
  have hmem0 : (x, (0 : ℝ)) ∈ ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d := ⟨hx, mem_ball_self hd⟩
  have hG_at : ContinuousAt G (x, (0 : ℝ)) :=
    hG.continuousAt ((isOpen_ball.prod isOpen_ball).mem_nhds hmem0)
  obtain ⟨δ₁, hδ₁, hclose⟩ := Metric.continuousAt_iff.mp hG_at (ε / 2) (half_pos hε)
  obtain ⟨δ₂, hδ₂, hball⟩ := Metric.isOpen_iff.mp (isOpen_ball.prod isOpen_ball) (x, (0 : ℝ)) hmem0
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun p hp ↦ ?_⟩
  have hp1 : dist p.1 x < min δ₁ δ₂ := (le_max_left _ _).trans_lt hp
  have hp2 : |p.2| < min δ₁ δ₂ := by
    simpa [Real.dist_eq] using (le_max_right (dist p.1 x) (dist p.2 (0 : ℝ))).trans_lt hp
  have hdist_u (u : ℝ) (hu : u ∈ Icc (0 : ℝ) 1) : dist (p.1, u * p.2) (x, (0 : ℝ)) < min δ₁ δ₂ := by
    rw [Prod.dist_eq, max_lt_iff]
    refine ⟨hp1, ?_⟩
    rw [Real.dist_eq, sub_zero, abs_mul, abs_of_nonneg hu.1]
    exact (mul_le_of_le_one_left (abs_nonneg p.2) hu.2).trans_lt hp2
  have hmem (u : ℝ) (hu : u ∈ Icc (0 : ℝ) 1) :
      (p.1, u * p.2) ∈ ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d :=
    hball (Metric.mem_ball.mpr ((hdist_u u hu).trans_le (min_le_right _ _)))
  have hint_p : IntervalIntegrable
      (fun u : ℝ ↦ ((1 - u) ^ n : ℝ) • G (p.1, u * p.2)) volume 0 1 := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le zero_le_one]
    exact ContinuousOn.smul (((continuous_const.sub continuous_id).pow n).continuousOn)
      (hG.comp (continuous_const.prodMk (continuous_id.mul continuous_const)).continuousOn hmem)
  have hint_0 : IntervalIntegrable
      (fun u : ℝ ↦ ((1 - u) ^ n : ℝ) • G (x, (0 : ℝ))) volume 0 1 :=
    ((((continuous_const.sub continuous_id).pow n).smul continuous_const).intervalIntegrable 0 1)
  have hsub :
      (((n.factorial : ℝ)⁻¹ : ℝ) • ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • G (p.1, u * p.2)) -
      (((n.factorial : ℝ)⁻¹ : ℝ) • ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • G (x, 0)) =
      (((n.factorial : ℝ)⁻¹ : ℝ) •
        ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • (G (p.1, u * p.2) - G (x, 0))) := by
    rw [← smul_sub, ← intervalIntegral.integral_sub hint_p hint_0]
    exact congrArg _ (intervalIntegral.integral_congr fun u _ ↦ (smul_sub _ _ _).symm)
  rw [dist_eq_norm, show ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • G (x, u * (0 : ℝ)) =
    ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • G (x, 0) by simp, hsub, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (inv_nonneg.mpr (Nat.cast_nonneg _))]
  have hbound :
      ‖∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • (G (p.1, u * p.2) - G (x, 0))‖ ≤ ε / 2 * |1 - 0| := by
    apply intervalIntegral.norm_integral_le_of_norm_le_const
    intro u hu
    rw [uIoc_of_le zero_le_one] at hu
    have hu_icc : u ∈ Icc (0 : ℝ) 1 := ⟨hu.1.le, hu.2⟩
    have hpow_le : ‖(1 - u) ^ n‖ ≤ 1 := by
      rw [Real.norm_eq_abs, abs_of_nonneg (pow_nonneg (sub_nonneg.mpr hu.2) n)]
      exact pow_le_one₀ (sub_nonneg.mpr hu.2) (by linarith [hu.1])
    have hdiff_le : ‖G (p.1, u * p.2) - G (x, 0)‖ ≤ ε / 2 := by
      rw [← dist_eq_norm]
      exact (hclose ((hdist_u u hu_icc).trans_le (min_le_left _ _))).le
    rw [norm_smul]
    calc ‖(1 - u) ^ n‖ * ‖G (p.1, u * p.2) - G (x, 0)‖
        ≤ 1 * (ε / 2) := mul_le_mul hpow_le hdiff_le (norm_nonneg _) zero_le_one
      _ = ε / 2 := one_mul _
  have hinv_le : (n.factorial : ℝ)⁻¹ ≤ 1 :=
    inv_le_one_of_one_le₀ (by exact_mod_cast Nat.factorial_pos n)
  calc (n.factorial : ℝ)⁻¹ *
        ‖∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • (G (p.1, u * p.2) - G (x, 0))‖
      ≤ 1 * (ε / 2 * |1 - 0|) :=
        mul_le_mul hinv_le hbound (norm_nonneg _) zero_le_one
    _ = ε / 2 := by norm_num
    _ < ε := half_lt_self hε

/-- Steps 2–3: if `f` is analytic on `ball 0 r ×ˢ ball 0 d`, vanishes on `ball 0 r × {0}`,
and has off-axis zeros accumulating at crossing points `x → 0` (`x ≠ 0`), then every vertical
derivative vanishes identically along the axis `ball 0 r × {0}`. -/
private theorem vertical_derivs_eq_zero {f : ℝ × ℝ → ℂ} {r d : ℝ} (hr : 0 < r) (hd : 0 < d)
    (hf : AnalyticOnNhd ℝ f (ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d))
    (haxis : ∀ x ∈ ball (0 : ℝ) r, f (x, 0) = 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0 : ℝ), (x, 0) ∈ closure {p : ℝ × ℝ | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ k : ℕ, ∀ x ∈ ball (0 : ℝ) r, iteratedDeriv k (fun y ↦ f (x, y)) 0 = 0 := by
  let D (k : ℕ) (p : ℝ × ℝ) : ℂ := iteratedDeriv k (fun y ↦ f (p.1, y)) p.2
  have hD_an (k : ℕ) : AnalyticOnNhd ℝ (D k) (ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d) :=
    fun p hp ↦ (hf p hp).iteratedDeriv_snd k
  by_contra hnot
  push Not at hnot
  classical
  set m : ℕ := Nat.find hnot with hm_def
  obtain ⟨x₀, hx₀, hm_ne⟩ := Nat.find_spec hnot
  have hm_ne' : D m (x₀, 0) ≠ 0 := by simpa only [hm_def, D] using hm_ne
  have hm_min : ∀ k < m, ∀ x ∈ ball (0 : ℝ) r, D k (x, 0) = 0 := by
    intro k hk
    have hfalse := Nat.find_min hnot hk
    push Not at hfalse
    exact hfalse
  cases hm : m with
  | zero =>
    rw [hm] at hm_ne'
    exact hm_ne' (by simpa [D] using haxis x₀ hx₀)
  | succ n =>
    rw [hm] at hm_ne' hm_min
    let B (p : ℝ × ℝ) : ℂ := (((n.factorial : ℝ)⁻¹ : ℝ) •
      ∫ u in (0 : ℝ)..1, ((1 - u) ^ n : ℝ) • D (n + 1) (p.1, u * p.2))
    have hfactor (p : ℝ × ℝ) (hp : p ∈ ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d) :
        f p = (p.2 ^ (n + 1) : ℝ) • B p := by
      have hy : AnalyticOnNhd ℝ (fun y ↦ f (p.1, y)) (ball (0 : ℝ) d) :=
        fun y hy ↦ (hf (p.1, y) ⟨hp.1, hy⟩).curry_right
      exact eq_pow_smul_taylor_remainder n hy
        (fun k hk ↦ hm_min k (Nat.lt_succ_of_le hk) p.1 hp.1) hp.2
    have hB_zero_at (x : ℝ) (hx_mem : x ∈ ball (0 : ℝ) r)
        (hcl : (x, 0) ∈ closure {p : ℝ × ℝ | p.2 ≠ 0 ∧ f p = 0}) : D (n + 1) (x, 0) = 0 := by
      have hB_eq : B (x, 0) = 0 := by
        by_contra hB_ne
        have hB_cont : ContinuousAt B (x, 0) :=
          continuousAt_taylor_factor n (hD_an (n + 1)).continuousOn hx_mem hd
        have hev1 : ∀ᶠ p in 𝓝 (x, (0 : ℝ)), B p ≠ 0 := hB_cont.eventually_ne hB_ne
        have hev2 : ∀ᶠ p in 𝓝 (x, (0 : ℝ)), p ∈ ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d :=
          (isOpen_ball.prod isOpen_ball).mem_nhds ⟨hx_mem, mem_ball_self hd⟩
        obtain ⟨p, ⟨hp_ne, hp_f⟩, hp_B, hp_rect⟩ :=
          ((mem_closure_iff_frequently.mp hcl).and_eventually (hev1.and hev2)).exists
        have hmul : (p.2 ^ (n + 1) : ℝ) • B p = 0 := (hfactor p hp_rect).symm.trans hp_f
        have hpow_ne : (p.2 ^ (n + 1) : ℝ) ≠ 0 := pow_ne_zero (n + 1) hp_ne
        exact hp_B ((smul_eq_zero.mp hmul).resolve_left hpow_ne)
      have h0 : B (x, 0) = ((((n + 1).factorial : ℝ)⁻¹ : ℝ) • D (n + 1) (x, 0)) := by
        simpa [B] using taylor_factor_at_zero n (D (n + 1) (x, 0))
      rw [h0] at hB_eq
      exact (smul_eq_zero.mp hB_eq).resolve_left
        (inv_ne_zero (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero (n + 1))))
    have hfreq : ∃ᶠ x in 𝓝[≠] (0 : ℝ), D (n + 1) (x, 0) = 0 := by
      have hmem : ∀ᶠ x in 𝓝[≠] (0 : ℝ), x ∈ ball (0 : ℝ) r :=
        (isOpen_ball.eventually_mem (mem_ball_self hr)).filter_mono nhdsWithin_le_nhds
      exact (hx.and_eventually hmem).mono fun x ⟨hcl, hxr⟩ ↦ hB_zero_at x hxr hcl
    have hAm_an : AnalyticOnNhd ℝ (fun x ↦ D (n + 1) (x, 0)) (ball (0 : ℝ) r) :=
      fun x hxr ↦ (hD_an (n + 1) (x, 0) ⟨hxr, mem_ball_self hd⟩).curry_left
    exact hm_ne' (hAm_an.eqOn_zero_of_preconnected_of_frequently_eq_zero
      (convex_ball _ _).isPreconnected (mem_ball_self hr) hfreq hx₀)

end Helpers

local notation "Plane" => ℝ × ℝ

/-- Provider proof for `GrassmannianYangyang.zeroGerm` (`GE-S3-factor`). -/
public theorem zeroGerm
    (f : Plane → ℂ) (ha : AnalyticAt ℝ f 0) (hz : ∀ᶠ x in 𝓝 (0:ℝ), f (x,0) = 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0:ℝ), (x,0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ᶠ p in 𝓝 (0:Plane), f p = 0 := by
  obtain ⟨s, hs, t, ht, hst⟩ := mem_nhds_prod_iff.mp ha.eventually_analyticAt
  obtain ⟨r₁, hr₁, hsr₁⟩ := Metric.mem_nhds_iff.mp hs
  obtain ⟨r₂, hr₂, hzr₂⟩ := Metric.mem_nhds_iff.mp hz
  obtain ⟨d, hd, htd⟩ := Metric.mem_nhds_iff.mp ht
  let r : ℝ := min r₁ r₂
  have hr : 0 < r := lt_min hr₁ hr₂
  have hf : AnalyticOnNhd ℝ f (ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d) := fun p hp ↦
    hst ⟨hsr₁ (Metric.ball_subset_ball (min_le_left _ _) hp.1), htd hp.2⟩
  have haxis : ∀ x ∈ ball (0 : ℝ) r, f (x, 0) = 0 := fun x hxr ↦
    hzr₂ (Metric.ball_subset_ball (min_le_right _ _) hxr)
  have hall := vertical_derivs_eq_zero hr hd hf haxis hx
  have hrect : ∀ p ∈ ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d, f p = 0 := by
    rintro ⟨a, b⟩ ⟨ha_mem, hb_mem⟩
    have hy : AnalyticOnNhd ℝ (fun y ↦ f (a, y)) (ball (0 : ℝ) d) :=
      fun y hyd ↦ (hf (a, y) ⟨ha_mem, hyd⟩).curry_right
    have hord : analyticOrderAt (fun y ↦ f (a, y)) 0 = ⊤ :=
      ENat.eq_top_iff_forall_ge.mpr fun n ↦
        (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero (hy 0 (mem_ball_self hd))).mpr
          fun k _ ↦ hall k a ha_mem
    exact hy.eqOn_zero_of_preconnected_of_eventuallyEq_zero (convex_ball _ _).isPreconnected
      (mem_ball_self hd) (analyticOrderAt_eq_top.mp hord) hb_mem
  exact ((isOpen_ball.prod isOpen_ball).eventually_mem
    (show (0 : Plane) ∈ ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d from
      ⟨mem_ball_self hr, mem_ball_self hd⟩)).mono hrect

end GrassmannianYangyang.Provider
