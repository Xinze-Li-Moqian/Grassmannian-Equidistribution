module

public import GrassmannianEquidistribution.Paper.External.Whitney

/-! # A compatible analytic model for Proposition 3.5 (`prop:density`) -/

@[expose] public noncomputable section

open Bundle Set TauCeti Module Function
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty TauCeti.ManifoldWeakWhitney

namespace GrassmannianEquidistribution

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]

local notation "IB" => 𝓘(ℝ,B)
local notation "H₅" => EuclideanSpace ℝ (Fin 5)
local notation "I₅" => 𝓘(ℝ,H₅)

variable [IsManifold 𝓘(ℝ,B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [Fact (finrank ℝ B = 2)]

theorem exists_analytic_model
    (hw : External.WhitneyEmbedding B M)
    (ha : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ω Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y],
        External.WhitneyApproximation B Y) :
    ∃ (Y : Type v) (_ : TopologicalSpace Y) (_ : ChartedSpace B Y)
      (_ : IsManifold IB ω Y) (_ : M ≃ₘ^∞⟮IB,IB⟯ Y),
        Dense {g : SmoothMetric B Y | g.IsAnalytic} := by
  obtain ⟨Y,t,c,a,Φ,ι,hi,hs,hj⟩ := hw Fact.out
  have : CompactSpace Y := Φ.toHomeomorph.compactSpace
  have : T2Space Y := Φ.toHomeomorph.t2Space
  have : SecondCountableTopology Y := Φ.toHomeomorph.symm.secondCountableTopology
  exact ⟨Y,t,c,a,Φ,analytic_metric_density (ha Y) hi hs hj⟩

end GrassmannianEquidistribution
