module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Multipliers
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Saddle

/-! # Proposition 3.4 (`prop:analytic`). Rigidity for analytic metrics. -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric Surface Real Microlocal
local notation "IB" => 𝓘(ℝ, B)

local notation "SM" => UnitTangent 𝓘(ℝ, B) M
namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  [MeasurableSpace B] [BorelSpace B]

open ScalarDistribution
open scoped ComplexConjugate
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι

/-- One hyperbolic orbit, one negative index test on it, and one transverse
homoclinic to that orbit suffice. No regularity of the measures is assumed. -/
theorem proposition34 (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hsw :
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
      letI := CS
      letI := IM
      External.StrohmaierWitten ℰ SM)
    (ham : External.AbbondandoloMajer) (hsp : External.SymplecticReturn B M)
    (γ : g.flow.PeriodicTrajectory) (hhyp : g.HyperbolicReturn γ.point γ.period)
    (hneg : g.negativeIndex γ.point) (hh : g.HasTransverseHomoclinic γ.point) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    g.admissible = {g.liouville} := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro hg
  exact g.proposition34_of_saddle o hp he hs hl @hsw ham γ
    (g.hyperbolic_saddle hsp γ hhyp) hneg hh

end SmoothMetric
end GrassmannianEquidistribution

