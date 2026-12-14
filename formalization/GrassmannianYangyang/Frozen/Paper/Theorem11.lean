module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianYangyang.Provider.Paper.Theorem11

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Theorem 1.1, §1, lines 28–43, cumulative equidistribution and density.
Adapted from GrassmannianEquidistribution’s `surface_main_reduction`. -/
theorem theorem11
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M),
      ∃ γ : ℕ → MarkedOrbit g,
        ProjectedEquidistributed γ (lineProjection g) (lineProbability g) ∧
        Dense (⋃ j : ℕ, lineProjection g '' (geodesicFlow g).orbit (γ j).point) :=
  Provider.theorem11

end GrassmannianYangyang
