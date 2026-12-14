module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.ExtendTests

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti.Manifold
variable (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
local notation "IB" => 𝓘(ℝ,B)

/-- GE-S1-smooth. Preserve the sequence under uniform approximation. -/
theorem extendTests
    (h : ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
      Tendsto (fun n : ℕ ↦
        (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
          f (baseProjection g (geodesicFlow g t (a j).point))) /
          (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
        (𝓝 (∫ x, f x ∂(areaProbability g : Measure M)))) :
    ProjectedEquidistributed a (baseProjection g) (areaProbability g) :=
  Provider.extendTests g a h

end GrassmannianYangyang
