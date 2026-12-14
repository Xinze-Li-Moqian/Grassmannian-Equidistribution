-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/TransportIdentity.lean (last changed d40ad8a47, sha256 2bbf44d44059a656d592133fbb9aa403f7f8da90c8c26bbaa785da834ac5d17d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.WeightedLeibniz
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.FourierConvention
public import TauCeti.Analysis.Distribution.WaveFrontSet.LineDeriv

/-!
# Integration by parts for a distributional transport solution

Write η = r w. On the support of the test, g is the reciprocal of ⟪X,w⟫.
The expansion uses the equation with coefficients multiplying derivatives.
Thus the adjoint operation differentiates the product aᵢ g φ.
-/

public section

open LineDeriv TestFunction TopologicalSpace
open scoped Distributions RealInnerProductSpace ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {v : ι → E} {a : ι → E → ℝ} {g : E → ℝ} {w : E}

private theorem direction_partition (ha : ∀ i, ContDiff ℝ ∞ (a i)) (hg : ContDiff ℝ ∞ g)
    {φ : 𝓓(Ω, ℂ)} (h : ∀ x ∈ tsupport φ, ⟪∑ i, a i x • v i, w⟫ * g x = 1) :
    (∑ i, (⟪v i, w⟫ : ℂ) • smulLeftCLM' ((ha i).mul hg) φ) = φ := by
  ext x
  simp only [FunLike.coe_sum, Finset.sum_apply, IsSMulApply.smul_apply, smulLeftCLM'_apply,
    Complex.real_smul, smul_eq_mul]
  by_cases hx : x ∈ tsupport φ
  · have he := h x hx
    simp only [sum_inner, real_inner_smul_left, Finset.sum_mul] at he
    calc
      _ = (↑(∑ i, a i x * ⟪v i, w⟫ * g x) : ℂ) * φ x := by
        rw [Complex.ofReal_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        push_cast
        ring
      _ = _ := by rw [he]; simp
  · simp [image_eq_zero_of_notMem_tsupport hx]

private theorem one_step (ha : ∀ i, ContDiff ℝ ∞ (a i)) (hg : ContDiff ℝ ∞ g)
    (hu : (∑ i, Distribution.smulLeftCLM (ha i) (∂_{v i} u)) = 0)
    {φ : 𝓓(Ω, ℂ)} (h : ∀ x ∈ tsupport φ, ⟪∑ i, a i x • v i, w⟫ * g x = 1)
    (r : ℝ) :
    cutoffFourier u (transportStep v (fun i ↦ (ha i).mul hg) φ) (r • w) =
      (Complex.I * r) * cutoffFourier u φ (r • w) := by
  let η := (2 * Real.pi)⁻¹ • (r • w)
  let ψ (i : ι) := smulLeftCLM' ((ha i).mul hg) φ
  have he (i : ι) : smulLeftCLM' (ha i) (smulLeftCLM' hg φ) = ψ i := by
    ext x
    simp [ψ, mul_smul]
  have heq := congrArg (fun T : 𝓓'(Ω, ℂ) ↦ T.localFourier (smulLeftCLM' hg φ) η) hu
  simp only [Distribution.localFourier_sum, Distribution.localFourier_zero,
    Distribution.localFourier_smulLeftCLM, he, Distribution.localFourier_lineDerivOp,
    Finset.sum_sub_distrib, sub_eq_zero] at heq
  have hφ := congrArg (fun χ : 𝓓(Ω, ℂ) ↦ u.localFourier χ η)
    (direction_partition ha hg h)
  simp only [Distribution.localFourier_sum_cutoff, Distribution.localFourier_smul_cutoff] at hφ
  rw [cutoffFourier, cutoffFourier, transportStep, Distribution.localFourier_sum_cutoff]
  change (∑ i, u.localFourier (∂_{v i} (ψ i)) η) = (Complex.I * r) * u.localFourier φ η
  rw [← heq, ← hφ, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [ψ, η, real_inner_smul_right]
  push_cast
  have hp : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  field_simp

/-- The powers of r are exact. The multiplier need only invert the
symbol where the initial amplitude is supported. -/
theorem cutoffFourier_iterate_transportStep (ha : ∀ i, ContDiff ℝ ∞ (a i))
    (hg : ContDiff ℝ ∞ g)
    (hu : (∑ i, Distribution.smulLeftCLM (ha i) (∂_{v i} u)) = 0)
    {φ : 𝓓(Ω, ℂ)} (h : ∀ x ∈ tsupport φ, ⟪∑ i, a i x • v i, w⟫ * g x = 1)
    (r : ℝ) (k : ℕ) :
    cutoffFourier u ((transportStep v (fun i ↦ (ha i).mul hg))^[k] φ) (r • w) =
      (Complex.I * r) ^ k * cutoffFourier u φ (r • w) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', one_step ha hg hu
      (fun x hx ↦ h x (tsupport_iterate_transportStep v _ φ k hx)), ih, pow_succ', ← mul_assoc]

end GrassmannianEquidistribution.Microlocal
