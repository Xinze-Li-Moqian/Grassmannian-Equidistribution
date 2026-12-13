module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Orbital
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit

@[expose] public noncomputable section

open MeasureTheory
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Oriented orbital probability from Haar probability on the circle of the
entire marked period. Reuses `GrassmannianEquidistribution.orbitProbability`. -/
abbrev orbitProbability
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    {g : SmoothMetric B M} (γ : MarkedOrbit g) : ProbabilityMeasure (UnitSphere g) :=
  GrassmannianEquidistribution.orbitProbability γ

end GrassmannianYangyang
