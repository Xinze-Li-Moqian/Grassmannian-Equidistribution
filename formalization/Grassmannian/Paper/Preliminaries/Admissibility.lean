module

public import TauCeti.Dynamics.Flow.Conjugacy
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.Riemannian.SmoothMetric
import Grassmannian.Geometry.Liouville.Reference
import Grassmannian.Paper.Preliminaries.ClosedGraph
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Grassmannian.MeasureTheory.InvariantMeasures.WeakContinuity
import Grassmannian.Paper.Preliminaries.WeakLimits

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Weak limits and the closed graph property, combining
`GE-S2-weak`, `GE-S2-cont`, `GE-S2-graph`, and `GE-S2-liouville`. -/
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
      p.2.map (radial r p.1) ∈ admissible p.1} := by
  have hcont := weakContinuityMeasures r
  have hgraph := admissibleClosedGraph r
  refine ⟨fun g a μ ν ha hμ ↦ weakLimitsInvariant r g ha hμ,
    hcont.2.2.1,
    fun g ↦ ⟨hgraph.2.1 g, ?_⟩,
    hgraph.1⟩
  change ((liouville g).map (radial g r)).map (radial r g) ∈ admissible g
  rw [Grassmannian.SmoothMetric.radial_probability_inverse r g (liouville g)]
  exact liouvilleMemAdmissible g

end Grassmannian.Surfaces
