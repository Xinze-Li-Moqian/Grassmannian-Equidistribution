module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville
public import GrassmannianYangyang.Library.Measures.RadialFlow
public import GrassmannianYangyang.Library.Measures.Area
public import GrassmannianYangyang.Library.Measures.WeakConvergence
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

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Measures

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]


variable (r g : SmoothMetric B M)

def referenceAdmissible : Set (ProbabilityMeasure r.Sphere) :=
  admissibleProbabilities ((radialFlow r) g) r.reverse r.base g.areaProbability

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [Nonempty M] in
theorem radial_probability_inverse (μ : ProbabilityMeasure g.Sphere) :
    (μ.map (g.radial r)).map (r.radial g) = μ :=
  probability_map_inverse (g.radial r).continuous (r.radial g).continuous
    (g.radialMap_inverse r) μ

omit [SecondCountableTopology M] in
theorem admissible_to_reference {μ : ProbabilityMeasure g.Sphere} (hμ : μ ∈ g.admissible) :
    μ.map (g.radial r) ∈ (referenceAdmissible r) g := by
  change IsAdmissible g.flow g.reverse g.base g.areaProbability μ at hμ
  have transported := hμ.push (ψ := (radialFlow r) g) (S := r.reverse) (ρ := r.base)
    (g.radial r).continuous continuous_id
    (fun t z ↦ by
      rw [(radialFlow_apply r), show r.radial g (g.radial r z) = z from g.radialMap_inverse r z])
    (g.radial_reverse r) (fun _ ↦ rfl)
  rw [show g.areaProbability.map id = g.areaProbability from
    ProbabilityMeasure.toMeasure_injective Measure.map_id] at transported
  exact transported

omit [SecondCountableTopology M] in
theorem reference_to_admissible {μ : ProbabilityMeasure r.Sphere}
    (hμ : μ ∈ (referenceAdmissible r) g) : μ.map (r.radial g) ∈ g.admissible := by
  change IsAdmissible ((radialFlow r) g) r.reverse r.base g.areaProbability μ at hμ
  have transported := hμ.push (ψ := g.flow) (S := g.reverse) (ρ := g.base)
    (r.radial g).continuous continuous_id
    (fun t z ↦ by rw [(radialFlow_apply r)]; exact g.radialMap_inverse r _)
    (r.radial_reverse g) (fun _ ↦ rfl)
  rw [show g.areaProbability.map id = g.areaProbability from
    ProbabilityMeasure.toMeasure_injective Measure.map_id] at transported
  exact transported

omit [SecondCountableTopology M] in
theorem referenceAdmissible_eq_image :
    (referenceAdmissible r) g = (fun μ : ProbabilityMeasure g.Sphere ↦ μ.map (g.radial r)) ''
      g.admissible :=
  Set.ext fun μ ↦ ⟨fun h ↦ ⟨_, (reference_to_admissible r) g h, (radial_probability_inverse g) r μ⟩,
    by rintro ⟨ν, hν, rfl⟩; exact (admissible_to_reference r) g hν⟩

theorem uniqueness_radial_iff [Fact (finrank ℝ B = 2)] :
    (referenceAdmissible r) g = {g.liouville.map (g.radial r)} ↔ g.admissible = {g.liouville} := by
  let F := fun μ : ProbabilityMeasure g.Sphere ↦ μ.map (g.radial r)
  have hi : Function.Injective F :=
    Function.LeftInverse.injective (f := F) (g := fun μ : ProbabilityMeasure r.Sphere ↦
      μ.map (r.radial g))
      ((radial_probability_inverse r) g)
  rw [referenceAdmissible_eq_image]
  simpa only [Set.image_singleton] using
    (Set.image_injective.mpr hi).eq_iff (a := g.admissible) (b := {g.liouville})

theorem reference_closed_graph :
    IsClosed {p : SmoothMetric B M × ProbabilityMeasure r.Sphere |
      p.2 ∈ (referenceAdmissible r) p.1} :=
  admissible_closed_graph (φ := (radialFlow r)) (continuous_radial_time r)
    (continuous_areaProbability B M) r.reverse r.base

theorem compact_admissible : IsCompact g.admissible :=
  isCompact_admissible g.flow g.reverse g.base g.areaProbability

theorem compact_referenceAdmissible : IsCompact ((referenceAdmissible r) g) :=
  isCompact_admissible ((radialFlow r) g) r.reverse r.base g.areaProbability

end GrassmannianYangyang.Library.Measures
