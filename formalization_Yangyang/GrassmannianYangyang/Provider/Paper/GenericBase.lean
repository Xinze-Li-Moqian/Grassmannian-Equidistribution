module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Paper.ExternalLiStaffa
import GrassmannianYangyang.Frozen.Paper.ExtendTests

/-!
# Generic base equidistribution

Li–Staffa provides a single marked sequence for all smooth tests. Uniform
approximation extends its convergence to continuous tests on the given metric.
-/

@[expose] public noncomputable section

open Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- On a residual set of metrics one sequence works for every continuous base test. -/
theorem genericBase :
    ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ γ : ℕ → MarkedOrbit h,
      ProjectedEquidistributed γ (baseProjection h) (areaProbability h) := by
  apply (GrassmannianYangyang.externalLiStaffa (B := B) (M := M)).mono
  rintro h ⟨γ, hγ⟩
  exact ⟨γ, GrassmannianYangyang.extendTests h γ hγ⟩

end GrassmannianYangyang.Provider
