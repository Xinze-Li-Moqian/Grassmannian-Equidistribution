module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Section
public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Saddle
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AnalyticSection

/-! # Proposition 3.4 (`prop:analytic`), saddle multipliers -/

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

/-- No analyticity of the section used to specify the multipliers is needed. -/
theorem proposition34_of_saddle (hp₀ : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hsw :
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
      letI := CS
      letI := IM
      External.StrohmaierWitten ℰ SM)
    (ham : External.AbbondandoloMajer)
    (γ : g.flow.PeriodicTrajectory) (hsad : g.SaddleReturn γ.point γ.period)
    (hneg : g.negativeIndex γ.point) (hh : g.HasTransverseHomoclinic γ.point) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    g.admissible = {g.liouville} := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro hg
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  obtain ⟨d,hd,hsl,hF⟩ := AngularFrame.analytic_section o ι γ.point γ.period γ.apply_period
  obtain ⟨L,hD⟩ := SaddleReturn.linear_change g hsad γ.apply_period d hd hF.differentiableAt
  have hp : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) IE ω (d.linearChange L).slice 0 :=
    hsl.comp_of_eq L.contDiff.contDiffAt.contMDiffAt (map_zero L)
  exact g.proposition34_in_section o hp₀ he hs hl @hsw ham γ hneg hh
    (d.linearChange L) hp (d.analytic_linearChange L hF) hD

end SmoothMetric
end GrassmannianEquidistribution
