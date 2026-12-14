module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.SelfPairs

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

/-- GE-S5-self. Prime traversals have only finitely many transverse self-pairs. -/
theorem selfPairs
    (γ : MarkedOrbit g) (hp : γ.period = (geodesicFlow g).minimalPeriod γ.point) :
    let v := fun t ↦ geodesicFlow g t γ.point
    let pairs := {p : ℝ × ℝ | p.1 ∈ Ico 0 γ.period ∧ p.2 ∈ Ico 0 γ.period ∧
      p.1 ≠ p.2 ∧ baseProjection g (v p.1) = baseProjection g (v p.2)}
    pairs.Finite ∧ ∀ p : ℝ × ℝ, p ∈ pairs →
      lineProjection g (v p.1) ≠ lineProjection g (v p.2) :=
  Provider.selfPairs g γ hp

end GrassmannianYangyang
