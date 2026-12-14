module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.Liouville

import GrassmannianYangyang.Frozen.Paper.ClosedNoConjugate
import GrassmannianYangyang.Frozen.Paper.ResidualLineEquidistributedOnComplement
import GrassmannianYangyang.Frozen.Paper.ResidualLineEquidistributedOnInterior
import GrassmannianYangyang.Frozen.Paper.ResidualOfComplAndInterior
import GrassmannianYangyang.Frozen.Paper.DenseLineLifts

public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Glue the relative residual events and deduce density for the same sequence. -/
theorem theorem11
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M),
      ∃ γ : ℕ → MarkedOrbit g,
        ProjectedEquidistributed γ (lineProjection g) (lineProbability g) ∧
        Dense (⋃ j : ℕ, lineProjection g '' (geodesicFlow g).orbit (γ j).point) := by
  have hseq := GrassmannianYangyang.residualOfComplAndInterior
    (P := fun g : SmoothMetric B M => ∃ γ : ℕ → MarkedOrbit g,
      ProjectedEquidistributed γ (lineProjection g) (lineProbability g))
    (GrassmannianYangyang.closedNoConjugate (B := B) (M := M))
    GrassmannianYangyang.residualLineEquidistributedOnComplement
    GrassmannianYangyang.residualLineEquidistributedOnInterior
  filter_upwards [hseq] with g hg
  obtain ⟨γ, hγ⟩ := hg
  exact ⟨γ, hγ, GrassmannianYangyang.denseLineLifts hγ⟩

end GrassmannianYangyang.Provider
