module

public import Grassmannian.Analysis.Microlocal.SmoothVertical
public import TauCeti.Analysis.Distribution.WaveFrontSet.Basic
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity
import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Analysis.PSeries

/-!
# Wave front sets of positive Fourier parts

One may integrate the uniform angular estimate against any probability
measure. Two extra derivatives make the bounds summable in the fibre
frequencies. This gives the cone inclusion for the positive series,
also after adjoining a zeroth mode from a second probability measure.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module TestFunction Distribution MeasureTheory
open scoped Distributions RealInnerProductSpace ContDiff Manifold Topology

namespace Grassmannian

/-- Rapid decay in every cone strictly on the negative side of a given vector
restricts all smooth wave front directions to the corresponding closed half-space. -/
theorem waveFront_nonnegative_of_decay {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {Ω : Opens E} (v : 𝓓'(Ω, ℂ)) (V : E)
    (h : ∀ φ : 𝓓(Ω, ℂ), ∀ δ : ℝ, 0 < δ → ∀ N : ℕ, ∃ C : ℝ, ∀ η : E,
      δ * ‖η‖ < -(2 * π) * ⟪V, η⟫ → (1 + ‖η‖) ^ N * ‖v.localFourier φ η‖ ≤ C)
    {z ξ : E} (hw : (z, ξ) ∈ v.waveFrontSet) : 0 ≤ ⟪ξ, V⟫ := by
  obtain ⟨hz, hξ, hns⟩ := mem_waveFrontSet_iff.mp hw
  rw [real_inner_comm]
  by_contra! hneg
  have hpos : 0 < -(2 * π) * ⟪V, ξ⟫ := mul_pos_of_neg_of_neg (neg_neg_of_pos (by positivity)) hneg
  let δ := (-(2 * π) * ⟪V, ξ⟫ / 2) / ‖ξ‖
  have hδ : 0 < δ := div_pos (half_pos hpos) (norm_pos_iff.mpr hξ)
  let Γ : Set E := {η | δ * ‖η‖ < -(2 * π) * ⟪V, η⟫}
  have hopen : IsOpen Γ := isOpen_lt (continuous_const.mul continuous_norm)
    (continuous_const.mul (continuous_const.inner continuous_id))
  have hmem : ξ ∈ Γ := by
    change _ / ‖ξ‖ * ‖ξ‖ < _
    rw [div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hξ)]
    exact half_lt_self hpos
  have hcone : ∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ := by
    intro t ht η hη
    simp only [Γ, mem_ofPred_eq, norm_smul, Real.norm_of_nonneg ht.le,
      real_inner_smul_right] at hη ⊢
    rw [mul_left_comm δ, mul_left_comm (-(2 * π))]
    exact mul_lt_mul_of_pos_left hη ht
  obtain ⟨φ, W, _, hzW, hφ, _⟩ := TestFunction.exists_eqOn_one_tsupport_subset
    (n := ⊤) (𝕜 := ℂ) (Ω := Ω) (univ_mem (f := 𝓝 z)) hz
  exact hns <| isMicrolocallySmoothAt_iff.mpr
    ⟨φ, by rw [hφ hzW]; exact one_ne_zero, Γ, hopen, hmem, hcone, h φ δ hδ⟩

namespace Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  [T2Space M] [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)]

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "V" => L (0,1)
local notation "S" => UnitTangent 𝓘(ℝ, B) M
local notation "D" => (S → ℂ) → ℂ

/-- The bound is independent of the probability against which the mode is paired. -/
theorem AngularFrame.bound_pairing_negative (c : AngularFrame o ∞)
    (φ : 𝓓(c.smoothDomain L, ℂ)) {δ : ℝ} (hδ : 0 < δ) (N : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (η : E), δ * ‖η‖ < -(2 * π) * ⟪V, η⟫ →
      ∀ (μ : Measure S) [IsProbabilityMeasure μ] (k : ℕ),
        (1 + ‖η‖) ^ N * ‖pairing μ (dualMode o k (c.waveTest φ η))‖ ≤
          (((k : ℝ) + 1) ^ 2)⁻¹ * C := by
  obtain ⟨C, hC, hφ⟩ := c.bound_dualMode_negative φ hδ N
  refine ⟨C, hC, fun η hη μ _ k ↦ ?_⟩
  rw [mul_comm, ← le_div_iff₀ (by positivity), pairing]
  refine (norm_integral_le_of_norm_le_const (μ := μ) (C := (((k : ℝ) + 1) ^ 2)⁻¹ * C /
    (1 + ‖η‖) ^ N) (Eventually.of_forall fun z ↦ ?_)).trans (by simp)
  rw [le_div_iff₀ (by positivity), mul_comm, le_inv_mul_iff₀ (by positivity)]
  exact hφ η hη k z

/-- The strictly positive sum and a separately normalized zeroth mode may have
different source measures. Neither invariance nor admissibility is needed here. -/
theorem waveFront_nonnegative_of_positive_sum
    (μ ν : Measure S) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (u F : D)
    (a b : ℂ)
    (hsum : ∀ f : S → ℂ, SmoothTest o f →
      HasSum (fun n : ℕ ↦ pairing μ (dualMode o ((n : ℤ) + 1) f)) (u f))
    (hF : ∀ f : S → ℂ, SmoothTest o f →
      F f = a * pairing ν (dualMode o 0 f) + b * u f)
    (c : AngularFrame o ∞) (v : 𝓓'(c.smoothDomain L, ℂ))
    (hlaw : ∀ φ : 𝓓(c.smoothDomain L, ℂ), v.complexPairing φ = F (c.source.indicator (φ ∘ c.chart L)))
    {z ξ : E} (hw : (z, ξ) ∈ v.waveFrontSet) : 0 ≤ ⟪ξ, V⟫ := by
  refine waveFront_nonnegative_of_decay v V (fun φ δ hδ N ↦ ?_) hw
  obtain ⟨C, hC, hφ⟩ := c.bound_pairing_negative φ hδ N
  let w := fun n : ℕ ↦ (((n : ℝ) + 1) ^ 2)⁻¹
  have hs : Summable w := by
    simpa only [w, Nat.cast_add, Nat.cast_one] using
      (summable_nat_add_iff 1).mpr (Real.summable_nat_pow_inv.mpr (by decide : 1 < 2))
  have ht := ((summable_nat_add_iff 1).mpr hs).hasSum.mul_right C
  refine ⟨‖a‖ * C + ‖b‖ * ((∑' n : ℕ, w (n + 1)) * C), fun η hη ↦ ?_⟩
  let f := c.waveTest φ η
  have hf : SmoothTest o f := c.smoothTest_waveTest φ η
  let r := (1 + ‖η‖) ^ N
  have hr : 0 ≤ r := by unfold r; positivity
  have hu : r * ‖u f‖ ≤ (∑' n : ℕ, w (n + 1)) * C := by
    have h := (hsum f hf).mul_left (r : ℂ)
    rw [← Real.norm_of_nonneg hr, ← Complex.norm_real, ← norm_mul]
    apply h.norm_le_of_bounded ht
    intro n
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr]
    simpa only [Nat.cast_add, Nat.cast_one, w] using hφ η hη μ (n + 1)
  have hz : r * ‖pairing ν (dualMode o 0 f)‖ ≤ C := by
    simpa only [Nat.cast_zero, zero_add, one_pow, inv_one, one_mul] using hφ η hη ν 0
  have he : v.localFourier φ η = F f := by rw [localFourier_def, hlaw]; rfl
  rw [he, hF _ hf]
  refine (mul_le_mul_of_nonneg_left (norm_add_le _ _) hr).trans ?_
  rw [mul_add, norm_mul, norm_mul, mul_left_comm r ‖a‖, mul_left_comm r ‖b‖]
  exact add_le_add (mul_le_mul_of_nonneg_left hz (norm_nonneg _))
    (mul_le_mul_of_nonneg_left hu (norm_nonneg _))

end Surface

end Grassmannian
