module

public import Grassmannian.Analysis.Calculus.ScalarSpectral
public import Grassmannian.Analysis.Calculus.CriticalSelection.Secant
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# Endpoint corrections and normalization of a finite sum of lengths

The endpoint part of a first variation is cancelled by a scalar correction that
vanishes on closed configurations. The logarithmic derivative of the weighted
sum is then the length-weighted mean of the individual logarithmic derivatives.
Subtracting half the logarithm of area removes the Weyl factor.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology ContDiff

namespace Grassmannian.CriticalSelection

variable {D E : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {τ : D →L[ℝ] ℝ} {p : D}

/-- Correct the length by the initial covector applied to the difference
between the final and initial positions in a common coordinate chart. -/
def corrected (T : D → ℝ) (P : D → E →L[ℝ] ℝ) (X Y : D → E) (x : D) : ℝ :=
  T x - P x (Y x - X x)

/-- At a closed configuration the differential of the initial covector drops
out, leaving just the metric variation. -/
theorem corrected_critical {T : D → ℝ} {P : D → E →L[ℝ] ℝ} {X Y : D → E}
    {a : ℝ} (hT : ContDiffAt ℝ ∞ T p) (hP : ContDiffAt ℝ ∞ P p)
    (hX : ContDiffAt ℝ ∞ X p) (hY : ContDiffAt ℝ ∞ Y p) (hcl : Y p = X p)
    (hvar : ∀ v, fderiv ℝ T p v = T p * a * τ v +
      P p (fderiv ℝ Y p v - fderiv ℝ X p v)) :
    corrected T P X Y p = T p ∧ ContDiffAt ℝ ∞ (corrected T P X Y) p ∧
      HasFDerivAt (corrected T P X Y) ((T p * a) • τ) p := by
  refine ⟨by simp [corrected, hcl], hT.sub (hP.clm_apply (hY.sub hX)), ?_⟩
  have h := (hT.differentiableAt (by simp)).hasFDerivAt.sub
    ((hP.differentiableAt (by simp)).hasFDerivAt.clm_apply
      ((hY.differentiableAt (by simp)).hasFDerivAt.sub
        (hX.differentiableAt (by simp)).hasFDerivAt))
  simp only [Pi.sub_apply, hcl, sub_self, map_zero, add_zero] at h
  convert h using 1
  · rfl
  apply ContinuousLinearMap.ext
  intro v
  change T p * a * τ v = fderiv ℝ T p v - P p (fderiv ℝ Y p v - fderiv ℝ X p v)
  rw [hvar, add_sub_cancel_right]

/-- The logarithmic scale of a two-dimensional area. -/
def areaPotential (A : ℝ → ℝ) (t : ℝ) := Real.log (A t) / 2

/-- Differentiating the area scale gives the area mean. -/
theorem areaPotential_deriv {A : ℝ → ℝ} {t a : ℝ} (hA : 0 < A t)
    (hd : HasDerivAt A (2 * A t * a) t) : HasDerivAt (areaPotential A) a t := by
  convert (hd.log hA.ne').div_const 2 using 1
  · rfl
  field_simp

variable {ι : Type*} {s : Finset ι} {m a : ι → ℝ} {H : ι → D → ℝ} {B : ℝ → ℝ} {b : ℝ}

/-- A fixed positive combination, normalized by a potential depending only
on the parameter. -/
def normalizedSum (τ : D →L[ℝ] ℝ) (B : ℝ → ℝ) (s : Finset ι) (m : ι → ℝ)
    (H : ι → D → ℝ) (x : D) : ℝ :=
  Real.log (∑ i ∈ s, m i * H i x) - B (τ x)

/-- A critical representation for the individual lengths gives a critical
representation for the normalized sum and an upper bound by one summand. -/
theorem normalizedSum_critical
    (hB : ContDiffAt ℝ ∞ B (τ p)) (hdB : HasDerivAt B b (τ p))
    (hH : ∀ i ∈ s, ContDiffAt ℝ ∞ (H i) p)
    (hdH : ∀ i ∈ s, HasFDerivAt (H i) ((H i p * a i) • τ) p)
    (hm : ∀ i ∈ s, 0 ≤ m i * H i p) (hpos : 0 < ∑ i ∈ s, m i * H i p) :
    ContDiffAt ℝ ∞ (normalizedSum τ B s m H) p ∧
      ∃ i ∈ s, ∃ d ≤ a i - b, ∀ v, fderiv ℝ (normalizedSum τ B s m H) p v = d * τ v := by
  let L := fun x ↦ ∑ i ∈ s, m i * H i x
  have hL : ContDiffAt ℝ ∞ L p := ContDiffAt.sum (f := fun i x ↦ m i * H i x)
    fun i hi ↦ contDiffAt_const.mul (hH i hi)
  let u := ∑ i ∈ s, m i * H i p * a i
  have hdL : HasFDerivAt L (u • τ) p := by
    unfold u
    rw [Finset.sum_smul]
    apply HasFDerivAt.fun_sum (A := fun i x ↦ m i * H i x)
    intro i hi
    rw [mul_assoc, mul_smul]
    exact (hdH i hi).const_mul (m i)
  obtain ⟨i, hi, hile⟩ := Grassmannian.exists_ge_weighted_mean (v := a) hm hpos
  refine ⟨(hL.log hpos.ne').sub (hB.comp _ τ.contDiff.contDiffAt),
    i, hi, u / L p - b, sub_le_sub_right hile _, fun v ↦ ?_⟩
  have hd : HasFDerivAt (normalizedSum τ B s m H) ((L p)⁻¹ • (u • τ) - b • τ) p :=
    (hdL.log hpos.ne').sub (hdB.comp_hasFDerivAt p τ.hasFDerivAt)
  rw [hd.fderiv]
  change (L p)⁻¹ * (u * τ v) - b * τ v = _
  ring


/-- Only two pointwise asymptotics are needed, and their common positive
Weyl constant cancels with the common scale. -/
theorem normalized_endpoint_limit {α β c : ℝ} {A : ℝ → ℝ}
    {W : ℕ → ℝ → ℝ} {scale : ℕ → ℝ}
    (hα : 0 < A α) (hβ : 0 < A β) (hc : 0 < c)
    (hscale : ∀ n, 0 < scale n) (hWα : ∀ n, 0 < W n α) (hWβ : ∀ n, 0 < W n β)
    (hαlim : Tendsto (fun n ↦ W n α / scale n) atTop (𝓝 (c * √(A α))))
    (hβlim : Tendsto (fun n ↦ W n β / scale n) atTop (𝓝 (c * √(A β)))) :
    Tendsto (fun n ↦ (Real.log (W n β) - areaPotential A β) -
      (Real.log (W n α) - areaPotential A α)) atTop (𝓝 0) := by
  have h₁ := (hαlim.log (by positivity)).sub_const (areaPotential A α)
  have h₂ := (hβlim.log (by positivity)).sub_const (areaPotential A β)
  have he := h₂.sub h₁
  have hbase (x) (hx : 0 < A x) :
      Real.log (c * √(A x)) - areaPotential A x = Real.log c := by
    rw [Real.log_mul hc.ne' (by positivity), Real.log_sqrt hx.le, areaPotential,
      add_sub_cancel_right]
  rw [hbase _ hα, hbase _ hβ, sub_self] at he
  refine he.congr fun n ↦ ?_
  rw [Real.log_div (hWβ n).ne' (hscale n).ne', Real.log_div (hWα n).ne' (hscale n).ne']
  ring

end Grassmannian.CriticalSelection
