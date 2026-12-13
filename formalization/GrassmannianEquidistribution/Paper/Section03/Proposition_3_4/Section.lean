module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Obstruction
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Transverse
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Persistence
public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Homoclinic

/-! # Proposition 3.4 (`prop:analytic`) in an analytic return section -/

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

theorem proposition34_in_section (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs₁ : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hsw :
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
      letI := CS
      letI := IM
      External.StrohmaierWitten ℰ SM)
    (ham : External.AbbondandoloMajer)
    (γ : g.flow.PeriodicTrajectory) (hneg : g.negativeIndex γ.point)
    (hh : g.HasTransverseHomoclinic γ.point) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∀ e : FlowCoordinates g.flow γ.point (ℝ × ℝ),
      ContMDiffAt 𝓘(ℝ, ℝ × ℝ) IE ω e.slice 0 →
      AnalyticAt ℝ (e.poincare γ.period) 0 → DiagonalSaddle (e.poincare γ.period) →
      g.admissible = {g.liouville} := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro hg
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  intro e hs hF hD
  by_contra hn
  obtain ⟨f,hf,hi,hne⟩ := g.analytic_obstruction o hp he hs₁ hl @hsw hn
  obtain ⟨q,ho,hq,_,htr⟩ := hh
  have ha : AnalyticAt ℝ (f ∘ e.slice) 0 :=
    ((hf _ hneg).comp_of_eq hs e.slice_zero).contDiffAt.analyticAt
  exact hne _ hneg _ (constant_at_transverse γ e ham hF hD hq ho
    (show TransverseBranches (IB).tangent
      (fun w : g.Sphere ↦ (w.val : TangentBundle IB M)) g.flow γ.point γ.point q from htr)
    (D := {z | g.negativeIndex z}) (f := f) hneg g.negativeIndex_flow
    g.isOpen_negativeIndex (fun z hz ↦ (hf z hz).continuousAt) hi ha)

end SmoothMetric
end GrassmannianEquidistribution
