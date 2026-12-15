module

public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Projection differences and the variance of cap masses

Thresholds are taken in the full closed interval. Strict superlevel sets
allow atoms in the projected law, including at either endpoint.
-/

@[expose] public noncomputable section

open MeasureTheory Set

namespace Grassmannian

variable {X : Type*} [MeasurableSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

/-- Mass above the threshold in a scalar projection. -/
def capMass (f : X → ℝ) (r : ℝ) : ℝ := μ.real {x | r < f x}

private def bitAbove (r a : ℝ) : ℝ := if r < a then 1 else 0

private theorem measurable_bitAbove {Y : Type*} [MeasurableSpace Y] {r a : Y → ℝ}
    (hr : Measurable r) (ha : Measurable a) :
    Measurable fun y ↦ bitAbove (r y) (a y) :=
  Measurable.ite (measurableSet_lt hr ha) measurable_const measurable_const

omit [IsProbabilityMeasure μ] in
private theorem integral_bitAbove {f : X → ℝ} (hf : Measurable f) (r : ℝ) :
    (∫ x, bitAbove r (f x) ∂μ) = capMass μ f r := by
  simpa only [capMass, indicator, mem_ofPred_eq, Pi.one_apply, bitAbove] using
    (integral_indicator_one (μ := μ) (measurableSet_lt (measurable_const (a := r)) hf))

private def disagree (a b r : ℝ) : ℝ :=
  bitAbove r a * (1 - bitAbove r b) + (1 - bitAbove r a) * bitAbove r b

private theorem disagree_eq (a b r : ℝ) :
    disagree a b r = (Ico (min a b) (max a b)).indicator (fun _ ↦ (1 : ℝ)) r := by
  simp only [disagree, bitAbove, indicator, mem_Ico, min_le_iff, lt_max_iff,
    ← not_lt (a := r) (b := a), ← not_lt (a := r) (b := b)]
  by_cases ha : r < a <;> by_cases hb : r < b <;> simp [ha, hb]

private theorem integral_disagree {a b : ℝ} (ha : a ∈ Icc (-1 : ℝ) 1)
    (hb : b ∈ Icc (-1 : ℝ) 1) :
    (∫ r in Icc (-1 : ℝ) 1, disagree a b r) = |a - b| := by
  have hs : Ico (min a b) (max a b) ⊆ Icc (-1 : ℝ) 1 := fun _ hr ↦
    ⟨(le_min ha.1 hb.1).trans hr.1, hr.2.le.trans (max_le ha.2 hb.2)⟩
  simp_rw [disagree_eq]
  rw [setIntegral_indicator measurableSet_Ico, inter_eq_self_of_subset_right hs,
    setIntegral_const, Real.volume_real_Ico, max_sub_min_eq_abs, max_eq_left (abs_nonneg _),
    smul_eq_mul, mul_one, abs_sub_comm]

private theorem integral_disagree_iid {f : X → ℝ} (hf : Measurable f) (r : ℝ) :
    (∫ z, disagree (f z.1) (f z.2) r ∂μ.prod μ) =
      2 * (capMass μ f r * (1 - capMass μ f r)) := by
  have hi : Integrable (fun x ↦ bitAbove r (f x)) μ := by
    refine Integrable.of_bound (measurable_bitAbove measurable_const hf).aestronglyMeasurable 1 ?_
    exact .of_forall fun x ↦ by simp [bitAbove]; split <;> simp
  have hj : Integrable (fun x ↦ 1 - bitAbove r (f x)) μ := (integrable_const (μ := μ) (1:ℝ)).sub hi
  unfold disagree
  rw [integral_add (hi.mul_prod hj) (hj.mul_prod hi),
    integral_prod_mul (fun x ↦ bitAbove r (f x)) (fun x ↦ 1 - bitAbove r (f x)),
    integral_prod_mul (fun x ↦ 1 - bitAbove r (f x)) (fun x ↦ bitAbove r (f x)),
    integral_sub (integrable_const _) hi, integral_bitAbove μ hf]
  simp only [integral_const, probReal_univ, one_smul]
  ring

/-- The iid mean absolute difference expressed as a threshold integral of
Bernoulli disagreements. No regularity of the projected law is needed. -/
theorem integral_abs_sub_iid {f : X → ℝ} (hf : Measurable f)
    (hb : ∀ x, f x ∈ Icc (-1 : ℝ) 1) :
    (∫ z, |f z.1 - f z.2| ∂μ.prod μ) =
      ∫ r in Icc (-1 : ℝ) 1, 2 * (capMass μ f r * (1 - capMass μ f r)) := by
  let d (z : X × X) (r : ℝ) := disagree (f z.1) (f z.2) r
  have hi : Integrable (Function.uncurry d)
      ((μ.prod μ).prod (volume.restrict (Icc (-1 : ℝ) 1))) := by
    have h₁ := measurable_bitAbove (measurable_snd (α := X × X) (β := ℝ))
      (hf.comp (measurable_fst.comp measurable_fst))
    have h₂ := measurable_bitAbove (measurable_snd (α := X × X) (β := ℝ))
      (hf.comp (measurable_snd.comp measurable_fst))
    refine Integrable.of_bound ((h₁.mul (measurable_const.sub h₂)).add
      ((measurable_const.sub h₁).mul h₂)).aestronglyMeasurable 1 ?_
    refine .of_forall fun z ↦ ?_
    simp only [Function.uncurry, d, disagree_eq, indicator]
    split <;> simp
  simpa only [d, integral_disagree (hb _) (hb _), integral_disagree_iid μ hf]
    using integral_integral_swap hi

/-- Disagreement probability of independent Bernoulli trials. -/
def bernoulliDisagreement (p : ℝ) := 2 * (p * (1 - p))

private theorem integrable_disagreement {Y : Type*} [MeasurableSpace Y]
    {ν : Measure Y} [IsFiniteMeasure ν] {p : Y → ℝ} (hp : Measurable p)
    (hb : ∀ y, p y ∈ Icc (0:ℝ) 1) : Integrable (fun y ↦ bernoulliDisagreement (p y)) ν := by
  have hi : Integrable p ν :=
    Integrable.of_bound hp.aestronglyMeasurable 1 (.of_forall fun y ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (hb y).1]; exact (hb y).2)
  refine (hi.mul_bdd (measurable_const.sub hp).aestronglyMeasurable (c := 1) ?_).const_mul 2
  refine .of_forall fun y ↦ ?_
  rw [Pi.sub_apply, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr (hb y).2)]
  exact sub_le_self _ (hb y).1

private theorem integrable_sq_dev {p : X → ℝ} (hp : Measurable p)
    (hb : ∀ x, p x ∈ Icc (0:ℝ) 1) (m : ℝ) :
    Integrable (fun x ↦ (p x - m)^2) μ := by
  have hi : Integrable p μ :=
    Integrable.of_bound hp.aestronglyMeasurable 1 (.of_forall fun y ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (hb y).1]; exact (hb y).2)
  simp only [sq]
  refine (hi.sub (integrable_const m)).mul_bdd (hp.sub measurable_const).aestronglyMeasurable
    (c := 1 + ‖m‖) (.of_forall fun x ↦ (norm_sub_le _ _).trans ?_)
  rw [Real.norm_eq_abs, abs_of_nonneg (hb x).1]
  exact add_le_add_left (hb x).2 _

/-- Averaging Bernoulli parameters gains exactly twice their variance. -/
theorem bernoulliDisagreement_gap {p : X → ℝ} (hp : Measurable p)
    (hb : ∀ x, p x ∈ Icc (0:ℝ) 1) :
    bernoulliDisagreement (∫ x, p x ∂μ) - (∫ x, bernoulliDisagreement (p x) ∂μ) =
      2 * ∫ x, (p x - ∫ y, p y ∂μ)^2 ∂μ := by
  let m := ∫ y, p y ∂μ
  have hi : Integrable p μ :=
    Integrable.of_bound hp.aestronglyMeasurable 1 (.of_forall fun y ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (hb y).1]; exact (hb y).2)
  have hj : Integrable (fun x ↦ p x - m) μ := hi.sub (integrable_const m)
  have h (x : X) : bernoulliDisagreement (p x) + 2 * (p x - m)^2 =
      bernoulliDisagreement m + (2 - 4*m) * (p x - m) := by
    unfold bernoulliDisagreement
    ring
  have h' := congrArg (fun f : X → ℝ ↦ ∫ x, f x ∂μ) (funext h)
  rw [integral_add (integrable_disagreement hp hb) ((integrable_sq_dev μ hp hb m).const_mul 2),
    integral_add (integrable_const _) (hj.const_mul _),
    integral_const_mul, integral_const_mul, integral_sub hi (integrable_const m)] at h'
  simp only [integral_const, probReal_univ, one_smul, m, sub_self, mul_zero, add_zero] at h'
  exact sub_eq_iff_eq_add.mpr (by rw [add_comm]; exact h'.symm)

/-- Equality forces the cap parameter to be constant almost everywhere. -/
theorem bernoulliDisagreement_eq_iff {p : X → ℝ} (hp : Measurable p)
    (hb : ∀ x, p x ∈ Icc (0:ℝ) 1) :
    bernoulliDisagreement (∫ x, p x ∂μ) = (∫ x, bernoulliDisagreement (p x) ∂μ) ↔
      ∀ᵐ x ∂μ, p x = ∫ y, p y ∂μ := by
  rw [← sub_eq_zero, bernoulliDisagreement_gap μ hp hb, mul_eq_zero,
    integral_eq_zero_iff_of_nonneg (fun x ↦ sq_nonneg _) (integrable_sq_dev μ hp hb _)]
  simp [Filter.EventuallyEq, sub_eq_zero]

variable {A : Type*} [MeasurableSpace A] (ν : Measure A) [IsProbabilityMeasure ν]
  {P : A → X → ℝ}

theorem capMass_mem_Icc (f : X → ℝ) (r : ℝ) :
    capMass μ f r ∈ Icc (0 : ℝ) 1 := ⟨measureReal_nonneg, measureReal_le_one⟩

/-- Joint measurability in a projection parameter and the cap threshold. -/
theorem measurable_capMass (hP : Measurable (Function.uncurry P)) :
    Measurable fun z : A × ℝ ↦ capMass μ (P z.1) z.2 := by
  have hp (a : A) : Measurable (P a) := hP.comp (measurable_const.prodMk measurable_id)
  have H : Measurable (fun z : (A × ℝ) × X ↦ bitAbove z.1.2 (P z.1.1 z.2)) :=
    measurable_bitAbove (measurable_snd.comp measurable_fst)
      (hP.comp ((measurable_fst.comp measurable_fst).prodMk measurable_snd))
  simpa only [integral_bitAbove μ (hp _)] using
    (H.stronglyMeasurable.integral_prod_right' (ν := μ)).measurable

private theorem integrable_capAverage (hP : Measurable (Function.uncurry P)) :
    Integrable (fun r ↦ bernoulliDisagreement (∫ a, capMass μ (P a) r ∂ν))
      (volume.restrict (Icc (-1 : ℝ) 1)) := by
  apply integrable_disagreement
  · exact ((measurable_capMass μ hP).stronglyMeasurable.integral_prod_left' (μ := ν)).measurable
  · intro r
    refine ⟨integral_nonneg (fun a ↦ (capMass_mem_Icc μ (P a) r).1), ?_⟩
    simpa using integral_mono_of_nonneg (μ := ν)
      (.of_forall fun a ↦ (capMass_mem_Icc μ (P a) r).1) (integrable_const (1 : ℝ))
      (.of_forall fun a ↦ (capMass_mem_Icc μ (P a) r).2)

/-- Difference between disagreement at the mean cap mass and mean
absolute projection distance for two independent samples. -/
def projectionDeficit (P : A → X → ℝ) : ℝ :=
  (∫ r in Icc (-1 : ℝ) 1, bernoulliDisagreement (∫ a, capMass μ (P a) r ∂ν)) -
    ∫ a, ∫ z, |P a z.1 - P a z.2| ∂μ.prod μ ∂ν

private def thresholdGap (P : A → X → ℝ) (r : ℝ) : ℝ :=
  bernoulliDisagreement (∫ a, capMass μ (P a) r ∂ν) -
    ∫ a, bernoulliDisagreement (capMass μ (P a) r) ∂ν

private theorem projectionDeficit_eq (hP : Measurable (Function.uncurry P))
    (hb : ∀ a x, P a x ∈ Icc (-1 : ℝ) 1) :
    projectionDeficit μ ν P = (∫ r in Icc (-1 : ℝ) 1, thresholdGap μ ν P r) ∧
      Integrable (thresholdGap μ ν P) (volume.restrict (Icc (-1 : ℝ) 1)) := by
  let D (a : A) (r : ℝ) := bernoulliDisagreement (capMass μ (P a) r)
  have hi : Integrable (Function.uncurry D)
      (ν.prod (volume.restrict (Icc (-1 : ℝ) 1))) :=
    integrable_disagreement (measurable_capMass μ hP) (fun _ ↦ capMass_mem_Icc μ _ _)
  have hj := integrable_capAverage μ ν hP
  have hk : Integrable (fun r ↦ ∫ a, D a r ∂ν) (volume.restrict (Icc (-1 : ℝ) 1)) :=
    hi.integral_prod_right
  refine ⟨?_, hj.sub hk⟩
  have h (a : A) : (∫ z, |P a z.1 - P a z.2| ∂μ.prod μ) = ∫ r in Icc (-1 : ℝ) 1, D a r :=
    integral_abs_sub_iid μ (f := P a) (hP.comp (measurable_const.prodMk measurable_id)) (hb a)
  simp_rw [projectionDeficit, h]
  rw [integral_integral_swap hi, ← integral_sub hj hk]
  rfl

private theorem thresholdGap_eq (hP : Measurable (Function.uncurry P)) (r : ℝ) :
    thresholdGap μ ν P r =
      2 * ∫ a, (capMass μ (P a) r - ∫ b, capMass μ (P b) r ∂ν)^2 ∂ν :=
  bernoulliDisagreement_gap ν
    ((measurable_capMass μ hP).comp (measurable_id.prodMk measurable_const))
    (fun a ↦ capMass_mem_Icc μ (P a) r)

/-- The deficit is twice the integral of the variance over directions. -/
theorem projectionDeficit_eq_integral_variance (hP : Measurable (Function.uncurry P))
    (hb : ∀ a x, P a x ∈ Icc (-1 : ℝ) 1) :
    projectionDeficit μ ν P = 2 * ∫ r in Icc (-1 : ℝ) 1,
      ∫ a, (capMass μ (P a) r - ∫ b, capMass μ (P b) r ∂ν)^2 ∂ν := by
  simp_rw [(projectionDeficit_eq μ ν hP hb).1, thresholdGap_eq μ ν hP, integral_const_mul]

theorem projectionDeficit_nonneg (hP : Measurable (Function.uncurry P))
    (hb : ∀ a x, P a x ∈ Icc (-1 : ℝ) 1) : 0 ≤ projectionDeficit μ ν P := by
  rw [projectionDeficit_eq_integral_variance μ ν hP hb]
  exact mul_nonneg (by norm_num) (integral_nonneg (fun _ ↦ integral_nonneg (fun _ ↦ sq_nonneg _)))

/-- Equality holds precisely when almost every threshold has essentially
constant cap mass across the projection parameters. -/
theorem projectionDeficit_eq_zero_iff (hP : Measurable (Function.uncurry P))
    (hb : ∀ a x, P a x ∈ Icc (-1 : ℝ) 1) :
    projectionDeficit μ ν P = 0 ↔
      ∀ᵐ r ∂volume.restrict (Icc (-1 : ℝ) 1), ∀ᵐ a ∂ν,
        capMass μ (P a) r = ∫ b, capMass μ (P b) r ∂ν := by
  obtain ⟨he, hi⟩ := projectionDeficit_eq μ ν hP hb
  have hn : 0 ≤ thresholdGap μ ν P := by
    intro r
    rw [thresholdGap_eq μ ν hP, Pi.zero_apply]
    exact mul_nonneg (by norm_num) (integral_nonneg (fun _ ↦ sq_nonneg _))
  rw [he, integral_eq_zero_iff_of_nonneg hn hi]
  apply Filter.eventually_congr
  refine .of_forall fun r ↦ ?_
  exact sub_eq_zero.trans (bernoulliDisagreement_eq_iff ν
    ((measurable_capMass μ hP).comp (measurable_id.prodMk measurable_const))
    (fun a ↦ capMass_mem_Icc μ (P a) r))

end Grassmannian
