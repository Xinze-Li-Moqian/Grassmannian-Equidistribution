module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Selection
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Hyperbolic
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Homoclinic
public import GrassmannianEquidistribution.Paper.External.Contreras

/-! # Proposition 3.5 (`prop:density`). The smooth generic step on every closed surface -/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric OrientationLift
local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

/-- In every relatively open set in the conjugate locus, the selected
smooth metric has a hyperbolic closed orbit carrying both the negative
variation and a transverse homoclinic, on its orientation lift if needed. -/
theorem smooth_marked_in_open
    (hL : External.LiStaffa B M)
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
    (hsp : External.SymplecticReturn B M) (hg : External.Contreras B M)
    (hco : External.ContrerasOliveira B M)
    (hco' : ∀ [ConnectedSpace Mc], External.ContrerasOliveira B Mc)
    {U : Set (↥Nᶜ)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ g ∈ U, (TauCeti.Orientable IB M ∧ g.val.HasMarkedHomoclinic) ∨
      (¬ TauCeti.Orientable IB M ∧ (metric g.val).HasMarkedHomoclinic) := by
  obtain ⟨g,hu,⟨hj,ht⟩,γ,_,b,hb₁,hb₂,hn⟩ :=
    select_negative_orbit hL hp he hs hl hb hm @hp' @he' @hs' @hl' @hb' @hm'
      (hg Fact.out) hU hne
  obtain ⟨η,hh,hneg⟩ := hyperbolic_with_test hsp hj γ hb₁ hb₂ hn
  have hk := (g.val.lemma212 hsp hj.1 ht).1
  exact ⟨g,hu,g.val.homoclinic_or_lift hco @hco' hsp hk η hh ⟨b,hb₁,hb₂,hneg⟩⟩

end GrassmannianEquidistribution
