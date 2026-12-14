module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import GrassmannianYangyang.Provider.Paper.TorusCounterexample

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

/-- GE-R6.2. Flat orientable closed surface. -/
theorem torusCounterexample
    (ho : Orientable IB M) (h : surfaceEuler B M = 0) (hk : ∀ x : M, g.scalarCurvature x = 0) :
    ∃ μ : ProbabilityMeasure S, μ ∈ admissible g ∧ μ ≠ liouville g :=
  Provider.torusCounterexample g ho h hk

end GrassmannianYangyang
