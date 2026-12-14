module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Frozen.Paper.TransportModes
import GrassmannianYangyang.Frozen.Paper.ExternalModeExpansion
import GrassmannianYangyang.Frozen.Paper.ExternalSmoothProjection
import GrassmannianYangyang.Frozen.Paper.ExternalLiouville
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Generator
import TauCeti.MeasureTheory.Integral.Bind
import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.AngularTests
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.ContDiff.Bounds
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.PSeries

/-!
# Positive Fourier part of a real invariant distribution

The angular charts give uniform estimates for the projected derivatives of
test-null sequences. Integration by parts twice provides a summable majorant.
The low modes then determine the two boundary transport equations.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Finset
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Interval
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution Surface Real Bundle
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

private theorem chart_contDiffAt {f : S → ℂ} (hf : SmoothTest o f)
    (c : AngularFrame o ∞) {x : ℰ} (hx : x ∈ c.target ι) :
    ContDiffAt ℝ ∞ (f ∘ (c.chart ι).symm) x := by
  simpa only [(c.chart ι).right_inv hx] using hf _ c ((c.chart ι).map_target hx)

private theorem rotate_chart_jet (f : S → ℂ) (c : AngularFrame o ∞) (j : ℕ)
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

/-- A compact part of an orbit cylinder uses finitely many translated angular branches. -/
private theorem rotated_jet_uniform {ψ : ℕ → S → ℂ} (hψ : TestNull o ψ)
    (c : AngularFrame o ∞) (j : ℕ) {K : Set (ℰ × ℝ)} (hK : IsCompact K)
    (hKU : K ⊆ c.target ι ×ˢ univ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ q ∈ K,
      ‖iteratedFDeriv ℝ j (fun y ↦ ψ n (rotate o q.2 ((c.chart ι).symm y))) q.1‖ < ε := by
  let A := fun q : ℰ × ℝ ↦ q.1 + q.2 • ι (0, 1)
  have hA : Continuous A := by unfold A; fun_prop
  refine hK.induction_on (p := fun K' ↦ ∀ᶠ n in atTop, ∀ q ∈ K',
    ‖iteratedFDeriv ℝ j (fun y ↦ ψ n (rotate o q.2 ((c.chart ι).symm y))) q.1‖ < ε) ?_ ?_ ?_ ?_
  · simp
  · intro s t hst ht
    exact ht.mono fun n hn q hq ↦ hn q (hst hq)
  · intro s t hs ht
    exact (hs.and ht).mono (fun n h q hq ↦ hq.elim (h.1 q) (h.2 q))
  · intro p hp
    have hp₁ := (hKU hp).1
    have hm : A p ∈ (c.shift p.2).target ι := c.shift_mem ι _ hp₁
    have hu : IsOpen (A ⁻¹' (c.shift p.2).target ι) :=
      ((c.shift p.2).open_target ι).preimage hA
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hu p hm
    have hsub' : Metric.closedBall p (r / 2) ⊆ A ⁻¹' (c.shift p.2).target ι :=
      (Metric.closedBall_subset_ball (half_lt_self hr)).trans hsub
    have hc := (isCompact_closedBall p (r / 2)).image hA
    have hs : A '' Metric.closedBall p (r / 2) ⊆ (c.shift p.2).target ι := by
      rintro _ ⟨q, hq, rfl⟩
      exact hsub' hq
    refine ⟨K ∩ Metric.ball p (r / 2),
      inter_mem_nhdsWithin K (Metric.ball_mem_nhds _ (half_pos hr)), ?_⟩
    have hsmall := Metric.tendstoUniformlyOn_iff.mp (hψ.2.2 _ _ hc hs j) ε hε
    filter_upwards [hsmall] with n hn q hq
    have hb := Metric.ball_subset_closedBall hq.2
    rw [rotate_chart_jet (ψ n) c j (hKU hq.1).1 (hsub' hb)]
    simpa [dist_zero_right, A] using hn (A q) ⟨q, hb, rfl⟩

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

private theorem projection_chart_jet {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ)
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

private theorem projection_testNull {ψ : ℕ → S → ℂ} (hψ : TestNull o ψ)
    (k : ℕ → ℤ) (hs : ∀ n, SmoothTest o (dualMode o (k n) (ψ n))) :
    TestNull o (fun n ↦ dualMode o (k n) (ψ n)) := by
  have hT : Fact ((0 : ℝ) < 2 * π) := ⟨by positivity⟩
  refine ⟨hs, Metric.tendstoUniformly_iff.mpr (fun ε hε ↦ ?_), fun c K hK hKt j ↦
    Metric.tendstoUniformlyOn_iff.mpr (fun ε hε ↦ ?_)⟩
  · filter_upwards [Metric.tendstoUniformly_iff.mp hψ.2.1 (ε / 2) (half_pos hε)] with n hn z
    rw [Pi.zero_apply, dist_zero_left]
    unfold dualMode
    refine (norm_integral_le_of_norm_le_const (μ := 𝕙) (C := ε / 2)
      (Eventually.of_forall fun t ↦ ?_)).trans_lt ?_
    · rw [norm_mul, AddCircle.fourier_apply, Circle.norm_coe, one_mul]
      simpa [dist_zero_right] using (hn (turn o t z)).le
    · simp [half_lt_self hε]
  · have hc : IsCompact (K ×ˢ [[(0 : ℝ), 2 * π]]) := hK.prod isCompact_uIcc
    have hcu : K ×ˢ [[(0 : ℝ), 2 * π]] ⊆ c.target ι ×ˢ univ :=
      prod_mono hKt (subset_univ _)
    filter_upwards [rotated_jet_uniform hψ c j hc hcu (half_pos hε)] with n hn y hy
    rw [Pi.zero_apply, dist_zero_left, projection_chart_jet (hψ.1 n) (k n) c j (hKt hy)]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := (2 * π)⁻¹ * (ε / 2))
      (fun t ht ↦ ?_)).trans_lt ?_
    · rw [norm_smul, norm_mul, AddCircle.fourier_apply, Circle.norm_coe, mul_one,
        Complex.norm_real, Real.norm_of_nonneg (inv_nonneg.mpr hT.out.le)]
      exact mul_le_mul_of_nonneg_left (hn (y, t) ⟨hy, uIoc_subset_uIcc ht⟩).le
        (inv_nonneg.mpr hT.out.le)
    · rw [sub_zero, abs_of_pos hT.out, mul_comm ((2 * π)⁻¹ * _), ← mul_assoc,
        mul_inv_cancel₀ hT.out.ne', one_mul]
      exact half_lt_self hε

private theorem vertical_jet_bound {f : S → ℂ} (hf : SmoothTest o f)
    (c : AngularFrame o ∞) (j : ℕ) {x : ℰ} (hx : x ∈ c.target ι) :
    ‖iteratedFDeriv ℝ j (verticalDerivative o f ∘ (c.chart ι).symm) x‖ ≤
      ‖ι (0, 1)‖ * ‖iteratedFDeriv ℝ (j + 1) (f ∘ (c.chart ι).symm) x‖ := by
  let L := ContinuousLinearMap.apply ℝ ℂ (ι (0, 1))
  have he : (verticalDerivative o f ∘ (c.chart ι).symm) =ᶠ[𝓝 x]
      L ∘ fderiv ℝ (f ∘ (c.chart ι).symm) := by
    filter_upwards [(c.open_target ι).eventually_mem hx] with y hy
    rw [Function.comp_apply, (hf _).verticalDerivative_in_chart ((c.chart ι).map_target hy),
      (c.chart ι).right_inv hy]
    rfl
  rw [(he.iteratedFDeriv (𝕜 := ℝ) j).eq_of_nhds]
  have hd := (chart_contDiffAt hf c hx).fderiv_right (m := j) (by simp)
  change ‖iteratedFDeriv ℝ j (fun y ↦ fderiv ℝ (f ∘ (c.chart ι).symm) y (ι (0, 1))) x‖ ≤ _
  simpa only [norm_iteratedFDeriv_fderiv] using (norm_iteratedFDeriv_clm_apply_const hd le_rfl)

private theorem vertical_testNull [CompactSpace M] {ψ : ℕ → S → ℂ} (hψ : TestNull o ψ) :
    TestNull o (fun n ↦ verticalDerivative o (ψ n)) := by
  have hc : ∀ (c : AngularFrame o ∞) (K : Set ℰ), IsCompact K → K ⊆ c.target ι →
      ∀ j : ℕ, TendstoUniformlyOn
        (fun n ↦ iteratedFDeriv ℝ j (verticalDerivative o (ψ n) ∘ (c.chart ι).symm)) 0 atTop K := by
    intro c K hK hKt j
    apply Metric.tendstoUniformlyOn_iff.mpr
    intro ε hε
    let v := ‖(ι : (B × ℝ) ≃L[ℝ] ℰ) (0, 1)‖
    filter_upwards [Metric.tendstoUniformlyOn_iff.mp (hψ.2.2 c K hK hKt (j+1))
      (ε / (v + 1)) (by positivity)] with n hn y hy
    have hsmall : ‖iteratedFDeriv ℝ (j + 1) (ψ n ∘ (c.chart ι).symm) y‖ < ε / (v + 1) := by
      simpa [dist_zero_right] using hn y hy
    rw [Pi.zero_apply, dist_zero_left]
    refine (vertical_jet_bound (hψ.1 n) c j (hKt hy)).trans_lt ?_
    calc
      v * ‖iteratedFDeriv ℝ (j + 1) (ψ n ∘ (c.chart ι).symm) y‖
        ≤ v * (ε / (v + 1)) := mul_le_mul_of_nonneg_left hsmall.le (norm_nonneg _)
      _ < ε := by rw [← mul_div_assoc, div_lt_iff₀ (by positivity)]; linarith
  refine ⟨fun n ↦ (hψ.1 n).vertical, Metric.tendstoUniformly_iff.mpr (fun ε hε ↦ ?_), hc⟩
  have : CompactSpace S := UnitTangent.compactSpace 𝓘(ℝ, B) M
  suffices ∀ᶠ n in atTop, ∀ z ∈ (univ : Set S), dist (verticalDerivative o (ψ n) z) 0 < ε by
    simpa using this
  refine isCompact_univ.induction_on (p := fun U : Set S ↦
    ∀ᶠ n in atTop, ∀ z ∈ U, dist (verticalDerivative o (ψ n) z) 0 < ε)
    (by simp) ?_ ?_ ?_
  · intro U W hUW hW
    exact hW.mono fun n hn z hz ↦ hn z (hUW hz)
  · intro U W hU hW
    exact (hU.and hW).mono (fun n h z hz ↦ hz.elim (h.1 z) (h.2 z))
  · intro z _
    obtain ⟨c, hz, -⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
    let a := c.chart ι z
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp (c.open_target ι) a (c.read_mem ι hz)
    have hsub' := (Metric.closedBall_subset_ball (half_lt_self hr)).trans hsub
    refine ⟨c.source ∩ (c.chart ι) ⁻¹' Metric.ball a (r / 2), ?_, ?_⟩
    · rw [nhdsWithin_univ]
      exact Filter.inter_mem ((c.open_source).mem_nhds hz)
        (((c.chart ι).continuousAt hz).preimage_mem_nhds (Metric.ball_mem_nhds _ (half_pos hr)))
    · filter_upwards [Metric.tendstoUniformlyOn_iff.mp
        (hc c _ (isCompact_closedBall a (r / 2)) hsub' 0) ε hε] with n hn w hw
      have h := hn (c.chart ι w) (Metric.ball_subset_closedBall hw.2)
      simpa [dist_zero_right, (c.chart ι).left_inv hw.1, Function.comp_apply] using h

private theorem projection_vertical {f : S → ℂ} (hf : SmoothTest o f) {k : ℤ} (hk : k ≠ 0)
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

omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private theorem projection_mul (a : ℂ) (k : ℤ) (f : S → ℂ) :
    dualMode o k (fun z ↦ a * f z) = fun z ↦ a * dualMode o k f z := by
  funext z
  unfold dualMode
  simp_rw [mul_left_comm (AddCircle.fourier k _), integral_const_mul]

/-- Two integrations by parts give a summable majorant for the distribution coefficients. -/
private theorem positive_continuous [CompactSpace M] (u : (S → ℂ) → ℂ)
    (hu : IsDistribution o u)
    (hs : ∀ {f : S → ℂ}, SmoothTest o f → ∀ k, SmoothTest o (dualMode o k f))
    {ψ : ℕ → S → ℂ} (hψ : TestNull o ψ) :
    Tendsto (fun n ↦ ∑' k : ℕ, u (dualMode o ((k : ℤ) + 1) (ψ n))) atTop (𝓝 0) := by
  classical
  let Ψ := fun n ↦ verticalDerivative o (verticalDerivative o (ψ n))
  have hΨ : TestNull o Ψ := vertical_testNull (vertical_testNull hψ)
  have h := fun (k : ℕ → ℤ) ↦
    hu.2.2 _ (projection_testNull hΨ k (fun n ↦ hs (hΨ.1 n) (k n)))
  have hb : ∀ᶠ n in atTop, ∀ k : ℤ, ‖u (dualMode o k (Ψ n))‖ ≤ 1 := by
    let k (n : ℕ) := if ex : ∃ k : ℤ, 1 < ‖u (dualMode o k (Ψ n))‖ then ex.choose else 0
    have hlim : Tendsto (fun n ↦ ‖u (dualMode o (k n) (Ψ n))‖) atTop (𝓝 (0 : ℝ)) := by
      simpa only [norm_zero] using (h k).norm
    have hk := hlim.eventually (gt_mem_nhds (show (0 : ℝ) < 1 by norm_num))
    filter_upwards [hk] with n hn
    intro i
    by_contra! hi
    have hex : ∃ k : ℤ, 1 < ‖u (dualMode o k (Ψ n))‖ := ⟨i, hi⟩
    have hlt := hex.choose_spec
    have hkn : k n = hex.choose := dite_eq_left hex
    change ‖u (dualMode o (k n) (Ψ n))‖ < 1 at hn
    rw [hkn] at hn
    exact (not_lt_of_ge hlt.le) hn
  have hb' : ∀ᶠ n in atTop, ∀ k : ℕ,
      ‖u (dualMode o ((k : ℤ) + 1) (ψ n))‖ ≤ (((k : ℝ) + 1) ^ 2)⁻¹ := by
    filter_upwards [hb] with n hn k
    let i : ℤ := (k : ℤ) + 1
    let a : ℂ := (-(i : ℂ) * Complex.I)⁻¹
    have hi : i ≠ 0 := by dsimp [i]; omega
    have hex : dualMode o i (ψ n) = fun z ↦ a * dualMode o i (verticalDerivative o (ψ n)) z :=
      funext (projection_vertical (hψ.1 n) hi)
    have hex' : dualMode o i (verticalDerivative o (ψ n)) = fun z ↦ a * dualMode o i (Ψ n) z :=
      funext (projection_vertical (hψ.1 n).vertical hi)
    change ‖u (dualMode o i (ψ n))‖ ≤ _
    rw [hex, hu.2.1 a _ (hs (hψ.1 n).vertical i), hex', hu.2.1 a _ (hs (hΨ.1 n) i),
      ← mul_assoc, ← sq, norm_mul, norm_pow]
    dsimp only [a]
    rw [norm_inv, norm_mul, norm_neg, Complex.norm_I, mul_one]
    have ha : ‖(i : ℂ)‖ = (k : ℝ) + 1 := by
      dsimp only [i]
      push_cast
      rw [← Complex.ofReal_natCast, ← Complex.ofReal_one, ← Complex.ofReal_add,
        Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    rw [ha, inv_pow]
    exact mul_le_of_le_one_right (by positivity) (hn i)
  have hsummable : Summable (fun k : ℕ ↦ (((k : ℝ) + 1) ^ 2)⁻¹) := by
    simpa only [Nat.cast_add, Nat.cast_one] using
      (summable_nat_add_iff 1).mpr (Real.summable_nat_pow_inv.mpr (by decide : 1 < 2))
  simpa only [tsum_zero] using
    (tendsto_tsum_of_dominated_convergence (g := fun _ : ℕ ↦ (0 : ℂ)) hsummable
      (fun k ↦ hu.2.2 _
        (projection_testNull hψ (fun _ ↦ (k : ℤ) + 1) (fun n ↦ hs (hψ.1 n) _))) hb')

local notation "D" => (S → ℂ) → ℂ

private def positivePart (u : D) (f : S → ℂ) : ℂ :=
  ∑' k : ℕ, u (dualMode o ((k : ℤ) + 1) f)

private def positiveCompletion (m u : D) (f : S → ℂ) : ℂ :=
  m f + 2 * positivePart (o := o) u f

omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private theorem positive_summable {u : D} {f : S → ℂ}
    (hfull : HasSum (fun k : ℤ ↦ u (dualMode o k f)) (u f)) :
    Summable (fun k : ℕ ↦ u (dualMode o ((k : ℤ) + 1) f)) :=
  hfull.summable.comp_injective ((add_left_injective 1).comp Nat.cast_injective)

private theorem positive_distribution [CompactSpace M] {m u : D}
    (hm : IsDistribution o m) (hu : IsDistribution o u)
    (hc : ∀ {f : S → ℂ}, SmoothTest o f → ∀ k, SmoothTest o (dualMode o k f))
    (hsummable : ∀ {f : S → ℂ}, SmoothTest o f →
      Summable fun k : ℕ ↦ u (dualMode o ((k : ℤ) + 1) f)) :
    IsDistribution o (positiveCompletion (o := o) m u) := by
  have hlinear_add {f h : S → ℂ} (hf : SmoothTest o f) (hh : SmoothTest o h) (k : ℤ) :
      u (dualMode o k (fun z ↦ f z + h z)) = u (dualMode o k f) + u (dualMode o k h) := by
    have hInt (q : S → ℂ) (hq : SmoothTest o q) (z : S) :
        Integrable (fun θ : AddCircle (2 * π) ↦ AddCircle.fourier k θ * q (turn o θ z))
          AddCircle.haarAddCircle :=
      let hturn : Continuous (fun θ : Θ ↦ turn o θ z) :=
        (continuous_turn o).comp (continuous_id.prodMk continuous_const)
      ((AddCircle.fourier k).continuous.mul (hq.continuous.comp hturn))
        |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have heq : dualMode o k (fun z ↦ f z + h z) =
        fun z ↦ dualMode o k f z + dualMode o k h z := by
      funext z
      simp only [dualMode, mul_add]
      exact integral_add (hInt f hf z) (hInt h hh z)
    rw [heq, hu.1 _ _ (hc hf _) (hc hh _)]
  have hlinear_mul {f : S → ℂ} (hf : SmoothTest o f) (a : ℂ) (k : ℤ) :
      u (dualMode o k (fun z ↦ a * f z)) = a * u (dualMode o k f) := by
    rw [projection_mul a k f, hu.2.1 _ _ (hc hf _)]
  refine ⟨fun f h hf hh ↦ ?_, fun a f hf ↦ ?_, fun ψ hψ ↦ ?_⟩
  · simp only [positiveCompletion, positivePart, hm.1 f h hf hh, hlinear_add hf hh,
      (hsummable hf).tsum_add (hsummable hh)]
    ring
  · simp only [positiveCompletion, positivePart, hm.2.1 a f hf, hlinear_mul hf, tsum_mul_left]
    ring
  · have hpos := positive_continuous u hu (fun hf k ↦ hc hf k) hψ
    simpa only [positiveCompletion, positivePart, mul_zero, add_zero] using
      (hm.2.2 ψ hψ).add (hpos.const_mul (2 : ℂ))

private theorem positive_reconstruct {m u : D} (hmreal : IsRealDistribution o m)
    (hr : IsRealDistribution o u) (h0 : HasMode o u 0 m)
    (hc : ∀ {f : S → ℂ}, SmoothTest o f → ∀ k, SmoothTest o (dualMode o k f))
    {f : S → ℂ} (hf : SmoothTest o f)
    (hfull : HasSum (fun k : ℤ ↦ u (dualMode o k f)) (u f)) :
    let F := positiveCompletion (o := o) m u
    (F f + conj (F (fun z ↦ conj (f z)))) / 2 = u f := by
  let positive := positivePart (o := o) u
  have hconj {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ) :
      conj (u (dualMode o k (fun z ↦ conj (f z)))) = u (dualMode o (-k) f) := by
    have he := hr (dualMode o k (fun z ↦ conj (f z))) (hc hf.conj k)
    rw [← he]
    congr 1
    simpa only [starRingEnd_self_apply] using (dualMode_conj (o := o) k (fun z ↦ conj (f z))).symm
  have hneg : conj (positive (fun z ↦ conj (f z))) =
      ∑' k : ℕ, u (dualMode o (-((k : ℤ) + 1)) f) := by
    change Complex.conjCLE (∑' k : ℕ, u (dualMode o ((k : ℤ) + 1) (fun z ↦ conj (f z)))) = _
    rw [ContinuousLinearEquiv.map_tsum]
    exact tsum_congr (fun k ↦ hconj hf ((k : ℤ) + 1))
  have hs := hfull
  have hp := positive_summable hfull
  have hn : Summable (fun k : ℕ ↦ u (dualMode o (-((k : ℤ) + 1)) f)) :=
    hs.summable.comp_injective
      (neg_injective.comp ((add_left_injective 1).comp Nat.cast_injective))
  have hsplit := (tsum_of_add_one_of_neg_add_one hp hn).symm.trans hs.tsum_eq
  change positive f + u (dualMode o 0 f) + _ = u f at hsplit
  rw [h0 f hf, ← hneg] at hsplit
  change (m f + 2 * positive f + conj (m (fun z ↦ conj (f z)) +
    2 * positive (fun z ↦ conj (f z)))) / 2 = u f
  have he : m (fun z ↦ conj (f z)) = conj (m f) := hmreal f hf
  rw [map_add, map_mul, map_ofNat, he, starRingEnd_self_apply]
  linear_combination hsplit

private theorem positive_mode {m u : D} (hu : IsDistribution o u)
    {f : S → ℂ} {k : ℤ} (hm : m (dualMode o k f) = if k = 0 then m f else 0) :
    positiveCompletion (o := o) m u (dualMode o k f) =
      if k = 0 then m f else if 0 < k then 2 * u (dualMode o k f) else 0 := by
  have hzero : u (fun _ ↦ 0) = 0 := by
    simpa using hu.2.1 0 _ (smoothTest_const 0)
  change m (dualMode o k f) + 2 * (∑' j : ℕ, u (dualMode o ((j : ℤ) + 1) (dualMode o k f))) = _
  rw [hm]
  simp only [dualMode_dualMode]
  by_cases hk : 0 < k
  · have hj : ∃ j : ℕ, (j : ℤ) + 1 = k := ⟨(k - 1).toNat, by omega⟩
    obtain ⟨j, rfl⟩ := hj
    rw [tsum_eq_single j]
    · simp [ne_of_gt hk, hk]
    · intro i hi
      have hne : (i : ℤ) + 1 ≠ (j : ℤ) + 1 := by exact_mod_cast (add_left_injective 1).ne hi
      rw [ite_eq_right hne, hzero]
  · have hts : (∑' j : ℕ, u (if (j : ℤ) + 1 = k then dualMode o k f else fun _ ↦ 0)) = 0 := by
      have he (i : ℕ) : u (if (i : ℤ) + 1 = k then dualMode o k f else fun _ ↦ 0) = 0 := by
        rw [ite_eq_right (by omega), hzero]
      simp only [he, tsum_zero]
    rw [hts]
    simp [hk]

end Angular

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

local notation "m₀" => pairing (liouville g)

private theorem liouville_mode_zero :
    letI : R := ⟨g.toRiemannianMetric⟩
    HasMode o m₀ 0 m₀ := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro f hf
  let A := fun x ↦ ∫ z, f z ∂(g.angular x : Measure S)
  have he : dualMode o 0 f = A ∘ g.base := by
    funext z
    rw [dualMode_zero]
    change _ = ∫ w, f w ∂(UnitTangent.angularLaw (I := 𝓘(ℝ, B)) (M := M) z.val.proj :
      Measure S)
    rw [← map_turn_haar o z]
    exact (integral_map ((continuous_turn o).comp
      (continuous_id.prodMk continuous_const)).measurable.aemeasurable
      hf.continuous.aestronglyMeasurable).symm
  have hk := (measurable_conditional_law g.angular).aemeasurable
    (μ := (g.areaProbability : Measure M))
  have hA : AEStronglyMeasurable A (g.areaProbability : Measure M) :=
    Measure.aestronglyMeasurable_integral_bind hk hf.continuous.aestronglyMeasurable
  have hi : Integrable f (g.liouville : Measure S) :=
    hf.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hmap : (g.liouville : Measure S).map g.base = (g.areaProbability : Measure M) :=
    congrArg ProbabilityMeasure.toMeasure g.liouville_base
  rw [← hmap] at hA
  change pairing (g.liouville : Measure S) (dualMode o 0 f) = _
  rw [pairing, he]
  change (∫ z, A (g.base z) ∂(g.liouville : Measure S)) = _
  rw [← integral_map g.base.continuous.measurable.aemeasurable hA, hmap]
  exact (Measure.integral_bind hk hi).symm

private theorem liouville_modes :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ {f : S → ℂ}, SmoothTest o f → ∀ k : ℤ,
      m₀ (dualMode o k f) = if k = 0 then m₀ f else 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro f hf k
  have hm0 := liouville_mode_zero g o
  have hc : SmoothTest o (dualMode o k f) := by
    simpa using (externalSmoothProjection g o f hf).2 (-k) |>.1
  rw [← hm0 _ hc, dualMode_dualMode]
  by_cases hk : k = 0
  · subst k
    simp only [ite_true]
    exact hm0 f hf
  · simp [hk, Ne.symm hk, pairing]

private theorem positive_invariant (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let F := positiveCompletion (o := o) m₀ u
    IsDistribution o u → IsDistribution o F → WeakFirstIntegral o u →
      HasMode o u 0 m₀ → HasMode o u 1 (fun _ ↦ 0) → WeakFirstIntegral o F := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro F hu hF hX h0 h1
  let m : D := m₀
  have hm : IsDistribution o m := pairing_distribution _
  have hmMode {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ) :
      m (dualMode o k f) = if k = 0 then m f else 0 := liouville_modes g o hf k
  have hmode {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ) :
      F (dualMode o k f) = if k = 0 then m f else if 0 < k then 2 * u (dualMode o k f) else 0 :=
    positive_mode hu (hmMode hf k)
  have hmX : WeakFirstIntegral o m := by
    intro f hf
    have ha := g.liouville_admissible_oriented (externalLiouville B M) o
    change IsAdmissible _ _ _ _ (g.liouville : ProbabilityMeasure S) at ha
    exact integral_flowDerivative_zero
      (fun t ↦ congrArg ProbabilityMeasure.toMeasure (ha.flowInvariant t)) hf
  let η (s : ℤ) (f : S → ℂ) (z : S) :=
    (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2
  have hη {f : S → ℂ} (hf : SmoothTest o f) (s : ℤ) : SmoothTest o (η s f) := by
    have hneg := (smoothTest_const (-1 : ℂ)).mul hf.vertical.flowDerivative
    have hh : SmoothTest o (horizontalDerivative o f) := by
      convert hf.flowDerivative.vertical.add hneg using 1
      funext z
      simp [horizontalDerivative, sub_eq_add_neg]
    have hs := (smoothTest_const (-(s : ℂ) * Complex.I)).mul hh
    convert (hf.flowDerivative.add hs).mul (smoothTest_const ((2 : ℂ)⁻¹)) using 1
    funext z
    dsimp only [η]
    ring
  have hmtransport := (transportModes g o m hm).2.2.mp hmX
  have huTransport := (transportModes g o u hu).2.2.mp hX
  change ∀ k f, SmoothTest o f → m (dualMode o (k - 1) (η 1 f)) +
    m (dualMode o (k + 1) (η (-1) f)) = 0 at hmtransport
  change ∀ k f, SmoothTest o f → u (dualMode o (k - 1) (η 1 f)) +
    u (dualMode o (k + 1) (η (-1) f)) = 0 at huTransport
  have hmPlus {f : S → ℂ} (hf : SmoothTest o f) : m (η 1 f) = 0 := by
    simpa [hmMode (hη hf 1), hmMode (hη hf (-1))] using hmtransport 1 f hf
  have hmMinus {f : S → ℂ} (hf : SmoothTest o f) : m (η (-1) f) = 0 := by
    simpa [hmMode (hη hf 1), hmMode (hη hf (-1))] using hmtransport (-1) f hf
  apply (transportModes g o F hF).2.2.mpr
  intro k f hf
  change F (dualMode o (k - 1) (η 1 f)) + F (dualMode o (k + 1) (η (-1) f)) = 0
  rw [hmode (hη hf 1), hmode (hη hf (-1))]
  obtain h | rfl | h := lt_trichotomy k 0
  · by_cases hk : k = -1
    · subst k
      simp only [show (-1 : ℤ) - 1 = -2 by decide, show (-1 : ℤ) + 1 = 0 by decide,
        ite_eq_right (show (-2 : ℤ) ≠ 0 by decide), ite_eq_right (show ¬0 < (-2 : ℤ) by decide),
        ite_true, hmMinus hf, add_zero]
    · have hk' : k + 1 < 0 := by omega
      simp only [ite_eq_right (show k - 1 ≠ 0 by omega), ite_eq_right (show ¬0 < k - 1 by omega),
        ite_eq_right (ne_of_lt hk'), ite_eq_right (not_lt_of_ge hk'.le), add_zero]
  · have hz : u (dualMode o 1 (η (-1) f)) = 0 := h1 _ (hη hf (-1))
    simp only [zero_sub, zero_add, ite_eq_right (show (-1 : ℤ) ≠ 0 by decide),
      ite_eq_right (show ¬0 < (-1 : ℤ) by decide), ite_eq_right (show (1 : ℤ) ≠ 0 by decide),
      ite_eq_left (show 0 < (1 : ℤ) by decide), hz, mul_zero, add_zero]
  · by_cases hk : k = 1
    · subst k
      have ht := huTransport 1 f hf
      rw [sub_self] at ht
      rw [h0 _ (hη hf 1)] at ht
      change m (η 1 f) + _ = _ at ht
      rw [hmPlus hf, zero_add] at ht
      simp only [sub_self, ite_true, show (1 : ℤ) + 1 = 2 by decide,
        ite_eq_right (show (2 : ℤ) ≠ 0 by decide), ite_eq_left (show 0 < (2 : ℤ) by decide),
        hmPlus hf, zero_add, show u (dualMode o 2 (η (-1) f)) = 0 from ht, mul_zero]
    · simp only [ite_eq_right (show k - 1 ≠ 0 by omega), ite_eq_right (show k + 1 ≠ 0 by omega),
        ite_eq_left (show 0 < k - 1 by omega), ite_eq_left (show 0 < k + 1 by omega)]
      linear_combination 2 * huTransport k f hf
/-- GE-S2-Szego. Invariant real distribution with prescribed low modes. -/
theorem szego
    (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
      let Low := fun u : D ↦
        (verticalModes g o u).1 ∧ IsRealDistribution o u ∧ WeakFirstIntegral o u ∧
          HasMode o u 0 (pairing (liouville g)) ∧ HasMode o u 1 (fun _ ↦ 0)
      let Series := fun (u F : D) ↦
        IsDistribution o F ∧ ∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            2 * ∑ k ∈ Finset.range n, (verticalModes g o u).2.1 ((k : ℤ)+1) f) atTop (𝓝 (F f))
      let Positive := fun u : D ↦
        ∃ F : D, Series u F ∧
          (∀ f : S → ℂ, SmoothTest o f → (F f + conj (F (fun z ↦ conj (f z)))) / 2 = u f) ∧
          WeakFirstIntegral o F ∧ HasMode o F 0 (pairing (liouville g)) ∧ HasMode o F 1 (fun _ ↦ 0)
      Low u → Positive u := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro _ _ _ ⟨hu, hr, hX, h0, h1⟩
  change IsDistribution o u at hu
  let m : D := m₀
  let F := positiveCompletion (o := o) m u
  have hc {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ) : SmoothTest o (dualMode o k f) := by
    simpa using (externalSmoothProjection g o f hf).2 (-k) |>.1
  obtain ⟨v, -, hexp⟩ := externalModeExpansion g o u hu
  have hfull {f : S → ℂ} (hf : SmoothTest o f) :
      HasSum (fun k : ℤ ↦ u (dualMode o k f)) (u f) := by
    obtain ⟨he, hs⟩ := hexp (fun z ↦ conj (f z)) hf.conj
    dsimp only at he hs
    simp only [starRingEnd_self_apply] at hs
    convert hs using 1
    funext k
    simpa only [dualMode_conj, starRingEnd_self_apply] using (he k).symm
  have hsummable {f : S → ℂ} (hf : SmoothTest o f) :
      Summable (fun k : ℕ ↦ u (dualMode o ((k : ℤ) + 1) f)) := positive_summable (hfull hf)
  have hF : IsDistribution o F := positive_distribution (pairing_distribution _) hu hc hsummable
  have hseries {f : S → ℂ} (hf : SmoothTest o f) :
      Tendsto (fun n : ℕ ↦ m f + 2 * ∑ k ∈ range n, u (dualMode o ((k : ℤ) + 1) f))
        atTop (𝓝 (F f)) :=
    ((hsummable hf).hasSum.tendsto_sum_nat.const_mul (2 : ℂ)).const_add (m f)
  have hFX := positive_invariant g o u hu hF hX h0 h1
  refine ⟨F, ⟨hF, fun f hf ↦ hseries hf⟩, ?_, hFX, ?_, ?_⟩
  · intro f hf
    exact positive_reconstruct (pairing_real _) hr h0 hc hf (hfull hf)
  · intro f hf
    simpa using positive_mode hu (liouville_modes g o hf 0)
  · intro f hf
    simpa [h1 _ hf] using positive_mode hu (liouville_modes g o hf 1)

end GrassmannianYangyang.Provider
