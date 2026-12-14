module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open MeasureTheory Module
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Uniform probability on the unit directions at a point, independent of the
orthonormal frame. Reuses `GrassmannianEquidistribution.SmoothMetric.angular`. -/
abbrev angularLaw
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [SecondCountableTopology M]
    (g : SmoothMetric B M) : C(M, ProbabilityMeasure (UnitSphere g)) :=
  g.angular

end GrassmannianYangyang
