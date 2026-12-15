module
public import Grassmannian.Analysis.Fourier.TestConvergence
public import Grassmannian.Analysis.Fourier.Tests.Transport
import Grassmannian.Analysis.Fourier.Generator
import Grassmannian.Analysis.Fourier.AngularTests
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.ContDiff.Bounds
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# Angular Fourier expansion in the topology of test functions

The integral and chart lemmas up to projection_vertical are adapted from
Yangyang Li's Szegő projection proof at 49ca464f. Two integrations by parts
on the fibre give a summable majorant for each chart derivative. Uniform
convergence on compact subsets identifies all the limiting derivatives.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Finset
open scoped ContDiff Manifold Topology Interval

namespace Grassmannian

open Grassmannian Surface Real Bundle
open scoped ComplexConjugate RealInnerProductSpace

/-- All angular-chart derivatives can be taken under an integral over a compact interval. -/
private theorem iteratedFDeriv_intervalIntegral
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
    {a b : ℝ} {U : Set E} (hU : IsOpen U) {F : E → ℝ → G}
    (hcont : ∀ j : ℕ, ContinuousOn (fun p : E × ℝ ↦ iteratedFDeriv ℝ j (F · p.2) p.1)
      (U ×ˢ [[a, b]]))
    (hsm : ∀ t ∈ [[a, b]], ∀ x ∈ U, ContDiffAt ℝ ∞ (F · t) x)
    (j : ℕ) {x : E} (hx : x ∈ U) :
    iteratedFDeriv ℝ j (fun y ↦ ∫ t in a..b, F y t) x =
      ∫ t in a..b, iteratedFDeriv ℝ j (F · t) x := by
  induction j generalizing x with
  | zero =>
    simp only [iteratedFDeriv_zero_eq_comp, Function.comp_apply]
    exact ((continuousMultilinearCurryFin0 ℝ E G).symm.toLinearIsometry.intervalIntegral_comp_comm
      (F x)).symm
  | succ j ih =>
    let L : (E [×(j + 1)]→L[ℝ] G) ≃ₗᵢ[ℝ] (E →L[ℝ] E [×j]→L[ℝ] G) :=
      continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (j + 1) ↦ E) G
    have he : iteratedFDeriv ℝ j (fun y ↦ ∫ t in a..b, F y t) =ᶠ[𝓝 x]
        fun y ↦ ∫ t in a..b, iteratedFDeriv ℝ j (F · t) y := by
      filter_upwards [hU.eventually_mem hx] with y hy
      exact ih hy
    have hd := intervalIntegral.hasFDerivAt_integral_of_continuousOn_fderiv (μ := volume)
      (f := fun x t ↦ iteratedFDeriv ℝ j (F · t) x)
      (hU.mem_nhds hx) (hcont j)
      (fun t ht y hy ↦ by
        have hs := (hsm t ht y hy).iteratedFDeriv_right (i := j) (m := ∞) (by simp)
        exact (hs.differentiableAt (by simp)).differentiableWithinAt)
      (by
        simp only [fderiv_iteratedFDeriv, Function.comp_apply]
        exact L.continuous.comp_continuousOn (hcont (j + 1)))
    rw [iteratedFDeriv_succ_eq_comp_left, Function.comp_apply, he.fderiv_eq, hd.fderiv]
    simp only [fderiv_iteratedFDeriv, Function.comp_apply]
    change L.symm (∫ t in a..b, L (iteratedFDeriv ℝ (j + 1) (F · t) x)) = _
    have hL := LinearIsometry.intervalIntegral_comp_comm (𝕜 := ℝ)
      (E := E [×(j + 1)]→L[ℝ] G) (F := E →L[ℝ] E [×j]→L[ℝ] G)
      (a := a) (b := b) (μ := volume) L.toLinearIsometry
      (fun t ↦ iteratedFDeriv ℝ (j + 1) (F · t) x)
    simpa only [LinearIsometryEquiv.coe_toLinearIsometry, LinearIsometryEquiv.symm_apply_apply]
      using congrArg L.symm hL

section Angular

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "S" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

theorem chart_contDiffAt {f : S → ℂ} (hf : SmoothTest o f)
    (c : AngularFrame o ∞) {x : ℰ} (hx : x ∈ c.target ι) :
    ContDiffAt ℝ ∞ (f ∘ (c.chart ι).symm) x := by
  simpa only [(c.chart ι).right_inv hx] using hf _ c ((c.chart ι).map_target hx)

theorem rotate_chart_jet (f : S → ℂ) (c : AngularFrame o ∞) (j : ℕ)
    {x : ℰ} {t s : ℝ} (hx : x ∈ c.target ι)
    (hy : x + t • ι (0, 1) ∈ (c.shift s).target ι) :
    iteratedFDeriv ℝ j (fun y ↦ f (rotate o t ((c.chart ι).symm y))) x =
      iteratedFDeriv ℝ j (f ∘ ((c.shift s).chart ι).symm) (x + t • ι (0, 1)) := by
  have he : (fun y ↦ f (rotate o t ((c.chart ι).symm y))) =ᶠ[𝓝 x]
      fun y ↦ f (((c.shift s).chart ι).symm (y + t • ι (0, 1))) := by
    have hp : Continuous (fun y : ℰ ↦ y + t • ι (0, 1)) := by fun_prop
    filter_upwards [(c.open_target ι).eventually_mem hx,
      hp.continuousAt.eventually (((c.shift s).open_target ι).mem_nhds hy)] with y h₁ h₂
    have ht := c.turn_in_branch ι (s := s) ((c.chart ι).map_target h₁)
      (by rwa [(c.chart ι).right_inv h₁])
    rw [(c.chart ι).right_inv h₁] at ht
    exact congrArg f ht
  rw [(he.iteratedFDeriv (𝕜 := ℝ) j).eq_of_nhds]
  exact iteratedFDeriv_comp_add_right (f := f ∘ ((c.shift s).chart ι).symm) j (t • ι (0, 1)) x

private theorem rotated_jet_continuousAt {f : S → ℂ} (hf : SmoothTest o f)
    (c : AngularFrame o ∞) (j : ℕ) {p : ℰ × ℝ} (hp : p.1 ∈ c.target ι) :
    ContinuousAt (fun q : ℰ × ℝ ↦
      iteratedFDeriv ℝ j (fun y ↦ f (rotate o q.2 ((c.chart ι).symm y))) q.1) p := by
  let A := fun q : ℰ × ℝ ↦ q.1 + q.2 • ι (0, 1)
  have hA : Continuous A := by unfold A; fun_prop
  have hm : A p ∈ (c.shift p.2).target ι := c.shift_mem ι _ hp
  have hc := ((chart_contDiffAt hf (c.shift p.2) hm).iteratedFDeriv_right
    (i := j) (m := 0) (by simp)).continuousAt
  apply (hc.comp (f := A) hA.continuousAt).congr
  filter_upwards [continuous_fst.continuousAt.eventually ((c.open_target ι).mem_nhds hp),
    hA.continuousAt.eventually (((c.shift p.2).open_target ι).mem_nhds hm)] with q hq hq'
  exact (rotate_chart_jet f c j hq hq').symm

omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private theorem projection_interval (f : S → ℂ) (k : ℤ) (z : S) :
    dualMode o k f z = (2 * π)⁻¹ •
      ∫ t in (0 : ℝ)..(2 * π), AddCircle.fourier k (t : Θ) * f (rotate o t z) := by
  have hT : Fact ((0 : ℝ) < 2 * π) := ⟨by positivity⟩
  unfold dualMode
  rw [AddCircle.integral_haarAddCircle, ← AddCircle.integral_preimage (2 * π) 0, zero_add,
    intervalIntegral.integral_of_le hT.out.le]
  congr 1
  exact setIntegral_congr_fun measurableSet_Ioc fun t _ ↦ by rw [turn_coe]

theorem projection_chart_jet {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ)
    (c : AngularFrame o ∞) (j : ℕ) {y : ℰ} (hy : y ∈ c.target ι) :
    iteratedFDeriv ℝ j (dualMode o k f ∘ (c.chart ι).symm) y =
      ∫ t in (0 : ℝ)..(2 * π),
        ((((2 * π)⁻¹ : ℝ) : ℂ) * AddCircle.fourier k (t : Θ)) •
          iteratedFDeriv ℝ j (fun x ↦ f (rotate o t ((c.chart ι).symm x))) y := by
  let w (t : ℝ) := (((2 * π)⁻¹ : ℝ) : ℂ) * AddCircle.fourier k (t : Θ)
  have hw : Continuous w := continuous_const.mul
    ((AddCircle.fourier k).continuous.comp (AddCircle.continuous_mk' _))
  let F (x : ℰ) (t : ℝ) := w t • f (rotate o t ((c.chart ι).symm x))
  have he : dualMode o k f ∘ (c.chart ι).symm = fun x ↦ ∫ t in (0 : ℝ)..(2 * π), F x t := by
    funext x
    rw [Function.comp_apply, projection_interval, ← intervalIntegral.integral_smul]
    congr 1
    funext t
    simp only [F, w, smul_eq_mul, Complex.real_smul, mul_assoc]
  have hj (i : ℕ) {x : ℰ} (hx : x ∈ c.target ι) (t : ℝ) :
      iteratedFDeriv ℝ i (F · t) x = w t •
        iteratedFDeriv ℝ i (fun x ↦ f (rotate o t ((c.chart ι).symm x))) x :=
    iteratedFDeriv_const_smul_apply'
      ((chart_contDiffAt (hf.rotate t) c hx).of_le (by simp))
  rw [he, iteratedFDeriv_intervalIntegral (c.open_target ι) (F := F) ?_ ?_ j hy]
  · apply intervalIntegral.integral_congr
    exact fun t _ ↦ hj j hy t
  · intro i p hp
    refine (((hw.comp continuous_snd).continuousAt.smul
      (rotated_jet_continuousAt hf c i hp.1)).continuousWithinAt).congr ?_ ?_
    · intro q hq
      exact hj i hq.1 q.2
    · exact hj i hp.1 p.2
  · exact fun t _ x hx ↦ (chart_contDiffAt (hf.rotate t) c hx).const_smul (w t)

theorem projection_vertical {f : S → ℂ} (hf : SmoothTest o f) {k : ℤ} (hk : k ≠ 0)
    (z : S) : dualMode o k f z =
      (-(k : ℂ) * Complex.I)⁻¹ * dualMode o k (verticalDerivative o f) z := by
  have hT : (0 : ℝ) < 2 * π := by positivity
  have hrot (q : S → ℂ) :
      q (rotate o (2 * π) z) = q (rotate o 0 z) := by
    simp only [← turn_coe, AddCircle.coe_period, AddCircle.coe_zero]
  have hder (t : ℝ) : HasDerivAt (fun r ↦ f (rotate o r z))
      (verticalDerivative o f (rotate o t z)) t := by
    have h := (hf (rotate o t z)).hasDerivAt_rotate
    have he : (0 : ℝ) = id t - t := by simp
    have h' := h.scomp_of_eq t ((hasDerivAt_id t).sub_const t) he
    rw [one_smul] at h'
    convert h' using 1
    funext r
    rw [Function.comp_apply, id_eq, ← turn_coe o (r - t) (rotate o t z),
      ← turn_coe o t z, ← turn_add, ← AddCircle.coe_add, sub_add_cancel, turn_coe o r z]
  have hcon : Continuous (fun t ↦ verticalDerivative o f (rotate o t z)) :=
    hf.vertical.continuous.comp ((continuous_rotate o).comp (continuous_id.prodMk continuous_const))
  have he (q : S → ℂ) :
      AddCircle.fourierCoeffOn hT (fun t ↦ q (rotate o t z)) (-k) = dualMode o k q z := by
    rw [AddCircle.fourierCoeffOn_eq_integral, projection_interval, sub_zero, neg_neg, one_div]
    rfl
  have hb := AddCircle.fourierCoeffOn_of_hasDerivAt hT (neg_ne_zero.mpr hk)
    (fun t _ ↦ hder t) (hcon.intervalIntegrable 0 (2 * π))
  rw [he f, he (verticalDerivative o f), hrot f] at hb
  push_cast at hb
  have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  have hkc : (k : ℂ) ≠ 0 := by exact_mod_cast hk
  rw [hb]
  field_simp [hπ, hkc, Complex.I_ne_zero]
  ring

private theorem mode_jet_bound {f : S → ℂ} (hf : SmoothTest o f) (c : AngularFrame o ∞)
    (K : Set ℰ) (hK : IsCompact K) (hsub : K ⊆ c.target ι) (j : ℕ) :
    ∃ u : ℤ → ℝ, Summable u ∧ ∀ᶠ k : ℤ in cofinite, ∀ x ∈ K,
      ‖iteratedFDeriv ℝ j (dualMode o k f ∘ (c.chart ι).symm) x‖ ≤ u k := by
  let g := verticalDerivative o (verticalDerivative o f)
  have hg : SmoothTest o g := hf.vertical.vertical
  have hT : 0 < 2 * π := by positivity
  have hc : ContinuousOn (fun q : ℰ × ℝ ↦
      iteratedFDeriv ℝ j (fun y ↦ g (rotate o q.2 ((c.chart ι).symm y))) q.1)
      (K ×ˢ [[(0 : ℝ), 2 * π]]) :=
    fun _ h ↦ (rotated_jet_continuousAt hg c j (hsub h.1)).continuousWithinAt
  obtain ⟨C, hC⟩ := (hK.prod isCompact_uIcc).exists_bound_of_continuousOn hc
  refine ⟨fun k ↦ (‖(k : ℂ)‖ ^ 2)⁻¹ * C, Summable.mul_right C ?_, ?_⟩
  · rw [summable_int_iff_summable_nat_and_neg]
    simp only [Int.cast_natCast, Int.cast_neg, norm_neg, Complex.norm_natCast, and_self]
    exact Real.summable_nat_pow_inv.mpr (by decide : 1 < 2)
  filter_upwards [eventually_cofinite_ne (0 : ℤ)] with k hk x hx
  have hb : ‖iteratedFDeriv ℝ j (dualMode o k g ∘ (c.chart ι).symm) x‖ ≤ C := by
    rw [projection_chart_jet hg k c j (hsub hx)]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := (2 * π)⁻¹ * C)
      (fun t ht ↦ ?_)).trans ?_
    · rw [norm_smul, norm_mul, AddCircle.fourier_apply, Circle.norm_coe, mul_one,
        Complex.norm_real, Real.norm_of_nonneg (inv_nonneg.mpr hT.le)]
      exact mul_le_mul_of_nonneg_left (hC (x,t) ⟨hx, uIoc_subset_uIcc ht⟩)
        (inv_nonneg.mpr hT.le)
    · rw [sub_zero, abs_of_pos hT, mul_comm ((2 * π)⁻¹ * _), ← mul_assoc,
        mul_inv_cancel₀ hT.ne', one_mul]
  let a : ℂ := (-(k : ℂ) * Complex.I)⁻¹
  have he : dualMode o k f ∘ (c.chart ι).symm = fun y ↦
      (a * a) • (dualMode o k g ∘ (c.chart ι).symm) y := by
    funext y
    rw [Function.comp_apply, projection_vertical hf hk, projection_vertical hf.vertical hk,
      smul_eq_mul, mul_assoc]
    rfl
  rw [he, iteratedFDeriv_const_smul_apply'
    ((chart_contDiffAt (Grassmannian.smooth_dualMode hg k) c (hsub hx)).of_le (by simp)),
    norm_smul, ← sq, norm_pow]
  simp only [a, norm_inv, norm_mul, norm_neg, Complex.norm_I, mul_one, inv_pow]
  exact mul_le_mul_of_nonneg_left hb (by positivity)

private theorem mode_value_sum {f : S → ℂ} (hf : SmoothTest o f)
    (c : AngularFrame o ∞) {x : ℰ} (hx : x ∈ c.target ι) :
    HasSum (fun k : ℤ ↦ dualMode o k f ((c.chart ι).symm x)) (f ((c.chart ι).symm x)) := by
  let z := (c.chart ι).symm x
  let F : C(Θ, ℂ) := ⟨fun t ↦ f (turn o t z),
    hf.continuous.comp ((continuous_turn o).comp (continuous_id.prodMk continuous_const))⟩
  have he (k : ℤ) : AddCircle.fourierCoeff F (-k) = dualMode o k f z := by
    simp only [AddCircle.fourierCoeff, neg_neg, smul_eq_mul]
    rfl
  have hs : Summable (AddCircle.fourierCoeff F) := by
    apply (Equiv.neg ℤ).summable_iff.mp
    obtain ⟨u, hu, hb⟩ := mode_jet_bound hf c {x} isCompact_singleton (singleton_subset_iff.mpr hx) 0
    apply Summable.of_norm_bounded_eventually hu
    filter_upwards [hb] with k hk
    change ‖AddCircle.fourierCoeff F (-k)‖ ≤ _
    rw [he]
    simpa [z] using hk x (by simp)
  have h := (Equiv.neg ℤ).hasSum_iff.mpr (AddCircle.hasSum_fourier_series_apply_of_summable hs 0)
  simpa [Function.comp_def, he, AddCircle.fourier_eval_zero, show F 0 = f z by simp [F], z] using h

theorem smooth_fourier_tendsto {f : S → ℂ} (hf : SmoothTest o f) (c : AngularFrame o ∞)
    (K : Set ℰ) (hK : IsCompact K) (hsub : K ⊆ c.target ι) (j : ℕ) :
    TendstoUniformlyOn (fun s : Finset ℤ ↦ iteratedFDeriv ℝ j
      ((fun z ↦ ∑ k ∈ s, dualMode o k f z) ∘ (c.chart ι).symm))
      (iteratedFDeriv ℝ j (f ∘ (c.chart ι).symm)) atTop K := by
  let F (k : ℤ) := dualMode o k f ∘ (c.chart ι).symm
  let P (s : Finset ℤ) := fun x ↦ ∑ k ∈ s, F k x
  let G (i : ℕ) := fun x ↦ ∑' k, iteratedFDeriv ℝ i (F k) x
  have hF (k : ℤ) {x : ℰ} (hx : x ∈ c.target ι) : ContDiffAt ℝ ∞ (F k) x :=
    chart_contDiffAt (Grassmannian.smooth_dualMode hf k) c hx
  have hG (i : ℕ) (D : Set ℰ) (hd : IsCompact D) (hs : D ⊆ c.target ι) :
      TendstoUniformlyOn (fun s ↦ iteratedFDeriv ℝ i (P s)) (G i) atTop D := by
    obtain ⟨u, hu, hb⟩ := mode_jet_bound hf c D hd hs i
    apply (tendstoUniformlyOn_tsum_of_cofinite_eventually
      (f := fun k ↦ iteratedFDeriv ℝ i (F k)) hu hb).congr
    exact Eventually.of_forall fun s x hx ↦ (iteratedFDeriv_fun_sum_apply
      (f := F) (fun k _ ↦ (hF k (hs hx)).of_le (by simp))).symm
  apply (hG j K hK hsub).congr_right
  suffices EqOn (G j) (iteratedFDeriv ℝ j (f ∘ (c.chart ι).symm)) (c.target ι) from
    this.mono hsub
  induction j with
  | zero =>
    intro x hx
    apply tendsto_nhds_unique ((hG 0 {x} isCompact_singleton (singleton_subset_iff.mpr hx)).tendsto_at
      (mem_singleton x))
    simp only [iteratedFDeriv_zero_eq_comp, Function.comp_apply]
    exact (continuousMultilinearCurryFin0 ℝ ℰ ℂ).symm.continuous.continuousAt.tendsto.comp
      (mode_value_sum hf c hx)
  | succ j ih =>
    intro x hx
    obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp (c.open_target ι) x hx
    have hb := (Metric.closedBall_subset_ball (half_lt_self hr)).trans hs
    let L : (ℰ [×(j + 1)]→L[ℝ] ℂ) ≃ₗᵢ[ℝ] (ℰ →L[ℝ] ℰ [×j]→L[ℝ] ℂ) :=
      continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (j + 1) ↦ ℰ) ℂ
    have hL := L.isometry.uniformContinuous.comp_tendstoUniformlyOn
      ((hG (j+1) _ (isCompact_closedBall _ _) hb).mono Metric.ball_subset_closedBall)
    have hd := hasFDerivAt_of_tendstoUniformlyOn (𝕜 := ℝ)
      (f := fun s ↦ iteratedFDeriv ℝ j (P s)) (g := iteratedFDeriv ℝ j (f ∘ (c.chart ι).symm))
      Metric.isOpen_ball hL (fun s y hy ↦ ?_) (fun y hy ↦ ?_) (Metric.mem_ball_self (half_pos hr))
    · apply L.injective
      have hh := hd.fderiv
      rw [fderiv_iteratedFDeriv] at hh
      exact hh.symm
    · have hp : ContDiffAt ℝ ∞ (P s) y :=
        ContDiffAt.sum (f := F) (fun k _ ↦ hF k (hb (Metric.ball_subset_closedBall hy)))
      have h := ((hp.iteratedFDeriv_right (i := j) (m := ∞) (by simp)).differentiableAt
        (by simp)).hasFDerivAt
      rw [fderiv_iteratedFDeriv] at h
      exact h
    · rw [← ih (hb (Metric.ball_subset_closedBall hy))]
      exact (hG j _ (isCompact_closedBall _ _) hb).tendsto_at (Metric.ball_subset_closedBall hy)

/-- Fourier expansion under a distribution, with unconditional summation. -/
theorem hasSum_dualMode [CompactSpace M] {u : (S → ℂ) → ℂ}
    (hu : IsDistribution o u) {f : S → ℂ} (hf : SmoothTest o f) :
    HasSum (fun k : ℤ ↦ u (dualMode o k f)) (u f) :=
  hasSum_dualMode_of_jets hu hf (smooth_fourier_tendsto hf)

end Angular
end Grassmannian
