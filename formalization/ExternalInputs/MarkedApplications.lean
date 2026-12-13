module

public import ExternalInputs.Contreras
public import ExternalInputs.ContrerasOliveira
public import ExternalInputs.SymplecticReturn
public import ExternalInputs.LiStaffa
public import ExternalInputs.MorseIndex
public import ExternalInputs.Liouville
public import ExternalInputs.BLP
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Marked

/-! # The smooth stage of Proposition 3.5 relative to the cited inputs -/

@[expose] public section

open GrassmannianEquidistribution
open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric OrientationLift
local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

theorem smooth_marked_in_open
    {U : Set (↥Nᶜ)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ g ∈ U, (TauCeti.Orientable IB M ∧ g.val.HasMarkedHomoclinic) ∨
      (¬ TauCeti.Orientable IB M ∧ (metric g.val).HasMarkedHomoclinic) :=
  GrassmannianEquidistribution.smooth_marked_in_open (liStaffa B M) (blpSmoothProjection B M)
    (blpExpansion B M) (blpSzego B M) (liouville B M) (blpSingularSupport B M) (morseIndex B M)
    (fun [_] ↦ blpSmoothProjection B Mc) (fun [_] ↦ blpExpansion B Mc)
    (fun [_] ↦ blpSzego B Mc) (fun [_] ↦ liouville B Mc)
    (fun [_] ↦ blpSingularSupport B Mc) (fun [_] ↦ morseIndex B Mc)
    (symplecticReturn B M) (contreras B M) (contrerasOliveira B M)
    (fun [_] ↦ contrerasOliveira B Mc) hU hne

end ExternalInputs
