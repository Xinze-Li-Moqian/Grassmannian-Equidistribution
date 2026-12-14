module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Provider for `GE-S5-bumpIndex`: Strictly negative periodic index after increasing curvature

Proves the integration-by-parts identity on `[0, T]` with endpoint sign cancellation
(`σ ∈ {-1, 1}`) and strict negativity of `-ε ∫₀ᵀ χ y²` via an elementary exponential-energy
uniqueness argument on `[0, T]` for `y'' + K y = 0`.
-/

@[expose] public noncomputable section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianYangyang.Provider

section BumpIndexHelpers

private theorem hasDerivAt_mul_deriv {y K : ℝ → ℝ} (hy : ContDiff ℝ ∞ y)
    (hode : ∀ t : ℝ, deriv (deriv y) t + K t * y t = 0) (t : ℝ) :
    HasDerivAt (fun s ↦ y s * deriv y s) ((deriv y t) ^ 2 - K t * y t ^ 2) t := by
  have hy2 : ContDiff ℝ (1 + 1) y := hy.of_le (by norm_num)
  have hdy1 : ContDiff ℝ 1 (deriv y) := (contDiff_succ_iff_deriv.mp hy2).2.2
  have h1 : HasDerivAt y (deriv y t) t := (hy2.differentiable (by norm_num) t).hasDerivAt
  have h2 : HasDerivAt (deriv y) (deriv (deriv y) t) t :=
    (hdy1.differentiable (by norm_num) t).hasDerivAt
  have hmul := h1.mul h2
  have hdd : deriv (deriv y) t = -(K t * y t) := eq_neg_of_add_eq_zero_left (hode t)
  convert hmul using 1
  rw [hdd]
  ring

private theorem integral_index_eq_zero {T σ : ℝ} (hσ : σ = -1 ∨ σ = 1)
    {y K : ℝ → ℝ} (hy : ContDiff ℝ ∞ y) (hK : Continuous K)
    (hval : y T = σ * y 0) (hvel : deriv y T = σ * deriv y 0)
    (hode : ∀ t : ℝ, deriv (deriv y) t + K t * y t = 0) :
    (∫ t in (0 : ℝ)..T, (deriv y t) ^ 2 - K t * y t ^ 2) = 0 := by
  have hy2 : ContDiff ℝ (1 + 1) y := hy.of_le (by norm_num)
  have hdy_cont : Continuous (deriv y) := (contDiff_succ_iff_deriv.mp hy2).2.2.continuous
  have hcont : Continuous (fun t ↦ (deriv y t) ^ 2 - K t * y t ^ 2) :=
    (hdy_cont.pow 2).sub (hK.mul (hy2.continuous.pow 2))
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ ↦ hasDerivAt_mul_deriv hy hode t) (hcont.intervalIntegrable 0 T)]
  rw [hval, hvel]
  rcases hσ with rfl | rfl <;> ring

private theorem ode_zero_at_zero_of_zero_in_Icc {T t₀ : ℝ} (ht₀ : t₀ ∈ Icc 0 T)
    {y K : ℝ → ℝ} (hy : ContDiff ℝ ∞ y) (hK : Continuous K)
    (hode : ∀ t : ℝ, deriv (deriv y) t + K t * y t = 0)
    (hy0 : y t₀ = 0) (hdy0 : deriv y t₀ = 0) :
    y 0 = 0 ∧ deriv y 0 = 0 := by
  have hy2 : ContDiff ℝ (1 + 1) y := hy.of_le (by norm_num)
  have hdy1 : ContDiff ℝ 1 (deriv y) := (contDiff_succ_iff_deriv.mp hy2).2.2
  have hy_diff : Differentiable ℝ y := hy2.differentiable (by norm_num)
  have hdy_diff : Differentiable ℝ (deriv y) := hdy1.differentiable (by norm_num)
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := T)).exists_bound_of_continuousOn
    hK.continuousOn
  set L : ℝ := 1 + max C 0
  have hL_bound : ∀ t ∈ Icc (0 : ℝ) T, |1 - K t| ≤ L := by
    intro t ht
    have hKt : |K t| ≤ max C 0 := (Real.norm_eq_abs (K t) ▸ hC t ht).trans (le_max_left C 0)
    have htri : |1 - K t| ≤ 1 + |K t| := by simpa using abs_sub (1 : ℝ) (K t)
    linarith
  let E : ℝ → ℝ := fun t ↦ y t ^ 2 + deriv y t ^ 2
  let G : ℝ → ℝ := fun t ↦ Real.exp (L * t) * E t
  have hE_deriv (t : ℝ) : HasDerivAt E (2 * (1 - K t) * y t * deriv y t) t := by
    have h1 := ((hy_diff t).hasDerivAt.pow 2).add ((hdy_diff t).hasDerivAt.pow 2)
    have hdd : deriv (deriv y) t = -(K t * y t) := eq_neg_of_add_eq_zero_left (hode t)
    convert h1 using 1
    rw [hdd]
    ring
  have hG_deriv (t : ℝ) :
      HasDerivAt G (Real.exp (L * t) * (L * E t + 2 * (1 - K t) * y t * deriv y t)) t := by
    have hexp : HasDerivAt (fun s ↦ Real.exp (L * s)) (Real.exp (L * t) * L) t := by
      simpa [mul_comm] using ((hasDerivAt_id t).const_mul L).exp
    convert hexp.mul (hE_deriv t) using 1
    ring
  have hG_mono : MonotoneOn G (Icc 0 T) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc 0 T) ?_ ?_ ?_
    · exact ((Real.continuous_exp.comp (continuous_const.mul continuous_id)).mul
        ((hy2.continuous.pow 2).add (hdy1.continuous.pow 2))).continuousOn
    · exact fun t _ ↦ (hG_deriv t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [(hG_deriv t).deriv]
      refine mul_nonneg (Real.exp_pos _).le ?_
      have ht_icc : t ∈ Icc 0 T := interior_subset ht
      have habs : |2 * (1 - K t) * y t * deriv y t| ≤ L * E t := by
        have h2 : 2 * (|y t| * |deriv y t|) ≤ E t := by
          have hsq : 0 ≤ (|y t| - |deriv y t|) ^ 2 := sq_nonneg _
          have hEeq : E t = |y t| ^ 2 + |deriv y t| ^ 2 := by simp [E, sq_abs]
          linarith
        have hmul : |2 * (1 - K t) * y t * deriv y t| =
            |1 - K t| * (2 * (|y t| * |deriv y t|)) := by
          rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
          ring
        rw [hmul]
        exact mul_le_mul (hL_bound t ht_icc) h2 (by positivity) (by positivity)
      linarith [neg_abs_le (2 * (1 - K t) * y t * deriv y t)]
  have h0_mem : (0 : ℝ) ∈ Icc 0 T := ⟨le_rfl, ht₀.1.trans ht₀.2⟩
  have hle : G 0 ≤ G t₀ := hG_mono h0_mem ht₀ ht₀.1
  have hGt₀ : G t₀ = 0 := by simp [G, E, hy0, hdy0]
  have hE0_le : E 0 ≤ 0 := by
    have : G 0 ≤ 0 := hle.trans_eq hGt₀
    simpa [G] using this
  have hE0_eq : y 0 ^ 2 + deriv y 0 ^ 2 = 0 := le_antisymm hE0_le (by positivity)
  have hy_sq : y 0 ^ 2 = 0 := le_antisymm (by linarith [sq_nonneg (deriv y 0)]) (sq_nonneg _)
  have hdy_sq : deriv y 0 ^ 2 = 0 := le_antisymm (by linarith [sq_nonneg (y 0)]) (sq_nonneg _)
  exact ⟨sq_eq_zero_iff.mp hy_sq, sq_eq_zero_iff.mp hdy_sq⟩

private theorem integral_chi_sq_pos {T : ℝ} (hT : 0 < T)
    {y K χ : ℝ → ℝ} (hy : ContDiff ℝ ∞ y) (hK : Continuous K) (hχ : Continuous χ)
    (hinit : (y 0, deriv y 0) ≠ (0, 0))
    (hode : ∀ t : ℝ, deriv (deriv y) t + K t * y t = 0)
    (hnn : ∀ t ∈ Icc 0 T, 0 ≤ χ t) (hpos : ∃ t ∈ Ioo 0 T, 0 < χ t) :
    0 < ∫ t in (0 : ℝ)..T, χ t * y t ^ 2 := by
  obtain ⟨t₀, ht₀, hχ0⟩ := hpos
  have hev : ∀ᶠ t in 𝓝 t₀, t ∈ Ioo 0 T ∧ 0 < χ t :=
    (isOpen_Ioo.eventually_mem ht₀).and (hχ.continuousAt.eventually (lt_mem_nhds hχ0))
  obtain ⟨U, hU_sub, hU_open, ht₀U⟩ := eventually_nhds_iff.mp hev
  have hex : ∃ t₁ ∈ U, y t₁ ≠ 0 := by
    by_contra hall
    push Not at hall
    have hyeq : y =ᶠ[𝓝 t₀] fun _ ↦ (0 : ℝ) :=
      Filter.eventually_of_mem (hU_open.mem_nhds ht₀U) hall
    have hy0 : y t₀ = 0 := hall t₀ ht₀U
    have hdy0 : deriv y t₀ = 0 := by
      rw [hyeq.deriv_eq, deriv_const]
    have hzero := ode_zero_at_zero_of_zero_in_Icc ⟨ht₀.1.le, ht₀.2.le⟩ hy hK hode hy0 hdy0
    exact hinit (Prod.ext hzero.1 hzero.2)
  obtain ⟨t₁, ht₁U, hyt₁⟩ := hex
  obtain ⟨ht₁_ioo, hχt₁⟩ := hU_sub t₁ ht₁U
  have hcont : Continuous (fun t ↦ χ t * y t ^ 2) := hχ.mul (hy.continuous.pow 2)
  have hlt := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (f := fun _ ↦ (0 : ℝ)) (g := fun t ↦ χ t * y t ^ 2) hT continuousOn_const hcont.continuousOn
    (fun t ht ↦ mul_nonneg (hnn t ⟨ht.1.le, ht.2⟩) (sq_nonneg _))
    ⟨t₁, ⟨ht₁_ioo.1.le, ht₁_ioo.2.le⟩, mul_pos hχt₁ (sq_pos_of_ne_zero hyt₁)⟩
  simpa using hlt

end BumpIndexHelpers

/-- Provider for `GE-S5-bumpIndex`: boundary cancellation and strict negativity of the
periodic index under a positive curvature bump. -/
theorem bumpIndex (T σ ε : ℝ) (hT : 0 < T) (hσ : σ = -1 ∨ σ = 1) (hε : 0 < ε)
    (y K χ : ℝ → ℝ) (hy : ContDiff ℝ ∞ y) (hK : Continuous K) (hχ : Continuous χ)
    (hinit : (y 0, deriv y 0) ≠ (0, 0))
    (hval : y T = σ * y 0) (hvel : deriv y T = σ * deriv y 0)
    (hode : ∀ t : ℝ, deriv (deriv y) t + K t * y t = 0)
    (hnn : ∀ t ∈ Icc 0 T, 0 ≤ χ t) (hpos : ∃ t ∈ Ioo 0 T, 0 < χ t) :
    (∫ t in (0 : ℝ)..T, (deriv y t) ^ 2 - (K t + ε * χ t) * y t ^ 2) =
      -ε * (∫ t in (0 : ℝ)..T, χ t * y t ^ 2) ∧
    -ε * (∫ t in (0 : ℝ)..T, χ t * y t ^ 2) < 0 := by
  have hy2 : ContDiff ℝ (1 + 1) y := hy.of_le (by norm_num)
  have hdy_cont : Continuous (deriv y) := (contDiff_succ_iff_deriv.mp hy2).2.2.continuous
  have hcont1 : Continuous (fun t ↦ (deriv y t) ^ 2 - K t * y t ^ 2) :=
    (hdy_cont.pow 2).sub (hK.mul (hy2.continuous.pow 2))
  have hcont2 : Continuous (fun t ↦ -ε * (χ t * y t ^ 2)) :=
    continuous_const.mul (hχ.mul (hy2.continuous.pow 2))
  have heq : (∫ t in (0 : ℝ)..T, (deriv y t) ^ 2 - (K t + ε * χ t) * y t ^ 2) =
      -ε * (∫ t in (0 : ℝ)..T, χ t * y t ^ 2) := by
    have hsplit : (fun t ↦ (deriv y t) ^ 2 - (K t + ε * χ t) * y t ^ 2) =
        (fun t ↦ ((deriv y t) ^ 2 - K t * y t ^ 2) + (-ε * (χ t * y t ^ 2))) := by
      ext t; ring
    rw [hsplit, intervalIntegral.integral_add (hcont1.intervalIntegrable 0 T)
      (hcont2.intervalIntegrable 0 T),
      integral_index_eq_zero hσ hy hK hval hvel hode, zero_add,
      intervalIntegral.integral_const_mul]
  exact ⟨heq, mul_neg_of_neg_of_pos (neg_lt_zero.mpr hε)
    (integral_chi_sq_pos hT hy hK hχ hinit hode hnn hpos)⟩

end GrassmannianYangyang.Provider
