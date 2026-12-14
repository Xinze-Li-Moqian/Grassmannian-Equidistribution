module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.NonflatMetricInNeighborhood

public noncomputable section

open Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Every smooth neighborhood of a flat metric on a closed connected surface contains
a metric with nonzero Gaussian curvature somewhere (§6, lines 8–13). -/
theorem existsNonflatMetricInNeighborhood
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : ∀ x : M, g.scalarCurvature x / 2 = 0)
    (U : Set (SmoothMetric B M)) (hU : U ∈ 𝓝 g) :
    ∃ h : SmoothMetric B M, h ∈ U ∧ ∃ x : M, h.scalarCurvature x / 2 ≠ 0 :=
  Provider.existsNonflatMetricInNeighborhood g hg U hU

end GrassmannianYangyang
