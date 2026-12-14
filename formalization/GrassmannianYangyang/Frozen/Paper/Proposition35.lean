module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.Proposition35

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Proposition 3.5, §3, lines 112–115, density in the conjugate locus.
Adapted from GrassmannianEquidistribution’s `proposition35`. -/
theorem proposition35
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    Dense {g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ |
      admissible g.val = {liouville g.val}} :=
  Provider.proposition35

end GrassmannianYangyang
