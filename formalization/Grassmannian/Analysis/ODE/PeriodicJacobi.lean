module

public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.DiscreteSubset

/-! # A weighted periodic Jacobi equation

Consider j'' + (K − λ a) j = 0 with matching Cauchy data up to a common
sign at the ends of the interval. For two different parameters the
Wronskian gives orthogonality in the weight a. The weight is allowed to
vanish off a short interval. Uniqueness of the initial value problem
still makes the weighted square integral strictly positive. The chosen
solutions therefore form a discrete subset of the second countable
space of continuous real functions with the compact-open topology.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory TopologicalSpace
open scoped Topology

namespace Grassmannian

namespace PeriodicJacobi

variable {T σ α β : ℝ} {K a j k q : ℝ → ℝ}

/-- Green's identity for two periodic or two antiperiodic solutions. -/
theorem orthogonal (hσ : σ ^ 2 = 1) (ha : Continuous a) (hne : α ≠ β)
    (hj : ContDiff ℝ 2 j) (he : ∀ t, deriv (deriv j) t = -(K t - α * a t) * j t)
    (hjT : j T = σ * j 0) (hdjT : deriv j T = σ * deriv j 0)
    (hk : ContDiff ℝ 2 k) (hf : ∀ t, deriv (deriv k) t = -(K t - β * a t) * k t)
    (hkT : k T = σ * k 0) (hdkT : deriv k T = σ * deriv k 0) :
    (∫ t in (0 : ℝ)..T, a t * j t * k t) = 0 := by
  let W := fun t ↦ deriv j t * k t - j t * deriv k t
  have hW (t : ℝ) : HasDerivAt W ((α - β) * (a t * j t * k t)) t := by
    have dj := (hj.differentiable (by norm_num) t).hasDerivAt
    have dk := (hk.differentiable (by norm_num) t).hasDerivAt
    have ddj := (hj.differentiable_deriv_two t).hasDerivAt
    have ddk := (hk.differentiable_deriv_two t).hasDerivAt
    refine ((ddj.mul dk).sub (dj.mul ddk)).congr_deriv ?_
    rw [he, hf]
    ring
  have hw : W T = W 0 := by
    unfold W
    rw [hjT, hdjT, hkT, hdkT]
    linear_combination (deriv j 0 * k 0 - j 0 * deriv k 0) * hσ
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ ↦ hW t)
    ((continuous_const.mul ((ha.mul hj.continuous).mul hk.continuous)).intervalIntegrable 0 T)
  rw [intervalIntegral.integral_const_mul, hw, sub_self] at hftc
  exact (mul_eq_zero.mp hftc).resolve_left (sub_ne_zero.mpr hne)

/-- Vanishing on an open interval propagates to the right endpoint. -/
private theorem zero_at_end (hq : Continuous q) (hj : ContDiff ℝ 2 j)
    (he : ∀ t, deriv (deriv j) t = q t * j t) {t₀ : ℝ} (h₀ : t₀ ≤ T)
    (hz : j =ᶠ[𝓝 t₀] fun _ ↦ 0) : j T = 0 ∧ deriv j T = 0 := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := t₀) (b := T)).exists_bound_of_continuousOn hq.continuousOn
  let f := fun t ↦ (j t, deriv j t)
  let f' := fun t ↦ (deriv j t, q t * j t)
  have hd (t) : HasDerivAt f (f' t) t := by
    have d := (hj.differentiable (by norm_num) t).hasDerivAt
    have dd := (hj.differentiable_deriv_two t).hasDerivAt
    rw [he] at dd
    exact d.prodMk dd
  have hb (t) (ht : t ∈ Ico t₀ T) : ‖f' t‖ ≤ max 1 C * ‖f t‖ := by
    simp only [f, f', Prod.norm_def, norm_mul]
    refine max_le ?_ (mul_le_mul ((hC t (Ico_subset_Icc_self ht)).trans (le_max_right _ _))
      (le_max_left _ _) (norm_nonneg _) (zero_le_one.trans (le_max_left _ _)))
    exact (le_max_right _ _).trans (le_mul_of_one_le_left (by positivity) (le_max_left _ _))
  have hz' : f t₀ = 0 :=
    Prod.ext hz.self_of_nhds (hz.deriv_eq.trans (deriv_const _ _))
  have hend := eq_zero_of_abs_deriv_le_mul_abs_self_of_eq_zero_right
    (HasDerivAt.continuousOn fun t _ ↦ hd t) (fun t _ ↦ (hd t).hasDerivWithinAt)
    hz' hb T (right_mem_Icc.mpr h₀)
  exact ⟨congrArg Prod.fst hend, congrArg Prod.snd hend⟩

/-- The solution cannot vanish on the entire subinterval where a is positive. -/
theorem positive (hσ : σ ^ 2 = 1) (hT : 0 < T) (hq : Continuous q) (ha : Continuous a)
    (hn : ∀ t, 0 ≤ a t) (hp : ∃ t ∈ Ioo (0 : ℝ) T, 0 < a t)
    (hj : ContDiff ℝ 2 j) (he : ∀ t, deriv (deriv j) t = q t * j t)
    (hj₀ : j 0 ≠ 0 ∨ deriv j 0 ≠ 0) (hjT : j T = σ * j 0) (hdjT : deriv j T = σ * deriv j 0) :
    0 < ∫ t in (0 : ℝ)..T, a t * j t * j t := by
  apply intervalIntegral.integral_pos hT ((ha.mul hj.continuous).mul hj.continuous).continuousOn
  · intro t _
    rw [mul_assoc]
    exact mul_nonneg (hn t) (mul_self_nonneg _)
  · obtain ⟨t, ht, hat⟩ := hp
    by_contra! hh
    have hz : j =ᶠ[𝓝 t] fun _ ↦ 0 := by
      filter_upwards [isOpen_Ioo.mem_nhds ht, ha.continuousAt.eventually (lt_mem_nhds hat)]
        with s hs hsa
      by_contra hn
      have hpos : 0 < a s * j s * j s := by
        rw [mul_assoc]
        exact mul_pos hsa (mul_self_pos.mpr hn)
      exact (hh s (Ioo_subset_Icc_self hs)).not_gt hpos
    obtain ⟨h₁, h₂⟩ := zero_at_end hq hj he ht.2.le hz
    have hne : σ ≠ 0 := by intro h; simp [h] at hσ
    rw [hjT, mul_eq_zero, or_iff_right hne] at h₁
    rw [hdjT, mul_eq_zero, or_iff_right hne] at h₂
    exact hj₀.elim (fun h ↦ h h₁) (fun h ↦ h h₂)

/-- Continuous functionals separating a family of points make it countable. -/
private theorem countable_separated {X ι : Type*} [TopologicalSpace X] [SecondCountableTopology X]
    (J : ι → X) (F : ι → X → ℝ) (hF : ∀ i, Continuous (F i))
    (hp : ∀ i, 0 < F i (J i)) (hz : ∀ i j, i ≠ j → F i (J j) = 0) : Countable ι := by
  have hs : ∀ i j, 0 < F i (J j) → i = j := fun i j h ↦ by
    by_contra hne
    exact h.ne' (hz i j hne)
  have hinj : Function.Injective J := fun i j h ↦ hs i j (h ▸ hp i)
  have hd : IsDiscrete (range J) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨{x | 0 < F i x}, isOpen_lt continuous_const (hF i), ?_⟩
    ext x
    constructor
    · rintro ⟨h, j, rfl⟩
      exact mem_singleton_iff.mpr (congrArg J (hs i j h).symm)
    · rintro rfl
      exact ⟨hp i, mem_range_self i⟩
  have : Countable (range J) :=
    (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete hd
  exact Function.Injective.countable (f := rangeFactorization J) (fun _ _ hij ↦
    hinj (congrArg Subtype.val hij))

end PeriodicJacobi

/-- For a fixed sign, at most countably many parameters admit a nonzero
Jacobi solution with the prescribed matching of the Cauchy data. -/
theorem countable_signed_periodic_jacobi {K a : ℝ → ℝ} {T σ : ℝ} (hσ : σ ^ 2 = 1)
    (hT : 0 < T) (hK : Continuous K) (ha : Continuous a)
    (hn : ∀ t, 0 ≤ a t) (hp : ∃ t ∈ Ioo (0 : ℝ) T, 0 < a t) :
    {r : ℝ | ∃ j : ℝ → ℝ, ContDiff ℝ 2 j ∧
      (∀ t, deriv (deriv j) t = -(K t - r * a t) * j t) ∧
      (j 0 ≠ 0 ∨ deriv j 0 ≠ 0) ∧ j T = σ * j 0 ∧ deriv j T = σ * deriv j 0}.Countable := by
  let A := {r : ℝ | ∃ j : ℝ → ℝ, ContDiff ℝ 2 j ∧
    (∀ t, deriv (deriv j) t = -(K t - r * a t) * j t) ∧
    (j 0 ≠ 0 ∨ deriv j 0 ≠ 0) ∧ j T = σ * j 0 ∧ deriv j T = σ * deriv j 0}
  change Countable A
  choose j hj he h0 ht hd using (fun r : A ↦ r.property)
  let J : A → C(ℝ, ℝ) := fun r ↦ ⟨j r, (hj r).continuous⟩
  let F := fun (r : A) (f : C(ℝ, ℝ)) ↦ ∫ t in (0 : ℝ)..T, a t * j r t * f t
  refine PeriodicJacobi.countable_separated J F (fun r ↦ ?_) (fun r ↦ ?_) (fun r s hrs ↦ ?_)
  · refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (f := fun (f : C(ℝ, ℝ)) t ↦ a t * j r t * f t) ?_ _ _
    exact ((ha.comp continuous_snd).mul ((hj r).continuous.comp continuous_snd)).mul continuous_eval
  · exact PeriodicJacobi.positive hσ hT (hK.sub (continuous_const.mul ha)).neg ha hn hp
      (hj r) (he r) (h0 r) (ht r) (hd r)
  · exact PeriodicJacobi.orthogonal hσ ha (Subtype.coe_ne_coe.mpr hrs)
      (hj r) (he r) (ht r) (hd r) (hj s) (he s) (ht s) (hd s)

/-- In particular the periodic boundary problem has only countably many
exceptional parameters. This statement includes repeated marked periods. -/
theorem countable_periodic_jacobi {K a : ℝ → ℝ} {T : ℝ}
    (hT : 0 < T) (hK : Continuous K) (ha : Continuous a)
    (hn : ∀ t, 0 ≤ a t) (hp : ∃ t ∈ Ioo (0 : ℝ) T, 0 < a t) :
    {r : ℝ | ∃ j : ℝ → ℝ, ContDiff ℝ 2 j ∧
      (∀ t, deriv (deriv j) t = -(K t - r * a t) * j t) ∧
      (j 0 ≠ 0 ∨ deriv j 0 ≠ 0) ∧ j T = j 0 ∧ deriv j T = deriv j 0}.Countable := by
  simpa only [one_mul] using
    countable_signed_periodic_jacobi (σ := 1) (by norm_num) hT hK ha hn hp

end Grassmannian
