module

public import GrassmannianEquidistribution.Paper.Section03.Corollary_3_2.Limits
public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.Proof

/-!
# Corollary 3.2 (`cor:negative`) from the support assertion `lem:support`
-/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric

theorem exists_admissible_of_base (g : SmoothMetric B M)
    {γ : ℕ → g.flow.PeriodicTrajectory}
    (hb : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ μ, μ ∈ g.admissible := by
  obtain ⟨μ,hμ,_⟩ := exists_admissible_cluster g.reverse_involutive
    g.flow_reverse g.base_reverse hb
  exact ⟨μ,hμ⟩

variable [Fact (finrank ℝ B = 2)]

theorem corollary32_of_support (hm : External.MorseIndex B M)
    (g : SmoothMetric B M) (hg : ¬g.noConjugatePoints)
    (hs : ∀ μ ∈ g.admissible, ∀ w : g.Sphere, g.conjugateDirection w →
      w ∈ (μ : Measure g.Sphere).support)
    {γ : ℕ → g.flow.PeriodicTrajectory}
    (hb : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ j, g.conjugateDirection (γ j).point := by
  obtain ⟨μ,hμ,hlim⟩ := exists_admissible_cluster g.reverse_involutive
    g.flow_reverse g.base_reverse hb
  rw [g.noConjugatePoints_iff] at hg
  push Not at hg
  obtain ⟨z,hz⟩ := hg
  obtain ⟨j,t,h⟩ := orbit_hits_open_of_cluster_support hlim
    (g.isOpen_conjugateDirection hm) hz (hs μ hμ z hz)
  refine ⟨j, (g.conjugateDirection_flow hm t _).mp ?_⟩
  exact h.elim id ((g.conjugateDirection_reverse hm _).mp)

section

variable [ConnectedSpace M]

open OrientationLift
local notation "Mc" => TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M

theorem corollary32 (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hb : External.BLPSingularSupport B M) (hm : External.MorseIndex B M)
    (hp' : ∀ [ConnectedSpace Mc], External.BLPSmoothProjection B Mc)
    (he' : ∀ [ConnectedSpace Mc], External.BLPExpansion B Mc)
    (hs' : ∀ [ConnectedSpace Mc], External.BLPSzego B Mc)
    (hl' : ∀ [ConnectedSpace Mc], External.Liouville B Mc)
    (hb' : ∀ [ConnectedSpace Mc], External.BLPSingularSupport B Mc)
    (hm' : ∀ [ConnectedSpace Mc], External.MorseIndex B Mc)
    (g : SmoothMetric B M) (hg : ¬g.noConjugatePoints)
    {γ : ℕ → g.flow.PeriodicTrajectory} (hγ : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ j, g.conjugateDirection (γ j).point :=
  corollary32_of_support hm g hg (fun _ h ↦
    g.lemma31 hp he hs hl hb hm @hp' @he' @hs' @hl' @hb' @hm' h) hγ

end

end GrassmannianEquidistribution
