module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g

/-- Rodriguez Hertz, Rodriguez Hertz and Wu, Theorem 1.1, p. 1,
specialized to smooth metrics. Invariance is under all real times. -/
theorem externalRHW
    (h : surfaceEuler B M < 0) (hk : ∀ x : M, g.scalarCurvature x ≤ 0) :
    ∀ A : Set S, MeasurableSet A →
      (∀ t : ℝ, (geodesicFlow g t) ⁻¹' A = A) →
      (liouville g : Measure S) A = 0 ∨ (liouville g : Measure S) A = 1 := by sorry

end GrassmannianYangyang
