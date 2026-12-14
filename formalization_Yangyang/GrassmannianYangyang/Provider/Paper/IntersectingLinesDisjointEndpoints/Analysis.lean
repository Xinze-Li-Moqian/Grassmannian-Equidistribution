module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Complex.Arg
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.CircleIntegral

public noncomputable section

open Filter Function MeasureTheory Metric Module Set
open scoped ContDiff Real Topology

namespace GrassmannianYangyang.Provider.IntersectingLinesAnalysis

/-! ### Scalar Jacobi ODE and Riccati growth estimates -/

/-- Wronskian integrability bound for a positive Jacobi solution `j` with `j(0+) = 0`,
`j'(0+) = 1` paired with a positive companion solution `b` on `(-1, ∞)`. -/
theorem integral_inv_sq_le_of_wronskian {j b K : ℝ → ℝ}
    (hj_c : ContDiffOn ℝ 2 j (Ioi 0)) (hj_pos : ∀ r > 0, 0 < j r)
    (hj0 : Tendsto j (𝓝[>] 0) (𝓝 0)) (hj'0 : Tendsto (deriv j) (𝓝[>] 0) (𝓝 1))
    (hj_ode : ∀ r > 0, deriv (deriv j) r + K r * j r = 0)
    (hb_c : ContDiffOn ℝ 2 b (Ioi (-1))) (hb_pos : ∀ r > -1, 0 < b r)
    (hb_ode : ∀ r > 0, deriv (deriv b) r + K r * b r = 0) :
    ∀ R : ℝ, 1 ≤ R → ∫ r in (1 : ℝ)..R, (j r ^ 2)⁻¹ ≤ b 1 / (b 0 * j 1) := by
  have hj_d (r : ℝ) (hr : 0 < r) : HasDerivAt j (deriv j r) r :=
    ((hj_c.contDiffAt (isOpen_Ioi.mem_nhds hr)).differentiableAt (by norm_num)).hasDerivAt
  have hj'_d (r : ℝ) (hr : 0 < r) : HasDerivAt (deriv j) (deriv (deriv j) r) r :=
    (((hj_c.contDiffAt (isOpen_Ioi.mem_nhds hr)).derivWithin (by norm_num)).differentiableAt
      one_ne_zero).hasDerivAt
  have hb_d (r : ℝ) (hr : -1 < r) : HasDerivAt b (deriv b r) r :=
    ((hb_c.contDiffAt (isOpen_Ioi.mem_nhds hr)).differentiableAt (by norm_num)).hasDerivAt
  have hb'_d (r : ℝ) (hr : -1 < r) : HasDerivAt (deriv b) (deriv (deriv b) r) r :=
    (((hb_c.contDiffAt (isOpen_Ioi.mem_nhds hr)).derivWithin (by norm_num)).differentiableAt
      one_ne_zero).hasDerivAt
  let W (r : ℝ) : ℝ := deriv j r * b r - j r * deriv b r
  have hW_d (r : ℝ) (hr : 0 < r) : HasDerivAt W 0 r := by
    have h1 := ((hj'_d r hr).mul (hb_d r (by linarith))).sub
      ((hj_d r hr).mul (hb'_d r (by linarith)))
    refine h1.congr_deriv ?_
    linear_combination b r * hj_ode r hr - j r * hb_ode r hr
  have hW_const : ∀ r > 0, W r = b 0 := by
    have hconst : ∀ r > 0, ∀ s > 0, W r = W s := fun r hr s hs ↦
      (convex_Ioi (0 : ℝ)).is_const_of_fderivWithin_eq_zero
        (fun x hx ↦ (hW_d x hx).differentiableAt.differentiableWithinAt)
        (fun x hx ↦ by
          rw [fderivWithin_of_isOpen isOpen_Ioi hx, (hW_d x hx).hasFDerivAt.fderiv]
          ext; simp) hr hs
    have hlim : Tendsto W (𝓝[>] 0) (𝓝 (b 0)) := by
      have hb0 : ContinuousAt b 0 := (hb_d 0 (by norm_num)).continuousAt
      have hb'0 : ContinuousAt (deriv b) 0 := (hb'_d 0 (by norm_num)).continuousAt
      have h := (hj'0.mul (hb0.tendsto.mono_left nhdsWithin_le_nhds)).sub
        (hj0.mul (hb'0.tendsto.mono_left nhdsWithin_le_nhds))
      simpa only [W, one_mul, zero_mul, sub_zero] using h
    intro r hr
    have hev : Tendsto W (𝓝[>] 0) (𝓝 (W r)) :=
      tendsto_const_nhds.congr' (eventually_mem_nhdsWithin.mono fun s hs ↦ hconst r hr s hs)
    exact tendsto_nhds_unique hev hlim
  have hb0_pos : 0 < b 0 := hb_pos 0 (by norm_num)
  intro R hR
  have hq_d (r : ℝ) (hr : r ∈ uIcc (1 : ℝ) R) :
      HasDerivAt (fun t ↦ -(b t / (b 0 * j t))) (j r ^ 2)⁻¹ r := by
    rw [uIcc_of_le hR] at hr
    have hr0 : 0 < r := lt_of_lt_of_le zero_lt_one hr.1
    have hmul : HasDerivAt (fun t ↦ b 0 * j t) (b 0 * deriv j r) r :=
      (hj_d r hr0).const_mul (b 0)
    have hdiv := ((hb_d r (by linarith)).div hmul
      (mul_ne_zero hb0_pos.ne' (hj_pos r hr0).ne')).neg
    refine hdiv.congr_deriv ?_
    have hWr : deriv j r * b r - j r * deriv b r = b 0 := hW_const r hr0
    have hb0ne : b 0 ≠ 0 := hb0_pos.ne'
    have hjne : j r ≠ 0 := (hj_pos r hr0).ne'
    field_simp
    linarith [mul_comm (deriv b r) (j r), hWr]
  have hint : IntervalIntegrable (fun r ↦ (j r ^ 2)⁻¹) volume 1 R := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le hR]
    refine ((hj_c.continuousOn.mono fun r (hr : r ∈ Icc 1 R) ↦
      show 0 < r by linarith [hr.1]).pow 2).inv₀ fun r (hr : r ∈ Icc 1 R) ↦
      pow_ne_zero 2 (hj_pos r (by linarith [hr.1])).ne'
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hq_d hint]
  have hRpos : 0 ≤ b R / (b 0 * j R) :=
    div_nonneg (hb_pos R (by linarith)).le (mul_nonneg hb0_pos.le (hj_pos R (by linarith)).le)
  linarith

/-- Persistence of `u < -A` forward on `[a, a + 1/2]` under the Riccati inequality. -/
private theorem riccati_persist_neg {f : ℝ → ℝ} {a K₀ A : ℝ}
    (hA0 : 0 < A) (hAK : 2 * K₀ ≤ A ^ 2)
    (hf_pos : ∀ t ∈ Icc a (a + 1 / 2), 0 < f t)
    (hf_ode : ∀ t ∈ Icc a (a + 1 / 2), |deriv (deriv f) t| ≤ K₀ * f t)
    (hu_d : ∀ t ∈ Icc a (a + 1 / 2),
      HasDerivAt (fun s ↦ deriv f s / f s) (deriv (deriv f) t / f t - (deriv f t / f t) ^ 2) t)
    (hua : deriv f a / f a < -A) :
    ∀ t ∈ Icc a (a + 1 / 2), deriv f t / f t < -A := by
  let u (t : ℝ) : ℝ := deriv f t / f t
  have hu_cont : ContinuousOn u (Icc a (a + 1 / 2)) :=
    fun t ht ↦ (hu_d t ht).continuousAt.continuousWithinAt
  let S : Set ℝ := Icc a (a + 1 / 2) ∩ u ⁻¹' Ici (-A)
  by_contra hnot
  push Not at hnot
  obtain ⟨t₁, ht₁, hu₁⟩ := hnot
  have hSne : S.Nonempty := ⟨t₁, ht₁, hu₁⟩
  have hScl : IsClosed S := hu_cont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Ici
  have hSbdd : BddBelow S := ⟨a, fun t ht ↦ ht.1.1⟩
  set t₀ := sInf S
  have ht₀S : t₀ ∈ S := hScl.csInf_mem hSne hSbdd
  have ha_lt : a < t₀ :=
    lt_of_le_of_ne ht₀S.1.1 (fun h ↦ by have hge : -A ≤ deriv f a / f a := h ▸ ht₀S.2; linarith)
  have hlt_left : ∀ t ∈ Ico a t₀, u t < -A := fun t ht ↦ by
    by_contra hge
    push Not at hge
    have htS : t ∈ S := ⟨⟨ht.1, ht.2.le.trans ht₀S.1.2⟩, hge⟩
    linarith [csInf_le hSbdd htS, ht.2]
  have hut₀_le : u t₀ ≤ -A := by
    have hmem : Ico a t₀ ∈ 𝓝[<] t₀ := Ico_mem_nhdsLT ha_lt
    have hlim : Tendsto u (𝓝[<] t₀) (𝓝 (u t₀)) :=
      (hu_d t₀ ht₀S.1).continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    exact le_of_tendsto hlim (eventually_of_mem hmem fun t ht ↦ (hlt_left t ht).le)
  have hut₀ : u t₀ = -A := le_antisymm hut₀_le ht₀S.2
  have hdu_neg : deriv (deriv f) t₀ / f t₀ - u t₀ ^ 2 < 0 := by
    have hK : deriv (deriv f) t₀ / f t₀ ≤ K₀ := by
      rw [div_le_iff₀ (hf_pos t₀ ht₀S.1)]
      exact (le_abs_self _).trans (hf_ode t₀ ht₀S.1)
    rw [hut₀]
    nlinarith
  have hslope := (hu_d t₀ ht₀S.1).tendsto_slope_zero_left
  have hev := (hslope.eventually (gt_mem_nhds hdu_neg)).and (Ioo_mem_nhdsLT (sub_neg.mpr ha_lt))
  obtain ⟨s, hst, hsI⟩ := hev.exists
  have hval : s⁻¹ * (u (t₀ + s) - u t₀) < 0 := by
    simpa [u, slope_def_field, div_eq_inv_mul] using hst
  have hpos : 0 < u (t₀ + s) - u t₀ := by
    by_contra hle
    push Not at hle
    have : 0 ≤ s⁻¹ * (u (t₀ + s) - u t₀) :=
      mul_nonneg_of_nonpos_of_nonpos (inv_nonpos.mpr hsI.2.le) hle
    linarith
  have hmem : t₀ + s ∈ Ico a t₀ := ⟨by linarith [hsI.1], by linarith [hsI.2]⟩
  linarith [hlt_left (t₀ + s) hmem, hut₀]

/-- One-sided Riccati comparison: a positive `C^2` solution on `[a, a + 1/2]` with
`|f''| ≤ K₀ f` satisfies `f'(a) ≥ -A f(a)` whenever `A > max 4 √(2 K₀)`. -/
private theorem riccati_neg_bound {f : ℝ → ℝ} {a K₀ A : ℝ}
    (hA4 : 4 < A) (hAK : 2 * K₀ ≤ A ^ 2)
    (hf_open : ∀ t ∈ Icc a (a + 1 / 2), ContDiffAt ℝ 2 f t)
    (hf_pos : ∀ t ∈ Icc a (a + 1 / 2), 0 < f t)
    (hf_ode : ∀ t ∈ Icc a (a + 1 / 2), |deriv (deriv f) t| ≤ K₀ * f t) :
    -A * f a ≤ deriv f a := by
  let u (t : ℝ) : ℝ := deriv f t / f t
  have hu_d (t : ℝ) (ht : t ∈ Icc a (a + 1 / 2)) :
      HasDerivAt u (deriv (deriv f) t / f t - u t ^ 2) t := by
    have hfd : HasDerivAt f (deriv f t) t :=
      ((hf_open t ht).differentiableAt (by norm_num)).hasDerivAt
    have hf'd : HasDerivAt (deriv f) (deriv (deriv f) t) t :=
      (((hf_open t ht).derivWithin (by norm_num)).differentiableAt one_ne_zero).hasDerivAt
    have hdiv := hf'd.div hfd (hf_pos t ht).ne'
    refine hdiv.congr_deriv ?_
    have hfne : f t ≠ 0 := (hf_pos t ht).ne'
    dsimp only [u]; field_simp
  by_contra hlt
  push Not at hlt
  have hua : u a < -A := (div_lt_iff₀ (hf_pos a ⟨le_rfl, by norm_num⟩)).mpr hlt
  have hall := riccati_persist_neg (by linarith) hAK hf_pos hf_ode hu_d hua
  let g (t : ℝ) : ℝ := -(u t)⁻¹
  have hg_d (t : ℝ) (ht : t ∈ Icc a (a + 1 / 2)) :
      HasDerivAt g ((deriv (deriv f) t / f t - u t ^ 2) / u t ^ 2) t := by
    have hun : u t ≠ 0 := by linarith [hall t ht]
    refine ((hu_d t ht).inv hun).neg.congr_deriv ?_
    ring
  have hg_le (t : ℝ) (ht : t ∈ Icc a (a + 1 / 2)) : deriv g t ≤ -(1 / 2 : ℝ) := by
    rw [(hg_d t ht).deriv]
    have huA : A < -u t := by linarith [hall t ht]
    have hu2 : 0 < u t ^ 2 := by nlinarith
    have hK : deriv (deriv f) t / f t ≤ K₀ := by
      rw [div_le_iff₀ (hf_pos t ht)]
      exact (le_abs_self _).trans (hf_ode t ht)
    rw [div_le_iff₀ hu2]
    nlinarith
  have hmono : AntitoneOn (fun t ↦ g t + t / 2) (Icc a (a + 1 / 2)) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun t ht ↦ ((hg_d t ht).continuousAt.add
        (continuous_id.div_const 2).continuousAt).continuousWithinAt)
      (fun t ht ↦ ((hg_d t (interior_subset ht)).differentiableAt.add
        (differentiableAt_id.div_const 2)).differentiableWithinAt)
      (fun t ht ↦ ?_)
    have hts : t ∈ Icc a (a + 1 / 2) := interior_subset ht
    have hd : HasDerivAt (fun s ↦ g s + s / 2) (deriv g t + 1 / 2) t := by
      rw [(hg_d t hts).deriv]
      exact (hg_d t hts).fun_add ((hasDerivAt_id t).div_const 2)
    rw [hd.deriv]
    linarith [hg_le t hts]
  have hstep := hmono ⟨le_rfl, by norm_num⟩ ⟨by norm_num, le_rfl⟩ (by norm_num : a ≤ a + 1 / 2)
  have hga : g a < 1 / 4 := by
    dsimp only [g]
    have : 4 < -u a := by linarith [hall a ⟨le_rfl, by norm_num⟩]
    rw [show -(u a)⁻¹ = (-u a)⁻¹ by ring]
    exact ((inv_lt_inv₀ (by linarith) (by norm_num)).mpr this).trans_eq (by norm_num)
  have hgb : 0 < g (a + 1 / 2) := by
    dsimp only [g]
    have : 0 < -u (a + 1 / 2) := by linarith [hall (a + 1 / 2) ⟨by norm_num, le_rfl⟩]
    rw [show -(u (a + 1 / 2))⁻¹ = (-u (a + 1 / 2))⁻¹ by ring]
    positivity
  linarith

/-- Two-sided logarithmic derivative bound `|j'(r)| ≤ A j(r)` for `r ≥ 1` on a positive
`C^2` solution on `(0, ∞)` with `|j''| ≤ K₀ j`. -/
theorem abs_deriv_le_of_second_deriv_le {j : ℝ → ℝ} {K₀ A : ℝ}
    (hA4 : 4 < A) (hAK : 2 * K₀ ≤ A ^ 2)
    (hj_c : ContDiffOn ℝ 2 j (Ioi 0)) (hj_pos : ∀ r > 0, 0 < j r)
    (hj_ode : ∀ r > 0, |deriv (deriv j) r| ≤ K₀ * j r) :
    ∀ r : ℝ, 1 ≤ r → |deriv j r| ≤ A * j r := by
  intro r hr
  have hlow : -A * j r ≤ deriv j r :=
    riccati_neg_bound hA4 hAK
      (fun t ht ↦ hj_c.contDiffAt (isOpen_Ioi.mem_nhds (show 0 < t by linarith [ht.1])))
      (fun t ht ↦ hj_pos t (by linarith [ht.1]))
      (fun t ht ↦ hj_ode t (by linarith [ht.1]))
  let g (t : ℝ) : ℝ := j (2 * r - t)
  have hg_at (t : ℝ) (ht : t ∈ Icc r (r + 1 / 2)) : ContDiffAt ℝ 2 g t :=
    (hj_c.contDiffAt (isOpen_Ioi.mem_nhds (show 0 < 2 * r - t by linarith [ht.2]))).comp t
      (contDiff_const.sub contDiff_id).contDiffAt
  have hg_d1 (t : ℝ) (ht : 0 < 2 * r - t) : deriv g t = -deriv j (2 * r - t) := by
    have hjd : HasDerivAt j (deriv j (2 * r - t)) (2 * r - t) :=
      ((hj_c.contDiffAt (isOpen_Ioi.mem_nhds ht)).differentiableAt (by norm_num)).hasDerivAt
    have hlin : HasDerivAt (fun s : ℝ ↦ 2 * r - s) (-1) t := by
      simpa using (hasDerivAt_const t (2 * r)).fun_sub (hasDerivAt_id t)
    have hcomp : HasDerivAt g (-deriv j (2 * r - t)) t := by
      simpa [Function.comp_def, g] using hjd.comp t hlin
    exact hcomp.deriv
  have hg_d2 (t : ℝ) (ht : t ∈ Icc r (r + 1 / 2)) :
      deriv (deriv g) t = deriv (deriv j) (2 * r - t) := by
    have hopen : IsOpen {s : ℝ | 0 < 2 * r - s} :=
      isOpen_Ioi.preimage (continuous_const.sub continuous_id)
    have hev : deriv g =ᶠ[𝓝 t] fun s ↦ -deriv j (2 * r - s) :=
      Filter.eventually_of_mem (hopen.mem_nhds (show 0 < 2 * r - t by linarith [ht.2]))
        fun s hs ↦ hg_d1 s hs
    rw [hev.deriv_eq]
    have hj'd : HasDerivAt (deriv j) (deriv (deriv j) (2 * r - t)) (2 * r - t) :=
      (((hj_c.contDiffAt (isOpen_Ioi.mem_nhds (show 0 < 2 * r - t by linarith [ht.2]))).derivWithin
        (by norm_num)).differentiableAt one_ne_zero).hasDerivAt
    have hlin : HasDerivAt (fun s : ℝ ↦ 2 * r - s) (-1) t := by
      simpa using (hasDerivAt_const t (2 * r)).fun_sub (hasDerivAt_id t)
    have hneg : HasDerivAt (fun s ↦ -deriv j (2 * r - s)) (deriv (deriv j) (2 * r - t)) t := by
      simpa [Function.comp_def] using (hj'd.comp t hlin).fun_neg
    exact hneg.deriv
  have hhigh : -A * g r ≤ deriv g r :=
    riccati_neg_bound hA4 hAK hg_at
      (fun t ht ↦ hj_pos (2 * r - t) (by linarith [ht.2]))
      (fun t ht ↦ by rw [hg_d2 t ht]; exact hj_ode (2 * r - t) (by linarith [ht.2]))
  have hgr : g r = j r := by simp [g]; ring_nf
  have hdgr : deriv g r = -deriv j r := by rw [hg_d1 r (by linarith)]; ring_nf
  rw [hgr, hdgr] at hhigh
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Exponential growth bound `j(b) ≤ j(a) exp(A(b - a))` from `|j'| ≤ A j` on `[1, ∞)`. -/
private theorem exp_growth_of_abs_deriv_le {j : ℝ → ℝ} {A : ℝ}
    (hj_c : ContDiffOn ℝ 1 j (Ioi 0))
    (hlog : ∀ r : ℝ, 1 ≤ r → |deriv j r| ≤ A * j r)
    {a b : ℝ} (ha : 1 ≤ a) (hab : a ≤ b) :
    j b ≤ j a * Real.exp (A * (b - a)) := by
  have hanti : AntitoneOn (fun t ↦ j t * Real.exp (-A * t)) (Icc a b) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc a b)
      ((hj_c.continuousOn.mono fun t (ht : t ∈ Icc a b) ↦ show 0 < t by linarith [ht.1]).mul
        (Real.continuous_exp.comp (continuous_const.mul continuous_id)).continuousOn)
      (fun t ht ↦ ?_) (fun t ht ↦ ?_)
    · have hts : t ∈ Icc a b := interior_subset ht
      have hpos : 0 < t := by linarith [hts.1]
      exact (((hj_c.contDiffAt (isOpen_Ioi.mem_nhds hpos)).differentiableAt one_ne_zero).mul
        (Real.differentiable_exp.comp
          ((differentiable_const (-A)).mul differentiable_id) t)).differentiableWithinAt
    · have hts : t ∈ Icc a b := interior_subset ht
      have hjd : HasDerivAt j (deriv j t) t :=
        ((hj_c.contDiffAt (isOpen_Ioi.mem_nhds (show 0 < t by linarith [hts.1]))).differentiableAt
          one_ne_zero).hasDerivAt
      have hed : HasDerivAt (fun s ↦ Real.exp (-A * s)) (-A * Real.exp (-A * t)) t := by
        have hlin : HasDerivAt (fun s : ℝ ↦ -A * s) (-A) t := by
          simpa using (hasDerivAt_id t).const_mul (-A)
        simpa [mul_comm] using hlin.exp
      rw [(hjd.fun_mul hed).deriv]
      have hle : deriv j t ≤ A * j t := (le_abs_self _).trans (hlog t (by linarith [hts.1]))
      have hexp : 0 < Real.exp (-A * t) := Real.exp_pos _
      nlinarith
  have hstep := hanti ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hab
  have hmul := mul_le_mul_of_nonneg_right hstep (Real.exp_pos (A * b)).le
  have h1 : j b * Real.exp (-A * b) * Real.exp (A * b) = j b := by
    rw [mul_assoc, ← Real.exp_add]; simp
  have h2 : j a * Real.exp (-A * a) * Real.exp (A * b) = j a * Real.exp (A * (b - a)) := by
    rw [mul_assoc, ← Real.exp_add]; congr 2; ring
  linarith

/-- Bounded inverse-square integral plus `|j'| ≤ A j` on `[1, ∞)` forces `j(r) → ∞`. -/
theorem tendsto_atTop_of_integral_inv_sq_bdd {j : ℝ → ℝ} {C A : ℝ}
    (hA : 0 ≤ A) (hj_c : ContDiffOn ℝ 1 j (Ioi 0))
    (hj_pos : ∀ r > 0, 0 < j r)
    (hint : ∀ R : ℝ, 1 ≤ R → ∫ r in (1 : ℝ)..R, (j r ^ 2)⁻¹ ≤ C)
    (hlog : ∀ r : ℝ, 1 ≤ r → |deriv j r| ≤ A * j r) :
    Tendsto j atTop atTop := by
  rw [tendsto_atTop_atTop]
  by_contra hnot
  push Not at hnot
  obtain ⟨M₀, hM₀⟩ := hnot
  let M : ℝ := max M₀ 1
  have hMpos : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
  have hex : ∀ R : ℝ, ∃ r ≥ R, j r ≤ M := fun R ↦ by
    obtain ⟨r, hr, hjr⟩ := hM₀ R
    exact ⟨r, hr, hjr.le.trans (le_max_left _ _)⟩
  let seq : ℕ → ℝ := Nat.rec (Classical.choose (hex 1))
    fun _ prev ↦ Classical.choose (hex (prev + 1))
  have hseq_ge : ∀ n, 1 ≤ seq n ∧ j (seq n) ≤ M := by
    intro n
    induction n with
    | zero => exact ⟨(Classical.choose_spec (hex 1)).1, (Classical.choose_spec (hex 1)).2⟩
    | succ k ih =>
      have hs := Classical.choose_spec (hex (seq k + 1))
      exact ⟨by linarith [ih.1, hs.1], hs.2⟩
  have hseq_step : ∀ n, seq n + 1 ≤ seq (n + 1) := fun n ↦
    (Classical.choose_spec (hex (seq n + 1))).1
  have hcont_inv : ∀ a b : ℝ, 1 ≤ a → a ≤ b →
      IntervalIntegrable (fun r ↦ (j r ^ 2)⁻¹) volume a b := by
    intro a b ha hab
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le hab]
    refine ((hj_c.continuousOn.mono fun r (hr : r ∈ Icc a b) ↦
      show 0 < r by linarith [hr.1]).pow 2).inv₀ fun r (hr : r ∈ Icc a b) ↦
      pow_ne_zero 2 (hj_pos r (by linarith [hr.1])).ne'
  have hpiece : ∀ n, ((M * Real.exp A) ^ 2)⁻¹ ≤ ∫ r in seq n..(seq n + 1), (j r ^ 2)⁻¹ := by
    intro n
    have hbound : ∀ r ∈ Icc (seq n) (seq n + 1), ((M * Real.exp A) ^ 2)⁻¹ ≤ (j r ^ 2)⁻¹ := by
      intro r hr
      have hjr : j r ≤ M * Real.exp A := calc
        j r ≤ j (seq n) * Real.exp (A * (r - seq n)) :=
          exp_growth_of_abs_deriv_le hj_c hlog (hseq_ge n).1 hr.1
        _ ≤ M * Real.exp (A * 1) := mul_le_mul (hseq_ge n).2
            (Real.exp_le_exp.mpr (by nlinarith [hr.2])) (Real.exp_pos _).le hMpos.le
        _ = M * Real.exp A := by rw [mul_one]
      have hpos_r : 0 < j r := hj_pos r (by linarith [hr.1, (hseq_ge n).1])
      exact (inv_le_inv₀ (by positivity) (pow_pos hpos_r 2)).mpr
        (sq_le_sq' (by linarith [Real.exp_pos A]) hjr)
    calc
      ((M * Real.exp A) ^ 2)⁻¹ = ∫ _ in seq n..(seq n + 1), ((M * Real.exp A) ^ 2)⁻¹ := by simp
      _ ≤ ∫ r in seq n..(seq n + 1), (j r ^ 2)⁻¹ :=
        intervalIntegral.integral_mono_on (by linarith) intervalIntegrable_const
          (hcont_inv _ _ (hseq_ge n).1 (by linarith)) hbound
  have hsum_le : ∀ N : ℕ,
      (N : ℝ) * ((M * Real.exp A) ^ 2)⁻¹ ≤ ∫ r in (1 : ℝ)..seq N, (j r ^ 2)⁻¹ := by
    intro N
    induction N with
    | zero =>
      simp only [Nat.cast_zero, zero_mul]
      exact intervalIntegral.integral_nonneg (hseq_ge 0).1 fun r _ ↦ by positivity
    | succ k ih =>
      have hsplit1 := (intervalIntegral.integral_add_adjacent_intervals
        (hcont_inv 1 (seq k) le_rfl (hseq_ge k).1)
        (hcont_inv (seq k) (seq k + 1) (hseq_ge k).1 (by linarith))).symm
      have hsplit2 := (intervalIntegral.integral_add_adjacent_intervals
        (hcont_inv 1 (seq k + 1) le_rfl (by linarith [(hseq_ge k).1]))
        (hcont_inv (seq k + 1) (seq (k + 1)) (by linarith [(hseq_ge k).1]) (hseq_step k))).symm
      have htail : 0 ≤ ∫ r in (seq k + 1)..seq (k + 1), (j r ^ 2)⁻¹ :=
        intervalIntegral.integral_nonneg (hseq_step k) fun r _ ↦ by positivity
      push_cast
      linarith [hpiece k]
  obtain ⟨N, hN⟩ := exists_nat_gt (C * (M * Real.exp A) ^ 2)
  have hgt : C < (N : ℝ) * ((M * Real.exp A) ^ 2)⁻¹ := by
    rw [← div_eq_mul_inv, lt_div_iff₀ (by positivity)]
    exact hN
  linarith [hsum_le N, hint (seq N) (hseq_ge N).1]

/-! ### Compact infimum, angle lifting, and periodic arc integrals -/

/-- Infimum of a jointly continuous function over a nonempty compact interval is continuous. -/
theorem continuous_sInf_Icc {f : ℝ × ℝ → ℝ} (hf : Continuous f) {a b : ℝ} (hab : a ≤ b) :
    Continuous fun φ : ℝ ↦ sInf ((fun r ↦ f (r, φ)) '' Icc a b) := by
  let g (φ : ℝ) : ℝ := sInf ((fun r ↦ f (r, φ)) '' Icc a b)
  have hne : (Icc a b).Nonempty := nonempty_Icc.mpr hab
  have hmin (φ : ℝ) : ∃ r₀ ∈ Icc a b, f (r₀, φ) = g φ ∧ ∀ r ∈ Icc a b, g φ ≤ f (r, φ) := by
    obtain ⟨r₀, hr₀, hmin⟩ := (isCompact_Icc (a := a) (b := b)).exists_isMinOn hne
      (hf.comp (continuous_id.prodMk continuous_const)).continuousOn
    have hbdd : BddBelow ((fun r ↦ f (r, φ)) '' Icc a b) :=
      ⟨f (r₀, φ), by rintro _ ⟨r, hr, rfl⟩; exact hmin hr⟩
    have hge : g φ ≤ f (r₀, φ) := csInf_le hbdd ⟨r₀, hr₀, rfl⟩
    have hle : f (r₀, φ) ≤ g φ :=
      le_csInf (hne.image _) (by rintro _ ⟨r, hr, rfl⟩; exact hmin hr)
    exact ⟨r₀, hr₀, le_antisymm hle hge, fun r hr ↦ (le_antisymm hle hge) ▸ hmin hr⟩
  rw [continuous_iff_continuousAt]
  intro φ₀
  rw [Metric.continuousAt_iff]
  intro ε hε
  have hK : IsCompact (Icc a b ×ˢ Icc (φ₀ - 1) (φ₀ + 1)) := isCompact_Icc.prod isCompact_Icc
  have hunif := hK.uniformContinuousOn_of_continuous hf.continuousOn
  rw [Metric.uniformContinuousOn_iff] at hunif
  obtain ⟨δ, hδ, hstep⟩ := hunif ε hε
  refine ⟨min δ 1, lt_min hδ zero_lt_one, fun φ hφ ↦ ?_⟩
  have hφ1 : |φ - φ₀| < 1 := by
    simpa only [Real.dist_eq] using hφ.trans_le (min_le_right _ _)
  have hφδ : dist φ φ₀ < δ := hφ.trans_le (min_le_left _ _)
  have hclose : ∀ r ∈ Icc a b, |f (r, φ) - f (r, φ₀)| < ε := fun r hr ↦ by
    have hm1 : (r, φ) ∈ Icc a b ×ˢ Icc (φ₀ - 1) (φ₀ + 1) :=
      ⟨hr, by linarith [(abs_lt.mp hφ1).1], by linarith [(abs_lt.mp hφ1).2]⟩
    have hm0 : (r, φ₀) ∈ Icc a b ×ˢ Icc (φ₀ - 1) (φ₀ + 1) := ⟨hr, by linarith, by linarith⟩
    have hdist : dist (r, φ) (r, φ₀) < δ := by
      rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg]; exact hφδ
    simpa only [Real.dist_eq] using hstep (r, φ) hm1 (r, φ₀) hm0 hdist
  obtain ⟨r₀, hr₀, heq₀, hle₀⟩ := hmin φ₀
  obtain ⟨r₁, hr₁, heq₁, hle₁⟩ := hmin φ
  rw [Real.dist_eq, abs_lt]
  exact ⟨by linarith [hle₀ r₁ hr₁, (abs_lt.mp (hclose r₁ hr₁)).1],
    by linarith [hle₁ r₀ hr₀, (abs_lt.mp (hclose r₀ hr₀)).2]⟩

/-- Smooth angular lifting of a `C^1` nonvanishing complex curve on `[0, 1]`. -/
theorem exists_angle_lift_of_contDiff {z : ℝ → ℂ} (hz : ContDiff ℝ 1 z)
    (h0 : ∀ t ∈ Icc (0 : ℝ) 1, z t ≠ 0) :
    ∃ (r θ : ℝ → ℝ),
      (∀ t ∈ Icc (0 : ℝ) 1, r t = ‖z t‖ ∧ z t = (r t : ℂ) * circleMap 0 1 (θ t)) ∧
      ContinuousOn r (Icc 0 1) ∧ ContinuousOn θ (Icc 0 1) ∧
      ContinuousOn (deriv θ) (Icc 0 1) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt r (deriv r t) t ∧ HasDerivAt θ (deriv θ t) t := by
  have hopen : IsOpen {t : ℝ | z t ≠ 0} := isOpen_ne.preimage hz.continuous
  obtain ⟨δ, hδ, hsub⟩ := isCompact_Icc.exists_thickening_subset_open hopen (fun t ht ↦ h0 t ht)
  let U : Set ℝ := Ioo (-δ) (1 + δ)
  have hU_open : IsOpen U := isOpen_Ioo
  have hIcc_U : Icc (0 : ℝ) 1 ⊆ U := fun t ht ↦ ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hU_nz : ∀ t ∈ U, z t ≠ 0 := by
    intro t ht
    refine hsub (Metric.mem_thickening_iff.mpr ?_)
    by_cases h1 : t < 0
    · exact ⟨0, ⟨le_rfl, zero_le_one⟩,
        by rw [Real.dist_eq, sub_zero, abs_of_neg h1]; linarith [ht.1]⟩
    · by_cases h2 : 1 < t
      · exact ⟨1, ⟨zero_le_one, le_rfl⟩,
          by rw [Real.dist_eq, abs_of_pos (sub_pos.mpr h2)]; linarith [ht.2]⟩
      · exact ⟨t, ⟨not_lt.mp h1, not_lt.mp h2⟩, by simpa using hδ⟩
  let f (s : ℝ) : ℂ := deriv z s / z s
  have hf_cont : ContinuousOn f U :=
    (hz.continuous_deriv le_rfl).continuousOn.div hz.continuous.continuousOn hU_nz
  let w (t : ℝ) : ℂ := ∫ s in (0 : ℝ)..t, f s
  have hw_d (t : ℝ) (ht : t ∈ U) : HasDerivAt w (f t) t := by
    have h0U : (0 : ℝ) ∈ U := ⟨by linarith, by linarith⟩
    have hint : IntervalIntegrable f volume 0 t :=
      (hf_cont.mono (ordConnected_Ioo.uIcc_subset h0U ht)).intervalIntegrable
    exact intervalIntegral.integral_hasDerivAt_right hint
      (hf_cont.stronglyMeasurableAtFilter hU_open t ht)
      (hf_cont.continuousAt (hU_open.mem_nhds ht))
  let q (t : ℝ) : ℂ := z t * Complex.exp (-w t)
  have hq_d (t : ℝ) (ht : t ∈ U) : HasDerivAt q 0 t := by
    have hzd : HasDerivAt z (deriv z t) t := (hz.differentiable one_ne_zero t).hasDerivAt
    have hed : HasDerivAt (fun s ↦ Complex.exp (-w s)) (Complex.exp (-w t) * (-f t)) t :=
      (hw_d t ht).neg.cexp
    refine (hzd.mul hed).congr_deriv ?_
    have hzt : z t ≠ 0 := hU_nz t ht
    dsimp only [f]; field_simp; ring
  have hq_eq : ∀ t ∈ U, q t = z 0 := fun t ht ↦ by
    have h0U : (0 : ℝ) ∈ Ioo (-δ) (1 + δ) := ⟨by linarith, by linarith⟩
    have hc := (convex_Ioo (-δ) (1 + δ)).is_const_of_fderivWithin_eq_zero
      (fun s hs ↦ (hq_d s hs).differentiableAt.differentiableWithinAt)
      (fun s hs ↦ by
        rw [fderivWithin_of_isOpen hU_open hs, (hq_d s hs).hasFDerivAt.fderiv]; ext; simp)
      ht h0U
    simpa [q, w] using hc
  let r (t : ℝ) : ℝ := ‖z 0‖ * Real.exp (w t).re
  let θ (t : ℝ) : ℝ := Complex.arg (z 0) + (w t).im
  have hr_d (t : ℝ) (ht : t ∈ U) : HasDerivAt r (r t * (f t).re) t := by
    have hre : HasDerivAt (fun s ↦ (w s).re) (f t).re t :=
      Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (hw_d t ht)
    refine (hre.exp.const_mul ‖z 0‖).congr_deriv ?_
    dsimp only [r]; ring
  have hθ_d (t : ℝ) (ht : t ∈ U) : HasDerivAt θ (f t).im t :=
    (Complex.imCLM.hasFDerivAt.comp_hasDerivAt t (hw_d t ht)).const_add (Complex.arg (z 0))
  have hpolar : ∀ t ∈ Icc (0 : ℝ) 1, r t = ‖z t‖ ∧ z t = (r t : ℂ) * circleMap 0 1 (θ t) := by
    intro t ht
    have hzt : z t = z 0 * Complex.exp (w t) := by
      have hmul := congrArg (· * Complex.exp (w t)) (hq_eq t (hIcc_U ht))
      simpa [q, mul_assoc, ← Complex.exp_add] using hmul
    have hz0 : z 0 = (‖z 0‖ : ℂ) * Complex.exp (↑(Complex.arg (z 0)) * Complex.I) :=
      (Complex.norm_mul_exp_arg_mul_I (z 0)).symm
    have hsplit : Complex.exp (w t) =
        (Real.exp (w t).re : ℂ) * Complex.exp (↑(w t).im * Complex.I) := by
      calc
        Complex.exp (w t) = Complex.exp (↑(w t).re + ↑(w t).im * Complex.I) := by
          rw [Complex.re_add_im]
        _ = Complex.exp ↑(w t).re * Complex.exp (↑(w t).im * Complex.I) := Complex.exp_add _ _
        _ = (Real.exp (w t).re : ℂ) * Complex.exp (↑(w t).im * Complex.I) := by
          rw [Complex.ofReal_exp]
    have hexp : z t = (r t : ℂ) * circleMap 0 1 (θ t) := by
      rw [hzt, hz0, hsplit, circleMap_zero, Complex.ofReal_one, one_mul]
      push_cast [r, θ]
      rw [add_mul, Complex.exp_add]; ring
    have hnorm : ‖z t‖ = r t := by
      rw [hexp, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity : 0 ≤ r t),
        norm_circleMap_zero, abs_one, mul_one]
    exact ⟨hnorm.symm, hexp⟩
  refine ⟨r, θ, hpolar,
    fun t ht ↦ (hr_d t (hIcc_U ht)).continuousAt.continuousWithinAt,
    fun t ht ↦ (hθ_d t (hIcc_U ht)).continuousAt.continuousWithinAt, ?_, ?_⟩
  · refine (Complex.continuous_im.comp_continuousOn (hf_cont.mono hIcc_U)).congr fun t ht ↦
      (hθ_d t (hIcc_U ht)).deriv
  · intro t ht
    exact ⟨(hr_d t (hIcc_U ht)).deriv ▸ hr_d t (hIcc_U ht),
      (hθ_d t (hIcc_U ht)).deriv ▸ hθ_d t (hIcc_U ht)⟩

/-- Periodic arc-integral lower bound for a continuous nonnegative `2π`-periodic weight. -/
theorem arc_integral_lower_bound {g θ : ℝ → ℝ} {α₁ α₂ : ℝ}
    (hg_c : Continuous g) (hg_p : Periodic g (2 * π)) (hg_nn : ∀ φ, 0 ≤ g φ)
    (hθ_c : ContinuousOn θ (Icc 0 1)) (hθ'_c : ContinuousOn (deriv θ) (Icc 0 1))
    (hθ_d : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt θ (deriv θ t) t)
    (hα₁₂ : α₁ < α₂) (hα₂₁ : α₂ < α₁ + 2 * π)
    (he0 : circleMap 0 1 (θ 0) = circleMap 0 1 α₁)
    (he1 : circleMap 0 1 (θ 1) = circleMap 0 1 α₂) :
    min (∫ φ in α₁..α₂, g φ) (∫ φ in α₂..(α₁ + 2 * π), g φ) ≤
      ∫ t in (0 : ℝ)..1, g (θ t) * |deriv θ t| := by
  let G (φ : ℝ) : ℝ := ∫ s in (0 : ℝ)..φ, g s
  have hG_d (φ : ℝ) : HasDerivAt G (g φ) φ :=
    intervalIntegral.integral_hasDerivAt_right (hg_c.intervalIntegrable 0 φ)
      (hg_c.stronglyMeasurableAtFilter volume (𝓝 φ)) hg_c.continuousAt
  have hcomp_d (t : ℝ) (ht : t ∈ uIcc (0 : ℝ) 1) :
      HasDerivAt (G ∘ θ) (g (θ t) * deriv θ t) t := by
    rw [uIcc_of_le zero_le_one] at ht
    exact (hG_d (θ t)).comp t (hθ_d t ht)
  have hint_comp : IntervalIntegrable (fun t ↦ g (θ t) * deriv θ t) volume 0 1 := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le zero_le_one]
    exact (hg_c.comp_continuousOn hθ_c).mul hθ'_c
  have hftc : ∫ t in (0 : ℝ)..1, g (θ t) * deriv θ t = ∫ φ in θ 0..θ 1, g φ := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hcomp_d hint_comp]
    exact intervalIntegral.integral_interval_sub_left (hg_c.intervalIntegrable 0 (θ 1))
      (hg_c.intervalIntegrable 0 (θ 0))
  have habs_le : |∫ φ in θ 0..θ 1, g φ| ≤ ∫ t in (0 : ℝ)..1, g (θ t) * |deriv θ t| := by
    rw [← hftc]
    refine (intervalIntegral.abs_integral_le_integral_abs zero_le_one).trans_eq ?_
    exact intervalIntegral.integral_congr fun t _ ↦ by
      rw [abs_mul, abs_of_nonneg (hg_nn (θ t))]
  have hmod : ∀ a b : ℝ, circleMap 0 1 a = circleMap 0 1 b → ∃ k : ℤ, a = b + k * (2 * π) := by
    intro a b hab
    rw [circleMap_zero, circleMap_zero, Complex.ofReal_one, one_mul, one_mul,
      Complex.exp_eq_exp_iff_exists_int] at hab
    obtain ⟨k, hk⟩ := hab
    refine ⟨k, ?_⟩
    have hsub : ((a : ℂ) - b - (k : ℂ) * (2 * π : ℂ)) * Complex.I = 0 := by linear_combination hk
    have hzero : (a : ℂ) - b - (k : ℂ) * (2 * π : ℂ) = 0 :=
      (mul_eq_zero.mp hsub).resolve_right Complex.I_ne_zero
    have hre := congrArg Complex.re hzero
    simp at hre; linarith
  obtain ⟨k, hk⟩ := hmod (θ 0) α₁ he0
  obtain ⟨l, hl⟩ := hmod (θ 1) α₂ he1
  have hper_shift (m : ℤ) (u v : ℝ) :
      ∫ φ in (u + m * (2 * π))..(v + m * (2 * π)), g φ = ∫ φ in u..v, g φ := by
    rw [← intervalIntegral.integral_comp_add_right (fun x ↦ g x) (m * (2 * π))]
    exact intervalIntegral.integral_congr fun φ _ ↦ by simpa [mul_comm] using hg_p.int_mul m φ
  by_cases hkl : k ≤ l
  · refine (min_le_left _ _).trans (le_trans ?_ habs_le)
    have hshift : θ 0 + (α₂ - α₁) ≤ θ 1 := by
      have : (k : ℝ) ≤ l := Int.cast_le.mpr hkl
      nlinarith [Real.pi_pos]
    calc
      ∫ φ in α₁..α₂, g φ = ∫ φ in (α₁ + k * (2 * π))..(α₂ + k * (2 * π)), g φ :=
        (hper_shift k α₁ α₂).symm
      _ = ∫ φ in θ 0..(θ 0 + (α₂ - α₁)), g φ := by congr 1 <;> linarith
      _ ≤ ∫ φ in θ 0..θ 1, g φ := by
        rw [← intervalIntegral.integral_add_adjacent_intervals
          (hg_c.intervalIntegrable (θ 0) (θ 0 + (α₂ - α₁)))
          (hg_c.intervalIntegrable (θ 0 + (α₂ - α₁)) (θ 1))]
        exact le_add_of_nonneg_right (intervalIntegral.integral_nonneg hshift fun φ _ ↦ hg_nn φ)
      _ ≤ |∫ φ in θ 0..θ 1, g φ| := le_abs_self _
  · refine (min_le_right _ _).trans (le_trans ?_ habs_le)
    have hlk : (l : ℝ) + 1 ≤ k := by exact_mod_cast Int.add_one_le_iff.mpr (not_le.mp hkl)
    have hshift : θ 1 + (α₁ + 2 * π - α₂) ≤ θ 0 := by nlinarith [Real.pi_pos]
    calc
      ∫ φ in α₂..(α₁ + 2 * π), g φ =
          ∫ φ in (α₂ + l * (2 * π))..((α₁ + 2 * π) + l * (2 * π)), g φ :=
        (hper_shift l α₂ (α₁ + 2 * π)).symm
      _ = ∫ φ in θ 1..(θ 1 + (α₁ + 2 * π - α₂)), g φ := by congr 1 <;> linarith
      _ ≤ ∫ φ in θ 1..θ 0, g φ := by
        rw [← intervalIntegral.integral_add_adjacent_intervals
          (hg_c.intervalIntegrable (θ 1) (θ 1 + (α₁ + 2 * π - α₂)))
          (hg_c.intervalIntegrable (θ 1 + (α₁ + 2 * π - α₂)) (θ 0))]
        exact le_add_of_nonneg_right (intervalIntegral.integral_nonneg hshift fun φ _ ↦ hg_nn φ)
      _ = -(∫ φ in θ 0..θ 1, g φ) := intervalIntegral.integral_symm (θ 0) (θ 1)
      _ ≤ |∫ φ in θ 0..θ 1, g φ| := neg_le_abs _

/-- Distinct unit complex numbers have ordered angle representatives `α₁ < α₂ < α₁ + 2π`. -/
theorem exists_unit_circle_angles {z₁ z₂ : ℂ} (h1 : ‖z₁‖ = 1) (h2 : ‖z₂‖ = 1)
    (hne : z₁ ≠ z₂) :
    ∃ α₁ α₂ : ℝ, α₁ < α₂ ∧ α₂ < α₁ + 2 * π ∧
      circleMap 0 1 α₁ = z₁ ∧ circleMap 0 1 α₂ = z₂ := by
  let a₁ := Complex.arg z₁
  let a₂ := Complex.arg z₂
  have hc1 : circleMap 0 1 a₁ = z₁ := by
    rw [circleMap_zero, Complex.ofReal_one, one_mul]
    simpa [h1] using Complex.norm_mul_exp_arg_mul_I z₁
  have hc2 : circleMap 0 1 a₂ = z₂ := by
    rw [circleMap_zero, Complex.ofReal_one, one_mul]
    simpa [h2] using Complex.norm_mul_exp_arg_mul_I z₂
  have ha_ne : a₁ ≠ a₂ := fun h ↦ hne (hc1.symm.trans ((congrArg (circleMap 0 1) h).trans hc2))
  have hb1 := Complex.neg_pi_lt_arg z₁
  have hu1 := Complex.arg_le_pi z₁
  have hb2 := Complex.neg_pi_lt_arg z₂
  have hu2 := Complex.arg_le_pi z₂
  rcases lt_or_gt_of_ne ha_ne with hlt | hgt
  · exact ⟨a₁, a₂, hlt, by linarith, hc1, hc2⟩
  · refine ⟨a₁, a₂ + 2 * π, by linarith, by linarith, hc1, ?_⟩
    rw [periodic_circleMap 0 1 a₂, hc2]

end GrassmannianYangyang.Provider.IntersectingLinesAnalysis
