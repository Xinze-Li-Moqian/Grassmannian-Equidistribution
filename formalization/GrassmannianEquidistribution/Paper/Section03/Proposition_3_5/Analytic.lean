module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Proof
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Homoclinic
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric

/-! # Proposition 3.5 (`prop:density`), applying analytic rigidity and descending

At this stage no genericity hypothesis on the approximating metric remains.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric Surface Real Microlocal
local notation "IB" => 𝓘(ℝ, B)

local notation "SM" => UnitTangent 𝓘(ℝ, B) M
open OrientationLift
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
local notation "ℰ" => WithLp 2 (B × ℝ)

variable [MeasurableSpace B] [BorelSpace B]

theorem rigidity_of_marked
    (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M) (hsp : External.SymplecticReturn B M)
    (hp' : ∀ [ConnectedSpace Mc], External.BLPSmoothProjection B Mc)
    (he' : ∀ [ConnectedSpace Mc], External.BLPExpansion B Mc)
    (hs' : ∀ [ConnectedSpace Mc], External.BLPSzego B Mc)
    (hl' : ∀ [ConnectedSpace Mc], External.Liouville B Mc)
    (hsp' : ∀ [ConnectedSpace Mc], External.SymplecticReturn B Mc)
    (hsw : ∀ (Y : Type (max u v)) [TopologicalSpace Y] [ChartedSpace ℰ Y]
      [T2Space Y] [IsManifold 𝓘(ℝ, ℰ) ω Y], External.StrohmaierWitten ℰ Y)
    (ham : External.AbbondandoloMajer)
    (g : SmoothMetric B M) (ha : g.IsAnalytic)
    (hh : (TauCeti.Orientable IB M ∧ g.HasMarkedHomoclinic) ∨
      (¬ TauCeti.Orientable IB M ∧ (metric g).HasMarkedHomoclinic)) :
    g.admissible = {g.liouville} := by
  rcases hh with ⟨ho,γ,hγ,hn,hc⟩|⟨ho,γ,hγ,hn,hc⟩
  · obtain ⟨o⟩ := orientation_of_orientable ho
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have := ha.bundle
    exact g.proposition34 o hp he hs hl (fun [_] ↦ by
      let _ := AngularFrame.chartedSpace o (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm
      have := AngularFrame.isManifold o (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm
      intro hc' hsc
      exact hsw (UnitTangent IB M)) ham hsp γ hγ hn hc
  · have : ConnectedSpace Mc := OrientationLift.connected ho
    let o := canonical B M
    let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) :=
      ⟨(metric g).toRiemannianMetric⟩
    have := ha.lift.bundle
    apply uniqueness_descends
    exact (metric g).proposition34 o hp' he' hs' hl' (fun [_] ↦ by
      let _ := AngularFrame.chartedSpace o (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm
      have := AngularFrame.isManifold o (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm
      intro hc' hsc
      exact hsw (UnitTangent IB Mc)) ham hsp' γ hγ hn hc

end GrassmannianEquidistribution

