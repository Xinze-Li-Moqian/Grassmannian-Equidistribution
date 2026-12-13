module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.AngularLimit
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.LiouvilleDensity
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.ModePairing
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Series
public import GrassmannianEquidistribution.Paper.ConjugatePoints.Analytic

/-! # Proposition 3.4. Applying Lemma 3.3 to an admissible probability

Here the positive series is built from the probability and read in all
angular charts. Neither an invariant distribution nor a wave front
estimate is a hypothesis.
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
  {μ : ProbabilityMeasure g.Sphere}

open ScalarDistribution
open scoped ComplexConjugate
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι
local notation "Dens" => DualDensityTest IE SM ℝ (Trivial SM ℝ)

theorem analytic_admissible (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M) (h : μ ∈ g.admissible) :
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
      ∀ z, g.negativeIndex z → U.HasAnalyticRepresentative z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro hg
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  have := g.liouville_open_pos
  have hi (t : ℝ) :
      (g.liouville : Measure SM).map (UnitTangent.flow IB M t) = (g.liouville : Measure SM) :=
    congrArg ProbabilityMeasure.toMeasure ((g.liouville_admissible_oriented hl o).flowInvariant t)
  have he' : MeasurePreserving ι volume volume := WithLp.volume_preserving_toLp _ _
  have hρ : ∀ ρ : Dens, ∃ ψ, DensityRatio (g.liouville : Measure SM) ρ ψ :=
    realize_density ℰ (μ := (g.liouville : Measure SM))
      (fun z ↦ g.liouville_density o ι he' (AngularFrame.atPoint o z))
  obtain ⟨u,_,ht,hr,hX,_,_⟩ := g.positive_admissible o hp he hs hl h
  let A (k : ℕ) (z : SM) := 2 * g.modeDensity o μ ((k : ℤ)+1) z
  have hm (k : ℕ) : Measurable (A k) :=
    measurable_const.mul (g.measurable_modeDensity o μ _)
  have hb (k : ℕ) (z : SM) : ‖A k z‖ ≤ 2 := by
    simp only [A,norm_mul,Complex.norm_ofNat]
    linarith [g.modeDensity_bound o μ ((k : ℤ)+1) z]
  have hturn (k : ℕ) (z : SM) (s : AddCircle (2 * π)) :
      A k (turn o s z) = AddCircle.fourier ((k : ℤ)+1) s * A k z := by
    unfold A
    rw [g.modeDensity_turn]
    ring
  have hsum (f) (hf : SmoothTest o f) : Tendsto (fun n ↦
      ∑ k ∈ Finset.range n, ∫ z, A k z * f z ∂(g.liouville : Measure SM)) atTop (𝓝 (u f)) := by
    refine (ht f hf).congr' (Eventually.of_forall fun n ↦ Finset.sum_congr rfl fun k _ ↦ ?_)
    rw [g.pairing_modeDensity o h _ hf.continuous, ← integral_const_mul]
    simp only [A, mul_assoc]
  obtain ⟨U,hu,hX',hpos⟩ := angular_limit o hi A hm hb hturn u hX hsum hρ
  obtain ⟨hwf,hana⟩ := lemma33 o U hX' hpos
  refine ⟨U,hρ,?_,hX',hpos,hwf,fun z hz ↦ hana z ((g.negativeIndex_iff z).mp hz)⟩
  intro ρ ψ hψ
  have hreal := hr _ (smoothTest_of_real o hψ.1)
  simp only [Complex.conj_ofReal, pairing, integral_complex_ofReal] at hreal
  rw [hu ρ ψ hψ]
  have h' := congrArg Complex.re hreal
  simp only [Complex.sub_re,Complex.ofReal_re, Complex.div_ofNat_re,
    Complex.add_re, Complex.conj_re] at h'
  linarith

end SmoothMetric
end GrassmannianEquidistribution

