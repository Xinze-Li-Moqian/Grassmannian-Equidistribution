module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Marked
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Analytic
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Openness
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology

/-! # Analytic approximation downstairs in Proposition 3.5 (`prop:density`)

In the nonorientable case apply persistence to the specified lifted metric
and use continuity of pullback from the original surface.
-/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

universe u v

section

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

open OrientationLift
local notation "IB" => 𝓘(ℝ, B)

theorem OrientationLift.continuous_metric :
    Continuous (fun g : SmoothMetric B M ↦ metric g) :=
  ContMDiffRiemannianMetric.continuous_pullback_chartCk ⊤
    (show ContMDiff IB IB (∞ + 1) (projection B M) from
      TauCeti.Manifold.OrientationCover.contMDiff_proj)
    (fun x ↦ (invertible B M x).injective)

end

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric OrientationLift
local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)
local notation "ℰ" => WithLp 2 (B × ℝ)

variable [MeasurableSpace B] [BorelSpace B]

/-- The perturbation in both cases is performed on the original surface.
Only the final three orbit properties need persist under approximation. -/
theorem proposition35_on_analytic_model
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
    (hsp' : ∀ [ConnectedSpace Mc], External.SymplecticReturn B Mc)
    (hsw : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace ℰ Y]
      [T2Space Y] [IsManifold 𝓘(ℝ, ℰ) ω Y], External.StrohmaierWitten ℰ Y)
    (ham : External.AbbondandoloMajer)
    (hd : Dense {g : SmoothMetric B M | g.IsAnalytic}) :
    Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}} := by
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨k,hk,hmark⟩ := smooth_marked_in_open hL hp he hs hl hb hm @hp' @he'
    @hs' @hl' @hb' @hm' hsp hg hco @hco' hU hne
  let W := {g : SmoothMetric B M | (TauCeti.Orientable IB M ∧ g.HasMarkedHomoclinic) ∨
      (¬ TauCeti.Orientable IB M ∧ (metric g).HasMarkedHomoclinic)}
  have hw : IsOpen W := by
    by_cases h : TauCeti.Orientable IB M
    · simpa only [W,h,not_true_eq_false,false_and,true_and,or_false] using isOpen_markedHomoclinic hsp h
    · have : ConnectedSpace Mc := OrientationLift.connected h
      have hh : IsOpen {g : SmoothMetric B M | (metric g).HasMarkedHomoclinic} :=
        (isOpen_markedHomoclinic_of_orientation hsp' (canonical B M)).preimage
          OrientationLift.continuous_metric
      simpa only [W,h,not_false_eq_true,false_and,true_and,false_or] using hh
  have hu := (isClosed_noConjugatePoints hm).isOpen_compl.isOpenMap_subtypeVal _ hU
  obtain ⟨g,⟨⟨w,hw',rfl⟩,hh⟩,ha⟩ := dense_iff_inter_open.mp hd _
    (hu.inter hw) ⟨k.val,⟨⟨k,hk,rfl⟩,hmark⟩⟩
  exact ⟨w,hw',rigidity_of_marked hp he hs hl hsp @hp' @he' @hs' @hl' @hsp'
    hsw ham w.val ha hh⟩

end GrassmannianEquidistribution
