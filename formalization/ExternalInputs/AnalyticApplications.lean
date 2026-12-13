module

public import ExternalInputs.Liouville
public import ExternalInputs.BLP
public import ExternalInputs.StrohmaierWitten
public import ExternalInputs.AbbondandoloMajer
public import ExternalInputs.SymplecticReturn
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Analytic

/-! # Applications on real analytic surfaces -/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution
namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric Surface Real Microlocal
local notation "IB" => 𝓘(ℝ, B)

local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  [MeasurableSpace B] [BorelSpace B]
  {μ : ProbabilityMeasure g.Sphere}

open ScalarDistribution
open scoped ComplexConjugate
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι
local notation "Dens" => DualDensityTest IE SM ℝ (Trivial SM ℝ)

theorem analytic_admissible (h : μ ∈ g.admissible) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∃ U : ScalarDistribution ℰ SM,
      (∀ ρ : Dens, ∃ ψ, DensityRatio (g.liouville : Measure SM) ρ ψ) ∧
      (∀ (ρ : Dens) (ψ : SM → ℝ), DensityRatio (g.liouville : Measure SM) ρ ψ →
        (U ρ).re = (∫ z, ψ z ∂(μ : Measure SM)) - ∫ z, ψ z ∂(g.liouville : Measure SM)) ∧
      U.SolvesTransport (geodesicVector o ι) ∧ PositiveAngularSpectrum o ι U ∧
      U.analyticWaveFrontSet ⊆
        {q | q.snd (geodesicVector o ι q.proj) = 0 ∧ 0 < q.snd (verticalVector o ι q.proj)} ∧
      ∀ z, g.negativeIndex z → U.HasAnalyticRepresentative z :=
  g.analytic_admissible o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M) (liouville B M) h

theorem analytic_obstruction :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    g.admissible ≠ {g.liouville} → ∃ f : SM → ℂ,
      (∀ z, g.negativeIndex z → ContMDiffAt IE 𝓘(ℝ, ℂ) ω f z) ∧
      (∀ z, g.negativeIndex z → ∀ t, f (g.flow t z) = f z) ∧
      ∀ z, g.negativeIndex z → ∀ c : ℂ, ¬ (∀ᶠ w in 𝓝 z, f w = c) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro hg
  exact g.analytic_obstruction o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M) (liouville B M)
    (fun [_] ↦ by
      let := CS
      have := IM
      intro hc hsc
      exact strohmaierWitten ℰ SM)

theorem proposition34_in_section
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
  intro hg
  exact g.proposition34_in_section o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M) (liouville B M)
    (fun [_] ↦ by
      let := CS
      have := IM
      intro hc hsc
      exact strohmaierWitten ℰ SM) abbondandoloMajer γ hneg hh

include o in
theorem proposition34_of_saddle
    (γ : g.flow.PeriodicTrajectory) (hsad : g.SaddleReturn γ.point γ.period)
    (hneg : g.negativeIndex γ.point) (hh : g.HasTransverseHomoclinic γ.point) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    g.admissible = {g.liouville} := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro hg
  exact g.proposition34_of_saddle o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M) (liouville B M)
    (fun [_] ↦ by
      let := CS
      have := IM
      intro hc hsc
      exact strohmaierWitten ℰ SM) abbondandoloMajer γ hsad hneg hh

include o in
theorem proposition34
    (γ : g.flow.PeriodicTrajectory) (hhyp : g.HyperbolicReturn γ.point γ.period)
    (hneg : g.negativeIndex γ.point) (hh : g.HasTransverseHomoclinic γ.point) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    g.admissible = {g.liouville} := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro hg
  exact g.proposition34 o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M) (liouville B M)
    (fun [_] ↦ by
      let := CS
      have := IM
      intro hc hsc
      exact strohmaierWitten ℰ SM) abbondandoloMajer (symplecticReturn B M) γ hhyp hneg hh

open OrientationLift
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M

theorem rigidity_of_marked
    (g : SmoothMetric B M) (ha : g.IsAnalytic)
    (hh : (TauCeti.Orientable IB M ∧ g.HasMarkedHomoclinic) ∨
      (¬ TauCeti.Orientable IB M ∧ (metric g).HasMarkedHomoclinic)) :
    g.admissible = {g.liouville} :=
  GrassmannianEquidistribution.rigidity_of_marked (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M) (liouville B M) (symplecticReturn B M)
    (fun [_] ↦ blpSmoothProjection B Mc) (fun [_] ↦ blpExpansion B Mc)
    (fun [_] ↦ blpSzego B Mc) (fun [_] ↦ liouville B Mc)
    (fun [_] ↦ symplecticReturn B Mc) (fun Y [_] [_] [_] [_] ↦ strohmaierWitten ℰ Y)
    abbondandoloMajer g ha hh

end ExternalInputs

