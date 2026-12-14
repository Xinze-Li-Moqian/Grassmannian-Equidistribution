module

public import Mathlib.Probability.Kernel.Basic
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Library.Measures.Disintegration

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianYangyang.Library.Measures

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider for `GE-S2-disint`, reusing the strict disintegration and
area-a.e. antipodal conditional properties from `GrassmannianEquidistribution`. -/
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
        ∀ᵐ z ∂(κ x), baseProjection g z = x ∧ z ∈ (μ : Measure (UnitSphere g)).support) := by
  refine ⟨GrassmannianEquidistribution.fiberKernel (baseProjection g) μ,
    GrassmannianEquidistribution.fiberKernel_markov (baseProjection g) μ,
    (GrassmannianYangyang.Library.Measures.disintegrate_admissible g) hμ,
    fun f hf ↦ (GrassmannianYangyang.Library.Measures.integral_disintegrate_admissible g) hμ hf,
    ?_⟩
  filter_upwards [(GrassmannianYangyang.Library.Measures.conditional_admissible g) hμ] with x hx
  exact ⟨hx.2.1, hx.2.2⟩

end GrassmannianYangyang.Provider
