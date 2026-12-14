-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean (last changed 7f9e95840, sha256 7d7738a46c74830d8df2aebaf7ec621f4fe62781d8766b256542de6671fce79d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.MeasureTheory.Measure.WeightedProbability
public import TauCeti.Dynamics.Flow.ClosedOrbit
public import Mathlib.Analysis.Fourier.AddCircle

/-!
# The symmetrized orbital probability in `eq:orbital`

A periodic trajectory is marked and includes a positive period. The
probability on the parameter circle counts that entire period. Symmetry
is imposed only after the orbit has been parametrized.
-/

@[expose] public noncomputable section

open MeasureTheory Set

namespace GrassmannianEquidistribution

variable {Y Z : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z]
  {φ : Flow ℝ Y} (R : C(Y, Y)) (γ : φ.PeriodicTrajectory)

/-- Haar probability on the parameter circle, evaluated along the flow. -/
def orbitProbability : ProbabilityMeasure Y :=
  (@AddCircle.haarAddCircle γ.period _).toProbabilityMeasure.map γ.circleMap

/-- The probability η of the paper. -/
def symmetrizedOrbit : ProbabilityMeasure Y :=
  midpointProbability (orbitProbability γ) ((orbitProbability γ).map R)

theorem integral_orbitProbability (H : C(Y, ℝ)) :
    ∫ y, H y ∂(orbitProbability γ : Measure Y) =
      (∫ t in (0 : ℝ)..γ.period, H (φ t γ.point)) / γ.period := by
  change (∫ y, H y ∂Measure.map γ.circleMap AddCircle.haarAddCircle) = _
  rw [integral_map γ.continuous_circleMap.measurable.aemeasurable
    H.continuous.aestronglyMeasurable, AddCircle.integral_haarAddCircle,
    ← AddCircle.integral_preimage γ.period 0, intervalIntegral.integral_of_le γ.period_pos.le]
  simp only [zero_add, Flow.PeriodicTrajectory.circleMap_coe, smul_eq_mul, div_eq_inv_mul]

theorem flow_map_orbitProbability (t : ℝ) :
    (orbitProbability γ).map (φ t) = orbitProbability γ := by
  apply ProbabilityMeasure.toMeasure_injective
  change Measure.map (φ t) (Measure.map γ.circleMap AddCircle.haarAddCircle) = _
  rw [Measure.map_map (φ.continuous_toFun t).measurable γ.continuous_circleMap.measurable]
  have he : φ t ∘ γ.circleMap = γ.circleMap ∘ fun θ ↦ θ + (t : AddCircle γ.period) :=
    funext fun θ ↦ (γ.circleMap_add_coe θ t).symm
  have hm := measurePreserving_add_right AddCircle.haarAddCircle (t : AddCircle γ.period)
  rw [he, ← Measure.map_map γ.continuous_circleMap.measurable hm.measurable, hm.map_eq]
  rfl

theorem symmetrizedOrbit_map (q : C(Y, Z)) (h : ∀ y, q (R y) = q y) :
    (symmetrizedOrbit R γ).map q = (orbitProbability γ).map q := by
  rw [symmetrizedOrbit, map_midpointProbability _ _ q.continuous.measurable,
    map_probability_comp _ R.continuous.measurable q.continuous.measurable,
    show q ∘ R = (q : Y → Z) from funext h, midpointProbability_self]

theorem symmetrizedOrbit_reversal (hr : Function.Involutive R) :
    (symmetrizedOrbit R γ).map R = symmetrizedOrbit R γ := by
  rw [symmetrizedOrbit, map_midpointProbability _ _ R.continuous.measurable,
    map_probability_comp _ R.continuous.measurable R.continuous.measurable, hr.comp_self]
  have hi : (orbitProbability γ).map id = orbitProbability γ :=
    ProbabilityMeasure.toMeasure_injective Measure.map_id
  rw [hi, midpointProbability_comm]

theorem symmetrizedOrbit_flow (hr : ∀ t y, φ t (R y) = R (φ (-t) y)) (t : ℝ) :
    (symmetrizedOrbit R γ).map (φ t) = symmetrizedOrbit R γ := by
  rw [symmetrizedOrbit, map_midpointProbability _ _ (φ.continuous_toFun t).measurable,
    flow_map_orbitProbability, map_probability_comp _ R.continuous.measurable
      (φ.continuous_toFun t).measurable, show φ t ∘ R = R ∘ φ (-t) from funext (hr t),
    ← map_probability_comp _ (φ.continuous_toFun (-t)).measurable R.continuous.measurable,
    flow_map_orbitProbability]

theorem integral_symmetrizedOrbit [CompactSpace Y] (H : C(Y, ℝ)) :
    ∫ y, H y ∂(symmetrizedOrbit R γ : Measure Y) =
      ((∫ t in (0 : ℝ)..γ.period, H (φ t γ.point)) +
        ∫ t in (0 : ℝ)..γ.period, H (R (φ t γ.point))) / (2 * γ.period) := by
  rw [symmetrizedOrbit, integral_midpointProbability, integral_map_probability]
  have ht := integral_orbitProbability γ (H.comp R)
  simp only [ContinuousMap.comp_apply] at ht
  rw [ht, integral_orbitProbability, ← add_div, div_div, mul_comm γ.period]

/-- Equality of the length-weighted projected summand with the original
arclength integral. It applies to both the base and the line projection. -/
theorem period_mul_integral_projection (q : C(Y, Z)) (h : ∀ y, q (R y) = q y)
    (H : C(Z, ℝ)) :
    γ.period * (∫ z, H z ∂((symmetrizedOrbit R γ).map q : Measure Z)) =
      ∫ t in (0 : ℝ)..γ.period, H (q (φ t γ.point)) := by
  rw [symmetrizedOrbit_map R γ q h, integral_map_probability]
  have ht := integral_orbitProbability γ (H.comp q)
  simp only [ContinuousMap.comp_apply] at ht
  rw [ht, mul_div_cancel₀ _ γ.period_pos.ne']

end GrassmannianEquidistribution
