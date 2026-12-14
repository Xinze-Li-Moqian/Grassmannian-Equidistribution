module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.AnalyticModel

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

/-- GE-S3-model. Compatible real analytic structure in an embedded model. -/
theorem analyticModel
    : ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace B N)
      (_ : IsManifold IB ω N) (_ : M ≃ₘ^∞⟮IB,IB⟯ N)
      (n : ℕ) (ι : N → EuclideanSpace ℝ (Fin n)), Topology.IsEmbedding ι ∧
      ContMDiff IB 𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ω ι ∧ ∀ x : N, Function.Injective (mfderiv IB
        𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ι x) :=
  Provider.analyticModel

end GrassmannianYangyang
