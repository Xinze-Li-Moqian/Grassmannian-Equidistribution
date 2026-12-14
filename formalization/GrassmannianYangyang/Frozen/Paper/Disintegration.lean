module

public import Mathlib.Probability.Kernel.Basic
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.Disintegration

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`eq:disintegration`), every admissible probability disintegrates
over normalized Riemannian area into a Markov kernel supported on the unit
tangent fibres and invariant under reversal for area-almost every base point. -/
theorem disintegrationAdmissible
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {μ : ProbabilityMeasure (UnitSphere g)}
    (hμ : μ ∈ admissible g) :
    ∃ (κ : Kernel M (UnitSphere g)),
      IsMarkovKernel κ ∧
      (areaProbability g : Measure M).bind κ = (μ : Measure (UnitSphere g)) ∧
      (∀ (f : UnitSphere g → ℝ), Integrable f (μ : Measure (UnitSphere g)) →
        ∫ z : UnitSphere g, f z ∂(μ : Measure (UnitSphere g)) =
          ∫ x : M, ∫ z : UnitSphere g, f z ∂(κ x) ∂(areaProbability g : Measure M)) ∧
      (∀ᵐ x ∂(area g : Measure M),
        (κ x).map (reversal g) = κ x ∧
        ∀ᵐ z ∂(κ x), baseProjection g z = x ∧ z ∈ (μ : Measure (UnitSphere g)).support) :=
  Provider.disintegrationAdmissible g hμ

end GrassmannianYangyang
