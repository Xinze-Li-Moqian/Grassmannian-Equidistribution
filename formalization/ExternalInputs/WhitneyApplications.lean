module

public import ExternalInputs.Whitney
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.AnalyticModel

/-! # Two applications of the finite-order theorem and the embedding theorem -/

@[expose] public section

open Bundle Set TauCeti Module Function
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty TauCeti.ManifoldWeakWhitney

open GrassmannianEquidistribution

namespace ExternalInputs

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]

local notation "IB" => 𝓘(ℝ,B)
local notation "H₅" => EuclideanSpace ℝ (Fin 5)
local notation "I₅" => 𝓘(ℝ,H₅)

theorem analytic_metric_density [IsManifold 𝓘(ℝ,B) ω M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] {ι : M → H₅}
    (he : Topology.IsEmbedding ι) (ha : ContMDiff IB I₅ ω ι)
    (hi : ∀ x, Injective (mfderiv IB I₅ ι x)) :
    Dense {g : SmoothMetric B M | g.IsAnalytic} :=
  GrassmannianEquidistribution.analytic_metric_density (whitneyApproximation B M) he ha hi

variable [IsManifold 𝓘(ℝ,B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [Fact (finrank ℝ B = 2)]

variable (B M) in
theorem exists_analytic_model :
    ∃ (Y : Type v) (_ : TopologicalSpace Y) (_ : ChartedSpace B Y)
      (_ : IsManifold IB ω Y) (_ : M ≃ₘ^∞⟮IB,IB⟯ Y),
        Dense {g : SmoothMetric B Y | g.IsAnalytic} :=
  GrassmannianEquidistribution.exists_analytic_model (whitneyEmbedding B M)
    (fun Y [_] [_] [_] [_] [_] [_] ↦ whitneyApproximation B Y)

end ExternalInputs
