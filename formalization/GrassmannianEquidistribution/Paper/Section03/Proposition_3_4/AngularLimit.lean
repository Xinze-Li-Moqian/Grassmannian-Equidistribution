module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.PositiveSeries
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.WeakTransport

/-! # Proposition 3.4. The positive sum as a distribution on the unit tangent bundle -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

open Microlocal AngularFrame

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M
local notation "Dens" => DualDensityTest IE SM ℝ (Trivial SM ℝ)

variable [CompactSpace M] [T2Space M]
variable [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m] [Measure.IsOpenPosMeasure m]
  [MeasurableSpace B] [BorelSpace B]

open ScalarDistribution

/-- The hypotheses concern scalar tests and the reference measure. The
result concerns arbitrary density tests, including Lie derivatives. -/
theorem angular_limit (hi : ∀ t, m.map (Φ t) = m)
    (A : ℕ → SM → ℂ) (hm : ∀ k, Measurable (A k))
    (hb : ∀ k z, ‖A k z‖ ≤ 2)
    (ht : ∀ k z (s : AddCircle (2 * π)),
      A k (turn o s z) = AddCircle.fourier ((k : ℤ)+1) s * A k z)
    (u : (SM → ℂ) → ℂ) (hX : WeakFirstIntegral o u)
    (h : ∀ f, SmoothTest o f → Tendsto (fun n ↦
      ∑ k ∈ Finset.range n, ∫ z, A k z * f z ∂m) atTop (𝓝 (u f))) :
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    (∀ ρ : Dens, ∃ ψ, DensityRatio m ρ ψ) →
    ∃ U : ScalarDistribution ℰ SM,
      (∀ (ρ : Dens) (ψ : SM → ℝ), DensityRatio m ρ ψ → U ρ = u (fun z ↦ (ψ z : ℂ))) ∧
      U.SolvesTransport (geodesicVector o ι) ∧ PositiveAngularSpectrum o ι U := by
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  intro hρ
  let T (n : ℕ) := regular ℰ (fun z ↦ ∑ k ∈ Finset.range n, A k z)
  have hs (ρ : Dens) (ψ : SM → ℝ) (hψ : DensityRatio m ρ ψ) :
      Tendsto (fun n ↦ T n ρ) atTop (𝓝 (u (fun z ↦ (ψ z : ℂ)))) := by
    refine (h _ (smoothTest_of_real o hψ.1)).congr' (Eventually.of_forall fun n ↦ ?_)
    have hm' := Finset.measurable_fun_sum (Finset.range n) (fun i _ ↦ hm i)
    have hb' (z : SM) : ‖∑ k ∈ Finset.range n, A k z‖ ≤ ∑ _k ∈ Finset.range n, (2 : ℝ) :=
      (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ ↦ hb i z)
    dsimp only [T]
    rw [hψ.2 hm' hb']
    simp only [Complex.real_smul, Finset.mul_sum]
    rw [integral_finsetSum]
    · exact Finset.sum_congr rfl fun k _ ↦ integral_congr_ae (ae_of_all _ fun z ↦ mul_comm ..)
    intro k _
    have hc : Continuous (fun z ↦ (ψ z : ℂ)) := hψ.1.continuous.ofReal
    have ht := (hc.integrable_of_hasCompactSupport (μ := m) (HasCompactSupport.of_compactSpace _))
    refine (ht.norm.mul_const 2).mono' (hc.measurable.mul (hm k)).aestronglyMeasurable ?_
    exact ae_of_all _ fun z ↦ (norm_mul_le _ _).trans
      (mul_le_mul_of_nonneg_left (hb k z) (norm_nonneg _))
  obtain ⟨U,hU⟩ := exists_weak_limit T (fun ρ ↦ by
    obtain ⟨ψ,hψ⟩ := hρ ρ
    exact ⟨_,hs ρ ψ hψ⟩)
  have readU (ρ : Dens) (ψ : SM → ℝ) (hψ : DensityRatio m ρ ψ) :
      U ρ = u (fun z ↦ (ψ z : ℂ)) := tendsto_nhds_unique (hU ρ) (hs ρ ψ hψ)
  refine ⟨U,readU,?_,positiveAngularSpectrum_of_weakLimit o ι A hm hb ht U hU⟩
  intro ρ σ hd
  obtain ⟨ψ,hψ⟩ := hρ ρ
  obtain ⟨χ,hχ⟩ := hρ σ
  rw [readU σ χ hχ, densityDerivative_ratio o hi hψ hχ hd]
  exact hX _ (smoothTest_of_real o hψ.1)

end GrassmannianEquidistribution.Surface

