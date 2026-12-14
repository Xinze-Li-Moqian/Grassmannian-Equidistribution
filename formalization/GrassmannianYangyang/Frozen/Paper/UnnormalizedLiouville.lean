module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.Liouville

@[expose] public noncomputable section

open MeasureTheory Module
open scoped ContDiff Manifold
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- The Liouville probability scaled by the total Riemannian area. -/
def unnormalizedLiouville
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) : FiniteMeasure (UnitSphere g) :=
  (area g).mass • (liouville g).toFiniteMeasure

end GrassmannianYangyang
