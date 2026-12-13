module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Approximation
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Density

/-! # Density of rigidity among metrics with conjugate points (`prop:density`)

The analytic model has the universe of M. Its orientation cover has
universe max u v. The primed arguments instantiate the same literature
statements in this second universe. They require no generic lift.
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

theorem proposition35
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
    Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}} := by
  apply density_of_analytic_models (hm M) (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ hm Y) hw ha
  intro Y t c a k s sc m b cn hd
  let Y' := TauCeti.Manifold.OrientationCover IB Y
  exact proposition35_on_analytic_model (hL Y) (hp Y) (he Y) (hs Y) (hl Y) (hb Y) (hm Y)
    (fun [_] ↦ hp' Y') (fun [_] ↦ he' Y') (fun [_] ↦ hs' Y') (fun [_] ↦ hl' Y')
    (fun [_] ↦ hb' Y') (fun [_] ↦ hm' Y') (hsp Y) (hg Y) (hco Y)
    (fun [_] ↦ hco' Y') (fun [_] ↦ hsp' Y') hsw ham hd

end GrassmannianEquidistribution
