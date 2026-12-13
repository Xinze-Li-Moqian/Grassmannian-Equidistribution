module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.Surfaces
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Proof

/-! # Generic measure rigidity (`thm:rigidity`)

Proposition 3.5 supplies the dense set. The closed graph and the limit
argument yield the quantified implication for every base-equidistributed
sequence on the very same residual set of metrics.
-/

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
  [MeasurableSpace B] [BorelSpace B]

open SmoothMetric OrientationLift
local notation "IB" => 𝓘(ℝ, B)
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)
local notation "ℰ" => WithLp 2 (B × ℝ)

theorem theorem13
    (hL : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.LiStaffa B Y)
    (hp : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPSmoothProjection B Y)
    (he : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPExpansion B Y)
    (hs : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPSzego B Y)
    (hl : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.Liouville B Y)
    (hb : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPSingularSupport B Y)
    (hm : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.MorseIndex B Y)
    (hsp : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.SymplecticReturn B Y)
    (hg : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.Contreras B Y)
    (hco : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.ContrerasOliveira B Y)
    (hp' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPSmoothProjection B Y)
    (he' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPExpansion B Y)
    (hs' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPSzego B Y)
    (hl' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.Liouville B Y)
    (hb' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y] [MeasurableSpace Y] [BorelSpace Y], External.BLPSingularSupport B Y)
    (hm' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.MorseIndex B Y)
    (hsp' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.SymplecticReturn B Y)
    (hco' : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
      [ConnectedSpace Y], External.ContrerasOliveira B Y)
    (hw : External.WhitneyEmbedding B M)
    (ha : ∀ (Y : Type v) [TopologicalSpace Y] [ChartedSpace B Y]
      [IsManifold IB ω Y] [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y],
        External.WhitneyApproximation B Y)
    (hsw : ∀ (Z : Type (max u v)) [TopologicalSpace Z] [ChartedSpace ℰ Z]
      [T2Space Z] [IsManifold 𝓘(ℝ,ℰ) ω Z], External.StrohmaierWitten ℰ Z)
    (ham : External.AbbondandoloMajer) :
    ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} ∧
      ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.val.base g.val.areaProbability →
          ProjectedEquidistributed γ g.val.line g.val.grassmannianProbability :=
  theorem13_of_density (proposition35 hL hp he hs hl hb hm hsp hg hco
    hp' he' hs' hl' hb' hm' hsp' hco' hw ha hsw ham)

end GrassmannianEquidistribution
