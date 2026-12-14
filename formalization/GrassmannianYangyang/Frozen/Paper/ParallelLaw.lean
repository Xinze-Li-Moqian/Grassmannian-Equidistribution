module

public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import GrassmannianYangyang.Provider.Paper.ParallelLaw

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g

/-- GE-S6-parallel. A transported parallel pair on a flat torus. -/
theorem parallelLaw
    (ho : Orientable IB M) (h : surfaceEuler B M = 0) (hk : ∀ x : M, g.scalarCurvature x = 0) :
    ∃ v : C(M,S), (∀ x : M, baseProjection g (v x) = x) ∧
      (∀ (x : M) (t : ℝ), Φ t (v x) = v (baseProjection g (Φ t (v x)))) ∧
      ∃ μ : ProbabilityMeasure S, μ ∈ admissible g ∧ μ ≠ liouville g ∧ ∀ f : C(S,ℝ),
        (∫ z, f z ∂(μ : Measure S)) =
        ∫ x, (f (v x) + f (reversal g (v x)))/2 ∂(areaProbability g : Measure M) :=
  Provider.parallelLaw g ho h hk

end GrassmannianYangyang
