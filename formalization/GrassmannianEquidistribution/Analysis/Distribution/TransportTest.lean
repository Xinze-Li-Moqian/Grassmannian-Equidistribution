module

public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticTransport
import TauCeti.Analysis.Calculus.LineDeriv.IntegrationByParts

/-!
# Divergence on coordinate tests

This is the formal transpose with the sign removed.  Its integral
against f is minus the integral of the original test against Xf,
without any smooth extension of f across the chart boundary.
-/

@[expose] public noncomputable section

open Set MeasureTheory TopologicalSpace LineDeriv
open scoped Distributions ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} {ι : Type*} [Fintype ι] {a : ι → E → ℝ}

def divergenceTest (v : ι → E) (ha : ∀ i, ContDiffOn ℝ ∞ (a i) Ω)
    (φ : 𝓓(Ω, ℝ)) : 𝓓(Ω, ℝ) :=
  ∑ i, ∂_{v i} (TestFunction.smulLeftCLMOfContDiffOn (ha i) φ)

theorem transport_apply (u : 𝓓'(Ω, ℂ)) (v : ι → E)
    (ha : ∀ i, ContDiffOn ℝ ∞ (a i) Ω) (φ : 𝓓(Ω, ℝ)) :
    (∑ i, Distribution.smulLeftCLMOfContDiffOn (ha i) (∂_{v i} u)) φ =
      -u (divergenceTest v ha φ) := by
  simp only [divergenceTest, FunLike.coe_sum, Finset.sum_apply,
    Distribution.smulLeftCLMOfContDiffOn_apply, Distribution.lineDerivOp_apply_apply,
    map_sum, map_neg, Finset.sum_neg_distrib]

variable [MeasurableSpace E] [BorelSpace E]

theorem integral_divergenceTest {v : ι → E} (ha : ∀ i, ContDiffOn ℝ ∞ (a i) Ω)
    {X : E → E} (hX : ∀ y ∈ Ω, X y = ∑ i, a i y • v i)
    (φ : 𝓓(Ω, ℝ)) {f : E → ℝ} (hf : ContDiffOn ℝ 1 f Ω) :
    (∫ y, divergenceTest v ha φ y * f y) = -∫ y, φ y * fderiv ℝ f y (X y) := by
  let ψ (i) := TestFunction.smulLeftCLMOfContDiffOn (ha i) φ
  have hibp (i) : (∫ y, (∂_{v i} (ψ i)) y * f y) =
      -∫ y, ψ i y * fderiv ℝ f y (v i) := by
    obtain ⟨_, hl⟩ := (ψ i).contDiff.lipschitzWith_of_hasCompactSupport
      (ψ i).hasCompactSupport (by simp)
    simp_rw [TestFunction.lineDerivOp_eq_lineDerivCLM ℝ,
      TestFunction.lineDerivCLM_apply_of_le le_top]
    exact TauCeti.integral_lineDeriv_mul_eq_neg_of_contDiffOn Ω.isOpen hf hl
      (ψ i).hasCompactSupport (ψ i).tsupport_subset _
  have h₁ (i) (_ : i ∈ Finset.univ) : Integrable (fun y ↦ (∂_{v i} (ψ i)) y * f y) :=
    (∂_{v i} (ψ i)).integrable_smul
      (hf.continuousOn.locallyIntegrableOn Ω.isOpen.measurableSet)
  have h₂ (i) (_ : i ∈ Finset.univ) : Integrable (fun y ↦ ψ i y * fderiv ℝ f y (v i)) :=
    (ψ i).integrable_smul (((hf.continuousOn_fderiv_of_isOpen Ω.isOpen le_rfl).clm_apply
      (continuousOn_const (c := v i))).locallyIntegrableOn Ω.isOpen.measurableSet)
  change (∫ y, (∑ i, ∂_{v i} (ψ i)) y * f y) = _
  simp_rw [FunLike.coe_sum, Finset.sum_apply, Finset.sum_mul]
  rw [integral_finsetSum _ h₁]
  simp_rw [hibp]
  rw [Finset.sum_neg_distrib, ← integral_finsetSum _ h₂]
  refine congrArg Neg.neg (integral_congr_ae ?_)
  filter_upwards with y
  by_cases hy : y ∈ Ω
  · rw [hX y hy, map_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    simp only [ψ, TestFunction.smulLeftCLMOfContDiffOn_apply, map_smul, smul_eq_mul]
    ring
  · have he : φ y = 0 := image_eq_zero_of_notMem_tsupport (fun h ↦ hy (φ.tsupport_subset h))
    simp [ψ, he]

end GrassmannianEquidistribution.Microlocal
