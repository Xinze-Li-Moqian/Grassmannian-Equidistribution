module

public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
import GrassmannianYangyang.Provider.Paper.LiftSupport

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
variable (μ : ProbabilityMeasure (UnitSphere g))
open scoped GrassmannianEquidistribution.OrientationLift

/-- GE-S3-cover. The prescribed orientation lift. -/
theorem liftSupport
    (hn : ¬ TauCeti.Orientable 𝓘(ℝ,B) M) (h : μ ∈ admissible g) :
    let a := orientationCover g
    let k := a.2.2.1
    let p := a.2.2.2.1
    (∀ z : UnitSphere k, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (p z))) →
      HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t z))) ∧
    p '' (a.2.2.2.2.2 μ : Measure (UnitSphere k)).support ⊆ (μ : Measure S).support :=
  Provider.liftSupport g μ hn h

end GrassmannianYangyang
