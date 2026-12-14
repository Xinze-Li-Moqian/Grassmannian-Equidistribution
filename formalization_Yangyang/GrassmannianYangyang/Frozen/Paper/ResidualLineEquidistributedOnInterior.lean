module

public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.ResidualLineEquidistributedOnInterior

public noncomputable section

open Filter Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- In the interior of the no-conjugate-points locus, residually many metrics admit
a sequence of closed geodesics with cumulative line equidistribution (§6, lines 25–34). -/
theorem residualLineEquidistributedOnInterior
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : interior {g : SmoothMetric B M | NoConjugatePoints g} in
      residual (interior {g : SmoothMetric B M | NoConjugatePoints g}),
      ∃ γ : ℕ → MarkedOrbit g.val,
        ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val) :=
  Provider.residualLineEquidistributedOnInterior

end GrassmannianYangyang
