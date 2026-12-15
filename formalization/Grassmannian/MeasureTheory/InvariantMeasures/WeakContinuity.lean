module

public import Grassmannian.Geometry.GeodesicFlow.MetricDependence
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.Riemannian.SmoothMetric
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.Geometry.Liouville.WeakContinuity
import Grassmannian.Geometry.Liouville.RadialFlow

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Proof of `Grassmannian.Surfaces.weakContinuityMeasures` (`GE-S2-cont`). -/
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
      (⟨p.2, Grassmannian.metricSpray p.1 p.2⟩ :
        TangentBundle (𝓘(ℝ, B)).tangent (TangentBundle 𝓘(ℝ, B) M))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact Grassmannian.SmoothMetric.continuous_area B M ⊤
  · exact Grassmannian.SmoothMetric.continuous_areaProbability B M
  · exact Grassmannian.SmoothMetric.continuous_liouville_reference r
  · simpa [Grassmannian.SmoothMetric.radialFlow_apply] using
      Grassmannian.SmoothMetric.continuous_radialFlow r ⊤ le_top
  · exact Grassmannian.continuous_metricSpray ⊤ le_top

end Grassmannian.Surfaces
