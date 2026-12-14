-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseIntegral.lean (last changed d40ad8a47, sha256 0a8f53fc06ec9b81ea33906048f2df5fd80e072c4a0e13b781635bd26f8c9722).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.PhaseDirection
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.WeightedLeibniz
public import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Real.Pi.Bounds
import TauCeti.Analysis.Calculus.LineDeriv.IntegrationByParts
import TauCeti.Analysis.Fourier.FourierCharDeriv

/-!
# Analytic nonstationary phase at a fixed direction

Use the adjoint amplitude operator from the transport equation with a
single direction. The Fourier character in this section has frequency 2π.
-/

@[expose] public section

noncomputable section

open MeasureTheory TestFunction TopologicalSpace LineDeriv
open scoped Distributions FourierTransform ContDiff RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {φ : 𝓓(Ω, ℂ)}

/-- The coefficient appearing in Tau Ceti's expansion of the Fourier
transform of a pullback, before the covolume normalization. -/
def phaseIntegral (f : E → E) (φ : 𝓓(Ω, ℂ)) (ζ η : E) : ℂ :=
  ∫ x, φ x * 𝐞 (⟪f x, ζ⟫ - ⟪x, η⟫)

theorem phaseIntegral_le (f : E → E) {K : Compacts E} (hs : tsupport φ ⊆ K)
    {B : ℝ} (hb : ∀ x, ‖φ x‖ ≤ B) (ζ η : E) :
    ‖phaseIntegral f φ ζ η‖ ≤ B * volume.real (K : Set E) := by
  rw [phaseIntegral, ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := (K : Set E))
    (fun x hx ↦ by simp [image_eq_zero_of_notMem_tsupport fun h ↦ hx (hs h)])]
  exact norm_setIntegral_le_of_norm_le_const K.isCompact.measure_lt_top (fun x _ ↦ by
    simpa using hb x)

variable {f : E → E} {v ζ η : E} {g : E → ℝ}

private theorem phase_step (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (h : ∀ x ∈ tsupport φ, phaseSlope f v (x, ζ, η) * g x = ‖(ζ, η)‖) :
    phaseIntegral f (transportStep (fun _ : Unit ↦ v) (fun _ ↦ hg) φ) ζ η =
      (-(2 * Real.pi * Complex.I * ‖(ζ, η)‖) : ℂ) * phaseIntegral f φ ζ η := by
  let Φ := fun x ↦ ⟪f x, ζ⟫ - ⟪x, η⟫
  let ψ := smulLeftCLM' hg φ
  have hΦ : ContDiff ℝ ∞ Φ :=
    (hf.inner ℝ contDiff_const).sub (contDiff_id.inner ℝ contDiff_const)
  have he (x : E) : fderiv ℝ Φ x v = phaseSlope f v (x, ζ, η) := by
    unfold Φ phaseSlope
    change (fderiv ℝ ((fun x ↦ ⟪f x, ζ⟫) - fun x ↦ ⟪id x, η⟫) x) v = _
    rw [fderiv_sub ((hf.differentiable (by simp) x).inner ℝ (differentiableAt_const ζ))
      (differentiableAt_id.inner ℝ (differentiableAt_const η))]
    change (fderiv ℝ (fun x ↦ ⟪f x, ζ⟫) x) v - (fderiv ℝ (fun x ↦ ⟪id x, η⟫) x) v = _
    rw [fderiv_inner_apply ℝ
      (hf.differentiable (by simp) x) (differentiableAt_const ζ),
      fderiv_inner_apply ℝ differentiableAt_id (differentiableAt_const η)]
    simp
  have hibp := TauCeti.integral_bilinear_fderiv_right_eq_neg_left_of_hasCompactSupport
    (μ := volume) (ContinuousLinearMap.mul ℝ ℂ) (f := fun x ↦ (𝐞 (Φ x) : ℂ))
    (g := (ψ : E → ℂ)) (fun _ _ ↦ hΦ.fourierChar.contDiffAt.of_le (by simp))
    (ψ.contDiff.of_le (by simp)) ψ.hasCompactSupport v
  simp only [ContinuousLinearMap.mul_apply'] at hibp
  have hpt (x : E) : fderiv ℝ (fun y ↦ (𝐞 (Φ y) : ℂ)) x v * ψ x =
      (2 * Real.pi * Complex.I * ‖(ζ, η)‖) * (φ x * 𝐞 (Φ x)) := by
    rw [Real.fderiv_fourierChar_comp_apply (hΦ.differentiable (by simp) x), he]
    simp only [ψ, smulLeftCLM'_apply, Complex.real_smul]
    by_cases hx : x ∈ tsupport φ
    · rw [← h x hx]
      push_cast
      ring
    · simp [image_eq_zero_of_notMem_tsupport hx]
  simp_rw [hpt] at hibp
  rw [integral_const_mul, ← neg_mul] at hibp
  simp only [phaseIntegral, transportStep, Fintype.sum_unique, lineDerivOp_apply_eq_fderiv]
  refine Eq.trans (integral_congr_ae (Filter.Eventually.of_forall fun x ↦ ?_)) hibp
  exact mul_comm _ _

theorem phase_iterate (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (h : ∀ x ∈ tsupport φ, phaseSlope f v (x, ζ, η) * g x = ‖(ζ, η)‖) (k : ℕ) :
    phaseIntegral f ((transportStep (fun _ : Unit ↦ v) (fun _ ↦ hg))^[k] φ) ζ η =
      (-(2 * Real.pi * Complex.I * ‖(ζ, η)‖) : ℂ) ^ k * phaseIntegral f φ ζ η := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', phase_step hf hg (fun x hx ↦ h x
      (tsupport_iterate_transportStep (fun _ : Unit ↦ v) _ φ k hx)), ih, pow_succ', ← mul_assoc]

/-- Account for all derivatives of the amplitude, including those falling
on the reciprocal of the directional phase derivative. -/
theorem phase_bound_of_scaled_cutoff (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 1 ≤ R) (hv : ‖v‖ ≤ C)
    {K : Compacts E} (hs : tsupport φ ⊆ K)
    (h : ∀ x ∈ K, phaseSlope f v (x, ζ, η) * g x = ‖(ζ, η)‖ ∧
        ∀ j : ℕ, ‖iteratedFDeriv ℝ j g x‖ ≤ C * C ^ j * j.factorial)
    {q : ℕ} (hq : 2 * C * q ≤ R)
    (hφ : ∀ n ≤ q, ∀ x, ‖iteratedFDeriv ℝ n (φ : E → ℂ) x‖ ≤ M * R ^ n) :
    (1 + ‖(ζ, η)‖) ^ q * ‖phaseIntegral f φ ζ η‖ ≤
      M * volume.real (K : Set E) * (2 * (1 + C * (2 * C)) * R) ^ q := by
  let r := ‖(ζ, η)‖
  have hr : 0 ≤ r := norm_nonneg _
  obtain ⟨k, hk, he⟩ : ∃ k ≤ q, (1 + r) ^ q ≤ 2 ^ q * r ^ k := by
    rcases le_total r 1 with h₁ | h₁
    · refine ⟨0, Nat.zero_le _, ?_⟩
      rw [pow_zero, mul_one]
      exact pow_le_pow_left₀ (by positivity) (by linarith) _
    · refine ⟨q, le_rfl, ?_⟩
      rw [← mul_pow]
      exact pow_le_pow_left₀ (by positivity) (by linarith) _
  let ψ := (transportStep (fun _ : Unit ↦ v) (fun _ ↦ hg))^[k] φ
  have hR' := zero_le_one.trans hR
  have hψ (x : E) : ‖ψ x‖ ≤ M * ((1 + ‖v‖ * (2 * C)) * R) ^ k := by
    simpa [ψ, norm_iteratedFDeriv_zero] using
      (iterate_transportStep_bound (fun _ : Unit ↦ v) (fun _ ↦ hg) φ hs hC hM hR'
        (fun x hx _ ↦ (h x hx).2) hq hφ k 0 (by omega) x)
  have hb := phaseIntegral_le f
    ((tsupport_iterate_transportStep (fun _ : Unit ↦ v) (fun _ ↦ hg) φ k).trans hs) hψ ζ η
  rw [phase_iterate hf hg (fun x hx ↦ (h x (hs hx)).1), norm_mul, norm_pow, norm_neg,
    norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hr] at hb
  have hπ : 1 ≤ ‖(2 * Real.pi : ℂ)‖ := by
    rw [norm_mul, Complex.norm_ofNat, Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le]
    linarith [Real.pi_gt_three]
  have hmul : r ≤ ‖(2 * Real.pi : ℂ)‖ * r := le_mul_of_one_le_left hr hπ
  have hstep : 1 ≤ (1 + C * (2 * C)) * R :=
    one_le_mul_of_one_le_of_one_le (le_add_of_nonneg_right (by positivity)) hR
  calc
    _ ≤ 2 ^ q * r ^ k * ‖phaseIntegral f φ ζ η‖ :=
      mul_le_mul_of_nonneg_right he (norm_nonneg _)
    _ ≤ 2 ^ q * (‖(2 * Real.pi : ℂ)‖ * r) ^ k * ‖phaseIntegral f φ ζ η‖ := by gcongr
    _ ≤ 2 ^ q * (M * ((1 + ‖v‖ * (2 * C)) * R) ^ k * volume.real (K : Set E)) := by
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left hb (by positivity)
    _ ≤ 2 ^ q * (M * ((1 + C * (2 * C)) * R) ^ q * volume.real (K : Set E)) := by
      have hm := measureReal_nonneg (μ := volume) (s := (K : Set E))
      gcongr
      exact le_trans (pow_le_pow_left₀ (by positivity) (by gcongr) _) (pow_le_pow_right₀ hstep hk)
    _ = _ := by simp only [mul_pow]; ring

end GrassmannianEquidistribution.Microlocal
