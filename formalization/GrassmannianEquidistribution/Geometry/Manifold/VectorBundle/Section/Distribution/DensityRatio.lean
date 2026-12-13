module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.ChartTest

/-! # Smooth ratios of test densities to a reference measure -/

@[expose] public noncomputable section

open MeasureTheory Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]
  [MeasurableSpace E] [BorelSpace E] [MeasurableSpace N] [BorelSpace N]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

namespace ScalarDistribution

variable [CompactSpace N] {μ : Measure N} [IsFiniteMeasure μ]
  {ρ : DualDensityTest 𝓘(ℝ, E) N ℝ (Trivial N ℝ)} {ψ : N → ℝ}

/-- The equality of the density ρ and ψ dμ, simultaneously on bounded
Borel functions. In particular the choice of ψ is independent of modes. -/
def DensityRatio (μ : Measure N) (ρ : Dens) (ψ : N → ℝ) : Prop :=
  ContMDiff IE 𝓘(ℝ) ∞ ψ ∧
    ∀ {f : N → ℂ}, Measurable f → ∀ {A : ℝ}, (∀ x, ‖f x‖ ≤ A) →
      regular E f ρ = ∫ x, ψ x • f x ∂μ

omit [IsFiniteMeasure μ] in
theorem DensityRatio.real (h : DensityRatio μ ρ ψ)
    {f : N → ℝ} (hf : Continuous f) :
    BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) f ρ =
      ∫ x, ψ x * f x ∂μ := by
  have hc : Continuous (fun x ↦ (f x : ℂ)) := hf.ofReal
  obtain ⟨C,hC⟩ := isCompact_univ.exists_bound_of_continuousOn hc.continuousOn
  have he := h.2 hc.measurable (A := C) (fun x ↦ hC x (mem_univ x))
  rw [regular_apply] at he
  have h' := congrArg Complex.re he
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im, mul_zero, zero_mul, sub_zero, add_zero, Complex.real_smul,
    ← Complex.ofReal_mul, integral_complex_ofReal] at h'
  exact h'

omit [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N] [MeasurableSpace E] [BorelSpace E] [FiniteDimensional ℝ E] in
theorem eq_of_smooth_integrals [Measure.IsOpenPosMeasure μ]
    {f h : N → ℝ} (hf : ContMDiff IE 𝓘(ℝ) ∞ f) (hh : ContMDiff IE 𝓘(ℝ) ∞ h)
    (he : ∀ u : N → ℝ, ContMDiff IE 𝓘(ℝ) ∞ u →
      (∫ x, f x * u x ∂μ) = ∫ x, h x * u x ∂μ) : f = h := by
  have hd : ContMDiff IE 𝓘(ℝ) ∞ (fun x ↦ f x - h x) := hf.sub hh
  have hc := hd.continuous
  have hi : ∀ v : N → ℝ, Continuous v → Integrable v μ :=
    fun _ h ↦ h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hz : (∫ x, (f x - h x)^2 ∂μ) = 0 := by
    simp_rw [sq, sub_mul]
    rw [integral_sub (hi (fun x ↦ f x * (f x - h x)) (hf.continuous.mul hc)) (hi (fun x ↦ h x * (f x - h x)) (hh.continuous.mul hc)),
      he _ hd, sub_self]
  have h0 := (integral_eq_zero_iff_of_nonneg (fun x ↦ sq_nonneg _)
    (hi _ (hc.pow 2))).mp hz
  have h1 : f =ᵐ[μ] h := by
    filter_upwards [h0] with x hx
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp hx)
  exact Measure.eq_of_ae_eq h1 hf.continuous hh.continuous

end ScalarDistribution
end GrassmannianEquidistribution

