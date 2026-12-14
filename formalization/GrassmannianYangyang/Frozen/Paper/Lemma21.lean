module

public import TauCeti.Dynamics.Flow.Conjugacy
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.Lemma21

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Lemma 2.1 (`lem:closed-graph`, §2), weak limits of invariant finite measures,
weak continuity of Liouville probability, compactness and nonemptiness (via
Liouville membership) of each admissible fibre, and closedness of the admissible
graph. -/
theorem lemma21WeakLimitsClosedGraph
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M]
    (r : SmoothMetric B M) :
    (∀ (g : SmoothMetric B M) (a : ℕ → SmoothMetric B M)
        (μ : ℕ → FiniteMeasure (UnitSphere r)) (ν : FiniteMeasure (UnitSphere r)),
      Tendsto a atTop (𝓝 g) →
      Tendsto μ atTop (𝓝 ν) →
      Tendsto (fun j : ℕ ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r))) ∧
      ((∀ (t : ℝ) (j : ℕ),
          (μ j).map ((radial (a j) r).conjFlow (geodesicFlow (a j)) t) = μ j) →
        ∀ (t : ℝ), ν.map ((radial g r).conjFlow (geodesicFlow g) t) = ν) ∧
      ((∀ (j : ℕ), (μ j).map (reversal r) = μ j) →
        ν.map (reversal r) = ν)) ∧
    Continuous (fun g : SmoothMetric B M ↦ (liouville g).map (radial g r)) ∧
    (∀ (g : SmoothMetric B M),
      IsCompact {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g} ∧
      (liouville g).map (radial g r) ∈
        {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g}) ∧
    IsClosed {p : SmoothMetric B M × ProbabilityMeasure (UnitSphere r) |
      p.2.map (radial r p.1) ∈ admissible p.1} :=
  Provider.lemma21WeakLimitsClosedGraph r

end GrassmannianYangyang
