module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability

@[expose] public noncomputable section

open GrassmannianEquidistribution MeasureTheory Module Set
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.ParallelLaw

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

/-- The equal mixture of a section and its reversal, when the base motion preserves area. -/
theorem existsSectionMeasure (g : SmoothMetric B M) (v : C(M, UnitSphere g))
    (hv : ∀ x, g.base (v x) = x) (motion : ℝ → C(M, M))
    (hflow : ∀ t x, g.flow t (v x) = v (motion t x))
    (harea : ∀ t, g.areaProbability.map (motion t) = g.areaProbability)
    (hproper : (range v ∪ range (g.reverse ∘ v))ᶜ.Nonempty) :
    ∃ μ : ProbabilityMeasure (UnitSphere g), μ ∈ admissible g ∧ μ ≠ liouville g ∧
      ∀ f : C(UnitSphere g, ℝ), (∫ z, f z ∂(μ : Measure (UnitSphere g))) =
        ∫ x, (f (v x) + f (reversal g (v x))) / 2 ∂(areaProbability g : Measure M) := by
  let ν := g.areaProbability.map v
  let μ := midpointProbability ν (ν.map g.reverse)
  have hvm := v.continuous.measurable
  have hrm := g.reverse.continuous.measurable
  have hbase : ν.map g.base = g.areaProbability := by
    dsimp only [ν]
    rw [map_probability_comp _ hvm g.base.continuous.measurable,
      show g.base ∘ v = id from funext hv]
    exact ProbabilityMeasure.toMeasure_injective Measure.map_id
  have hνflow (t : ℝ) : ν.map (g.flow t) = ν := by
    dsimp only [ν]
    rw [map_probability_comp _ hvm (g.flow.continuous_toFun t).measurable,
      show g.flow t ∘ v = v ∘ motion t from funext (hflow t),
      ← map_probability_comp _ (motion t).continuous.measurable hvm, harea]
  refine ⟨μ, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro t
    dsimp only [μ]
    rw [map_midpointProbability _ _ (g.flow.continuous_toFun t).measurable, hνflow,
      map_probability_comp _ hrm (g.flow.continuous_toFun t).measurable,
      show g.flow t ∘ g.reverse = g.reverse ∘ g.flow (-t) from funext (g.flow_reverse t),
      ← map_probability_comp _ (g.flow.continuous_toFun (-t)).measurable hrm, hνflow]
  · dsimp only [μ]
    rw [map_midpointProbability _ _ hrm, map_probability_comp _ hrm hrm,
      g.reverse_involutive.comp_self,
      show ν.map id = ν from ProbabilityMeasure.toMeasure_injective Measure.map_id,
      midpointProbability_comm]
  · dsimp only [μ]
    rw [map_midpointProbability _ _ g.base.continuous.measurable, hbase,
      map_probability_comp _ hrm g.base.continuous.measurable,
      show g.base ∘ g.reverse = (g.base : UnitSphere g → M) from funext g.base_reverse,
      hbase, midpointProbability_self]
  · intro he
    let U := (range v ∪ range (g.reverse ∘ v))ᶜ
    have hU : IsOpen U := ((isCompact_range v.continuous).isClosed.union
      (isCompact_range (g.reverse.continuous.comp v.continuous)).isClosed).isOpen_compl
    have h1 : v ⁻¹' U = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx ↦
      hx (Or.inl (mem_range_self x))
    have h2 : (g.reverse ∘ v) ⁻¹' U = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx ↦
      hx (Or.inr (mem_range_self x))
    have hzero : (μ : Measure (UnitSphere g)) U = 0 := by
      change (midpointProbability ν (ν.map g.reverse) : Measure (UnitSphere g)) U = 0
      rw [show ν.map g.reverse = g.areaProbability.map (g.reverse ∘ v) from
        map_probability_comp _ hvm hrm]
      simp only [midpointProbability, ν, ProbabilityMeasure.coe_mk, smul_apply,
        add_apply, ProbabilityMeasure.map_apply' _ hvm.aemeasurable hU.measurableSet,
        ProbabilityMeasure.map_apply' _ (hrm.comp hvm).aemeasurable hU.measurableSet,
        h1, h2, measure_empty, add_zero, smul_zero]
    let : (g.liouville : Measure (UnitSphere g)).IsOpenPosMeasure := g.liouville_open_pos
    rw [he] at hzero
    exact (ne_of_gt (hU.measure_pos (g.liouville : Measure (UnitSphere g)) hproper)) hzero
  · intro f
    let : CompactSpace (UnitSphere g) := g.sphere_compact
    have hi (F : C(M, ℝ)) : Integrable F (g.areaProbability : Measure M) :=
      F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hRev : (∫ y, f (g.reverse y) ∂(ν : Measure (UnitSphere g))) =
        ∫ x, f (g.reverse (v x)) ∂(g.areaProbability : Measure M) :=
      integral_map_probability g.areaProbability v (f.comp g.reverse)
    change (∫ z, f z ∂(midpointProbability ν (ν.map g.reverse) : Measure (UnitSphere g))) = _
    rw [integral_midpointProbability, integral_map_probability ν g.reverse f,
      integral_map_probability g.areaProbability v f, hRev]
    rw [integral_div]
    exact congrArg (fun r : ℝ ↦ r / 2)
      (integral_add (hi (f.comp v)) (hi ((f.comp g.reverse).comp v))).symm

end GrassmannianYangyang.Provider.ParallelLaw
