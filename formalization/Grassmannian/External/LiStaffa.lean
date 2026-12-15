module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GeodesicFlow.ClosedGeodesic
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

/-- GE-X-liStaffa. One sequence for all smooth real tests. -/
theorem externalLiStaffa
    : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ a : ℕ → MarkedOrbit h,
      ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f →
        Tendsto (fun n : ℕ ↦
          (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
            f (baseProjection h (geodesicFlow h t (a j).point))) /
            (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
          (𝓝 (∫ x, f x ∂(areaProbability h : Measure M))) := by sorry

end Grassmannian.Surfaces
