module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.Geometry.Liouville.LiouvilleCriterion
import Grassmannian.Geometry.Liouville.FlowInvariance
import Grassmannian.Geometry.OrientationCover.DoubleCover

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open scoped Grassmannian.OrientationLift

namespace Grassmannian.Surfaces

universe u v

/-- Liouville probability is admissible by invariance and descent from the orientation cover. -/
theorem liouvilleMemAdmissible
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M]
    (g : SmoothMetric B M) :
    liouville g ∈ admissible g := by
  by_cases ho : TauCeti.Orientable 𝓘(ℝ, B) M
  · have hor : Nonempty (TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    obtain ⟨o⟩ := hor
    exact g.liouville_admissible_oriented (liouvilleInvariance B M) o
  · have : ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :=
      Grassmannian.OrientationLift.connected ho
    have hl_up : liouville (orientationCover g).2.2.1 ∈ admissible (orientationCover g).2.2.1 :=
      (orientationCover g).2.2.1.liouville_admissible_oriented
        (liouvilleInvariance B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M))
        (Grassmannian.OrientationLift.canonical B M)
    have hcov := orientationDoubleCover g
    rw [← hcov.2.2.2.1]
    exact hcov.2.2.1 (liouville (orientationCover g).2.2.1) hl_up

end Grassmannian.Surfaces
