module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.ClosedGeodesic
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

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

end GrassmannianYangyang
