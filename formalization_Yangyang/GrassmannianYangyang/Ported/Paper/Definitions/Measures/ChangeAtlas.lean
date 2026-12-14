-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ChangeAtlas.lean (last changed 7f9e95840, sha256 3922362438bcfaf1acb22221edba786eb587b1774684d72d0f2ff42819b892b0).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.ChangeAtlas
public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Liouville
import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.AngularIsometry
import GrassmannianYangyang.Ported.MeasureTheory.Measure.WeightedProbability
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Isometry

/-! # Admissible probabilities and Liouville probability under change of smooth model -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.ChangeAtlas

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M N : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ,B) ∞ M] [TopologicalSpace N] [ChartedSpace B N]
  [IsManifold 𝓘(ℝ,B) ∞ N]

local notation "IB" => 𝓘(ℝ,B)
open SmoothMetric UnitTangent
variable (Φ : M ≃ₘ^∞⟮𝓘(ℝ,B), 𝓘(ℝ,B)⟯ N) (h : SmoothMetric B N)

local notation "g" => (@id (SmoothMetric B M) (Φ.pullbackMetricHomeomorph ⊤ h))

local notation "F" => directions Φ h
variable [CompactSpace M] [T2Space M] [CompactSpace N] [T2Space N]

variable [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]
  [MeasurableSpace N] [BorelSpace N] [SecondCountableTopology N]
  [Nonempty M] [Nonempty N]

omit [T2Space M] [T2Space N] in
theorem map_areaProbability :
    (g).areaProbability.map Φ = h.areaProbability := by
  have he : ((g).area : Measure M).map Φ = h.area := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g).toRiemannianMetric⟩
    let _ : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
    have := (g).continuous_metric
    have := h.continuous_metric
    exact (Φ.toHomeomorph.measurePreserving_riemannianVolume (I := IB) (I' := IB)
      (isometry Φ h).inner_mfderiv).map_eq
  have hm : (g).area.mass = h.area.mass := by
    apply ENNReal.coe_injective
    rw [FiniteMeasure.ennreal_mass, FiniteMeasure.ennreal_mass, ← he,
      Measure.map_apply Φ.continuous.measurable MeasurableSet.univ, Set.preimage_univ]
  apply ProbabilityMeasure.toMeasure_injective
  rw [ProbabilityMeasure.toMeasure_map, areaProbability, areaProbability,
    FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ (g).area_ne_zero,
    FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ h.area_ne_zero,
    hm, Measure.map_smul _ Φ.continuous.measurable.aemeasurable, he]

omit [T2Space M] [CompactSpace N] [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]
  [MeasurableSpace N] [BorelSpace N] [SecondCountableTopology N] [Nonempty M] [Nonempty N] in
theorem map_injective :
    Function.Injective (fun μ : ProbabilityMeasure (g).Sphere ↦ μ.map F) := by
  have hf := ((F).continuous.isClosedEmbedding (bijective Φ h).injective).measurableEmbedding
  intro μ ν he
  exact ProbabilityMeasure.toMeasure_injective (hf.map_injective
    (congrArg ProbabilityMeasure.toMeasure he))

theorem map_admissible (μ : ProbabilityMeasure (g).Sphere) :
    μ.map F ∈ h.admissible ↔ μ ∈ (g).admissible := by
  have hp := (F).continuous.measurable
  have ht (t : ℝ) : (μ.map F).map (h.flow t) = μ.map F ↔ μ.map ((g).flow t) = μ := by
    rw [map_probability_comp μ hp (h.flow.continuous_toFun t).measurable,
      show h.flow t ∘ F = F ∘ (g).flow t from (funext (ChangeAtlas.flow Φ h t)).symm,
      ← map_probability_comp μ ((g).flow.continuous_toFun t).measurable hp]
    exact (map_injective Φ h).eq_iff
  have hr : (μ.map F).map h.reverse = μ.map F ↔ μ.map (g).reverse = μ := by
    rw [map_probability_comp μ hp h.reverse.continuous.measurable,
      show h.reverse ∘ F = F ∘ (g).reverse from (funext (ChangeAtlas.reverse Φ h)).symm,
      ← map_probability_comp μ (g).reverse.continuous.measurable hp]
    exact (map_injective Φ h).eq_iff
  have hb : (μ.map F).map h.base = h.areaProbability ↔ μ.map (g).base = (g).areaProbability := by
    rw [map_probability_comp μ hp h.base.continuous.measurable,
      show h.base ∘ F = Φ ∘ (g).base from rfl,
      ← map_probability_comp μ (g).base.continuous.measurable Φ.continuous.measurable,
      ← map_areaProbability Φ h]
    exact ⟨fun he ↦ ProbabilityMeasure.toMeasure_injective
      (Φ.toHomeomorph.measurableEmbedding.map_injective (congrArg ProbabilityMeasure.toMeasure he)),
      fun he ↦ by rw [he]⟩
  constructor
  · rintro ⟨a,b,c⟩
    exact ⟨fun t ↦ (ht t).mp (a t),hr.mp b,hb.mp c⟩
  · rintro ⟨a,b,c⟩
    exact ⟨fun t ↦ (ht t).mpr (a t),hr.mpr b,hb.mpr c⟩

variable [Fact (finrank ℝ B = 2)]

theorem map_liouville : (g).liouville.map F = h.liouville := by
  have ha (x : M) : ((g).angular x).map F = h.angular (Φ x) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g).toRiemannianMetric⟩
    let _ : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
    let _ : MeasurableSpace (UnitTangent IB M) := (g).sphereMeasurable
    let _ : MeasurableSpace (UnitTangent IB N) := h.sphereMeasurable
    have : BorelSpace (UnitTangent IB M) := (g).sphereBorel
    have : BorelSpace (UnitTangent IB N) := h.sphereBorel
    exact directionMap_angular (isometry Φ h) x
  apply ProbabilityMeasure.toMeasure_injective
  rw [SmoothMetric.liouville, map_mixture _ _ (F).continuous.measurable]
  simp_rw [ha]
  rw [← Measure.bind_map Φ.continuous.measurable.aemeasurable
    (measurable_conditional_law h.angular).aemeasurable,
    ← ProbabilityMeasure.toMeasure_map, map_areaProbability]
  rfl

theorem rigidity (hu : h.admissible = {h.liouville}) :
    (g).admissible = {(g).liouville} := by
  ext μ
  rw [← map_admissible Φ h, hu, Set.mem_singleton_iff, Set.mem_singleton_iff,
    ← map_liouville Φ h]
  exact (map_injective Φ h).eq_iff

end GrassmannianEquidistribution.ChangeAtlas
