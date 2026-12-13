module

public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.Oriented
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Index
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Invariance
import TauCeti.MeasureTheory.Measure.Support

/-! # Lemma 3.1 (`lem:support`) for arbitrary closed connected surfaces

The primed literature instances apply only on the connected orientation cover.
The metric and the lift of the measure there are fixed by the proof.
-/

@[expose] public noncomputable section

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
open OrientationLift
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M

namespace SmoothMetric

variable (g : SmoothMetric B M)

theorem lemma31 (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hb : External.BLPSingularSupport B M) (hm : External.MorseIndex B M)
    (hp' : ∀ [ConnectedSpace Mc], External.BLPSmoothProjection B Mc)
    (he' : ∀ [ConnectedSpace Mc], External.BLPExpansion B Mc)
    (hs' : ∀ [ConnectedSpace Mc], External.BLPSzego B Mc)
    (hl' : ∀ [ConnectedSpace Mc], External.Liouville B Mc)
    (hb' : ∀ [ConnectedSpace Mc], External.BLPSingularSupport B Mc)
    (hm' : ∀ [ConnectedSpace Mc], External.MorseIndex B Mc)
    {μ : ProbabilityMeasure g.Sphere} (h : μ ∈ g.admissible)
    (z : g.Sphere) (hz : g.conjugateDirection z) :
    z ∈ (μ : Measure g.Sphere).support := by
  by_cases ho : TauCeti.Orientable IB M
  · obtain ⟨o⟩ := orientation_of_orientable ho
    exact g.lemma31_oriented o hp he hs hl hb hm h z hz
  · have : ConnectedSpace Mc := OrientationLift.connected ho
    obtain ⟨w,rfl⟩ := (sphereTwoSheeted g).surjective z
    have hw := (OrientationLift.conjugateDirection g hm hm' w).mpr hz
    have hu := (metric g).lemma31_oriented (canonical B M) hp' he' hs' hl' hb' hm'
      (lift_admissible g h) w hw
    have hp := (sphereProjection g).continuous
    have ht := Measure.mem_support_map_of_continuousAt hp.measurable.aemeasurable
      hp.continuousAt hu
    rw [← ProbabilityMeasure.toMeasure_map, (sphereTwoSheeted g).map_lift] at ht
    exact ht

end SmoothMetric
end GrassmannianEquidistribution
