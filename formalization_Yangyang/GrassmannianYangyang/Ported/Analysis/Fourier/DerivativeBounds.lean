-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/DerivativeBounds.lean (last changed d40ad8a472, sha256 8d32927f30225803c0774b0cdb9e4790a24be95636e57a045447167eb6a6c66f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Analytic.Growth
public import GrassmannianYangyang.Ported.Analysis.Analytic.TaylorCriterion
public import Mathlib.Analysis.Fourier.FourierTransformDeriv
import Mathlib.Analysis.Fourier.Inversion

/-!
# Derivative estimates from a sequence of Fourier bounds

For order n we invert the derivative of the cutoff product with index
n + dim E + 1. The fixed loss makes the controlling weight integrable.
-/

public section

open Filter MeasureTheory
open scoped FourierTransform ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {f : E → ℂ} {p : E}

theorem derivative_bound_of_fourier (hf : ContDiff ℝ ∞ f) (hs : HasCompactSupport f)
    {n q : ℕ} (hq : Module.finrank ℝ E < q) {A : ℝ}
    (h : ∀ η : E, (1 + ‖η‖) ^ (n + q) * ‖𝓕 f η‖ ≤ A) (x : E) :
    ‖iteratedFDeriv ℝ n f x‖ ≤
      (2 * Real.pi * ‖-innerSL ℝ (E := E)‖) ^ n * A * ∫ η : E, ((1 + ‖η‖) ^ q)⁻¹ := by
  let W := fun η : E ↦ ((1 + ‖η‖) ^ q)⁻¹
  let R := 2 * Real.pi * ‖-innerSL ℝ (E := E)‖
  have hR : 0 ≤ R := by unfold R; positivity
  have hW : Integrable W := by
    have hi := integrable_one_add_norm (E := E) (μ := volume) (r := q)
      (by exact_mod_cast hq)
    have he (x : E) : (1 + ‖x‖) ^ (-(q : ℝ)) = W x := by
      rw [Real.rpow_neg (by positivity), Real.rpow_natCast]
    simpa only [he] using hi
  have hi (j : ℕ) : Integrable (iteratedFDeriv ℝ j f) :=
    (hf.continuous_iteratedFDeriv (by simp)).integrable_of_hasCompactSupport
      (hs.iteratedFDeriv j)
  have hb (η : E) : ‖𝓕 (iteratedFDeriv ℝ n f) η‖ ≤ R ^ n * A * W η := by
    rw [Real.fourier_iteratedFDeriv (N := ⊤) hf (fun j _ ↦ hi j) (by simp)]
    refine (VectorFourier.norm_fourierPowSMulRight_le _ _ _ _).trans ?_
    change R ^ n * ‖η‖ ^ n * ‖𝓕 f η‖ ≤ _
    rw [mul_assoc (R ^ n), mul_assoc (R ^ n)]
    refine mul_le_mul_of_nonneg_left ?_ (pow_nonneg hR _)
    unfold W
    rw [← div_eq_mul_inv, le_div_iff₀ (by positivity)]
    refine le_trans ?_ (h η)
    rw [pow_add, mul_right_comm]
    gcongr
    exact le_add_of_nonneg_left zero_le_one
  have hc : Continuous (𝓕 (iteratedFDeriv ℝ n f)) :=
    VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar
      (innerSL ℝ).continuous₂ (hi n)
  have hi' : Integrable (𝓕 (iteratedFDeriv ℝ n f)) :=
    (hW.const_mul (R ^ n * A)).mono' hc.aestronglyMeasurable (ae_of_all _ hb)
  have he := (hi n).fourierInv_fourier_eq hi'
    ((hf.continuous_iteratedFDeriv (by simp)).continuousAt (x := x))
  rw [← he, Real.fourierInv_eq_fourier_neg]
  refine (Real.norm_fourier_le_integral_norm _ _).trans
    ((integral_mono hi'.norm (hW.const_mul (R ^ n * A)) hb).trans ?_)
  rw [integral_const_mul]

/-- All cutoff products agree on the same neighborhood. We only need
the Fourier estimate of the matching order for each product. -/
theorem analyticAt_of_fourier_sequence (hf : ContDiff ℝ ∞ f)
    (F : ℕ → E → ℂ) (hF : ∀ n, ContDiff ℝ ∞ (F n)) (hs : ∀ n, HasCompactSupport (F n))
    (he : ∀ᶠ x in 𝓝 p, ∀ n, F n x = f x) {D : ℝ} (hD : 1 ≤ D)
    (h : ∀ N : ℕ, 1 ≤ N → ∀ η : E, (1 + ‖η‖) ^ N * ‖𝓕 (F N) η‖ ≤ D * (D * N) ^ N) :
    AnalyticAt ℝ f p := by
  let q := Module.finrank ℝ E + 1
  let R := 2 * Real.pi * ‖-innerSL ℝ (E := E)‖
  let S := ∫ η : E, ((1 + ‖η‖) ^ q)⁻¹
  have hS : 0 ≤ S := integral_nonneg fun _ ↦ by positivity
  have hR : 0 ≤ R := by unfold R; positivity
  have hD' := zero_le_one.trans hD
  obtain ⟨C, hC, hc⟩ := analytic_growth_shift q (mul_nonneg hD' hS) hD'
  let A := max C (D * S * (D * q) ^ q)
  have hCA : C ≤ A := le_max_left _ _
  have hC' := zero_le_one.trans hC
  have hA := hC'.trans hCA
  have hq : Module.finrank ℝ E < q := Nat.lt_succ_self _
  refine analyticAt_of_derivative_growth hf hA (B := 1 + R * C) (by positivity) ?_
  filter_upwards [eventually_eventually_nhds.mpr he] with x hx n
  have heq : F (n + q) =ᶠ[𝓝 x] f := hx.mono fun y hy ↦ hy _
  rw [← (heq.iteratedFDeriv ℝ n).eq_of_nhds]
  have hnq : 1 ≤ n + q := by omega
  refine (derivative_bound_of_fourier (hF _) (hs _) hq (h (n + q) hnq) x).trans ?_
  change R ^ n * (D * (D * ↑(n + q)) ^ (n + q)) * S ≤ _
  rw [Nat.cast_add]
  rcases n.eq_zero_or_pos with hz | hn
  · subst n
    simp only [Nat.cast_zero, zero_add, pow_zero, one_mul, mul_one]
    rw [mul_right_comm]
    exact le_max_right _ _
  calc
    _ = R ^ n * (D * S * (D * ((n : ℝ) + q)) ^ (n + q)) := by ring
    _ ≤ R ^ n * (C * (C * n) ^ n) := mul_le_mul_of_nonneg_left (hc n hn) (by positivity)
    _ = C * (R * C * n) ^ n := by simp only [mul_pow]; ring
    _ ≤ _ := by
      have hle : R * C ≤ 1 + R * C := le_add_of_nonneg_left zero_le_one
      gcongr

end GrassmannianEquidistribution.Microlocal
