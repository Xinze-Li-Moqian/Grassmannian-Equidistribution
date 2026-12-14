module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean.

public import GrassmannianEquidistribution.MeasureTheory.Measure.Parametric
public import GrassmannianEquidistribution.Paper.Admissible
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# `lem:closed-graph` on a common reference bundle

The base projection and reversal are independent of the metric in radial
coordinates. Only fixed-time maps have to be continuous in the parameter.
The weak limit statement for finite measures does not presume mass one.
-/

@[expose] public section

open Filter MeasureTheory Set
open scoped Topology

open GrassmannianEquidistribution

namespace GrassmannianYangyang.Library.Measures

variable {G M Y : Type*} [TopologicalSpace G] [TopologicalSpace M] [TopologicalSpace Y]
  [MeasurableSpace M] [BorelSpace M] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
  {φ : G → Flow ℝ Y} {R : C(Y, Y)} {π : C(Y, M)} {area : G → ProbabilityMeasure M}
  {g : G} {a : ℕ → G}

theorem weak_limits_invariant [T2Space (FiniteMeasure Y)]
    (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2)
    {ν : FiniteMeasure Y} {μ : ℕ → FiniteMeasure Y} (ha : Tendsto a atTop (𝓝 g))
    (hμ : Tendsto μ atTop (𝓝 ν)) (π : C(Y, M))
    (hf : ∀ t j, (μ j).map (φ (a j) t) = μ j) (hr : ∀ j, (μ j).map R = μ j) :
    Tendsto (fun j ↦ (μ j).map π) atTop (𝓝 (ν.map π)) ∧
      (∀ t, ν.map (φ g t) = ν) ∧ ν.map R = ν := by
  refine ⟨FiniteMeasure.tendsto_map_of_tendsto_of_continuous _ _ hμ π.continuous,
    fun t ↦ ?_, ?_⟩
  · have ht := tendsto_finiteMeasure_map ha hμ (f := fun b ↦ φ b t) (hφ t)
    exact tendsto_nhds_unique (ht.congr (hf t)) hμ
  · have ht := FiniteMeasure.tendsto_map_of_tendsto_of_continuous _ _ hμ R.continuous
    exact tendsto_nhds_unique (ht.congr hr) hμ

variable [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]

theorem admissible_closed_graph (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2)
    (ha : Continuous area) (R : C(Y, Y)) (π : C(Y, M)) :
    IsClosed {p : G × ProbabilityMeasure Y |
      p.2 ∈ admissibleProbabilities (φ p.1) R π (area p.1)} := by
  have hf : IsClosed (⋂ t : ℝ, {p : G × ProbabilityMeasure Y |
      p.2.map (φ p.1 t) = p.2}) :=
    isClosed_iInter (fun t ↦ isClosed_eq
      (continuous_probability_map_compact (f := fun b ↦ φ b t) (hφ t)) continuous_snd)
  have hr : IsClosed {p : G × ProbabilityMeasure Y | p.2.map R = p.2} :=
    isClosed_eq ((ProbabilityMeasure.continuous_map R.continuous).comp continuous_snd)
      continuous_snd
  have hp : IsClosed {p : G × ProbabilityMeasure Y | p.2.map π = area p.1} :=
    isClosed_eq ((ProbabilityMeasure.continuous_map π.continuous).comp continuous_snd)
      (ha.comp continuous_fst)
  convert hf.inter (hr.inter hp) using 1
  ext p
  simp only [mem_inter_iff, mem_iInter, mem_ofPred_eq, admissibleProbabilities]
  exact ⟨fun h ↦ ⟨h.flowInvariant, h.reversalInvariant, h.areaProjection⟩,
    fun h ↦ ⟨h.1, h.2.1, h.2.2⟩⟩

theorem isCompact_admissible [T2Space Y] (ψ : Flow ℝ Y)
    (R : C(Y, Y)) (π : C(Y, M)) (b : ProbabilityMeasure M) :
    IsCompact (admissibleProbabilities ψ R π b) := by
  have hc := admissible_closed_graph (G := Unit) (φ := fun _ ↦ ψ)
    (fun t ↦ (ψ.continuous_toFun t).comp continuous_snd)
    (area := fun _ ↦ b) continuous_const R π
  exact (hc.preimage (continuous_const (y := ()) |>.prodMk continuous_id)).isCompact

theorem admissible_of_weak_limit (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2)
    (ha : Continuous area) (hg : Tendsto a atTop (𝓝 g))
    {μ : ℕ → ProbabilityMeasure Y} {ν : ProbabilityMeasure Y}
    (hμ : Tendsto μ atTop (𝓝 ν)) (h : ∀ j, IsAdmissible (φ (a j)) R π (area (a j)) (μ j)) :
    IsAdmissible (φ g) R π (area g) ν :=
  (admissible_closed_graph hφ ha R π).mem_of_tendsto (hg.prodMk_nhds hμ)
    (Eventually.of_forall h)

end GrassmannianYangyang.Library.Measures
