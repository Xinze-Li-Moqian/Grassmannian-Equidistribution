module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.RadialFlow
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Area
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Proof
import GrassmannianEquidistribution.Paper.Definitions.Measures.Transport
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

/-!
# The closed graph and weak-limit assertions of `lem:closed-graph` for metrics

The same reference sphere r is used throughout. Radial transport commutes
with the base map and reversal and intertwines the time maps exactly.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

namespace SmoothMetric

variable (r g : SmoothMetric B M)

def referenceAdmissible : Set (ProbabilityMeasure r.Sphere) :=
  admissibleProbabilities (r.radialFlow g) r.reverse r.base g.areaProbability

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [Nonempty M] in
theorem radial_probability_inverse (μ : ProbabilityMeasure g.Sphere) :
    (μ.map (g.radial r)).map (r.radial g) = μ :=
  probability_map_inverse (g.radial r).continuous (r.radial g).continuous
    (g.radialMap_inverse r) μ

omit [SecondCountableTopology M] in
theorem admissible_to_reference {μ : ProbabilityMeasure g.Sphere} (hμ : μ ∈ g.admissible) :
    μ.map (g.radial r) ∈ r.referenceAdmissible g := by
  change IsAdmissible g.flow g.reverse g.base g.areaProbability μ at hμ
  have h := hμ.push (ψ := r.radialFlow g) (S := r.reverse) (ρ := r.base)
    (g.radial r).continuous continuous_id
    (fun t z ↦ by
      rw [r.radialFlow_apply, show r.radial g (g.radial r z) = z from g.radialMap_inverse r z])
    (g.radial_reverse r) (fun _ ↦ rfl)
  rw [show g.areaProbability.map id = g.areaProbability from
    ProbabilityMeasure.toMeasure_injective Measure.map_id] at h
  exact h

omit [SecondCountableTopology M] in
theorem reference_to_admissible {μ : ProbabilityMeasure r.Sphere}
    (hμ : μ ∈ r.referenceAdmissible g) : μ.map (r.radial g) ∈ g.admissible := by
  change IsAdmissible (r.radialFlow g) r.reverse r.base g.areaProbability μ at hμ
  have h := hμ.push (ψ := g.flow) (S := g.reverse) (ρ := g.base)
    (r.radial g).continuous continuous_id
    (fun t z ↦ by rw [r.radialFlow_apply]; exact g.radialMap_inverse r _)
    (r.radial_reverse g) (fun _ ↦ rfl)
  rw [show g.areaProbability.map id = g.areaProbability from
    ProbabilityMeasure.toMeasure_injective Measure.map_id] at h
  exact h

omit [SecondCountableTopology M] in
theorem referenceAdmissible_eq_image :
    r.referenceAdmissible g = (fun μ : ProbabilityMeasure g.Sphere ↦ μ.map (g.radial r)) ''
      g.admissible :=
  Set.ext fun μ ↦ ⟨fun h ↦ ⟨_, r.reference_to_admissible g h, g.radial_probability_inverse r μ⟩,
    by rintro ⟨ν, hν, rfl⟩; exact r.admissible_to_reference g hν⟩

theorem uniqueness_radial_iff [Fact (finrank ℝ B = 2)] :
    r.referenceAdmissible g = {g.liouville.map (g.radial r)} ↔ g.admissible = {g.liouville} := by
  let F := fun μ : ProbabilityMeasure g.Sphere ↦ μ.map (g.radial r)
  have hi : Function.Injective F :=
    Function.LeftInverse.injective (f := F) (g := fun μ : ProbabilityMeasure r.Sphere ↦
      μ.map (r.radial g))
      (r.radial_probability_inverse g)
  rw [referenceAdmissible_eq_image]
  simpa only [Set.image_singleton] using
    (Set.image_injective.mpr hi).eq_iff (a := g.admissible) (b := {g.liouville})

theorem reference_closed_graph :
    IsClosed {p : SmoothMetric B M × ProbabilityMeasure r.Sphere |
      p.2 ∈ r.referenceAdmissible p.1} :=
  admissible_closed_graph (φ := r.radialFlow) r.continuous_radial_time
    (continuous_areaProbability B M) r.reverse r.base

theorem compact_admissible : IsCompact g.admissible :=
  isCompact_admissible g.flow g.reverse g.base g.areaProbability

theorem compact_referenceAdmissible : IsCompact (r.referenceAdmissible g) :=
  isCompact_admissible (r.radialFlow g) r.reverse r.base g.areaProbability

theorem reference_weak_limit {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
    {μ : ℕ → ProbabilityMeasure r.Sphere} {ν : ProbabilityMeasure r.Sphere}
    (hμ : Tendsto μ atTop (𝓝 ν)) (h : ∀ j, μ j ∈ r.referenceAdmissible (a j)) :
    ν ∈ r.referenceAdmissible g :=
  r.reference_closed_graph.mem_of_tendsto (ha.prodMk_nhds hμ) (Eventually.of_forall h)

omit [Nonempty M] in
theorem weak_limit_varying_metric {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
    {μ : ℕ → FiniteMeasure r.Sphere} {ν : FiniteMeasure r.Sphere}
    (hμ : Tendsto μ atTop (𝓝 ν)) (h : ∀ t j, (μ j).map (r.radialFlow (a j) t) = μ j)
    (hr : ∀ j, (μ j).map r.reverse = μ j) :
    Tendsto (fun j ↦ (μ j).map r.base) atTop (𝓝 (ν.map r.base)) ∧
      (∀ t, ν.map (r.radialFlow g t) = ν) ∧ ν.map r.reverse = ν :=
  weak_limits_invariant (φ := r.radialFlow) r.continuous_radial_time ha hμ r.base h hr

end SmoothMetric
end GrassmannianEquidistribution
