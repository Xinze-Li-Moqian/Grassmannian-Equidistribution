-- Ported from formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean (last changed 7f9e95840, sha256 7c6a87015b9ae29f1e1c88eb1008c86b8c62f4ee5b58fd75763371dd34b95529).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.MeasureTheory.Measure.Disintegration
public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Liouville
import TauCeti.MeasureTheory.Measure.Support

/-!
# `eq:disintegration` and the conditional reversal identity

The probability in each fibre is a measure on the total space carried
by that fibre. The null set in the base is independent of all tests and
of the choice of an open gap in the support.
-/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

namespace SmoothMetric

open ProbabilityTheory

variable (g : SmoothMetric B M) {μ : ProbabilityMeasure g.Sphere}

omit [T2Space M] [SecondCountableTopology M] in
theorem areaProbability_ae : ae (g.areaProbability : Measure M) = ae (g.area : Measure M) := by
  rw [areaProbability, FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero]
  exact Measure.ae_smul_measure_eq (inv_ne_zero (g.area.mass_ne_zero_iff.mpr g.area_ne_zero)) _

omit [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
theorem sphereStandardBorel : StandardBorelSpace g.Sphere := by
  let _ : MetricSpace g.Sphere := TopologicalSpace.metrizableSpaceMetric g.Sphere
  infer_instance

attribute [scoped instance] sphereStandardBorel

theorem disintegrate_admissible (h : μ ∈ g.admissible) :
    (g.areaProbability : Measure M).bind (fiberKernel g.base μ) = (μ : Measure g.Sphere) := by
  change IsAdmissible g.flow g.reverse g.base g.areaProbability μ at h
  rw [← h.areaProjection]
  exact bind_fiberKernel g.base μ g.base.continuous.measurable

theorem integral_disintegrate_admissible (h : μ ∈ g.admissible) {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f : g.Sphere → E} (hf : Integrable f (μ : Measure g.Sphere)) :
    ∫ z, f z ∂(μ : Measure g.Sphere) =
      ∫ x, ∫ z, f z ∂fiberKernel g.base μ x ∂(g.areaProbability : Measure M) := by
  change IsAdmissible g.flow g.reverse g.base g.areaProbability μ at h
  rw [← h.areaProjection]
  exact integral_fiberKernel g.base μ g.base.continuous.measurable hf

theorem conditional_admissible (h : μ ∈ g.admissible) :
    ∀ᵐ x ∂(g.area : Measure M),
      IsProbabilityMeasure (fiberKernel g.base μ x) ∧
      (fiberKernel g.base μ x).map g.reverse = fiberKernel g.base μ x ∧
      ∀ᵐ z ∂fiberKernel g.base μ x, g.base z = x ∧ z ∈ (μ : Measure g.Sphere).support := by
  change IsAdmissible g.flow g.reverse g.base g.areaProbability μ at h
  rw [← g.areaProbability_ae, ← h.areaProjection]
  have := fiberKernel_markov g.base μ
  have hp := g.base.continuous.measurable
  filter_upwards [fiberKernel_concentrated g.base μ hp,
    fiberKernel_map g.base μ hp g.reverse.continuous.measurable g.base_reverse
      h.reversalInvariant,
    ae_fiberKernel g.base μ hp (P := fun z ↦ z ∈ (μ : Measure g.Sphere).support)
      Measure.support_mem_ae] with x hx hr hs
  exact ⟨inferInstance, hr, hx.and hs⟩

omit [SecondCountableTopology M] in
theorem support_flow_iff (h : μ ∈ g.admissible) (t : ℝ) (z : g.Sphere) :
    g.flow t z ∈ (μ : Measure g.Sphere).support ↔ z ∈ (μ : Measure g.Sphere).support := by
  change IsAdmissible g.flow g.reverse g.base g.areaProbability μ at h
  have hmap (s) (w) (hw : w ∈ (μ : Measure g.Sphere).support) :
      g.flow s w ∈ (μ : Measure g.Sphere).support := by
    have hm := g.flow.continuous_toFun s
    have h' := Measure.mem_support_map_of_continuousAt hm.measurable.aemeasurable
      hm.continuousAt hw
    rw [show (μ : Measure g.Sphere).map (g.flow s) = μ from
      congrArg ProbabilityMeasure.toMeasure (h.flowInvariant s)] at h'
    exact h'
  exact ⟨fun hz ↦ by simpa [← g.flow.map_add] using hmap (-t) _ hz, hmap t z⟩

end SmoothMetric
end GrassmannianEquidistribution
