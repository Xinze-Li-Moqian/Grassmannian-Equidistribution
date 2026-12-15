module

public import Mathlib.Probability.Kernel.Basic
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
import Grassmannian.MeasureTheory.Disintegration.SurfaceDisintegration

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Proof of `GE-S2-disint`, reusing the strict disintegration and
area-a.e. antipodal conditional properties from `Grassmannian`. -/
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
  refine ⟨Grassmannian.fiberKernel (baseProjection g) μ,
    Grassmannian.fiberKernel_markov (baseProjection g) μ,
    (Grassmannian.SmoothMetric.disintegrate_admissible g) hμ,
    fun f hf ↦ (Grassmannian.SmoothMetric.integral_disintegrate_admissible g) hμ hf,
    ?_⟩
  filter_upwards [(Grassmannian.SmoothMetric.conditional_admissible g) hμ] with x hx
  exact ⟨hx.2.1, hx.2.2⟩

end Grassmannian.Surfaces
