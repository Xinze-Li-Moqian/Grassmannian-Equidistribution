module

public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianEquidistribution.Paper.Definitions.Measures.Projected
import GrassmannianYangyang.Frozen.Paper.MarkedPeriodSum
import GrassmannianYangyang.Frozen.Paper.Theorem14
import GrassmannianYangyang.Frozen.Paper.WeightedLimit

public noncomputable section

open Filter MeasureTheory Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Individual convergence on the residual interior event implies cumulative
line equidistribution for the same sequence. -/
theorem residualLineEquidistributedOnInterior
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : interior {g : SmoothMetric B M | NoConjugatePoints g} in
      residual (interior {g : SmoothMetric B M | NoConjugatePoints g}),
      ∃ γ : ℕ → MarkedOrbit g.val,
        ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val) := by
  filter_upwards [theorem14 (B := B) (M := M)] with g h
  obtain ⟨γ, _, hγ⟩ := h
  refine ⟨γ, (GrassmannianEquidistribution.projectedEquidistributed_iff γ
    (reversal g.val) (lineProjection g.val) g.val.line_reverse (lineProbability g.val)).mpr ?_⟩
  refine ⟨fun j ↦ (γ j).period_pos, fun H ↦ ?_⟩
  apply weightedLimit (fun j ↦ (γ j).period_pos) (tendstoMarkedPeriodSum γ)
  have hmap := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hγ
    (lineProjection g.val).continuous
  exact ((ProbabilityMeasure.continuous_integral_continuousMap H).tendsto _).comp hmap

end GrassmannianYangyang.Provider
