module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.MatchClass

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

/-- GE-S5-match. Uniqueness up to reversal and time shift. -/
theorem matchClass
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) (hd : δ ≠ 1) :
    ∃ γ : MarkedOrbit g, g.represents δ γ ∧
      ∀ β : MarkedOrbit g, Represents g δ β → γ.period = β.period ∧ ∃ s : ℝ,
        geodesicFlow g s β.point = γ.point ∨
        geodesicFlow g s β.point = reversal g γ.point :=
  Provider.matchClass g δ hg hd

end GrassmannianYangyang
