module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Admissible
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.MeasureIdentity
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Continuation
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.Connected

/-! # Proposition 3.4. Passing from one constant patch to equality with Liouville -/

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
  {μ : ProbabilityMeasure g.Sphere}

open ScalarDistribution
open scoped ComplexConjugate
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι
local notation "Dens" => DualDensityTest IE SM ℝ (Trivial SM ℝ)

theorem liouville_of_patch (hsw :
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
      letI := CS
      letI := IM
      External.StrohmaierWitten ℰ SM) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ [IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)],
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∀ (U : ScalarDistribution ℰ SM)
    (_ : ∀ (ρ : Dens) (ψ : SM → ℝ), DensityRatio (g.liouville : Measure SM) ρ ψ →
        (U ρ).re = (∫ z, ψ z ∂(μ : Measure SM)) - ∫ z, ψ z ∂(g.liouville : Measure SM))
    (_ : ∀ q ∈ U.analyticWaveFrontSet, 0 < q.snd (verticalVector o ι q.proj))
    (W : Set SM) (_ : IsOpen W) (_ : W.Nonempty) (c : ℂ)
    (_ : ∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ W → U ρ = densityIntegral ℰ (fun _ ↦ c) ρ), μ = g.liouville := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro hg
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  have := UnitTangent.connectedSpace IB M
  have : SecondCountableTopology SM := g.sphereSecondCountable
  intro U hr hV W ho hn c hh
  have hc := constant_of_one_sided_waveFront hsw U (verticalVector o ι) hV ho hn c hh
  refine probability_eq_of_constant ?_ hr hc
  intro ψ hψ
  have he : MeasurePreserving ι volume volume := WithLp.volume_preserving_toLp _ _
  obtain ⟨ρ,hρ,_⟩ := exists_density ℰ (μ := (g.liouville : Measure SM))
    (fun z ↦ g.liouville_density o ι he (AngularFrame.atPoint o z)) hψ
  exact ⟨ρ,hρ⟩

end SmoothMetric
end GrassmannianEquidistribution

