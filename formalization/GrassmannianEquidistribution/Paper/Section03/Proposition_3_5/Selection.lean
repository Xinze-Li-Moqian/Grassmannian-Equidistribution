module

public import GrassmannianEquidistribution.Paper.Section03.Corollary_3_2.Proof
public import GrassmannianEquidistribution.Paper.External.LiStaffa
public import GrassmannianEquidistribution.Paper.Section06.ResidualSets.Proof
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Topology

/-! # Proposition 3.5 (`prop:density`), the marked prime orbit

The open set is relative to the conjugate locus in the space of smooth
Riemannian metrics. The first step makes no hypothesis on orientability.
-/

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
open OrientationLift
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

theorem generic_negative_orbit (hL : External.LiStaffa B M)
    (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hb : External.BLPSingularSupport B M) (hm : External.MorseIndex B M)
    (hp' : ∀ [ConnectedSpace Mc], External.BLPSmoothProjection B Mc)
    (he' : ∀ [ConnectedSpace Mc], External.BLPExpansion B Mc)
    (hs' : ∀ [ConnectedSpace Mc], External.BLPSzego B Mc)
    (hl' : ∀ [ConnectedSpace Mc], External.Liouville B Mc)
    (hb' : ∀ [ConnectedSpace Mc], External.BLPSingularSupport B Mc)
    (hm' : ∀ [ConnectedSpace Mc], External.MorseIndex B Mc) :
    ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), ∃ γ : g.val.flow.PeriodicTrajectory,
      γ.period = g.val.flow.minimalPeriod γ.point ∧ g.val.negativeIndex γ.point := by
  have hC : IsOpen Nᶜ := (isClosed_noConjugatePoints hm).isOpen_compl
  filter_upwards [residual_on_open hC (generic_base_of_liStaffa Fact.out hL)] with g hg
  obtain ⟨γ,hγ⟩ := hg
  obtain ⟨j,hj⟩ := corollary32 hp he hs hl hb hm @hp' @he' @hs' @hl' @hb' @hm' g.val g.property hγ
  refine ⟨(γ j).primitive, by simp, ?_⟩
  rw [Flow.PeriodicTrajectory.point_primitive]
  exact (g.val.conjugateDirection_iff_negativeIndex hm _).mp hj

/-- Intersect in the smooth topology before selecting the orbit. -/
theorem select_negative_orbit (hL : External.LiStaffa B M)
    (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hb : External.BLPSingularSupport B M) (hm : External.MorseIndex B M)
    (hp' : ∀ [ConnectedSpace Mc], External.BLPSmoothProjection B Mc)
    (he' : ∀ [ConnectedSpace Mc], External.BLPExpansion B Mc)
    (hs' : ∀ [ConnectedSpace Mc], External.BLPSzego B Mc)
    (hl' : ∀ [ConnectedSpace Mc], External.Liouville B Mc)
    (hb' : ∀ [ConnectedSpace Mc], External.BLPSingularSupport B Mc)
    (hm' : ∀ [ConnectedSpace Mc], External.MorseIndex B Mc)
    {P : SmoothMetric B M → Prop} (hP : ∀ᶠ g in residual (SmoothMetric B M), P g)
    {U : Set (↥Nᶜ)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ g ∈ U, P g.val ∧ ∃ γ : g.val.flow.PeriodicTrajectory,
      γ.period = g.val.flow.minimalPeriod γ.point ∧ g.val.negativeIndex γ.point := by
  have := smoothMetric_baire B M
  have hC : IsOpen Nᶜ := (isClosed_noConjugatePoints hm).isOpen_compl
  have : BaireSpace (↥Nᶜ) := hC.isOpenEmbedding_subtypeVal.baireSpace
  have hd := dense_of_mem_residual ((residual_on_open hC hP).and
    (generic_negative_orbit hL hp he hs hl hb hm @hp' @he' @hs' @hl' @hb' @hm'))
  obtain ⟨g,hg,h⟩ := dense_iff_inter_open.mp hd U hU hne
  exact ⟨g,hg,h⟩

end GrassmannianEquidistribution
