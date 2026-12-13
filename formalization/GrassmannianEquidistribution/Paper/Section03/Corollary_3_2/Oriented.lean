module

public import GrassmannianEquidistribution.Paper.Section03.Corollary_3_2.Proof

/-! # Corollary 3.2 (`cor:negative`) on a closed oriented surface -/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)
open Finset Surface
open scoped ComplexConjugate
namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  {μ : ProbabilityMeasure g.Sphere}

include o in
theorem corollary32_oriented (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hb : External.BLPSingularSupport B M) (hm : External.MorseIndex B M)
    (hg : ¬g.noConjugatePoints) {γ : ℕ → g.flow.PeriodicTrajectory}
    (hγ : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ j, g.conjugateDirection (γ j).point :=
  corollary32_of_support hm g hg
    (fun _ h ↦ g.lemma31_oriented o hp he hs hl hb hm h) hγ

end SmoothMetric
end GrassmannianEquidistribution
