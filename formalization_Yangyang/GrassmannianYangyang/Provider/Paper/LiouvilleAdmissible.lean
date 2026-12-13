module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Invariance
import GrassmannianYangyang.Frozen.Paper.ExternalLiouville
import GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider for `GE-S2-liouville`, proving Liouville admissibility on every
closed connected surface (orientable or not) from the frozen external stub
`GE-X-liouville` and Lemma 2.2 (`GE-L2.2`). -/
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
  · obtain ⟨o⟩ := GrassmannianEquidistribution.SmoothMetric.orientation_of_orientable ho
    exact g.liouville_admissible_oriented (externalLiouville B M) o
  · have : ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :=
      GrassmannianEquidistribution.OrientationLift.connected ho
    have hl_up : liouville (orientationCover g).2.2.1 ∈ admissible (orientationCover g).2.2.1 :=
      (orientationCover g).2.2.1.liouville_admissible_oriented
        (externalLiouville B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M))
        (GrassmannianEquidistribution.OrientationLift.canonical B M)
    have hcov := orientationDoubleCover g
    rw [← hcov.2.2.2.1]
    exact hcov.2.2.1 (liouville (orientationCover g).2.2.1) hl_up

end GrassmannianYangyang.Provider
