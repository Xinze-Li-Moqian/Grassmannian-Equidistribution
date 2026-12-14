module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.SameTrace

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)

/-- GE-S5-shrink. Equality of periods and base traces. -/
theorem sameTrace
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) (hd : δ ≠ 1) (γ β : MarkedOrbit g)
    (ha : Represents g δ γ) (hb : Represents g δ β) :
    γ.period = β.period ∧ range (g.traversal γ) = range (g.traversal β) :=
  Provider.sameTrace g δ hg hd γ β ha hb

end GrassmannianYangyang
