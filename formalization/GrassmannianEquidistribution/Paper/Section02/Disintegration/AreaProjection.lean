module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Unnormalized
public import GrassmannianEquidistribution.Paper.Section02.Disintegration.Proof

/-!
# From invariant finite measures with area projection to probabilities

This fixes the factor A_g in `eq:liouville-current`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

namespace SmoothMetric

variable (g : SmoothMetric B M)

theorem exists_admissible_of_area_projection (ν : FiniteMeasure g.Sphere)
    (hf : ∀ t, (ν : Measure g.Sphere).map (g.flow t) = ν)
    (hr : (ν : Measure g.Sphere).map g.reverse = ν)
    (hp : (ν : Measure g.Sphere).map g.base = g.area) :
    ∃ μ ∈ g.admissible, ν = g.area.mass • μ.toFiniteMeasure ∧
      (g.area : Measure M).bind (fiberKernel g.base μ) = (ν : Measure g.Sphere) := by
  let _ := g.liouville.nonempty
  have hm := g.mass_eq_area_of_projection ν hp
  have hν : ν ≠ 0 :=
    ν.mass_ne_zero_iff.mp (hm.trans_ne (g.area.mass_ne_zero_iff.mpr g.area_ne_zero))
  have h := ν.toMeasure_normalize_eq_of_ne_zero hν
  rw [hm] at h
  have ha : ν.normalize ∈ g.admissible := by
    refine ⟨fun t ↦ ProbabilityMeasure.toMeasure_injective ?_,
      ProbabilityMeasure.toMeasure_injective ?_, ProbabilityMeasure.toMeasure_injective ?_⟩
    · change (ν.normalize : Measure g.Sphere).map (g.flow t) = ν.normalize
      rw [h, Measure.map_smul _ (g.flow.continuous_toFun t).measurable.aemeasurable, hf]
    · change (ν.normalize : Measure g.Sphere).map g.reverse = ν.normalize
      rw [h, Measure.map_smul _ g.reverse.continuous.measurable.aemeasurable, hr]
    · change (ν.normalize : Measure g.Sphere).map g.base = g.area.normalize
      rw [h, Measure.map_smul _ g.base.continuous.measurable.aemeasurable, hp,
        g.area.toMeasure_normalize_eq_of_ne_zero g.area_ne_zero]
  have e := ν.self_eq_mass_smul_normalize
  rw [hm] at e
  refine ⟨ν.normalize, ha, e, ?_⟩
  have he : (g.area : Measure M) = g.area.mass • (g.areaProbability : Measure M) :=
    congrArg FiniteMeasure.toMeasure g.area.self_eq_mass_smul_normalize
  rw [he, Measure.bind_smul _ _ (fiberKernel g.base ν.normalize).aemeasurable,
    g.disintegrate_admissible ha]
  exact congrArg FiniteMeasure.toMeasure e.symm

end SmoothMetric
end GrassmannianEquidistribution
