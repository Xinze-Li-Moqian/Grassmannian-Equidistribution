module

public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.ResidualLineEquidistributedOnComplement

public noncomputable section

open Filter Module
open scoped ContDiff Manifold TauCeti.MetricCInfty GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- On the complement of the no-conjugate-points locus, residually many metrics admit
a sequence of closed geodesics with cumulative line equidistribution (§6, lines 19–23). -/
theorem residualLineEquidistributedOnComplement
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ in
      residual (↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ),
      ∃ γ : ℕ → MarkedOrbit g.val,
        ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val) :=
  Provider.residualLineEquidistributedOnComplement

end GrassmannianYangyang
