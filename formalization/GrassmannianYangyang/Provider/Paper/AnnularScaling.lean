module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# Native proof of `GE-S3-scale` (`annularScaling`)

Proves the uniform `C¹` lifted rescaling estimate on compact positive `s`-annuli from a
vanishing cubic jet and smooth `C^∞` map `F : ℂ → ℂ` near `0`.
-/

@[expose] public noncomputable section

open Filter Set Real
open scoped Topology ContDiff

namespace GrassmannianYangyang.Provider

local notation "Plane" => ℝ × ℝ

/-! ### Step 1: Quantitative remainder bounds from the vanishing 3-jet -/

private lemma contDiff_complex_norm_sq : ContDiff ℝ ∞ (fun z : ℂ ↦ ‖z‖ ^ 2) := by
  have heq : (fun z : ℂ ↦ ‖z‖ ^ 2) = fun z : ℂ ↦ z.re * z.re + z.im * z.im := by
    funext z; rw [Complex.sq_norm, Complex.normSq_apply]
  rw [heq]
  exact (Complex.reCLM.contDiff.mul Complex.reCLM.contDiff).add
    (Complex.imCLM.contDiff.mul Complex.imCLM.contDiff)

private lemma contDiff_cubicModel (a b : ℝ) :
    ContDiff ℝ ∞ (fun z : ℂ ↦ Complex.exp (Complex.I * (a + b * ‖z‖ ^ 2 / 2 : ℝ)) * z) := by
  have hreal : ContDiff ℝ ∞ (fun z : ℂ ↦ a + b * ‖z‖ ^ 2 / 2) :=
    contDiff_const.add ((contDiff_const.mul contDiff_complex_norm_sq).div_const 2)
  have harg : ContDiff ℝ ∞ (fun z : ℂ ↦ Complex.I * (a + b * ‖z‖ ^ 2 / 2 : ℝ)) :=
    contDiff_const.mul (Complex.ofRealCLM.contDiff.comp hreal)
  exact ((Complex.contDiff_exp (𝕜 := ℂ)).restrict_scalars ℝ).comp harg |>.mul contDiff_id

private lemma iteratedFDeriv_bound_step {R : ℂ → ℂ} {r K : ℝ} (hr : 0 ≤ r) {k : ℕ}
    (hR : ∀ x ∈ Metric.closedBall (0 : ℂ) r, ContDiffAt ℝ ∞ R x)
    (h0 : iteratedFDeriv ℝ k R 0 = 0)
    (hK : ∀ x ∈ Metric.closedBall (0 : ℂ) r, ‖iteratedFDeriv ℝ (k + 1) R x‖ ≤ K) :
    ∀ x ∈ Metric.closedBall (0 : ℂ) r, ‖iteratedFDeriv ℝ k R x‖ ≤ K * ‖x‖ := by
  intro x hx
  have hdiff : ∀ y ∈ Metric.closedBall (0 : ℂ) r, DifferentiableAt ℝ (iteratedFDeriv ℝ k R) y :=
    fun y hy ↦ (hR y hy).differentiableAt_iteratedFDeriv (by exact_mod_cast ENat.natCast_lt_top k)
  have hfderiv : ∀ y ∈ Metric.closedBall (0 : ℂ) r, ‖fderiv ℝ (iteratedFDeriv ℝ k R) y‖ ≤ K :=
    fun y hy ↦ by rw [norm_fderiv_iteratedFDeriv]; exact hK y hy
  have hmv := Convex.norm_image_sub_le_of_norm_fderiv_le hdiff hfderiv
    (convex_closedBall (0 : ℂ) r) (Metric.mem_closedBall_self hr) hx
  simpa [h0] using hmv

private lemma remainder_bounds_of_flat_jet {R : ℂ → ℂ} {D : Set ℂ}
    (hd : IsOpen D) (hz : 0 ∈ D)
    (hR : ∀ x ∈ D, ContDiffAt ℝ ∞ R x)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j R 0 = 0) :
    ∃ ρ M : ℝ, 0 < ρ ∧ 0 ≤ M ∧ Metric.closedBall (0 : ℂ) ρ ⊆ D ∧
      ∀ z ∈ Metric.closedBall (0 : ℂ) ρ,
        ‖R z‖ ≤ M * ‖z‖ ^ 4 ∧ ‖fderiv ℝ R z‖ ≤ M * ‖z‖ ^ 3 := by
  obtain ⟨ρ₀, hρ₀_pos, hρ₀_sub⟩ := Metric.isOpen_iff.mp hd 0 hz
  let ρ : ℝ := ρ₀ / 2
  have hρ_pos : 0 < ρ := by positivity
  have hρ_sub : Metric.closedBall (0 : ℂ) ρ ⊆ D := fun z hz' ↦
    hρ₀_sub (by
      rw [Metric.mem_closedBall, dist_zero_right] at hz'
      rw [Metric.mem_ball, dist_zero_right]
      have hρ_def : ρ = ρ₀ / 2 := rfl
      linarith)
  have hcont4 : ContinuousOn (fun x : ℂ ↦ ‖iteratedFDeriv ℝ 4 R x‖) (Metric.closedBall 0 ρ) :=
    fun x hx ↦
      ((hR x (hρ_sub hx)).continuousAt_iteratedFDeriv (k := 4) (by simp)).norm.continuousWithinAt
  obtain ⟨x_max, hx_max_mem, hx_max⟩ := (isCompact_closedBall (0 : ℂ) ρ).exists_isMaxOn
    ⟨0, Metric.mem_closedBall_self hρ_pos.le⟩ hcont4
  let M : ℝ := ‖iteratedFDeriv ℝ 4 R x_max‖
  have hM_nonneg : 0 ≤ M := norm_nonneg _
  refine ⟨ρ, M, hρ_pos, hM_nonneg, hρ_sub, fun z hzρ ↦ ?_⟩
  let r : ℝ := ‖z‖
  have hr_nonneg : 0 ≤ r := norm_nonneg z
  have hr_le : r ≤ ρ := by simpa [Metric.mem_closedBall, dist_zero_right] using hzρ
  have hsub_r : Metric.closedBall (0 : ℂ) r ⊆ Metric.closedBall (0 : ℂ) ρ :=
    Metric.closedBall_subset_closedBall hr_le
  have hRr : ∀ x ∈ Metric.closedBall (0 : ℂ) r, ContDiffAt ℝ ∞ R x :=
    fun x hx ↦ hR x (hρ_sub (hsub_r hx))
  have h4 : ∀ x ∈ Metric.closedBall (0 : ℂ) r, ‖iteratedFDeriv ℝ 4 R x‖ ≤ M :=
    fun x hx ↦ hx_max (hsub_r hx)
  have h3 := iteratedFDeriv_bound_step hr_nonneg hRr (hj 3 (by norm_num)) h4
  have h3r : ∀ x ∈ Metric.closedBall (0 : ℂ) r, ‖iteratedFDeriv ℝ 3 R x‖ ≤ M * r := fun x hx ↦
    (h3 x hx).trans
      (mul_le_mul_of_nonneg_left (by simpa [Metric.mem_closedBall] using hx) hM_nonneg)
  have h2 := iteratedFDeriv_bound_step hr_nonneg hRr (hj 2 (by norm_num)) h3r
  have h2r : ∀ x ∈ Metric.closedBall (0 : ℂ) r, ‖iteratedFDeriv ℝ 2 R x‖ ≤ M * r ^ 2 := by
    intro x hx
    have h1 := (h2 x hx).trans (mul_le_mul_of_nonneg_left
      (by simpa [Metric.mem_closedBall] using hx) (mul_nonneg hM_nonneg hr_nonneg))
    linarith [show M * r * r = M * r ^ 2 by ring]
  have h1 := iteratedFDeriv_bound_step hr_nonneg hRr (hj 1 (by norm_num)) h2r
  have h1r : ∀ x ∈ Metric.closedBall (0 : ℂ) r, ‖iteratedFDeriv ℝ 1 R x‖ ≤ M * r ^ 3 := by
    intro x hx
    have h := (h1 x hx).trans (mul_le_mul_of_nonneg_left
      (by simpa [Metric.mem_closedBall] using hx) (mul_nonneg hM_nonneg (sq_nonneg r)))
    linarith [show M * r ^ 2 * r = M * r ^ 3 by ring]
  have h0_eq : R 0 = 0 := by
    have h := congrArg (fun f : ContinuousMultilinearMap ℝ (fun _ : Fin 0 ↦ ℂ) ℂ ↦ f Fin.elim0)
      (hj 0 (by norm_num))
    simpa [iteratedFDeriv_zero_apply] using h
  have h0 := Convex.norm_image_sub_le_of_norm_fderiv_le
    (fun x hx ↦ (hRr x hx).differentiableAt (by simp))
    (fun x hx ↦ by rw [← norm_iteratedFDeriv_one]; exact h1r x hx)
    (convex_closedBall (0 : ℂ) r) (Metric.mem_closedBall_self hr_nonneg)
    (y := z) (by simp [Metric.mem_closedBall, r])
  refine ⟨?_, ?_⟩
  · have h0' : ‖R z‖ ≤ M * r ^ 3 * r := by simpa [h0_eq] using h0
    linarith [show M * r ^ 3 * r = M * ‖z‖ ^ 4 by ring]
  · rw [← norm_iteratedFDeriv_one]
    exact h1r z (by simp [Metric.mem_closedBall, r])

/-! ### Step 2: Enlarged annulus, rescaled model `Z`, and relative error `d = E / Z` -/

private def annulusW (p : Plane) : ℂ :=
  (√(2 * p.2) : ℂ) * Complex.exp (Complex.I * p.1)

private def modelZ (a b : ℝ) (q : ℕ) (p : Plane) : ℂ :=
  Complex.exp (Complex.I * (a + b * p.2 / q : ℝ)) * annulusW p

private def invModelZ (a b : ℝ) (q : ℕ) (p : Plane) : ℂ :=
  ((√(2 * p.2))⁻¹ : ℂ) * Complex.exp (-(Complex.I * (p.1 + a + b * p.2 / q : ℝ)))

private lemma norm_exp_I_mul_real (t : ℝ) : ‖Complex.exp (Complex.I * (t : ℂ))‖ = 1 := by
  rw [mul_comm]; exact Complex.norm_exp_ofReal_mul_I t

private lemma norm_exp_neg_I_mul_real (t : ℝ) : ‖Complex.exp (-(Complex.I * (t : ℂ)))‖ = 1 := by
  have h : -(Complex.I * (t : ℂ)) = ((-t : ℝ) : ℂ) * Complex.I := by push_cast; ring
  rw [h]; exact Complex.norm_exp_ofReal_mul_I (-t)

private lemma annulusW_norm {p : Plane} (_hp : 0 ≤ p.2) : ‖annulusW p‖ = √(2 * p.2) := by
  rw [annulusW, norm_mul, norm_exp_I_mul_real, mul_one, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (Real.sqrt_nonneg _)]

private lemma invModelZ_mul_modelZ (a b : ℝ) (q : ℕ) {p : Plane} (hp : 0 < p.2) :
    invModelZ a b q p * modelZ a b q p = 1 := by
  unfold invModelZ modelZ annulusW
  have hsq : √(2 * p.2) ≠ 0 := (Real.sqrt_pos.mpr (by linarith)).ne'
  have hsqC : (√(2 * p.2) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hsq
  calc ((√(2 * p.2))⁻¹ : ℂ) * Complex.exp (-(Complex.I * (p.1 + a + b * p.2 / q : ℝ))) *
        (Complex.exp (Complex.I * (a + b * p.2 / q : ℝ)) *
          ((√(2 * p.2) : ℂ) * Complex.exp (Complex.I * p.1)))
      = (((√(2 * p.2))⁻¹ : ℂ) * (√(2 * p.2) : ℂ)) *
        (Complex.exp (-(Complex.I * (p.1 + a + b * p.2 / q : ℝ))) *
          Complex.exp (Complex.I * (a + b * p.2 / q : ℝ)) *
          Complex.exp (Complex.I * p.1)) := by ring
    _ = 1 * Complex.exp (-(Complex.I * (p.1 + a + b * p.2 / q : ℝ)) +
          Complex.I * (a + b * p.2 / q : ℝ) + Complex.I * p.1) := by
        rw [inv_mul_cancel₀ hsqC, ← Complex.exp_add, ← Complex.exp_add]
    _ = 1 := by
        have hzero : -(Complex.I * (p.1 + a + b * p.2 / q : ℝ)) +
            Complex.I * (a + b * p.2 / q : ℝ) + Complex.I * p.1 = 0 := by push_cast; ring
        rw [hzero, Complex.exp_zero, mul_one]

private lemma annulusW_smooth_and_bounds {l r : ℝ} (hl : 0 < l)
    {p : Plane} (hp : p.2 ∈ Ioo (l / 2) (2 * r)) :
    ContDiffAt ℝ ∞ annulusW p ∧
    ‖annulusW p‖ ≤ 2 * √r ∧
    ‖fderiv ℝ annulusW p‖ ≤ 2 * √r + 1 / √l := by
  have hp2 : 0 < p.2 := by linarith [hp.1]
  have hr_pos : 0 < r := by linarith [hp.1, hp.2]
  have hsq_pos : 0 < √(2 * p.2) := Real.sqrt_pos.mpr (by linarith)
  have h1 : ContDiffAt ℝ ∞ (fun x : Plane ↦ (√(2 * x.2) : ℂ)) p :=
    Complex.ofRealCLM.contDiff.contDiffAt.comp p
      ((Real.contDiffAt_sqrt (by linarith)).comp p
        (contDiffAt_const.mul contDiff_snd.contDiffAt))
  have h2 : ContDiffAt ℝ ∞ (fun x : Plane ↦ Complex.exp (Complex.I * x.1)) p :=
    (Complex.contDiff_exp (𝕜 := ℂ)).restrict_scalars ℝ |>.contDiffAt.comp p
      (contDiffAt_const.mul (Complex.ofRealCLM.contDiff.contDiffAt.comp p contDiff_fst.contDiffAt))
  have hsm : ContDiffAt ℝ ∞ annulusW p := h1.mul h2
  have hnorm_le : ‖annulusW p‖ ≤ 2 * √r := by
    rw [annulusW_norm hp2.le]
    calc √(2 * p.2) ≤ √(4 * r) := Real.sqrt_le_sqrt (by linarith [hp.2])
      _ = 2 * √r := by
          rw [Real.sqrt_mul (by norm_num),
            show √(4 : ℝ) = 2 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  have hd1 : HasFDerivAt (fun x : Plane ↦ (√(2 * x.2) : ℂ))
      (((√(2 * p.2))⁻¹ : ℂ) • (Complex.ofRealCLM.comp (ContinuousLinearMap.snd ℝ ℝ ℝ))) p := by
    have ha : HasFDerivAt (fun x : Plane ↦ 2 * x.2)
        ((2 : ℝ) • ContinuousLinearMap.snd ℝ ℝ ℝ) p :=
      (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.const_mul 2
    have hb := ((Real.hasDerivAt_sqrt (by linarith : 2 * p.2 ≠ 0)).hasFDerivAt).comp p ha
    have hc : HasFDerivAt (fun x : Plane ↦ (√(2 * x.2) : ℂ)) _ p :=
      Complex.ofRealCLM.hasFDerivAt.comp p hb
    convert hc using 1
    apply ContinuousLinearMap.ext; intro v
    simp [field]
  have hd2 : HasFDerivAt (fun x : Plane ↦ Complex.exp (Complex.I * x.1))
      ((Complex.exp (Complex.I * p.1) * Complex.I) •
        (Complex.ofRealCLM.comp (ContinuousLinearMap.fst ℝ ℝ ℝ))) p := by
    have ha : HasFDerivAt (fun x : Plane ↦ Complex.I * (x.1 : ℂ))
        (Complex.I • (Complex.ofRealCLM.comp (ContinuousLinearMap.fst ℝ ℝ ℝ))) p :=
      (Complex.ofRealCLM.hasFDerivAt.comp p (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt).const_mul
        Complex.I
    have hb : HasFDerivAt (fun x : Plane ↦ Complex.exp (Complex.I * x.1)) _ p :=
      ((Complex.hasDerivAt_exp (Complex.I * p.1)).hasFDerivAt.restrictScalars ℝ).comp p ha
    convert hb using 1
    apply ContinuousLinearMap.ext; intro v
    simp [mul_left_comm, mul_comm]
  have hdw : HasFDerivAt annulusW _ p := hd1.mul hd2
  refine ⟨hsm, hnorm_le, ?_⟩
  rw [hdw.fderiv]
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun v ↦ ?_
  have hval : ((((√(2 * p.2)) : ℂ) • ((Complex.exp (Complex.I * p.1) * Complex.I) •
      (Complex.ofRealCLM.comp (ContinuousLinearMap.fst ℝ ℝ ℝ)))) +
      (Complex.exp (Complex.I * p.1) • (((√(2 * p.2))⁻¹ : ℂ) •
        (Complex.ofRealCLM.comp (ContinuousLinearMap.snd ℝ ℝ ℝ))))) v =
      (v.1 : ℂ) * (Complex.I * annulusW p) +
      (v.2 : ℂ) * (((√(2 * p.2))⁻¹ : ℂ) * Complex.exp (Complex.I * p.1)) := by
    simp [annulusW]; ring
  rw [hval]
  have hv1 : ‖(v.1 : ℂ)‖ ≤ ‖v‖ := by
    rw [Complex.norm_real]; exact le_max_left ‖v.1‖ ‖v.2‖
  have hv2 : ‖(v.2 : ℂ)‖ ≤ ‖v‖ := by
    rw [Complex.norm_real]; exact le_max_right ‖v.1‖ ‖v.2‖
  have hinv_le : (√(2 * p.2))⁻¹ ≤ 1 / √l := by
    rw [one_div]; exact inv_anti₀ (Real.sqrt_pos.mpr hl) (Real.sqrt_le_sqrt (by linarith [hp.1]))
  calc ‖(v.1 : ℂ) * (Complex.I * annulusW p) +
        (v.2 : ℂ) * (((√(2 * p.2))⁻¹ : ℂ) * Complex.exp (Complex.I * p.1))‖
      ≤ ‖(v.1 : ℂ) * (Complex.I * annulusW p)‖ +
        ‖(v.2 : ℂ) * (((√(2 * p.2))⁻¹ : ℂ) * Complex.exp (Complex.I * p.1))‖ := norm_add_le _ _
    _ = ‖(v.1 : ℂ)‖ * ‖annulusW p‖ + ‖(v.2 : ℂ)‖ * (√(2 * p.2))⁻¹ := by
        rw [norm_mul, norm_mul, Complex.norm_I, one_mul, norm_mul, norm_mul, norm_inv,
          norm_exp_I_mul_real, mul_one]
        congr 2
        rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hsq_pos]
    _ ≤ ‖v‖ * (2 * √r) + ‖v‖ * (1 / √l) := by gcongr
    _ = (2 * √r + 1 / √l) * ‖v‖ := by ring

private lemma invSqrtTwoS_hasFDerivAt {p : Plane} (hp2 : 0 < p.2) :
    HasFDerivAt (fun x : Plane ↦ ((√(2 * x.2))⁻¹ : ℂ))
      ((-((2 * p.2 * √(2 * p.2))⁻¹) : ℂ) •
        (Complex.ofRealCLM.comp (ContinuousLinearMap.snd ℝ ℝ ℝ))) p := by
  have hsq_pos : 0 < √(2 * p.2) := Real.sqrt_pos.mpr (by linarith)
  have ha : HasFDerivAt (fun x : Plane ↦ 2 * x.2)
      ((2 : ℝ) • ContinuousLinearMap.snd ℝ ℝ ℝ) p :=
    (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.const_mul 2
  have hb : HasFDerivAt (fun x : Plane ↦ √(2 * x.2)) _ p :=
    ((Real.hasDerivAt_sqrt (by linarith : 2 * p.2 ≠ 0)).hasFDerivAt).comp p ha
  have hc : HasFDerivAt (fun x : Plane ↦ (√(2 * x.2))⁻¹) _ p :=
    (hasDerivAt_inv hsq_pos.ne').hasFDerivAt.comp p hb
  have h' := Complex.ofRealCLM.hasFDerivAt.comp p hc
  have hd : HasFDerivAt (fun x : Plane ↦ ((√(2 * x.2))⁻¹ : ℂ))
      (Complex.ofRealCLM.comp ((ContinuousLinearMap.toSpanSingleton ℝ (-(√(2 * p.2) ^ 2)⁻¹)).comp
        ((ContinuousLinearMap.toSpanSingleton ℝ (1 / (2 * √(2 * p.2)))).comp
          ((2 : ℝ) • ContinuousLinearMap.snd ℝ ℝ ℝ)))) p := by
    simpa [Function.comp_def, Complex.ofReal_inv] using h'
  convert hd using 1
  apply ContinuousLinearMap.ext; intro v
  have hsq2 : √(2 * p.2) * √(2 * p.2) = 2 * p.2 := Real.mul_self_sqrt (by linarith)
  change (-((2 * p.2 * √(2 * p.2))⁻¹) : ℂ) * (v.2 : ℂ) =
    (((2 * v.2) * (1 / (2 * √(2 * p.2))) * (-(√(2 * p.2) ^ 2)⁻¹) : ℝ) : ℂ)
  push_cast
  have hne : (√(2 * p.2) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hsq_pos.ne'
  have hne2 : (2 * p.2 : ℂ) ≠ 0 := by exact_mod_cast (by linarith : (2 * p.2 : ℝ) ≠ 0)
  have hsq2C : (√(2 * p.2) : ℂ) * (√(2 * p.2) : ℂ) = (2 * p.2 : ℂ) := by exact_mod_cast hsq2
  field_simp [hne, hne2]
  linear_combination -v.2 * hsq2C

private lemma invModelZ_smooth_and_bounds (a b : ℝ) {l r : ℝ} (hl : 0 < l)
    {q : ℕ} (hq : 1 ≤ q) {p : Plane} (hp : p.2 ∈ Ioo (l / 2) (2 * r)) :
    ContDiffAt ℝ ∞ (invModelZ a b q) p ∧
    ‖invModelZ a b q p‖ ≤ 1 / √l ∧
    ‖fderiv ℝ (invModelZ a b q) p‖ ≤ 1 / √l + |b| / √l + 1 / (l * √l) := by
  have hp2 : 0 < p.2 := by linarith [hp.1]
  have hsq_pos : 0 < √(2 * p.2) := Real.sqrt_pos.mpr (by linarith)
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have h1 : ContDiffAt ℝ ∞ (fun x : Plane ↦ ((√(2 * x.2))⁻¹ : ℂ)) p := by
    have hs : ContDiffAt ℝ ∞ (fun x : Plane ↦ √(2 * x.2)) p :=
      (Real.contDiffAt_sqrt (by linarith)).comp p (contDiffAt_const.mul contDiff_snd.contDiffAt)
    have hcomp := Complex.ofRealCLM.contDiff.contDiffAt.comp p (hs.inv hsq_pos.ne')
    simpa [Function.comp_def, Complex.ofReal_inv] using hcomp
  have haff : ContDiff ℝ ∞ (fun x : Plane ↦ x.1 + a + b * x.2 / q) :=
    (contDiff_fst.add contDiff_const).add ((contDiff_const.mul contDiff_snd).div_const _)
  have h2 : ContDiffAt ℝ ∞ (fun x : Plane ↦
      Complex.exp (-(Complex.I * (x.1 + a + b * x.2 / q : ℝ)))) p :=
    (Complex.contDiff_exp (𝕜 := ℂ)).restrict_scalars ℝ |>.contDiffAt.comp p
      ((contDiffAt_const.mul (Complex.ofRealCLM.contDiff.contDiffAt.comp p haff.contDiffAt)).neg)
  have hnorm_le : ‖invModelZ a b q p‖ ≤ 1 / √l := by
    rw [invModelZ, norm_mul, norm_exp_neg_I_mul_real, mul_one, norm_inv, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg hsq_pos.le, one_div]
    exact inv_anti₀ (Real.sqrt_pos.mpr hl) (Real.sqrt_le_sqrt (by linarith [hp.1]))
  have hd1 := invSqrtTwoS_hasFDerivAt hp2
  let E2 := Complex.exp (-(Complex.I * (p.1 + a + b * p.2 / q : ℝ)))
  have hd2 : HasFDerivAt (fun x : Plane ↦
      Complex.exp (-(Complex.I * (x.1 + a + b * x.2 / q : ℝ))))
      ((-(E2 * Complex.I)) • (Complex.ofRealCLM.comp
        (ContinuousLinearMap.fst ℝ ℝ ℝ + (b / q) • ContinuousLinearMap.snd ℝ ℝ ℝ))) p := by
    have hlin : HasFDerivAt (fun x : Plane ↦ x.1 + a + b * x.2 / q)
        (ContinuousLinearMap.fst ℝ ℝ ℝ + (b / q) • ContinuousLinearMap.snd ℝ ℝ ℝ) p := by
      have ha : HasFDerivAt (fun x : Plane ↦ x.1 + a) (ContinuousLinearMap.fst ℝ ℝ ℝ) p :=
        (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.add_const a
      have hb : HasFDerivAt (fun x : Plane ↦ b * x.2 / q)
          ((b / q) • ContinuousLinearMap.snd ℝ ℝ ℝ) p := by
        have h' := ((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt (x := p)).const_mul (b / q)
        simpa [mul_div_assoc, div_mul_eq_mul_div] using h'
      exact ha.add hb
    have harg : HasFDerivAt (fun x : Plane ↦ -(Complex.I * (x.1 + a + b * x.2 / q : ℝ))) _ p :=
      ((Complex.ofRealCLM.hasFDerivAt.comp p hlin).const_mul Complex.I).neg
    have hexp : HasFDerivAt (fun x : Plane ↦
        Complex.exp (-(Complex.I * (x.1 + a + b * x.2 / q : ℝ)))) _ p :=
      ((Complex.hasDerivAt_exp _).hasFDerivAt.restrictScalars ℝ).comp p harg
    convert hexp using 1
    apply ContinuousLinearMap.ext; intro v
    simp [E2, mul_comm]; ring
  have hdz : HasFDerivAt (invModelZ a b q) _ p := hd1.mul hd2
  refine ⟨h1.mul h2, hnorm_le, ?_⟩
  rw [hdz.fderiv]
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun v ↦ ?_
  have hv1 : |v.1| ≤ ‖v‖ := le_max_left ‖v.1‖ ‖v.2‖
  have hv2 : |v.2| ≤ ‖v‖ := le_max_right ‖v.1‖ ‖v.2‖
  have hinv_sq : (√(2 * p.2))⁻¹ ≤ 1 / √l := by
    rw [one_div]; exact inv_anti₀ (Real.sqrt_pos.mpr hl) (Real.sqrt_le_sqrt (by linarith [hp.1]))
  have hinv_cube : (2 * p.2 * √(2 * p.2))⁻¹ ≤ 1 / (l * √l) := by
    rw [one_div]
    exact inv_anti₀ (by positivity)
      (mul_le_mul (by linarith [hp.1]) (Real.sqrt_le_sqrt (by linarith [hp.1]))
        (Real.sqrt_nonneg l) (by linarith))
  have hbq : |b / (q : ℝ)| ≤ |b| := by
    rw [abs_div, Nat.abs_cast]
    exact div_le_self (abs_nonneg b) hq1
  have hval : (((((√(2 * p.2))⁻¹ : ℂ) • (-(E2 * Complex.I) • (Complex.ofRealCLM.comp
      (ContinuousLinearMap.fst ℝ ℝ ℝ + (b / q) • ContinuousLinearMap.snd ℝ ℝ ℝ)))) +
      (E2 • ((-((2 * p.2 * √(2 * p.2))⁻¹) : ℂ) •
        (Complex.ofRealCLM.comp (ContinuousLinearMap.snd ℝ ℝ ℝ))))) v) =
      ((-(Complex.I * E2)) * ((√(2 * p.2))⁻¹ : ℂ)) * ((v.1 + b / q * v.2 : ℝ) : ℂ) +
      (-E2 * ((2 * p.2 * √(2 * p.2))⁻¹ : ℂ)) * (v.2 : ℂ) := by
    simp; ring
  rw [hval]
  have hE2 : ‖E2‖ = 1 := norm_exp_neg_I_mul_real _
  calc ‖((-(Complex.I * E2)) * ((√(2 * p.2))⁻¹ : ℂ)) * ((v.1 + b / q * v.2 : ℝ) : ℂ) +
        (-E2 * ((2 * p.2 * √(2 * p.2))⁻¹ : ℂ)) * (v.2 : ℂ)‖
      ≤ ‖((-(Complex.I * E2)) * ((√(2 * p.2))⁻¹ : ℂ)) * ((v.1 + b / q * v.2 : ℝ) : ℂ)‖ +
        ‖(-E2 * ((2 * p.2 * √(2 * p.2))⁻¹ : ℂ)) * (v.2 : ℂ)‖ := norm_add_le _ _
    _ = (√(2 * p.2))⁻¹ * |v.1 + b / q * v.2| + (2 * p.2 * √(2 * p.2))⁻¹ * |v.2| := by
        rw [norm_mul, norm_mul, norm_neg, norm_mul, Complex.norm_I, hE2, one_mul, one_mul,
          norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hsq_pos,
          Complex.norm_real, Real.norm_eq_abs, norm_mul, norm_mul, norm_neg, hE2, one_mul,
          norm_inv,
          show (2 * (p.2 : ℂ) * (√(2 * p.2) : ℂ)) = ((2 * p.2 * √(2 * p.2) : ℝ) : ℂ) by
            push_cast; ring,
          Complex.norm_real, Real.norm_eq_abs,
          abs_of_pos (by positivity : 0 < 2 * p.2 * √(2 * p.2)),
          Complex.norm_real, Real.norm_eq_abs]
    _ ≤ (1 / √l) * (|v.1| + |b / (q : ℝ)| * |v.2|) + (1 / (l * √l)) * |v.2| := by
        have htri : |v.1 + b / q * v.2| ≤ |v.1| + |b / (q : ℝ)| * |v.2| := by
          simpa [abs_mul] using abs_add_le v.1 (b / q * v.2)
        gcongr
    _ ≤ (1 / √l) * (‖v‖ + |b| * ‖v‖) + (1 / (l * √l)) * ‖v‖ := by gcongr
    _ = (1 / √l + |b| / √l + 1 / (l * √l)) * ‖v‖ := by ring

/-- Relative error `d_q(p) = √q R(chart q p) * invModelZ a b q p` and its uniform `O(q^{-3/2})`
value and derivative bounds on the enlarged strip `Ioo (l/2) (2r)`. -/
private def relErr (R : ℂ → ℂ) (a b : ℝ) (q : ℕ) (p : Plane) : ℂ :=
  ((√q : ℂ) * R ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1))) * invModelZ a b q p

private lemma rescaledRem_fderiv_bound {R : ℂ → ℂ} {D : Set ℂ} {ρ M l r : ℝ}
    (hl : 0 < l) (hr : 0 < r) (hM : 0 ≤ M)
    (hρ_sub : Metric.closedBall (0 : ℂ) ρ ⊆ D)
    (hR_sm : ∀ x ∈ D, ContDiffAt ℝ ∞ R x)
    (hR_bd : ∀ z ∈ Metric.closedBall (0 : ℂ) ρ, ‖R z‖ ≤ M * ‖z‖ ^ 4 ∧ ‖fderiv ℝ R z‖ ≤ M * ‖z‖ ^ 3)
    {q : ℕ} (hq : 1 ≤ q) {p : Plane} (hp : p.2 ∈ Ioo (l / 2) (2 * r))
    (hchart_mem' : ((√q : ℂ)⁻¹) * annulusW p ∈ Metric.closedBall (0 : ℂ) ρ)
    (hchart_norm : ‖((√q : ℂ)⁻¹) * annulusW p‖ ≤ 2 * √r / √q) :
    ‖fderiv ℝ (fun x : Plane ↦ (√q : ℂ) * R (((√q : ℂ)⁻¹) * annulusW x)) p‖ ≤
      M * (2 * √r) ^ 3 * (2 * √r + 1 / √l) / (q * √q) := by
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast (by omega : 0 < q)
  have hsqq : 0 < √q := Real.sqrt_pos.mpr hq_pos
  have hW := annulusW_smooth_and_bounds hl hp
  have hRdiff : DifferentiableAt ℝ R (((√q : ℂ)⁻¹) * annulusW p) :=
    (hR_sm _ (hρ_sub hchart_mem')).differentiableAt (by simp)
  have hWdiff : DifferentiableAt ℝ annulusW p := hW.1.differentiableAt (by simp)
  have hsc : HasFDerivAt (fun x : Plane ↦ ((√q : ℂ)⁻¹) * annulusW x)
      (((√q : ℂ)⁻¹) • fderiv ℝ annulusW p) p := hWdiff.hasFDerivAt.const_mul _
  have hEd : HasFDerivAt (fun x : Plane ↦ (√q : ℂ) * R (((√q : ℂ)⁻¹) * annulusW x))
      ((√q : ℂ) • (fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p)).comp
        (((√q : ℂ)⁻¹) • fderiv ℝ annulusW p)) p :=
    (hRdiff.hasFDerivAt.comp p hsc).const_mul (√q : ℂ)
  have hcancel : (√q : ℂ) • (fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p)).comp
      (((√q : ℂ)⁻¹) • fderiv ℝ annulusW p) =
      (fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p)).comp (fderiv ℝ annulusW p) := by
    apply ContinuousLinearMap.ext; intro v
    have hne : (√q : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hsqq.ne'
    change (√q : ℂ) * fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p)
      (((√q : ℂ)⁻¹) * fderiv ℝ annulusW p v) =
      fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p) (fderiv ℝ annulusW p v)
    have hsc_eq : ((√q : ℂ)⁻¹) * fderiv ℝ annulusW p v =
        ((√q : ℝ)⁻¹ : ℝ) • fderiv ℝ annulusW p v := by
      rw [Complex.real_smul, Complex.ofReal_inv]
    have hsc_eq2 : (√q : ℂ) * ((√q : ℝ)⁻¹ •
        fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p) (fderiv ℝ annulusW p v)) =
        fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p) (fderiv ℝ annulusW p v) := by
      rw [Complex.real_smul, Complex.ofReal_inv, ← mul_assoc, mul_inv_cancel₀ hne, one_mul]
    rw [hsc_eq, map_smul, hsc_eq2]
  rw [hEd.fderiv, hcancel]
  have h3 : ‖fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p)‖ ≤ M * (2 * √r / √q) ^ 3 :=
    (hR_bd _ hchart_mem').2.trans (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (norm_nonneg _) hchart_norm 3) hM)
  have halg : M * (2 * √r / √q) ^ 3 * (2 * √r + 1 / √l) =
      M * (2 * √r) ^ 3 * (2 * √r + 1 / √l) / (q * √q) := by
    have hsq2 : √q ^ 2 = q := Real.sq_sqrt hq_pos.le
    field_simp [hsqq.ne', hq_pos.ne']
    nlinarith [hsq2]
  calc ‖(fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p)).comp (fderiv ℝ annulusW p)‖
      ≤ ‖fderiv ℝ R (((√q : ℂ)⁻¹) * annulusW p)‖ * ‖fderiv ℝ annulusW p‖ :=
        ContinuousLinearMap.opNorm_comp_le _ _
    _ ≤ (M * (2 * √r / √q) ^ 3) * (2 * √r + 1 / √l) :=
        mul_le_mul h3 hW.2.2 (norm_nonneg _) (by positivity)
    _ = M * (2 * √r) ^ 3 * (2 * √r + 1 / √l) / (q * √q) := halg

private lemma relErr_smooth_and_bounds {R : ℂ → ℂ} {D : Set ℂ} (a b : ℝ) {ρ M l r : ℝ}
    (hl : 0 < l) (hM : 0 ≤ M)
    (hρ_sub : Metric.closedBall (0 : ℂ) ρ ⊆ D)
    (hR_sm : ∀ x ∈ D, ContDiffAt ℝ ∞ R x)
    (hR_bd : ∀ z ∈ Metric.closedBall (0 : ℂ) ρ, ‖R z‖ ≤ M * ‖z‖ ^ 4 ∧ ‖fderiv ℝ R z‖ ≤ M * ‖z‖ ^ 3)
    {q : ℕ} (hq : 1 ≤ q) (hqρ : 2 * √r / √q ≤ ρ)
    {p : Plane} (hp : p.2 ∈ Ioo (l / 2) (2 * r)) :
    let K_E := M * (2 * √r) ^ 4
    let K_E' := M * (2 * √r) ^ 3 * (2 * √r + 1 / √l)
    let K_Z := 1 / √l
    let K_Z' := 1 / √l + |b| / √l + 1 / (l * √l)
    ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∈ Metric.closedBall (0 : ℂ) ρ ∧
    ContDiffAt ℝ ∞ (relErr R a b q) p ∧
    ‖relErr R a b q p‖ ≤ (K_E * K_Z) / (q * √q) ∧
    ‖fderiv ℝ (relErr R a b q) p‖ ≤ (K_E * K_Z' + K_E' * K_Z) / (q * √q) := by
  have hp2 : 0 < p.2 := by linarith [hp.1]
  have hr_pos : 0 < r := by linarith [hp.1, hp.2]
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast (by omega : 0 < q)
  have hsqq : 0 < √q := Real.sqrt_pos.mpr hq_pos
  have hchart_eq : ∀ x : Plane, 0 ≤ x.2 →
      ((√(2 * x.2 / q) : ℂ) * Complex.exp (Complex.I * x.1)) = ((√q : ℂ)⁻¹) * annulusW x := by
    intro x hx
    rw [annulusW, Real.sqrt_div (by linarith), Complex.ofReal_div, div_eq_inv_mul, mul_assoc]
  have hW := annulusW_smooth_and_bounds hl hp
  have hZ := invModelZ_smooth_and_bounds a b hl hq hp
  have hchart_norm : ‖((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1))‖ ≤ 2 * √r / √q := by
    rw [hchart_eq p hp2.le, norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hsqq, inv_mul_eq_div]
    exact div_le_div_of_nonneg_right hW.2.1 hsqq.le
  have hchart_mem : ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∈
      Metric.closedBall (0 : ℂ) ρ := by
    rw [Metric.mem_closedBall, dist_zero_right]; exact hchart_norm.trans hqρ
  let E : Plane → ℂ := fun x ↦ (√q : ℂ) * R (((√q : ℂ)⁻¹) * annulusW x)
  have hE_ev : (fun x : Plane ↦ (√q : ℂ) * R ((√(2 * x.2 / q) : ℂ) * Complex.exp (Complex.I * x.1)))
      =ᶠ[𝓝 p] E := by
    filter_upwards [(isOpen_Ioi.preimage continuous_snd).mem_nhds hp2] with x hx
    dsimp only [E]; rw [hchart_eq x (le_of_lt hx)]
  have hchart_mem' : ((√q : ℂ)⁻¹) * annulusW p ∈ Metric.closedBall (0 : ℂ) ρ := by
    rwa [← hchart_eq p hp2.le]
  have hE_sm : ContDiffAt ℝ ∞ E p :=
    contDiffAt_const.mul ((hR_sm _ (hρ_sub hchart_mem')).comp p (contDiffAt_const.mul hW.1))
  have hE_sm' : ContDiffAt ℝ ∞
      (fun x : Plane ↦ (√q : ℂ) * R ((√(2 * x.2 / q) : ℂ) * Complex.exp (Complex.I * x.1))) p :=
    hE_sm.congr_of_eventuallyEq hE_ev
  have hE_norm : ‖E p‖ ≤ M * (2 * √r) ^ 4 / (q * √q) := by
    dsimp only [E]
    rw [← hchart_eq p hp2.le, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hsqq]
    have h1 := (hR_bd _ hchart_mem).1
    have hpow : ‖((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1))‖ ^ 4 ≤
        (2 * √r / √q) ^ 4 := pow_le_pow_left₀ (norm_nonneg _) hchart_norm 4
    have halg : √q * (M * (2 * √r / √q) ^ 4) = M * (2 * √r) ^ 4 / (q * √q) := by
      have hsq2 : √q ^ 2 = q := Real.sq_sqrt hq_pos.le
      field_simp [hsqq.ne', hq_pos.ne']
      nlinarith [hsq2]
    calc √q * ‖R ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1))‖
        ≤ √q * (M * ‖(√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)‖ ^ 4) := by gcongr
      _ ≤ √q * (M * (2 * √r / √q) ^ 4) := by gcongr
      _ = M * (2 * √r) ^ 4 / (q * √q) := halg
  have hE_fderiv : ‖fderiv ℝ E p‖ ≤ M * (2 * √r) ^ 3 * (2 * √r + 1 / √l) / (q * √q) :=
    rescaledRem_fderiv_bound hl hr_pos hM hρ_sub hR_sm hR_bd hq hp hchart_mem'
      (by rwa [← hchart_eq p hp2.le])
  have hrel_ev : relErr R a b q =ᶠ[𝓝 p] fun x ↦ E x * invModelZ a b q x :=
    hE_ev.mono fun x hx ↦ by simp only [relErr, hx]
  refine ⟨hchart_mem, hE_sm'.mul hZ.1, ?_, ?_⟩
  · have hEq : relErr R a b q p = E p * invModelZ a b q p := hrel_ev.self_of_nhds
    rw [hEq, norm_mul]
    calc ‖E p‖ * ‖invModelZ a b q p‖
        ≤ (M * (2 * √r) ^ 4 / (q * √q)) * (1 / √l) :=
          mul_le_mul hE_norm hZ.2.1 (norm_nonneg _) (by positivity)
      _ = (M * (2 * √r) ^ 4 * (1 / √l)) / (q * √q) := by ring
  · rw [hrel_ev.fderiv_eq]
    have hmul : HasFDerivAt (fun x ↦ E x * invModelZ a b q x)
        (E p • fderiv ℝ (invModelZ a b q) p + invModelZ a b q p • fderiv ℝ E p) p :=
      (hE_sm.differentiableAt (by simp)).hasFDerivAt.mul
        (hZ.1.differentiableAt (by simp)).hasFDerivAt
    rw [hmul.fderiv]
    calc ‖E p • fderiv ℝ (invModelZ a b q) p + invModelZ a b q p • fderiv ℝ E p‖
        ≤ ‖E p • fderiv ℝ (invModelZ a b q) p‖ + ‖invModelZ a b q p • fderiv ℝ E p‖ :=
          norm_add_le _ _
      _ = ‖E p‖ * ‖fderiv ℝ (invModelZ a b q) p‖ + ‖invModelZ a b q p‖ * ‖fderiv ℝ E p‖ := by
          rw [norm_smul, norm_smul]
      _ ≤ (M * (2 * √r) ^ 4 / (q * √q)) * (1 / √l + |b| / √l + 1 / (l * √l)) +
          (1 / √l) * (M * (2 * √r) ^ 3 * (2 * √r + 1 / √l) / (q * √q)) :=
          add_le_add (mul_le_mul hE_norm hZ.2.2 (norm_nonneg _) (by positivity))
            (mul_le_mul hZ.2.1 hE_fderiv (norm_nonneg _) (by positivity))
      _ = (M * (2 * √r) ^ 4 * (1 / √l + |b| / √l + 1 / (l * √l)) +
          M * (2 * √r) ^ 3 * (2 * √r + 1 / √l) * (1 / √l)) / (q * √q) := by ring

/-! ### Steps 3 & 4: Polar lift branch, recovery identity, and `C¹` error bounds -/

private lemma imLog_one_add_bounds {u : ℂ} (hu : ‖u‖ ≤ 1 / 2) :
    (1 + u) ∈ Complex.slitPlane ∧
    ContDiffAt ℝ ∞ (fun z : ℂ ↦ (Complex.log (1 + z)).im) u ∧
    |(Complex.log (1 + u)).im| ≤ 2 * ‖u‖ ∧
    ‖fderiv ℝ (fun z : ℂ ↦ (Complex.log (1 + z)).im) u‖ ≤ 2 := by
  have hslit : ∀ z : ℂ, ‖z‖ ≤ 1 / 2 → (1 + z) ∈ Complex.slitPlane := fun z hz ↦ by
    rw [Complex.mem_slitPlane_iff]
    left
    have hre : |z.re| ≤ ‖z‖ := Complex.abs_re_le_norm z
    have h1 : -z.re ≤ 1 / 2 := by linarith [(abs_le.mp hre).1]
    simp only [Complex.add_re, Complex.one_re]; linarith
  have hnorm_ge : ∀ z : ℂ, ‖z‖ ≤ 1 / 2 → (1 / 2 : ℝ) ≤ ‖1 + z‖ := fun z hz ↦ by
    have h1 := norm_sub_norm_le (1 : ℂ) (-z)
    rw [norm_one, norm_neg, sub_neg_eq_add] at h1; linarith
  have hfd_le : ∀ z : ℂ, ‖z‖ ≤ 1 / 2 →
      ContDiffAt ℝ ∞ (fun w : ℂ ↦ (Complex.log (1 + w)).im) z ∧
      ‖fderiv ℝ (fun w : ℂ ↦ (Complex.log (1 + w)).im) z‖ ≤ 2 := by
    intro z hz
    have hlog_sm : ContDiffAt ℝ ∞ (fun w : ℂ ↦ (Complex.log (1 + w)).im) z :=
      Complex.imCLM.contDiff.contDiffAt.comp z
        (((Complex.contDiffAt_log (hslit z hz)).restrict_scalars ℝ).comp z
          (contDiffAt_const.add contDiffAt_id))
    have hd1 : HasDerivAt (fun w : ℂ ↦ Complex.log (1 + w)) (1 + z)⁻¹ z := by
      have h1 := (Complex.hasDerivAt_log (hslit z hz)).comp z ((hasDerivAt_id z).const_add 1)
      simpa [Function.comp_def] using h1
    have hfd : HasFDerivAt (fun w : ℂ ↦ (Complex.log (1 + w)).im)
        (Complex.imCLM.comp (ContinuousLinearMap.restrictScalars ℝ
          (ContinuousLinearMap.toSpanSingleton ℂ (1 + z)⁻¹))) z :=
      Complex.imCLM.hasFDerivAt.comp z (hd1.hasFDerivAt.restrictScalars ℝ)
    refine ⟨hlog_sm, ?_⟩
    rw [hfd.fderiv]
    refine ContinuousLinearMap.opNorm_le_bound _ (by norm_num) fun v ↦ ?_
    have hge := hnorm_ge z hz
    have happ : (Complex.imCLM.comp (ContinuousLinearMap.restrictScalars ℝ
        (ContinuousLinearMap.toSpanSingleton ℂ (1 + z)⁻¹))) v = ((1 + z)⁻¹ * v).im := by
      simp [mul_comm]
    rw [happ]
    calc |((1 + z)⁻¹ * v).im|
        ≤ ‖(1 + z)⁻¹ * v‖ := Complex.abs_im_le_norm _
      _ = ‖1 + z‖⁻¹ * ‖v‖ := by rw [norm_mul, norm_inv]
      _ ≤ 2 * ‖v‖ := by
          gcongr
          rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
  have hmv := Convex.norm_image_sub_le_of_norm_fderiv_le
    (fun z hz ↦ (hfd_le z (by simpa [Metric.mem_closedBall] using hz)).1.differentiableAt (by simp))
    (fun z hz ↦ (hfd_le z (by simpa [Metric.mem_closedBall] using hz)).2)
    (convex_closedBall (0 : ℂ) (1 / 2))
    (Metric.mem_closedBall_self (by norm_num))
    (by simpa [Metric.mem_closedBall] using hu)
  have h0 : (Complex.log (1 + (0 : ℂ))).im = 0 := by simp
  refine ⟨hslit u hu, (hfd_le u hu).1, ?_, (hfd_le u hu).2⟩
  simpa [h0, Real.norm_eq_abs] using hmv

private lemma normSq_one_add_sub_one_bounds {u : ℂ} (hu : ‖u‖ ≤ 1 / 2) :
    ContDiffAt ℝ ∞ (fun z : ℂ ↦ ‖1 + z‖ ^ 2 - 1) u ∧
    |‖1 + u‖ ^ 2 - 1| ≤ 3 * ‖u‖ ∧
    ‖fderiv ℝ (fun z : ℂ ↦ ‖1 + z‖ ^ 2 - 1) u‖ ≤ 6 := by
  have hsm : ContDiffAt ℝ ∞ (fun z : ℂ ↦ ‖1 + z‖ ^ 2 - 1) u :=
    (contDiff_complex_norm_sq.contDiffAt.comp u (contDiffAt_const.add contDiffAt_id)).sub
      contDiffAt_const
  have hval : ‖1 + u‖ ^ 2 - 1 = 2 * u.re + ‖u‖ ^ 2 := by
    rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
    simp; ring
  have hbd : |‖1 + u‖ ^ 2 - 1| ≤ 3 * ‖u‖ := by
    rw [hval]
    calc |2 * u.re + ‖u‖ ^ 2| ≤ |2 * u.re| + |‖u‖ ^ 2| := abs_add_le _ _
      _ = 2 * |u.re| + ‖u‖ * ‖u‖ := by
          rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), abs_of_nonneg (sq_nonneg ‖u‖), sq]
      _ ≤ 2 * ‖u‖ + (1 / 2) * ‖u‖ := by
          have h1 := Complex.abs_re_le_norm u
          nlinarith [norm_nonneg u]
      _ ≤ 3 * ‖u‖ := by linarith [norm_nonneg u]
  have heq : (fun z : ℂ ↦ ‖1 + z‖ ^ 2 - 1) =
      fun z : ℂ ↦ (1 + z).re * (1 + z).re + (1 + z).im * (1 + z).im - 1 := by
    funext z; rw [Complex.sq_norm, Complex.normSq_apply]
  have hre : HasFDerivAt (fun z : ℂ ↦ (1 + z).re) Complex.reCLM u := by
    have h := Complex.reCLM.hasFDerivAt.comp u ((hasFDerivAt_id u).const_add (1 : ℂ))
    simpa [Function.comp_def] using h
  have him : HasFDerivAt (fun z : ℂ ↦ (1 + z).im) Complex.imCLM u := by
    have h := Complex.imCLM.hasFDerivAt.comp u ((hasFDerivAt_id u).const_add (1 : ℂ))
    simpa [Function.comp_def] using h
  have hfd : HasFDerivAt (fun z : ℂ ↦ ‖1 + z‖ ^ 2 - 1)
      ((2 * (1 + u).re) • Complex.reCLM + (2 * (1 + u).im) • Complex.imCLM) u := by
    rw [heq]
    have h1 := ((hre.mul hre).add (him.mul him)).sub (hasFDerivAt_const (1 : ℝ) u)
    convert h1 using 1
    ext v; simp; ring
  refine ⟨hsm, hbd, ?_⟩
  rw [hfd.fderiv]
  refine ContinuousLinearMap.opNorm_le_bound _ (by norm_num) fun v ↦ ?_
  have h1u : ‖1 + u‖ ≤ 3 / 2 := by
    calc ‖(1 : ℂ) + u‖ ≤ ‖(1 : ℂ)‖ + ‖u‖ := norm_add_le _ _
      _ ≤ 1 + 1 / 2 := by rw [norm_one]; linarith
      _ = 3 / 2 := by norm_num
  have hre_le : |(1 + u).re| ≤ 3 / 2 := (Complex.abs_re_le_norm _).trans h1u
  have him_le : |(1 + u).im| ≤ 3 / 2 := (Complex.abs_im_le_norm _).trans h1u
  calc |2 * (1 + u).re * v.re + 2 * (1 + u).im * v.im|
      ≤ |2 * (1 + u).re * v.re| + |2 * (1 + u).im * v.im| := abs_add_le _ _
    _ = 2 * |(1 + u).re| * |v.re| + 2 * |(1 + u).im| * |v.im| := by simp [abs_mul]
    _ ≤ 2 * (3 / 2) * ‖v‖ + 2 * (3 / 2) * ‖v‖ := by
        have hv1 := Complex.abs_re_le_norm v
        have hv2 := Complex.abs_im_le_norm v
        nlinarith [abs_nonneg (1 + u).re, abs_nonneg (1 + u).im, abs_nonneg v.re, abs_nonneg v.im]
    _ = 6 * ‖v‖ := by ring

private lemma polar_chart_recovery (a b : ℝ) {q : ℕ} (hq : 0 < q)
    {p : Plane} (hp : 0 < p.2) {d : ℂ} (hd : ‖d‖ ≤ 1 / 2) :
    ((√(2 * (p.2 * ‖1 + d‖ ^ 2) / q) : ℂ) *
      Complex.exp (Complex.I * (p.1 + a + b * p.2 / q + (Complex.log (1 + d)).im : ℝ))) =
    ((√q : ℂ)⁻¹) * (modelZ a b q p * (1 + d)) := by
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast hq
  have h1d_ne : (1 + d) ≠ 0 := by
    intro h0
    have h1 := norm_sub_norm_le (1 : ℂ) (-d)
    rw [norm_one, norm_neg, sub_neg_eq_add, h0, norm_zero] at h1; linarith
  have h1d_polar : (‖1 + d‖ : ℂ) * Complex.exp (Complex.I * ((Complex.log (1 + d)).im : ℂ)) =
      1 + d := by
    have hexp := Complex.exp_log h1d_ne
    have hsplit : Complex.log (1 + d) =
        ((Complex.log (1 + d)).re : ℂ) + Complex.I * ((Complex.log (1 + d)).im : ℂ) := by
      rw [mul_comm]; exact (Complex.re_add_im _).symm
    rw [hsplit, Complex.exp_add, ← Complex.ofReal_exp, Complex.log_re,
      Real.exp_log (norm_pos_iff.mpr h1d_ne)] at hexp
    exact hexp
  have hsq : √(2 * (p.2 * ‖1 + d‖ ^ 2) / q) = √(2 * p.2) / √q * ‖1 + d‖ := by
    rw [show 2 * (p.2 * ‖1 + d‖ ^ 2) / (q : ℝ) = (2 * p.2 / q) * ‖1 + d‖ ^ 2 by ring,
      Real.sqrt_mul (by positivity), Real.sqrt_sq (norm_nonneg _), Real.sqrt_div (by linarith)]
  rw [hsq]
  push_cast
  have hexp_split : Complex.exp (Complex.I * ((p.1 : ℂ) + a + b * p.2 / q +
      (Complex.log (1 + d)).im)) =
      Complex.exp (Complex.I * (a + b * p.2 / q : ℝ)) *
      Complex.exp (Complex.I * p.1) *
      Complex.exp (Complex.I * ((Complex.log (1 + d)).im : ℂ)) := by
    rw [← Complex.exp_add, ← Complex.exp_add]; congr 1; push_cast; ring
  rw [hexp_split]
  calc (√(2 * p.2) : ℂ) / (√q : ℂ) * (‖1 + d‖ : ℂ) *
        (Complex.exp (Complex.I * (a + b * p.2 / q : ℝ)) *
          Complex.exp (Complex.I * p.1) *
          Complex.exp (Complex.I * ((Complex.log (1 + d)).im : ℂ)))
      = ((√q : ℂ)⁻¹) * (modelZ a b q p *
          ((‖1 + d‖ : ℂ) * Complex.exp (Complex.I * ((Complex.log (1 + d)).im : ℂ)))) := by
        unfold modelZ annulusW; rw [div_eq_mul_inv]; ring
    _ = ((√q : ℂ)⁻¹) * (modelZ a b q p * (1 + d)) := by rw [h1d_polar]

private lemma lifted_error_c1_bound {a b r : ℝ} (hr : 0 < r)
    {q : ℕ} {d : Plane → ℂ} {p : Plane} (hp0 : 0 ≤ p.2) (hp : p.2 ≤ r)
    (hd_sm : ContDiffAt ℝ ∞ d p) (hd_half : ‖d p‖ ≤ 1 / 2)
    {K₁ K₂ : ℝ} (hK₁ : 0 ≤ K₁) (hK₂ : 0 ≤ K₂) (hd_bd : ‖d p‖ ≤ K₁) (hd'_bd : ‖fderiv ℝ d p‖ ≤ K₂) :
    let G : Plane → Plane := fun x ↦
      (x.1 + a + b * x.2 / q + (Complex.log (1 + d x)).im, x.2 * ‖1 + d x‖ ^ 2)
    let H : Plane → Plane := fun x ↦ (x.1 + a + b * x.2 / q, x.2)
    ContDiffAt ℝ ∞ G p ∧
    ‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ (5 + 3 * r) * K₁ + (2 + 6 * r) * K₂ := by
  let G : Plane → Plane := fun x ↦
    (x.1 + a + b * x.2 / q + (Complex.log (1 + d x)).im, x.2 * ‖1 + d x‖ ^ 2)
  let H : Plane → Plane := fun x ↦ (x.1 + a + b * x.2 / q, x.2)
  let φ₁ : ℂ → ℝ := fun z ↦ (Complex.log (1 + z)).im
  let φ₂ : ℂ → ℝ := fun z ↦ ‖1 + z‖ ^ 2 - 1
  have h1 := imLog_one_add_bounds hd_half
  have h2 := normSq_one_add_sub_one_bounds hd_half
  have hG1_sm : ContDiffAt ℝ ∞ (fun x : Plane ↦ φ₁ (d x)) p := h1.2.1.comp p hd_sm
  have hG2_sm : ContDiffAt ℝ ∞ (fun x : Plane ↦ x.2 * φ₂ (d x)) p :=
    contDiff_snd.contDiffAt.mul (h2.1.comp p hd_sm)
  have hH_sm : ContDiffAt ℝ ∞ H p :=
    ((contDiff_fst.add contDiff_const).add ((contDiff_const.mul contDiff_snd).div_const _)).prodMk
      contDiff_snd |>.contDiffAt
  have hsub_eq : G - H = fun x : Plane ↦ (φ₁ (d x), x.2 * φ₂ (d x)) := by
    funext x; ext <;> simp [G, H, φ₁, φ₂]; ring
  have hG_sm : ContDiffAt ℝ ∞ G p := by
    have : G = H + (G - H) := by funext x; simp
    rw [this]; exact hH_sm.add (by rw [hsub_eq]; exact hG1_sm.prodMk hG2_sm)
  have hp_abs : |p.2| ≤ r := by rwa [abs_of_nonneg hp0]
  have hval_bd : ‖G p - H p‖ ≤ (2 + 3 * r) * K₁ := by
    have hdiff : G p - H p = (φ₁ (d p), p.2 * φ₂ (d p)) := congrFun hsub_eq p
    rw [hdiff, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
    have hc1 : |φ₁ (d p)| ≤ 2 * K₁ := h1.2.2.1.trans (mul_le_mul_of_nonneg_left hd_bd (by norm_num))
    have hc2 : |p.2 * φ₂ (d p)| ≤ 3 * r * K₁ := by
      rw [abs_mul]
      calc |p.2| * |φ₂ (d p)| ≤ r * (3 * ‖d p‖) := by gcongr; exact h2.2.1
        _ ≤ r * (3 * K₁) := by gcongr
        _ = 3 * r * K₁ := by ring
    exact max_le (by linarith [mul_nonneg hr.le hK₁]) (by linarith)
  have hfd_sub : fderiv ℝ G p - fderiv ℝ H p = fderiv ℝ (G - H) p :=
    (fderiv_sub (hG_sm.differentiableAt (by simp)) (hH_sm.differentiableAt (by simp))).symm
  have hfd1 : ‖fderiv ℝ (fun x : Plane ↦ φ₁ (d x)) p‖ ≤ 2 * K₂ := by
    have hc : HasFDerivAt (fun x : Plane ↦ φ₁ (d x))
        ((fderiv ℝ φ₁ (d p)).comp (fderiv ℝ d p)) p :=
      (h1.2.1.differentiableAt (by simp)).hasFDerivAt.comp p
        (hd_sm.differentiableAt (by simp)).hasFDerivAt
    rw [hc.fderiv]
    exact (ContinuousLinearMap.opNorm_comp_le _ _).trans
      (mul_le_mul h1.2.2.2 hd'_bd (norm_nonneg _) (by norm_num))
  have hfd2 : ‖fderiv ℝ (fun x : Plane ↦ x.2 * φ₂ (d x)) p‖ ≤ 3 * K₁ + 6 * r * K₂ := by
    have hd_φ₂ : HasFDerivAt (fun x : Plane ↦ φ₂ (d x))
        ((fderiv ℝ φ₂ (d p)).comp (fderiv ℝ d p)) p :=
      (h2.1.differentiableAt (by simp)).hasFDerivAt.comp p
        (hd_sm.differentiableAt (by simp)).hasFDerivAt
    have hmul : HasFDerivAt (fun x : Plane ↦ x.2 * φ₂ (d x))
        (p.2 • (fderiv ℝ φ₂ (d p)).comp (fderiv ℝ d p) +
          φ₂ (d p) • ContinuousLinearMap.snd ℝ ℝ ℝ) p :=
      (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.mul hd_φ₂
    rw [hmul.fderiv]
    have hcomp_le : ‖(fderiv ℝ φ₂ (d p)).comp (fderiv ℝ d p)‖ ≤ 6 * K₂ :=
      (ContinuousLinearMap.opNorm_comp_le _ _).trans
        (mul_le_mul h2.2.2 hd'_bd (norm_nonneg _) (by norm_num))
    have hsnd_le : ‖ContinuousLinearMap.snd ℝ ℝ ℝ‖ ≤ 1 :=
      ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun v ↦ by
        rw [one_mul]; exact le_max_right ‖v.1‖ ‖v.2‖
    calc ‖p.2 • (fderiv ℝ φ₂ (d p)).comp (fderiv ℝ d p) +
          φ₂ (d p) • ContinuousLinearMap.snd ℝ ℝ ℝ‖
        ≤ ‖p.2 • (fderiv ℝ φ₂ (d p)).comp (fderiv ℝ d p)‖ +
          ‖φ₂ (d p) • ContinuousLinearMap.snd ℝ ℝ ℝ‖ := norm_add_le _ _
      _ = |p.2| * ‖(fderiv ℝ φ₂ (d p)).comp (fderiv ℝ d p)‖ +
          |φ₂ (d p)| * ‖ContinuousLinearMap.snd ℝ ℝ ℝ‖ := by
          rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs]
      _ ≤ r * (6 * K₂) + (3 * K₁) * 1 := by
          have hφ₂_le : |φ₂ (d p)| ≤ 3 * K₁ :=
            h2.2.1.trans (mul_le_mul_of_nonneg_left hd_bd (by norm_num))
          gcongr
      _ = 3 * K₁ + 6 * r * K₂ := by ring
  refine ⟨hG_sm, ?_⟩
  rw [hfd_sub, hsub_eq, ((hG1_sm.differentiableAt (by simp)).hasFDerivAt.prodMk
    (hG2_sm.differentiableAt (by simp)).hasFDerivAt).fderiv]
  have hprod_le : ‖(fderiv ℝ (fun x : Plane ↦ φ₁ (d x)) p).prod
      (fderiv ℝ (fun x : Plane ↦ x.2 * φ₂ (d x)) p)‖ ≤ 3 * K₁ + (2 + 6 * r) * K₂ := by
    refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun v ↦ ?_
    rw [ContinuousLinearMap.prod_apply, Prod.norm_def]
    have hv : 0 ≤ ‖v‖ := norm_nonneg v
    refine max_le ?_ ?_
    · have := (ContinuousLinearMap.le_opNorm (fderiv ℝ (fun x : Plane ↦ φ₁ (d x)) p) v).trans
        (mul_le_mul_of_nonneg_right hfd1 hv)
      nlinarith [mul_nonneg hr.le hK₂]
    · have := (ContinuousLinearMap.le_opNorm (fderiv ℝ (fun x : Plane ↦ x.2 * φ₂ (d x)) p) v).trans
        (mul_le_mul_of_nonneg_right hfd2 hv)
      nlinarith
  linarith

private lemma annular_thresholds {b r ρ C₁ : ℝ} (hρ_pos : 0 < ρ) :
    ∀ᶠ q : ℕ in atTop,
      1 ≤ q ∧
      2 * √r / √(q : ℝ) ≤ ρ ∧
      C₁ / ((q : ℝ) * √(q : ℝ)) ≤ 1 / 2 ∧
      |b| * r / (q : ℝ) + 2 * (C₁ / ((q : ℝ) * √(q : ℝ))) < π := by
  have hsqrt_tend : Tendsto (fun q : ℕ ↦ √(q : ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 2)).comp tendsto_natCast_atTop_atTop |>.congr
      fun q ↦ (Real.sqrt_eq_rpow (q : ℝ)).symm
  have hqsq_tend : Tendsto (fun q : ℕ ↦ (q : ℝ) * √(q : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_atTop₀ hsqrt_tend
  have hev1 : ∀ᶠ q : ℕ in atTop, 1 ≤ q := eventually_ge_atTop 1
  have hev2 : ∀ᶠ q : ℕ in atTop, 2 * √r / √(q : ℝ) ≤ ρ := by
    filter_upwards [hsqrt_tend.eventually_ge_atTop (max 1 (2 * √r / ρ))] with q hq
    have hq_pos : 0 < √(q : ℝ) := lt_of_lt_of_le zero_lt_one (le_trans (le_max_left _ _) hq)
    rw [div_le_iff₀ hq_pos]
    have := (div_le_iff₀ hρ_pos).mp (le_trans (le_max_right _ _) hq)
    linarith
  have hev3 : ∀ᶠ q : ℕ in atTop, C₁ / ((q : ℝ) * √(q : ℝ)) ≤ 1 / 2 := by
    filter_upwards [hqsq_tend.eventually_ge_atTop (max 1 (2 * C₁))] with q hq
    have hpos : 0 < (q : ℝ) * √(q : ℝ) := lt_of_lt_of_le zero_lt_one (le_trans (le_max_left _ _) hq)
    rw [div_le_iff₀ hpos]
    linarith [le_trans (le_max_right (1 : ℝ) (2 * C₁)) hq]
  have hev4 : ∀ᶠ q : ℕ in atTop, |b| * r / (q : ℝ) + 2 * (C₁ / ((q : ℝ) * √(q : ℝ))) < π := by
    have h1 : ∀ᶠ q : ℕ in atTop, |b| * r / (q : ℝ) < π / 2 := by
      filter_upwards [tendsto_natCast_atTop_atTop.eventually_gt_atTop (max 1 (2 * |b| * r / π))]
        with q hq
      have hpos : 0 < (q : ℝ) := lt_trans zero_lt_one (lt_of_le_of_lt (le_max_left _ _) hq)
      rw [div_lt_iff₀ hpos]
      have := (div_lt_iff₀ Real.pi_pos).mp (lt_of_le_of_lt (le_max_right _ _) hq)
      linarith
    have h2 : ∀ᶠ q : ℕ in atTop, 2 * (C₁ / ((q : ℝ) * √(q : ℝ))) < π / 2 := by
      filter_upwards [hqsq_tend.eventually_gt_atTop (max 1 (4 * C₁ / π))] with q hq
      have hpos : 0 < (q : ℝ) * √(q : ℝ) :=
        lt_trans zero_lt_one (lt_of_le_of_lt (le_max_left _ _) hq)
      have := (div_lt_iff₀ Real.pi_pos).mp (lt_of_le_of_lt (le_max_right _ _) hq)
      rw [mul_div_assoc', div_lt_iff₀ hpos]; linarith
    filter_upwards [h1, h2] with q hq1 hq2; linarith
  filter_upwards [hev1, hev2, hev3, hev4] with q h1 h2 h3 h4
  exact ⟨h1, h2, h3, h4⟩

private lemma chart_lift_eq (F : ℂ → ℂ) (a b : ℝ) {q : ℕ} (hq : 0 < q)
    {p : Plane} (hp2 : 0 < p.2)
    (hd_half : ‖relErr (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b * ‖z‖ ^ 2 / 2 : ℝ)) * z)
      a b q p‖ ≤ 1 / 2) :
    let P : ℂ → ℂ := fun z ↦ Complex.exp (Complex.I * (a + b * ‖z‖ ^ 2 / 2 : ℝ)) * z
    let d := relErr (F - P) a b q p
    (√(2 * (p.2 * ‖1 + d‖ ^ 2) / q) : ℂ) *
      Complex.exp (Complex.I * (p.1 + a + b * p.2 / q + (Complex.log (1 + d)).im : ℝ)) =
    F ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) := by
  let P : ℂ → ℂ := fun z ↦ Complex.exp (Complex.I * (a + b * ‖z‖ ^ 2 / 2 : ℝ)) * z
  let R : ℂ → ℂ := F - P
  let z0 : ℂ := (√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast hq
  have hsqq : 0 < √(q : ℝ) := Real.sqrt_pos.mpr hq_pos
  dsimp only
  rw [polar_chart_recovery a b hq hp2 hd_half]
  have hZ_mul : modelZ a b q p * (1 + relErr R a b q p) = modelZ a b q p + (√q : ℂ) * R z0 := by
    dsimp only [relErr, z0]
    calc modelZ a b q p * (1 + (√q : ℂ) * R _ * invModelZ a b q p)
        = modelZ a b q p + (√q : ℂ) * R _ * (invModelZ a b q p * modelZ a b q p) := by ring
      _ = modelZ a b q p + (√q : ℂ) * R _ := by rw [invModelZ_mul_modelZ a b q hp2, mul_one]
  rw [hZ_mul, mul_add]
  have hP_eq : ((√q : ℂ)⁻¹) * modelZ a b q p = P z0 := by
    dsimp only [P, modelZ, annulusW, z0]
    have hcnorm : ‖(√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)‖ ^ 2 = 2 * p.2 / q := by
      rw [norm_mul, norm_exp_I_mul_real, mul_one, Complex.norm_real, Real.norm_eq_abs, sq_abs,
        Real.sq_sqrt (by positivity)]
    rw [hcnorm, show b * (2 * p.2 / q) / 2 = b * p.2 / q by ring,
      Real.sqrt_div (by linarith), Complex.ofReal_div, div_eq_inv_mul]; ring
  have hR_eq : ((√q : ℂ)⁻¹) * ((√q : ℂ) * R z0) = R z0 := by
    have hne : (√q : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hsqq.ne'
    rw [← mul_assoc, inv_mul_cancel₀ hne, one_mul]
  rw [hP_eq, hR_eq]; dsimp only [R]; rw [Pi.sub_apply, add_sub_cancel]

/-- GE-S3-scale. Uniform C¹ lift on each compact positive interval. -/
theorem annularScaling
    (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let chart := fun (q : ℕ) (p : Plane) ↦
      (√(2*p.2/q) : ℂ) * Complex.exp (Complex.I*p.1)
    let lift := fun (q : ℕ) (J : Set ℝ) (G : Plane → Plane) ↦
      ∀ p : Plane, p.2 ∈ J → chart q p ∈ D ∧ chart q (G p) = F (chart q p) ∧
        0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p
    let close := fun (G H : Plane → Plane) (J : Set ℝ) (r : ℝ) ↦
      ∀ p : Plane, p.2 ∈ J → ‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ r
    ∀ l r : ℝ, 0 < l → l ≤ r → ∃ C : ℝ, 0 < C ∧
      ∀ᶠ q : ℕ in atTop, ∃ G : Plane → Plane, lift q (Icc l r) G ∧
        close G (fun p ↦ (p.1+a+b*p.2/q,p.2)) (Icc l r) (C/(q*√q)) := by
  have _ := hb; have _ := ha
  intro chart lift close l r hl hlr
  have hr_pos : 0 < r := lt_of_lt_of_le hl hlr
  let P : ℂ → ℂ := fun z ↦ Complex.exp (Complex.I * (a + b * ‖z‖ ^ 2 / 2 : ℝ)) * z
  let R : ℂ → ℂ := F - P
  have hR_sm : ∀ x ∈ D, ContDiffAt ℝ ∞ R x := fun x hx ↦
    (hs x hx).1.sub (contDiff_cubicModel a b).contDiffAt
  obtain ⟨ρ, M, hρ_pos, hM_nonneg, hρ_sub, hR_bd⟩ := remainder_bounds_of_flat_jet hd hz hR_sm hj
  let K_E : ℝ := M * (2 * √r) ^ 4
  let K_E' : ℝ := M * (2 * √r) ^ 3 * (2 * √r + 1 / √l)
  let K_Z : ℝ := 1 / √l
  let K_Z' : ℝ := 1 / √l + |b| / √l + 1 / (l * √l)
  let C₁ : ℝ := K_E * K_Z
  let C₂ : ℝ := K_E * K_Z' + K_E' * K_Z
  have hC₁ : 0 ≤ C₁ := by positivity
  have hC₂ : 0 ≤ C₂ := by positivity
  let C : ℝ := max 1 ((5 + 3 * r) * C₁ + (2 + 6 * r) * C₂)
  refine ⟨C, by positivity, ?_⟩
  filter_upwards [annular_thresholds (b := b) (r := r) (C₁ := C₁) hρ_pos] with q
    ⟨hq1, hqρ, hqd_half, hq_ang⟩
  let d : Plane → ℂ := relErr R a b q
  let G : Plane → Plane := fun p ↦
    (p.1 + a + b * p.2 / q + (Complex.log (1 + d p)).im, p.2 * ‖1 + d p‖ ^ 2)
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast (by omega : 0 < q)
  have hsqq : 0 < √(q : ℝ) := Real.sqrt_pos.mpr hq_pos
  have hqsq_pos : 0 < (q : ℝ) * √(q : ℝ) := mul_pos hq_pos hsqq
  refine ⟨G, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
  · have hp_open : p.2 ∈ Ioo (l / 2) (2 * r) := ⟨by linarith [hp.1], by linarith [hp.2]⟩
    have hp2 : 0 < p.2 := lt_of_lt_of_le hl hp.1
    obtain ⟨hchart_mem, hd_sm, hd_bd, _⟩ :=
      relErr_smooth_and_bounds a b hl hM_nonneg hρ_sub hR_sm hR_bd hq1 hqρ hp_open
    have hd_half : ‖d p‖ ≤ 1 / 2 := hd_bd.trans hqd_half
    have hlog := imLog_one_add_bounds hd_half
    refine ⟨hρ_sub hchart_mem, ?_, ?_, ?_, ?_⟩
    · exact chart_lift_eq F a b (Nat.succ_le_iff.mp hq1) hp2 hd_half
    · have h1d : (1 / 2 : ℝ) ≤ ‖1 + d p‖ := by
        have h1 := norm_sub_norm_le (1 : ℂ) (-d p)
        rw [norm_one, norm_neg, sub_neg_eq_add] at h1; linarith
      positivity
    · have hsub : (G p).1 - p.1 - a = b * p.2 / q + (Complex.log (1 + d p)).im := by dsimp [G]; ring
      rw [hsub]
      calc |b * p.2 / q + (Complex.log (1 + d p)).im|
          ≤ |b * p.2 / q| + |(Complex.log (1 + d p)).im| := abs_add_le _ _
        _ ≤ |b| * r / q + 2 * (C₁ / ((q : ℝ) * √(q : ℝ))) := by
            have h1 : |b * p.2 / (q : ℝ)| ≤ |b| * r / (q : ℝ) := by
              rw [abs_div, abs_mul, abs_of_pos hp2, Nat.abs_cast]
              exact div_le_div_of_nonneg_right
                (mul_le_mul_of_nonneg_left hp.2 (abs_nonneg b)) hq_pos.le
            have h2 : |(Complex.log (1 + d p)).im| ≤ 2 * (C₁ / ((q : ℝ) * √(q : ℝ))) :=
              hlog.2.2.1.trans (mul_le_mul_of_nonneg_left hd_bd (by norm_num))
            linarith
        _ < π := hq_ang
    · exact (lifted_error_c1_bound hr_pos hp2.le hp.2 hd_sm hd_half (div_nonneg hC₁ hqsq_pos.le)
        (div_nonneg hC₂ hqsq_pos.le) hd_bd (relErr_smooth_and_bounds a b hl hM_nonneg hρ_sub
          hR_sm hR_bd hq1 hqρ hp_open).2.2.2).1
  · have hp_open : p.2 ∈ Ioo (l / 2) (2 * r) := ⟨by linarith [hp.1], by linarith [hp.2]⟩
    have hp2 : 0 < p.2 := lt_of_lt_of_le hl hp.1
    obtain ⟨_, hd_sm, hd_bd, hd'_bd⟩ :=
      relErr_smooth_and_bounds a b hl hM_nonneg hρ_sub hR_sm hR_bd hq1 hqρ hp_open
    have hd_half : ‖d p‖ ≤ 1 / 2 := hd_bd.trans hqd_half
    have hbd := (lifted_error_c1_bound (a := a) (b := b) (q := q) hr_pos hp2.le hp.2 hd_sm hd_half
      (div_nonneg hC₁ hqsq_pos.le) (div_nonneg hC₂ hqsq_pos.le) hd_bd hd'_bd).2
    refine hbd.trans ?_
    have halg : (5 + 3 * r) * (C₁ / ((q : ℝ) * √(q : ℝ))) +
        (2 + 6 * r) * (C₂ / ((q : ℝ) * √(q : ℝ))) =
        ((5 + 3 * r) * C₁ + (2 + 6 * r) * C₂) / ((q : ℝ) * √(q : ℝ)) := by ring
    rw [halg]
    exact div_le_div_of_nonneg_right (le_max_right _ _) hqsq_pos.le

end GrassmannianYangyang.Provider
