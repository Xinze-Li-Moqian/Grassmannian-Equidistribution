-- Ported from formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Parametric.lean (last changed 7f9e95840, sha256 52285da7cb28a5384c156d2e0ddd4982e2b8edae5623b7b66e099f8b77a17da1).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import TauCeti.MeasureTheory.Measure.FiniteMeasure.Basic

/-!
# Narrow convergence with a moving continuous test on a compact space

No metrizability or countability hypothesis on the parameter space.
-/

@[expose] public section

open Filter MeasureTheory
open scoped Topology

namespace GrassmannianEquidistribution

variable {G Y Z : Type*} [TopologicalSpace G]
  [TopologicalSpace Y] [MeasurableSpace Y] [OpensMeasurableSpace Y] [CompactSpace Y]
  [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z]

theorem tendsto_integral_parametric {ι : Type*} {l : Filter ι} {g : G} {a : ι → G}
    {ν : FiniteMeasure Y} {μ : ι → FiniteMeasure Y} (ha : Tendsto a l (𝓝 g))
    (hμ : Tendsto μ l (𝓝 ν)) (F : C(G × Y, ℝ)) :
    Tendsto (fun i ↦ ∫ y, F (a i, y) ∂(μ i : Measure Y)) l
      (𝓝 (∫ y, F (g, y) ∂(ν : Measure Y))) := by
  exact FiniteMeasure.tendsto_integral_of_tendstoUniformly
    (f := BoundedContinuousFunction.mkOfCompact (F.curry g))
    (fs := fun i y ↦ F (a i, y)) hμ
    (ContinuousMap.tendsto_iff_tendstoUniformly.mp
      ((F.curry.continuous.tendsto g).comp ha))
    (Eventually.of_forall fun i ↦ (F.curry (a i)).continuous.aestronglyMeasurable)

theorem tendsto_finiteMeasure_map {ι : Type*} {l : Filter ι} {g : G} {a : ι → G}
    {ν : FiniteMeasure Y} {μ : ι → FiniteMeasure Y} (ha : Tendsto a l (𝓝 g))
    (hμ : Tendsto μ l (𝓝 ν)) {f : G → Y → Z} (hf : Continuous (Function.uncurry f)) :
    Tendsto (fun i ↦ (μ i).map (f (a i))) l (𝓝 (ν.map (f g))) := by
  have hc (b : G) : Continuous (f b) := hf.comp (continuous_const.prodMk continuous_id)
  apply FiniteMeasure.tendsto_iff_forall_integral_tendsto.mpr
  intro H
  simp only [FiniteMeasure.toMeasure_map, integral_map
    (hc _).measurable.aemeasurable H.continuous.aestronglyMeasurable]
  exact tendsto_integral_parametric ha hμ ⟨_, H.continuous.comp hf⟩

theorem continuous_probability_map_compact {f : G → Y → Z}
    (hf : Continuous (Function.uncurry f)) :
    Continuous (fun p : G × ProbabilityMeasure Y ↦ p.2.map (f p.1)) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  rw [ContinuousAt, ProbabilityMeasure.tendsto_nhds_iff_toFiniteMeasure_tendsto_nhds]
  exact tendsto_finiteMeasure_map (continuous_fst.tendsto p)
    (((ProbabilityMeasure.toFiniteMeasure_isEmbedding Y).continuous.comp
      continuous_snd).tendsto p) hf

end GrassmannianEquidistribution
