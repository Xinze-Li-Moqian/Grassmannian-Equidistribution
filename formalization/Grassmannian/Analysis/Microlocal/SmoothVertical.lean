module

public import Grassmannian.Analysis.Microlocal.SmoothChart
public import Grassmannian.Analysis.Fourier.Tests.Transport
public import TauCeti.Analysis.Distribution.TestFunction.FourierAtom
public import TauCeti.Analysis.Distribution.TestFunction.LineDeriv
import Grassmannian.Analysis.Fourier.AngularTests
import Grassmannian.Analysis.Fourier.Expansion
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-!
# Vertical integration by parts in a smooth angular chart

On the k-th transposed mode, differentiating in the angular direction gives
the multiplier −ik. Local Fourier transformation contributes the multiplier
−2πi ⟪V,η⟫. Their difference controls the mode uniformly in the chart and
the covector, even at k = 0. In the negative vertical cone this gives
simultaneous decay in k and η.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module TestFunction Distribution LineDeriv MeasureTheory
open scoped Distributions RealInnerProductSpace ContDiff Manifold Topology Interval

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "V" => L (0,1)
local notation "S" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

/-- The vertical derivative has multiplier −ik on the transposed tests. -/
theorem dualMode_verticalDerivative {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ) (z : S) :
    dualMode o k (verticalDerivative o f) z = -(k : ℂ) * Complex.I * dualMode o k f z := by
  by_cases hk : k = 0
  · subst k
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
    have hzero := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun t _ ↦ hder t) (hcon.intervalIntegrable 0 (2 * π))
    have hrot : rotate o (2 * π) z = rotate o 0 z := by
      simp only [← turn_coe, AddCircle.coe_period, AddCircle.coe_zero]
    rw [hrot, sub_self] at hzero
    rw [dualMode_zero, AddCircle.integral_haarAddCircle, ← AddCircle.integral_preimage (2 * π) 0,
      zero_add, ← intervalIntegral.integral_of_le (by positivity : (0 : ℝ) ≤ 2 * π)]
    simp only [turn_coe, hzero, smul_zero, Int.cast_zero, neg_zero, zero_mul]
  · rw [projection_vertical hf hk z, ← mul_assoc,
      mul_inv_cancel₀ (mul_ne_zero (neg_ne_zero.mpr (by exact_mod_cast hk)) Complex.I_ne_zero),
      one_mul]

private theorem dualMode_sub_const_mul {f g : S → ℂ} (hf : SmoothTest o f) (hg : SmoothTest o g)
    (a : ℂ) (k : ℤ) (z : S) :
    dualMode o k (fun y ↦ f y - a * g y) z = dualMode o k f z - a * dualMode o k g z := by
  have hInt (q : S → ℂ) (hq : SmoothTest o q) :
      Integrable (fun θ : Θ ↦ AddCircle.fourier k θ * q (turn o θ z)) 𝕙 :=
    let hturn : Continuous (fun θ : Θ ↦ turn o θ z) :=
      (continuous_turn o).comp (continuous_id.prodMk continuous_const)
    ((AddCircle.fourier k).continuous.mul (hq.continuous.comp hturn))
      |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  unfold dualMode
  simp_rw [mul_sub, mul_left_comm (AddCircle.fourier k _) a]
  rw [integral_sub (hInt f hf) ((hInt g hg).const_mul _), integral_const_mul]

variable [T2Space M] (c : AngularFrame o ∞)

/-- Indicator extension commutes with differentiation along the angular direction. -/
theorem verticalDerivative_indicator_chart (φ : 𝓓(c.smoothDomain L, ℂ)) :
    verticalDerivative o (c.source.indicator (φ ∘ c.chart L)) =
      c.source.indicator ((∂_{V} φ : 𝓓(c.smoothDomain L, ℂ)) ∘ c.chart L) := by
  funext z
  by_cases hz : z ∈ c.source
  · have hev : c.source.indicator (φ ∘ c.chart L) ∘ (c.chart L).symm =ᶠ[𝓝 (c.chart L z)] φ := by
      filter_upwards [(c.open_target L).mem_nhds (c.read_mem L hz)] with w hw
      have hmem : (c.chart L).symm w ∈ c.source := (c.chart L).map_target hw
      simp only [Function.comp_apply, indicator_of_mem hmem, (c.chart L).right_inv hw]
    rw [((smoothTest_indicator_chart o c φ) z).verticalDerivative_in_chart hz, hev.fderiv_eq,
      indicator_of_mem hz, Function.comp_apply, TestFunction.lineDerivOp_apply_eq_fderiv]
  · rw [indicator_of_notMem hz]
    apply image_eq_zero_of_notMem_tsupport
    have hK : IsCompact ((c.chart L).symm '' tsupport φ) :=
      φ.hasCompactSupport.isCompact.image_of_continuousOn
        ((c.chart L).symm.continuousOn.mono φ.tsupport_subset)
    have hsub : tsupport (c.source.indicator (φ ∘ c.chart L)) ⊆
        (c.chart L).symm '' tsupport φ := by
      apply closure_minimal _ hK.isClosed
      intro y hy
      have hyc : y ∈ c.source := support_indicator_subset hy
      refine ⟨c.chart L y, subset_tsupport φ ?_, (c.chart L).left_inv hyc⟩
      simpa only [Function.mem_support, indicator_of_mem hyc, Function.comp_apply] using hy
    rintro ht
    obtain ⟨w, hw, rfl⟩ := hsub (verticalDerivative_support o _ ht)
    exact hz ((c.chart L).map_target (φ.tsupport_subset hw))

/-- Cut off the Euclidean Fourier atom in the chart, then extend by zero. -/
def AngularFrame.waveTest (φ : 𝓓(c.smoothDomain L, ℂ)) (η : E) : S → ℂ :=
  c.source.indicator ((bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ)
    (TauCeti.contDiff_fourierAtom η) φ) ∘ c.chart L)

theorem AngularFrame.smoothTest_waveTest (φ : 𝓓(c.smoothDomain L, ℂ)) (η : E) :
    SmoothTest o (c.waveTest φ η) := smoothTest_indicator_chart o c _

/-- Integration by parts with the full phase, including its sign. -/
theorem AngularFrame.dualMode_waveTest (φ : 𝓓(c.smoothDomain L, ℂ)) (η : E) (k : ℤ) (z : S) :
    |(k : ℝ) - 2 * π * ⟪V, η⟫| * ‖dualMode o k (c.waveTest φ η) z‖ =
      ‖dualMode o k (c.waveTest (∂_{V} φ) η) z‖ := by
  have hder : verticalDerivative o (c.waveTest φ η) = fun y ↦
      c.waveTest (∂_{V} φ) η y - (2 * π * Complex.I * ⟪V, η⟫ : ℂ) * c.waveTest φ η y := by
    unfold AngularFrame.waveTest
    rw [verticalDerivative_indicator_chart, lineDerivOp_bilinLeftCLM_fourierAtom]
    funext y
    by_cases hy : y ∈ c.source <;> simp [hy]
  have h := dualMode_verticalDerivative (c.smoothTest_waveTest φ η) k z
  rw [hder, dualMode_sub_const_mul (c.smoothTest_waveTest _ η) (c.smoothTest_waveTest _ η)] at h
  have he : dualMode o k (c.waveTest (∂_{V} φ) η) z =
      (((k : ℝ) - 2 * π * ⟪V, η⟫ : ℝ) : ℂ) * (-Complex.I) * dualMode o k (c.waveTest φ η) z := by
    push_cast
    linear_combination h
  rw [he, norm_mul, norm_mul, norm_neg, Complex.norm_I, mul_one, Complex.norm_real,
    Real.norm_eq_abs]

/-- Rapid decay in the difference between the mode and the vertical frequency. -/
theorem AngularFrame.bound_dualMode_waveTest (φ : 𝓓(c.smoothDomain L, ℂ)) (m : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (η : E) (k : ℤ) (z : S),
      (1 + |(k : ℝ) - 2 * π * ⟪V, η⟫|) ^ m * ‖dualMode o k (c.waveTest φ η) z‖ ≤ C := by
  induction m generalizing φ with
  | zero =>
    obtain ⟨C, hC⟩ := φ.hasCompactSupport.isCompact.exists_bound_of_continuousOn
      φ.continuous.continuousOn
    refine ⟨max 0 C, le_max_left _ _, fun η k z ↦ ?_⟩
    rw [pow_zero, one_mul, dualMode]
    refine (norm_integral_le_of_norm_le_const (μ := 𝕙) (C := max 0 C)
      (Eventually.of_forall fun t ↦ ?_)).trans (by simp)
    rw [norm_mul, AddCircle.fourier_apply, Circle.norm_coe, one_mul, AngularFrame.waveTest]
    by_cases ht : turn o t z ∈ c.source
    · simp only [indicator_of_mem ht, Function.comp_apply, bilinLeftCLM_apply,
        ContinuousLinearMap.mul_apply',
        norm_mul, TauCeti.norm_fourierAtom, mul_one]
      by_cases hx : c.chart L (turn o t z) ∈ tsupport φ
      · exact (hC _ hx).trans (le_max_right _ _)
      · rw [image_eq_zero_of_notMem_tsupport hx, norm_zero]
        exact le_max_left _ _
    · rw [indicator_of_notMem ht, norm_zero]
      exact le_max_left _ _
  | succ m ih =>
    obtain ⟨C, hC, hφ⟩ := ih φ
    obtain ⟨D, hD, hd⟩ := ih (∂_{V} φ)
    refine ⟨C + D, add_nonneg hC hD, fun η k z ↦ ?_⟩
    rw [pow_succ, mul_assoc, add_mul, one_mul, c.dualMode_waveTest, mul_add]
    exact add_le_add (hφ η k z) (hd η k z)

private theorem joint_bound {a b k x δ C : ℝ} (ha : 0 ≤ a) (hk : 0 ≤ k) (hx : 0 ≤ x)
    (hδ : 0 < δ) (hb : δ * x < -(2 * π) * b) {N : ℕ}
    (h : (1 + |k - 2 * π * b|) ^ (N + 2) * a ≤ C) :
    (k + 1) ^ 2 * ((1 + x) ^ N * a) ≤ (1 + δ⁻¹) ^ N * C := by
  let p := |k - 2 * π * b|
  have hp : k + δ * x ≤ p := by
    apply le_trans _ (le_abs_self _)
    linarith
  have hk' : k + 1 ≤ 1 + p := by linarith [mul_nonneg hδ.le hx]
  have hx' : x ≤ δ⁻¹ * p := (le_inv_mul_iff₀ hδ).mpr (by linarith)
  have hp' : 0 ≤ p := abs_nonneg _
  have hx'' : 1 + x ≤ (1 + δ⁻¹) * (1 + p) := by linarith [inv_nonneg.mpr hδ.le]
  calc
    _ ≤ (1 + p) ^ 2 * (((1 + δ⁻¹) * (1 + p)) ^ N * a) := by gcongr
    _ = (1 + δ⁻¹) ^ N * ((1 + p) ^ (N + 2) * a) := by rw [mul_pow, pow_add]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h (by positivity)

/-- In a cone strictly on the negative side of the vertical direction, two extra
derivatives give a summable majorant in the nonnegative index k. -/
theorem AngularFrame.bound_dualMode_negative (φ : 𝓓(c.smoothDomain L, ℂ)) {δ : ℝ}
    (hδ : 0 < δ) (N : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (η : E), δ * ‖η‖ < -(2 * π) * ⟪V, η⟫ → ∀ (k : ℕ) (z : S),
      ((k : ℝ) + 1) ^ 2 * ((1 + ‖η‖) ^ N * ‖dualMode o k (c.waveTest φ η) z‖) ≤ C := by
  obtain ⟨C, hC, hφ⟩ := c.bound_dualMode_waveTest φ (N + 2)
  refine ⟨(1 + δ⁻¹) ^ N * C, by positivity, fun η hη k z ↦ ?_⟩
  apply joint_bound (norm_nonneg _) (Nat.cast_nonneg k) (norm_nonneg η) hδ hη
  simpa only [Int.cast_natCast] using hφ η k z

end Grassmannian.Surface
