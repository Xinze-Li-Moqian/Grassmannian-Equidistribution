module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Provider.Paper.Theorem13

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Theorem 1.3, §1, lines 97–102, rigidity and the base-to-line implication.
Adapted from GrassmannianEquidistribution’s `theorem13_of_density`. -/
theorem theorem13
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ in
      residual (↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ),
      admissible g.val = {liouville g.val} ∧
        ∀ γ : ℕ → MarkedOrbit g.val,
          ProjectedEquidistributed γ (baseProjection g.val) (areaProbability g.val) →
          ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val) :=
  Provider.theorem13

end GrassmannianYangyang
