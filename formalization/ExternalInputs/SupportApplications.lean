module

public import ExternalInputs.LiStaffa
public import ExternalInputs.MorseIndex
public import ExternalInputs.Liouville
public import ExternalInputs.BLP
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Selection

/-! # Support and selection on every closed connected surface -/

@[expose] public section

open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] [Fact (finrank ℝ B = 2)]

open MeasureTheory Filter SmoothMetric OrientationLift
local notation "Mc" => TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

variable (g : SmoothMetric B M)

theorem liouville_mem : g.liouville ∈ g.admissible :=
  g.liouville_admissible (liouville B M) (fun [ConnectedSpace Mc] ↦ liouville B Mc)

/-- `lem:support`, including closed nonorientable surfaces. -/
theorem support {μ : ProbabilityMeasure g.Sphere} (h : μ ∈ g.admissible) :
    {z | g.conjugateDirection z} ⊆ (μ : Measure g.Sphere).support :=
  fun z hz ↦ g.lemma31 (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M)
    (liouville B M) (blpSingularSupport B M) (morseIndex B M)
    (fun [ConnectedSpace Mc] ↦ blpSmoothProjection B Mc)
    (fun [ConnectedSpace Mc] ↦ blpExpansion B Mc)
    (fun [ConnectedSpace Mc] ↦ blpSzego B Mc)
    (fun [ConnectedSpace Mc] ↦ liouville B Mc)
    (fun [ConnectedSpace Mc] ↦ blpSingularSupport B Mc)
    (fun [ConnectedSpace Mc] ↦ morseIndex B Mc) h z hz

/-- `cor:negative` with the original sequence, allowing repetitions. -/
theorem negative (hg : ¬g.noConjugatePoints) {γ : ℕ → g.flow.PeriodicTrajectory}
    (hγ : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ j, g.conjugateDirection (γ j).point :=
  corollary32 (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M)
    (liouville B M) (blpSingularSupport B M) (morseIndex B M)
    (fun [ConnectedSpace Mc] ↦ blpSmoothProjection B Mc)
    (fun [ConnectedSpace Mc] ↦ blpExpansion B Mc)
    (fun [ConnectedSpace Mc] ↦ blpSzego B Mc)
    (fun [ConnectedSpace Mc] ↦ liouville B Mc)
    (fun [ConnectedSpace Mc] ↦ blpSingularSupport B Mc)
    (fun [ConnectedSpace Mc] ↦ morseIndex B Mc) g hg hγ

theorem negative_orbit {P : SmoothMetric B M → Prop}
    (hP : ∀ᶠ g in residual (SmoothMetric B M), P g)
    {U : Set (↥Nᶜ)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ g ∈ U, P g.val ∧ ∃ γ : g.val.flow.PeriodicTrajectory,
      γ.period = g.val.flow.minimalPeriod γ.point ∧ g.val.negativeIndex γ.point :=
  select_negative_orbit (liStaffa B M)
    (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M)
    (liouville B M) (blpSingularSupport B M) (morseIndex B M)
    (fun [ConnectedSpace Mc] ↦ blpSmoothProjection B Mc)
    (fun [ConnectedSpace Mc] ↦ blpExpansion B Mc)
    (fun [ConnectedSpace Mc] ↦ blpSzego B Mc)
    (fun [ConnectedSpace Mc] ↦ liouville B Mc)
    (fun [ConnectedSpace Mc] ↦ blpSingularSupport B Mc)
    (fun [ConnectedSpace Mc] ↦ morseIndex B Mc) hP hU hne

end ExternalInputs
