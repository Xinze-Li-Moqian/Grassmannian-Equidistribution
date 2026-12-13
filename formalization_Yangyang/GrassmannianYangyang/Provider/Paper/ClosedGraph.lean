module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Reference

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Section 2 (`lem:closed-graph`), closedness of the reference admissible graph
in `SmoothMetric B M × ProbabilityMeasure (UnitSphere r)` and compactness of
every admissible fibre. -/
theorem admissibleClosedGraph
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (r : SmoothMetric B M) :
    IsClosed {p : SmoothMetric B M × ProbabilityMeasure (UnitSphere r) |
      p.2.map (radial r p.1) ∈ admissible p.1} ∧
    (∀ (g : SmoothMetric B M),
      IsCompact {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g}) ∧
    (∀ (g : SmoothMetric B M), IsCompact (admissible g)) := by
  have transport (g : SmoothMetric B M) (μ : ProbabilityMeasure (UnitSphere r)) :
      μ.map (radial r g) ∈ admissible g ↔ μ ∈ r.referenceAdmissible g := by
    refine ⟨fun h ↦ ?_, r.reference_to_admissible g⟩
    have h' := r.admissible_to_reference g h
    rwa [g.radial_probability_inverse r μ] at h'
  refine ⟨?_, fun g ↦ ?_, fun g ↦ g.compact_admissible⟩
  · simpa only [transport] using r.reference_closed_graph
  · simpa only [transport, Set.ofPred_mem_eq] using r.compact_referenceAdmissible g

end GrassmannianYangyang.Provider
