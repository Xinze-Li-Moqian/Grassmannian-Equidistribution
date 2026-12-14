module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth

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

/-- Han, Theorem 1.1, p. 3 and (1.1), p. 2, on a closed oriented surface. -/
theorem externalHan
    (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (herg : ∀ A : Set S, MeasurableSet A →
      (∀ t : ℝ, (geodesicFlow g t) ⁻¹' A = A) →
      (liouville g : Measure S) A = 0 ∨ (liouville g : Measure S) A = 1)
    (μ : ProbabilityMeasure S) (hinv : ∀ t : ℝ, μ.map (geodesicFlow g t) = μ)
    (hbase : μ.map (baseProjection g) = areaProbability g) :
    μ = liouville g := by sorry

end GrassmannianYangyang
