module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Covering
import Mathlib.Algebra.GroupWithZero.Units.Fintype

/-! # Area in the orientation double cover (`lem:orientation-lift`) -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

open GrassmannianEquidistribution GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Library.Measures

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M
open scoped NNReal ENNReal

variable [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M]
variable (g : SmoothMetric B M)

local notation "gu" => metric g

theorem map_area :
    ((gu).area : Measure Mc).map (projection B M) = (2 : ℝ≥0∞) • (g.area : Measure M) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := (gu).continuous_metric
  have he := (quotient B M).map_riemannianVolume (projection_isometry g).inner_mfderiv
  rw [Nat.card_eq_fintype_card, Fintype.card_units_int, Nat.cast_ofNat] at he
  exact he

theorem area_mass : (gu).area.mass = 2 * g.area.mass := by
  apply ENNReal.coe_injective
  rw [FiniteMeasure.ennreal_mass, ENNReal.coe_mul, FiniteMeasure.ennreal_mass,
    ← Set.preimage_univ (f := (projection B M : Mc → M)),
    ← Measure.map_apply (projection B M).continuous.measurable MeasurableSet.univ]
  rw [map_area, smul_apply, smul_eq_mul]
  simp

theorem deck_area :
    ((gu).area : Measure Mc).map (deck B M) = (gu).area := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := (gu).continuous_metric
  have he := (quotient B M).measurePreserving_smul_riemannianVolume
    (projection_isometry g).inner_mfderiv (-1)
  have hd : (fun x : Mc ↦ (-1 : ℤˣ) • x) = (deck B M : Mc → Mc) :=
    funext VectorBundleOrientationCover.neg_one_smul_eq_deck
  rw [hd] at he
  exact he.map_eq

variable [Nonempty M] [Nonempty (OrientationCover 𝓘(ℝ, B) M)]

theorem map_areaProbability :
    (gu).areaProbability.map (projection B M) = g.areaProbability := by
  apply ProbabilityMeasure.toMeasure_injective
  rw [ProbabilityMeasure.toMeasure_map, SmoothMetric.areaProbability,
    SmoothMetric.areaProbability, FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _
      (gu).area_ne_zero, FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
    area_mass, Measure.map_smul _ (projection B M).continuous.measurable.aemeasurable, map_area]
  ext1 s _hs
  simp only [smul_apply, ENNReal.smul_def, smul_eq_mul, ← mul_assoc]
  congr 1
  rw [mul_inv_rev, ENNReal.coe_mul, mul_assoc]
  norm_num
  rw [ENNReal.inv_mul_cancel (by norm_num : (2 : ℝ≥0∞) ≠ 0) (by simp), mul_one]

variable [T2Space M]

theorem area_lift :
    (twoSheeted B M).lift g.areaProbability = (gu).areaProbability := by
  apply TwoSheeted.lift_unique (hp := map_areaProbability g)
  apply ProbabilityMeasure.toMeasure_injective
  rw [ProbabilityMeasure.toMeasure_map, SmoothMetric.areaProbability,
    FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ (gu).area_ne_zero,
    Measure.map_smul _ (deck B M).continuous.measurable.aemeasurable, deck_area]

end GrassmannianYangyang.Library.Measures
