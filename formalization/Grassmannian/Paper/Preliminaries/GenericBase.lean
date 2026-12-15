module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Paper.Definitions.ProjectedEquidistribution
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Grassmannian.External.LiStaffa
import Grassmannian.Paper.Preliminaries.ExtendTests

/-!
# Generic base equidistribution

Li–Staffa provides a single marked sequence for all smooth tests. Uniform
approximation extends its convergence to continuous tests on the given metric.
-/

@[expose] public noncomputable section

open Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- On a residual set of metrics one sequence works for every continuous base test. -/
theorem genericBase :
    ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ γ : ℕ → MarkedOrbit h,
      ProjectedEquidistributed γ (baseProjection h) (areaProbability h) := by
  apply (Grassmannian.Surfaces.externalLiStaffa (B := B) (M := M)).mono
  rintro h ⟨γ, hγ⟩
  exact ⟨γ, Grassmannian.Surfaces.extendTests h γ hγ⟩

end Grassmannian.Surfaces
