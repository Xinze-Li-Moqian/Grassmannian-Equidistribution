module
public import Grassmannian.Analysis.Fourier.SineSeries
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Function.StronglyMeasurable.Basic

/-!
# From the individual short-arc identities to the energy and injectivity
The crossing law may be signed. It is represented by an integrable
density s on a positive measure space. No absolute continuity on the base
or uniform lower bound on the crossing angles enters the summation.
-/

@[expose] public noncomputable section
open Filter Real Set MeasureTheory
open scoped Topology
namespace Grassmannian.Optimization.Angular

/-- Index n corresponds to the angular mode 2(n+1). -/
def coeff (n : ℕ) : ℝ := (4 / π) / (4 * (n + 1 : ℝ)^2 - 1)

def kernel (n : ℕ) (θ : ℝ) : ℝ :=
  (1 - Real.cos (2 * (n + 1 : ℝ) * θ)) / |Real.sin θ|

theorem coeff_pos (n : ℕ) : 0 < coeff n := by
  have h : 0 < 4 * (n + 1 : ℝ)^2 - 1 := by nlinarith [Nat.cast_nonneg (α := ℝ) n]
  unfold coeff
  positivity

theorem kernel_nonneg (n : ℕ) (θ : ℝ) : 0 ≤ kernel n θ :=
  div_nonneg (sub_nonneg.mpr (Real.cos_le_one _)) (abs_nonneg _)

/-- Normalize the positive Fourier expansion by the actual crossing sine. -/
theorem partition {θ : ℝ} (h : Real.sin θ ≠ 0) :
    HasSum (fun n ↦ coeff n * kernel n θ) 1 := by
  have hs := ((Surfaces.sineSeries.1 0).sub (Surfaces.sineSeries.1 θ)).div_const |Real.sin θ|
  simp only [mul_zero, Real.cos_zero,Real.sin_zero,abs_zero,sub_zero,sub_sub_cancel,
    div_self (abs_ne_zero.mpr h)] at hs
  apply hs.congr
  intro n
  apply Finset.sum_congr rfl
  intro i _
  unfold coeff kernel
  ring

variable {Z : Type*} [MeasurableSpace Z] {μ : Measure Z} {θ s : Z → ℝ}

/-- The total signed crossing rate is recovered from the individual
mode identities. Integrability of s is enough, even for arbitrarily
small positive crossing angles. -/
theorem energy (hθ : Measurable θ) (ht : ∀ᵐ z ∂μ, Real.sin (θ z) ≠ 0)
    (hs : Integrable s μ) (E : ℕ → ℝ)
    (mode : ∀ n, (∫ z, s z * kernel n (θ z) ∂μ) = -E n) :
    HasSum (fun n ↦ coeff n * E n) (-(∫ z, s z ∂μ)) := by
  let F := fun n z ↦ coeff n * (s z * kernel n (θ z))
  let B := fun n z ↦ |s z| * (coeff n * kernel n (θ z))
  have hb : ∀ᵐ z ∂μ, HasSum (fun n ↦ B n z) |s z| := by
    filter_upwards [ht] with z hz
    simpa only [B,mul_one] using (partition hz).mul_left |s z|
  have hi : Integrable (fun z ↦ ∑' n, B n z) μ :=
    hs.abs.congr (hb.mono fun _ h ↦ h.tsum_eq.symm)
  have hall : HasSum (fun n ↦ ∫ z, F n z ∂μ) (∫ z, s z ∂μ) := by
    refine hasSum_integral_of_dominated_convergence B ?_ ?_
      (hb.mono fun z hz ↦ hz.summable) hi ?_
    · intro n
      have hm : Measurable (fun z ↦ kernel n (θ z)) := by
        unfold kernel
        exact (measurable_const.sub ((measurable_const.mul hθ).cos)).div (hθ.sin.norm)
      exact (hs.aestronglyMeasurable.mul hm.aestronglyMeasurable).const_mul _
    · intro n
      exact Eventually.of_forall fun z ↦ by
        dsimp [F,B]
        rw [abs_mul,abs_mul,abs_of_pos (coeff_pos n),
          abs_of_nonneg (kernel_nonneg n (θ z)),mul_left_comm]
    · filter_upwards [ht] with z hz
      have hlim := (partition hz).mul_left (s z)
      rw [mul_one] at hlim
      exact hlim.congr (fun n ↦ Finset.sum_congr rfl (fun i _ ↦ mul_left_comm _ _ _))
  apply hall.neg.congr
  intro n
  simp only [F,integral_const_mul,mode,mul_neg,neg_neg]

theorem strict_energy (hθ : Measurable θ) (ht : ∀ᵐ z ∂μ, Real.sin (θ z) ≠ 0)
    (hs : Integrable s μ) (E : ℕ → ℝ) (hn : ∀ n, 0 ≤ E n)
    (mode : ∀ n, (∫ z, s z * kernel n (θ z) ∂μ) = -E n) :
    (∫ z, s z ∂μ) ≤ 0 ∧ ((∫ z, s z ∂μ) = 0 ↔ ∀ n, E n = 0) := by
  have he := energy hθ ht hs E mode
  have hp (n : ℕ) := mul_nonneg (coeff_pos n).le (hn n)
  refine ⟨neg_nonneg.mp (HasSum.nonneg hp he),?_⟩
  constructor
  · intro hz n
    have h := he.summable.le_tsum n (fun j _ ↦ hp j)
    rw [he.tsum_eq,hz,neg_zero] at h
    exact le_antisymm (nonpos_of_mul_nonpos_right h (coeff_pos n)) (hn n)
  · intro h
    have := he.tsum_eq
    simp only [h,mul_zero,tsum_zero] at this
    exact neg_eq_zero.mp this.symm

end Grassmannian.Optimization.Angular

