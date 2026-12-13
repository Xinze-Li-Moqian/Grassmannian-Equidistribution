module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.InverseRatio
public import GrassmannianEquidistribution.Paper.Section02.SmoothTests.Proof
import Mathlib.Topology.Metrizable.Urysohn

/-! # Proposition 3.4. Constancy implies equality of the two probabilities -/

@[expose] public noncomputable section

open MeasureTheory Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]
  [MeasurableSpace E] [BorelSpace E] [MeasurableSpace N] [BorelSpace N]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

open ScalarDistribution
variable [CompactSpace N] [SecondCountableTopology N]

/-- The real part suffices. The total mass test removes the real part
of the constant, even before identifying its imaginary part. -/
theorem probability_eq_of_constant {μ m : ProbabilityMeasure N}
    (ht : ∀ ψ : N → ℝ, ContMDiff IE 𝓘(ℝ) ∞ ψ → ∃ ρ : Dens, DensityRatio (m : Measure N) ρ ψ)
    {u : ScalarDistribution E N} (hr : ∀ (ρ : Dens) (ψ : N → ℝ), DensityRatio (m : Measure N) ρ ψ →
      (u ρ).re = (∫ x, ψ x ∂(μ : Measure N)) - ∫ x, ψ x ∂(m : Measure N))
    {c : ℂ} (hc : u = regular E (fun _ ↦ c)) : μ = m := by
  have h (ψ : N → ℝ) (hψ : ContMDiff IE 𝓘(ℝ) ∞ ψ) :
      (∫ x, ψ x ∂(μ : Measure N)) - (∫ x, ψ x ∂(m : Measure N)) =
        (∫ x, ψ x ∂(m : Measure N)) * c.re := by
    obtain ⟨ρ,hρ⟩ := ht ψ hψ
    rw [← hr ρ ψ hρ, hc, hρ.2 (f := fun _ ↦ c) measurable_const (fun _ ↦ le_rfl)]
    simp only [Complex.real_smul, integral_mul_const, integral_complex_ofReal,
      Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
  have hz := h (fun _ ↦ 1) contMDiff_const
  simp only [integral_const,probReal_univ,one_smul,sub_self,one_mul] at hz
  have htend : Tendsto (fun _ : ℕ ↦ μ) atTop (𝓝 m) := by
    apply probability_tendsto_of_smooth_tests IE
    intro F
    have he := h F F.contMDiff
    rw [← hz, mul_zero] at he
    rw [← sub_eq_zero.mp he]
    exact tendsto_const_nhds
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro F
  exact tendsto_nhds_unique tendsto_const_nhds
    (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp htend F)

end GrassmannianEquidistribution

