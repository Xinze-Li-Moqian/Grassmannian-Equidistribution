module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean.

public import GrassmannianYangyang.Library.Measures.CoverArea
public import GrassmannianYangyang.Library.Dynamics.OrientationCoverEquivariance
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AngularIsometry

/-! # Lemma 2.2 (`lem:orientation-lift`) and descent of rigidity -/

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
open GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang.Library.Dynamics

variable (g : SmoothMetric B M)

local notation "gu" => metric g

theorem sphereProjection_reverse (z : (gu).Sphere) :
    sphereProjection g ((gu).reverse z) = g.reverse (sphereProjection g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact UnitTangent.directionMap_reverse (projection_isometry g) z

theorem sphereDeck_reverse (z : (gu).Sphere) :
    sphereDeck g ((gu).reverse z) = (gu).reverse (sphereDeck g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  exact UnitTangent.directionMap_reverse (deck_isometry g) z

theorem map_angular [Fact (finrank ℝ B = 2)] (x : Mc) :
    ((gu).angular x).map (sphereProjection g) = g.angular (projection B M x) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  let _ : MeasurableSpace (UnitTangent IB Mc) := (gu).sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have : BorelSpace (UnitTangent IB Mc) := (gu).sphereBorel
  exact UnitTangent.directionMap_angular (projection_isometry g) x

variable [CompactSpace M] [T2Space M]

/-- The two preimages of each vector have mass one half, including over
a one-sided periodic orbit. No choice of measurable global sheet is needed. -/
theorem lift_integral (μ : ProbabilityMeasure g.Sphere) (f : C((gu).Sphere, ℝ))
    (s : g.Sphere → (gu).Sphere) (hs : Function.RightInverse s (sphereProjection g)) :
    ∫ z, f z ∂((sphereTwoSheeted g).lift μ : Measure (gu).Sphere) =
      ∫ z, (f (s z) + f (sphereDeck g (s z))) / 2 ∂(μ : Measure g.Sphere) :=
  (sphereTwoSheeted g).integral_lift μ f s hs

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [Nonempty M] [Nonempty (OrientationCover 𝓘(ℝ, B) M)]

theorem lift_admissible {μ : ProbabilityMeasure g.Sphere} (h : μ ∈ g.admissible) :
    (sphereTwoSheeted g).lift μ ∈ (gu).admissible := by
  change IsAdmissible _ _ _ _ μ at h
  refine ⟨fun t ↦ ?_, ?_, ?_⟩
  · rw [(sphereTwoSheeted g).lift_natural (sphereTwoSheeted g) μ
      ((gu).flow t) (g.flow t) ((gu).flow.continuous_toFun t) (g.flow.continuous_toFun t)
      (sphereProjection_flow g t) (fun z ↦ (sphereDeck_flow g t z).symm), h.flowInvariant]
  · rw [(sphereTwoSheeted g).lift_natural (sphereTwoSheeted g) μ
      (gu).reverse g.reverse (gu).reverse.continuous g.reverse.continuous
      (sphereProjection_reverse g) (fun z ↦ (sphereDeck_reverse g z).symm), h.reversalInvariant]
  · rw [(sphereTwoSheeted g).lift_natural (twoSheeted B M) μ
      (gu).base g.base (gu).base.continuous g.base.continuous
      (fun _ ↦ rfl) (fun _ ↦ rfl), h.areaProjection, area_lift]

theorem map_admissible {ν : ProbabilityMeasure (gu).Sphere} (h : ν ∈ (gu).admissible) :
    ν.map (sphereProjection g) ∈ g.admissible := by
  change IsAdmissible _ _ _ _ ν at h
  have hp := (sphereProjection g).continuous.measurable
  refine ⟨fun t ↦ ?_, ?_, ?_⟩
  · rw [map_probability_comp ν hp (g.flow.continuous_toFun t).measurable,
      show g.flow t ∘ sphereProjection g = sphereProjection g ∘ (gu).flow t from
        (funext (sphereProjection_flow g t)).symm,
      ← map_probability_comp ν ((gu).flow.continuous_toFun t).measurable hp, h.flowInvariant]
  · rw [map_probability_comp ν hp g.reverse.continuous.measurable,
      show g.reverse ∘ sphereProjection g = sphereProjection g ∘ (gu).reverse from
        (funext (sphereProjection_reverse g)).symm,
      ← map_probability_comp ν (gu).reverse.continuous.measurable hp, h.reversalInvariant]
  · rw [map_probability_comp ν hp g.base.continuous.measurable,
      show g.base ∘ sphereProjection g = projection B M ∘ (gu).base from rfl,
      ← map_probability_comp ν (gu).base.continuous.measurable
        (projection B M).continuous.measurable, h.areaProjection, map_areaProbability]

variable [Fact (finrank ℝ B = 2)]

theorem map_liouville : (gu).liouville.map (sphereProjection g) = g.liouville := by
  apply ProbabilityMeasure.toMeasure_injective
  rw [SmoothMetric.liouville, map_mixture _ _ (sphereProjection g).continuous.measurable]
  simp_rw [map_angular]
  rw [← Measure.bind_map (projection B M).continuous.measurable.aemeasurable
    (measurable_conditional_law g.angular).aemeasurable,
    ← ProbabilityMeasure.toMeasure_map, map_areaProbability]
  rfl

theorem uniqueness_descends (hu : (gu).admissible = {(gu).liouville}) :
    g.admissible = {g.liouville} := by
  ext μ
  rw [Set.mem_singleton_iff]
  constructor
  · intro h
    have hv := lift_admissible g h
    rw [hu, Set.mem_singleton_iff] at hv
    rw [← (sphereTwoSheeted g).map_lift μ, hv, map_liouville]
  · rintro rfl
    rw [← map_liouville]
    apply map_admissible
    simp [hu]

end GrassmannianYangyang.Library.Measures
