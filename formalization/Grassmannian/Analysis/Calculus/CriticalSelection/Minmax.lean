module

public import Mathlib.MeasureTheory.Measure.FiniteMeasure
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.MeasureTheory.Function.LocallyIntegrable

/-!
# Conformal comparison of min-max values

A family consists of the mass measures of its individual slices at one fixed
metric. The infimum runs over families, and each family contributes the supremum
of the slice masses. Along a conformal ray the same families can be used, with
each slice mass integrated against the conformal length factor.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set
open scoped Topology

namespace Grassmannian.CriticalSelection

variable {X : Type*} [MeasurableSpace X] {f : X → ℝ} {W : ℝ → ℝ}
  {S : Set (Set (FiniteMeasure X))}

/-- Defining the infimum by upper bounds on all slices allows unbounded
families, and requires no minimizing or maximizing family to exist. -/
def RayMinmax (f : X → ℝ) (S : Set (Set (FiniteMeasure X))) (W : ℝ → ℝ) : Prop :=
  ∀ t, IsGLB {r : ℝ | ∃ s ∈ S, ∀ μ ∈ s,
    (∫ x, Real.exp (t * f x) ∂(μ : Measure X)) ≤ r} (W t)

variable [TopologicalSpace X] [BorelSpace X] [CompactSpace X]

/-- Every positive length factor is controlled by the uniform test bound,
independently of the slice, family, and extremal value. -/
theorem RayMinmax.compare (h : RayMinmax f S W) (hf : Continuous f) {K : ℝ}
    (hK : ∀ x, |f x| ≤ K) (t s : ℝ) : W t ≤ Real.exp (|t - s| * K) * W s := by
  let c := Real.exp (|t - s| * K)
  have hc : 0 < c := Real.exp_pos _
  rw [mul_comm _ (W s), ← div_le_iff₀ hc]
  apply (h s).2
  rintro r ⟨U, hU, hr⟩
  rw [div_le_iff₀ hc, mul_comm r]
  apply (h t).1
  refine ⟨U, hU, fun μ hμ ↦ ?_⟩
  apply le_trans _ (mul_le_mul_of_nonneg_left (hr μ hμ) hc.le)
  rw [← integral_const_mul]
  have hi (u : ℝ) : Integrable (fun x ↦ Real.exp (u * f x)) (μ : Measure X) :=
    (continuous_const.mul hf).rexp.integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  apply integral_mono (hi t) ((hi s).const_mul c)
  intro x
  change Real.exp (t * f x) ≤ Real.exp (|t - s| * K) * Real.exp (s * f x)
  rw [← Real.exp_add, Real.exp_le_exp, ← sub_le_iff_le_add, ← sub_mul]
  apply (le_abs_self _).trans
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (hK x) (abs_nonneg _)

/-- A fixed min-max description gives continuity even without control of any
choice of critical representatives. -/
theorem RayMinmax.continuous (h : RayMinmax f S W) (hf : Continuous f) : Continuous W := by
  obtain ⟨K, hK⟩ := isCompact_univ.exists_bound_of_continuousOn hf.continuousOn
  have hk (x) : |f x| ≤ K := hK x (mem_univ _)
  rw [continuous_iff_continuousAt]
  intro t
  have hx : Tendsto (fun s ↦ Real.exp (|s - t| * K)) (𝓝 t) (𝓝 1) := by
    simpa using ((((continuous_id.sub continuous_const).abs.mul continuous_const).rexp :
      Continuous (fun s : ℝ ↦ Real.exp (|s - t| * K))).tendsto t)
  have hl : Tendsto (fun s ↦ W t / Real.exp (|s - t| * K)) (𝓝 t) (𝓝 (W t)) := by
    have h := (tendsto_const_nhds (x := W t)).div hx one_ne_zero
    rw [div_one] at h
    exact h
  have hu : Tendsto (fun s ↦ Real.exp (|s - t| * K) * W t) (𝓝 t) (𝓝 (W t)) := by
    simpa using hx.mul_const (W t)
  refine hl.squeeze hu (fun s ↦ ?_) (fun s ↦ h.compare hf hk s t)
  rw [div_le_iff₀ (Real.exp_pos _), mul_comm (W s), abs_sub_comm s t]
  exact h.compare hf hk t s

end Grassmannian.CriticalSelection
