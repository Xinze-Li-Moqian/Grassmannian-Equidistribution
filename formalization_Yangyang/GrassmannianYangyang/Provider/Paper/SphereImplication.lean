module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
import GrassmannianYangyang.Frozen.Paper.ProjectUnique
import GrassmannianYangyang.Frozen.Paper.SphereUniqueness

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)

/-- On a surface of positive Euler characteristic, base equidistribution implies
line equidistribution for the same marked sequence. -/
theorem sphereImplication
    (h : 0 < surfaceEuler B M) : (∀ a : ℕ → MarkedOrbit g,
  ProjectedEquidistributed a (baseProjection g) (areaProbability g) →
  ProjectedEquidistributed a (lineProjection g) (lineProbability g)) := by
  intro a ha
  exact (projectUnique g (sphereUniqueness g h) a ha).2

end GrassmannianYangyang.Provider
