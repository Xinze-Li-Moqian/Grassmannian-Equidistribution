module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Transfer
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.AnalyticModel

/-! # Proposition 3.5 (`prop:density`) from density on embedded analytic models -/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric OrientationLift
local notation "IB" => 𝓘(ℝ, B)
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

/-- No compatibility of the initially chosen smooth charts with a real
analytic structure is required. The topology of metrics is transported
by the pullback homeomorphism. -/
theorem density_of_analytic_models
    (hm : External.MorseIndex B M)
    (hm' : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ω Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.MorseIndex B Y)
    (hw : External.WhitneyEmbedding B M)
    (ha : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ω Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y],
        External.WhitneyApproximation B Y)
    (hd : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ω Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [MeasurableSpace Y] [BorelSpace Y] [ConnectedSpace Y],
      Dense {g : SmoothMetric B Y | g.IsAnalytic} →
      Dense {g : ↥(Set.ofPred (fun h : SmoothMetric B Y ↦ h.noConjugatePoints))ᶜ |
        g.val.admissible = {g.val.liouville}}) :
    Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}} := by
  obtain ⟨Y,t,c,a,Φ,hden⟩ := exists_analytic_model hw ha
  have : CompactSpace Y := Φ.toHomeomorph.compactSpace
  have : T2Space Y := Φ.toHomeomorph.t2Space
  have : SecondCountableTopology Y := Φ.toHomeomorph.symm.secondCountableTopology
  have : ConnectedSpace Y := Φ.surjective.connectedSpace Φ.continuous
  let _ : MeasurableSpace Y := borel _
  have : BorelSpace Y := ⟨rfl⟩
  exact ChangeAtlas.density Φ hm (hm' Y) (hd Y hden)

end GrassmannianEquidistribution
