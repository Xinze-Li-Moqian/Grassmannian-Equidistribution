module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Area
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Liouville
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.RadialFlow

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider proof for `GrassmannianYangyang.weakContinuityMeasures` (`GE-S2-cont`). -/
theorem weakContinuityMeasures
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (r : SmoothMetric B M) :
    Continuous (fun g : SmoothMetric B M ↦ area g) ∧
    Continuous (fun g : SmoothMetric B M ↦ areaProbability g) ∧
    Continuous (fun g : SmoothMetric B M ↦ (liouville g).map (radial g r)) ∧
    Continuous (fun p : SmoothMetric B M × ℝ × UnitSphere r ↦
      radial p.1 r (geodesicFlow p.1 p.2.1 (radial r p.1 p.2.2))) ∧
    Continuous (fun p : SmoothMetric B M × TangentBundle 𝓘(ℝ, B) M ↦
      (⟨p.2, GrassmannianEquidistribution.metricSpray p.1 p.2⟩ :
        TangentBundle (𝓘(ℝ, B)).tangent (TangentBundle 𝓘(ℝ, B) M))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact GrassmannianEquidistribution.SmoothMetric.continuous_area B M ⊤
  · exact GrassmannianEquidistribution.SmoothMetric.continuous_areaProbability B M
  · exact GrassmannianEquidistribution.SmoothMetric.continuous_liouville_reference r
  · simpa [GrassmannianEquidistribution.SmoothMetric.radialFlow_apply] using
      GrassmannianEquidistribution.SmoothMetric.continuous_radialFlow r ⊤ le_top
  · exact GrassmannianEquidistribution.continuous_metricSpray ⊤ le_top

end GrassmannianYangyang.Provider
