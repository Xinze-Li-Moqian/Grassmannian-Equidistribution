module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Symmetrized probability transported to a fixed reference sphere.
Reuses `GrassmannianEquidistribution.SmoothMetric.referenceOrbit`. -/
abbrev referenceOrbit
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (r g : SmoothMetric B M) (a : MarkedOrbit g) : ProbabilityMeasure (UnitSphere r) :=
  r.referenceOrbit g a

end GrassmannianYangyang
