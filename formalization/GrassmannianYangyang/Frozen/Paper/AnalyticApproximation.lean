module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.AnalyticApproximation

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)
open TauCeti ContMDiffRiemannianMetric
open scoped GrassmannianEquidistribution.OrientationLift

/-- GE-S3-approx. Analytic approximation on the fixed analytic model. -/
theorem analyticApproximation
    [IsManifold IB ω M] (n : ℕ) (ι : M → EuclideanSpace ℝ (Fin n))
    (hι : Topology.IsEmbedding ι ∧ ContMDiff IB 𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ω ι ∧
      ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ι x))
    (r : ℕ) (hr : 2 ≤ r)
    (U : Set G) (hu : U ∈ @nhds (SmoothMetric B M) (chartCkTopology r) g) :
    ∃ k : G, k ∈ U ∧ k.IsAnalytic ∧ (orientationCover k).2.2.1.IsAnalytic :=
  Provider.analyticApproximation g n ι hι r hr U hu

end GrassmannianYangyang
