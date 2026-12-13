module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Patch
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.InvariantLocus
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Invariance

/-! # Proposition 3.4 (`prop:analytic`), reduction to a local first integral

The invariant is analytic at every direction with a compact negative index
test. The wave front argument forbids constancy on even one such germ.
-/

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
local notation "Dens" => DualDensityTest IE SM ℝ (Trivial SM ℝ)

/-- Nonuniqueness produces a first integral with no constant germ on the
negative-index locus. -/
theorem analytic_obstruction (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hsw :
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
    g.admissible ≠ {g.liouville} → ∃ f : SM → ℂ,
      (∀ z, g.negativeIndex z → ContMDiffAt IE 𝓘(ℝ, ℂ) ω f z) ∧
      (∀ z, g.negativeIndex z → ∀ t, f (g.flow t z) = f z) ∧
      ∀ z, g.negativeIndex z → ∀ c : ℂ, ¬ (∀ᶠ w in 𝓝 z, f w = c) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro hg
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  intro hne
  obtain ⟨μ,hμ,hne'⟩ : ∃ μ ∈ g.admissible, μ ≠ g.liouville := by
    by_contra! h
    refine hne (Set.Subset.antisymm (fun μ hμ ↦ h μ hμ) ?_)
    exact Set.singleton_subset_iff.mpr (g.liouville_admissible_oriented hl o)
  obtain ⟨U,_,hr,hX,hpos,hwf,ha⟩ := g.analytic_admissible o hp he hs hl hμ
  refine ⟨U.analyticValue, fun z hz ↦ U.contMDiffAt_analyticValue (ha z hz), ?_, ?_⟩
  · intro z hz
    exact analyticValue_flow o U hX hpos z fun t ↦ ha _ ((g.negativeIndex_flow z t).mpr hz)
  · intro z hz c hc
    obtain ⟨W,ho,hw,heq⟩ := U.constant_patch (ha z hz) hc
    exact hne' (g.liouville_of_patch o @hsw U hr (fun _ hq ↦ (hwf hq).2) W ho ⟨z,hw⟩ c heq)

end SmoothMetric
end GrassmannianEquidistribution
