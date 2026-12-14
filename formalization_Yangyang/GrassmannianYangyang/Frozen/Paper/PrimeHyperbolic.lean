module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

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

/-- GE-S5-prime. Robust real return roots and prime hyperbolicity. -/
theorem primeHyperbolic
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) :
    (∀ᶠ h in 𝓝 g, ∀ β : MarkedOrbit h, ∃ τ a : ℝ,
      (∃ e : GrassmannianEquidistribution.FlowCoordinates h.flow β.point (ℝ × ℝ),
        h.ReturnChart β.period e ∧
        LinearMap.trace ℝ (ℝ × ℝ) (fderiv ℝ (e.poincare β.period) 0).toLinearMap = τ) ∧
      a^2-τ*a+1=0) ∧
    ∀ γ : MarkedOrbit g, γ.period = (geodesicFlow g).minimalPeriod γ.point →
      g.HyperbolicReturn γ.point γ.period := by sorry

end GrassmannianYangyang
