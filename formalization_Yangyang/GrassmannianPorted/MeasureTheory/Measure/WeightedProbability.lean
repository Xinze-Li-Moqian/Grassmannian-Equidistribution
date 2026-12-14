-- Ported from formalization/GrassmannianEquidistribution/MeasureTheory/Measure/WeightedProbability.lean (last changed 7f9e95840, sha256 04b7f2921cd392e30e24f2223e738e921d96f885764718487b8be64677591f4d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure

/-!
# Probability measures obtained by averaging finitely many probabilities
-/

@[expose] public noncomputable section

open MeasureTheory Set

namespace GrassmannianEquidistribution

variable {Y Z W ι : Type*} [MeasurableSpace Y] [MeasurableSpace Z] [MeasurableSpace W]

theorem map_probability_comp (μ : ProbabilityMeasure Y) {f : Y → Z} {g : Z → W}
    (hf : Measurable f) (hg : Measurable g) :
    (μ.map f).map g = μ.map (g ∘ f) :=
  ProbabilityMeasure.toMeasure_injective (Measure.map_map hg hf)

theorem integral_map_probability [TopologicalSpace Y] [TopologicalSpace Z]
    [BorelSpace Y] [BorelSpace Z] (μ : ProbabilityMeasure Y) (q : C(Y, Z)) (H : C(Z, ℝ)) :
    ∫ z, H z ∂(μ.map q : Measure Z) = ∫ y, H (q y) ∂(μ : Measure Y) :=
  integral_map q.continuous.measurable.aemeasurable H.continuous.aestronglyMeasurable

variable (s : Finset ι) (w : ι → ℝ) (h : ∀ i ∈ s, 0 ≤ w i)
  (ht : 0 < ∑ i ∈ s, w i) (μ : ι → ProbabilityMeasure Y)

/-- Normalize by the actual total weight, even when the indices repeat a measure. -/
def weightedProbability : ProbabilityMeasure Y :=
  ⟨∑ i ∈ s, ENNReal.ofReal (w i / ∑ j ∈ s, w j) • (μ i : Measure Y), by
    constructor
    simp only [sum_apply, smul_apply, measure_univ, smul_eq_mul, mul_one]
    rw [← ENNReal.ofReal_sum_of_nonneg (fun i hi ↦ div_nonneg (h i hi) ht.le),
      ← Finset.sum_div, div_self ht.ne', ENNReal.ofReal_one]⟩

theorem weightedProbability_apply (A : Set Y) :
    (weightedProbability s w h ht μ : Measure Y) A =
      ∑ i ∈ s, ENNReal.ofReal (w i / ∑ j ∈ s, w j) * (μ i : Measure Y) A := by
  simp only [weightedProbability, ProbabilityMeasure.coe_mk, sum_apply,
    smul_apply, smul_eq_mul]

theorem map_weightedProbability {f : Y → Z} (hf : Measurable f) :
    (weightedProbability s w h ht μ).map f =
      weightedProbability s w h ht (fun i ↦ (μ i).map f) := by
  apply ProbabilityMeasure.toMeasure_injective
  ext1 A hA
  simp only [ProbabilityMeasure.map_apply' _ hf.aemeasurable hA, weightedProbability_apply]

theorem integral_weightedProbability [TopologicalSpace Y] [CompactSpace Y] [BorelSpace Y]
    (H : C(Y, ℝ)) :
    ∫ y, H y ∂(weightedProbability s w h ht μ : Measure Y) =
      (∑ i ∈ s, w i * ∫ y, H y ∂(μ i : Measure Y)) / (∑ i ∈ s, w i) := by
  have hi (i : ι) : Integrable H (μ i : Measure Y) :=
    H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  simp only [weightedProbability, ProbabilityMeasure.coe_mk]
  rw [integral_finsetSum_measure (fun i _ ↦ (hi i).smul_measure ENNReal.ofReal_ne_top),
    Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i his
  rw [integral_smul_measure, ENNReal.toReal_ofReal (div_nonneg (h i his) ht.le),
    smul_eq_mul, div_mul_eq_mul_div]

/-- Average the pushforwards by two maps, with equal weights. -/
def midpointProbability (α β : ProbabilityMeasure Y) : ProbabilityMeasure Y :=
  ⟨(2 : ENNReal)⁻¹ • ((α : Measure Y) + (β : Measure Y)), by
    constructor
    simp only [smul_apply, add_apply, measure_univ, smul_eq_mul, one_add_one_eq_two]
    exact ENNReal.inv_mul_cancel (by norm_num) (by simp)⟩

theorem midpointProbability_comm (α β : ProbabilityMeasure Y) :
    midpointProbability α β = midpointProbability β α := by
  apply ProbabilityMeasure.toMeasure_injective
  simp only [midpointProbability, ProbabilityMeasure.coe_mk, add_comm]

theorem midpointProbability_self (α : ProbabilityMeasure Y) :
    midpointProbability α α = α := by
  apply ProbabilityMeasure.toMeasure_injective
  ext1 A _hA
  simp only [midpointProbability, ProbabilityMeasure.coe_mk, smul_apply, add_apply,
    smul_eq_mul, ← two_mul, ← mul_assoc, ENNReal.inv_mul_cancel (by norm_num : (2 : ENNReal) ≠ 0)
      (by simp), one_mul]

theorem map_midpointProbability (α β : ProbabilityMeasure Y) {f : Y → Z} (hf : Measurable f) :
    (midpointProbability α β).map f = midpointProbability (α.map f) (β.map f) := by
  apply ProbabilityMeasure.toMeasure_injective
  ext1 A hA
  rw [ProbabilityMeasure.map_apply' _ hf.aemeasurable hA]
  simp only [midpointProbability, ProbabilityMeasure.coe_mk, smul_apply, add_apply,
    ProbabilityMeasure.map_apply' _ hf.aemeasurable hA]

theorem integral_midpointProbability [TopologicalSpace Y] [CompactSpace Y] [BorelSpace Y]
    (α β : ProbabilityMeasure Y) (H : C(Y, ℝ)) :
    ∫ y, H y ∂(midpointProbability α β : Measure Y) =
      ((∫ y, H y ∂(α : Measure Y)) + ∫ y, H y ∂(β : Measure Y)) / 2 := by
  have hi (ν : ProbabilityMeasure Y) : Integrable H (ν : Measure Y) :=
    H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  simp only [midpointProbability, ProbabilityMeasure.coe_mk, integral_smul_measure,
    integral_add_measure (hi α) (hi β), ENNReal.toReal_inv, ENNReal.toReal_ofNat, smul_eq_mul,
    div_eq_inv_mul]

end GrassmannianEquidistribution
