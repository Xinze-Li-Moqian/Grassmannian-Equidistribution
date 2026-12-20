module

public import TauCeti.Analysis.Distribution.WaveFrontSet.EllipticRegularity
import TauCeti.Analysis.Distribution.TestFunction.SmulLeft
import Mathlib.Analysis.InnerProductSpace.PiL2

/-! # The characteristic set of a weak transport equation

The weak equation T(Xφ) = 0 is a divergence equation in Lebesgue
coordinates. Its zeroth-order term is retained in the operator, even
though it makes no contribution to the principal symbol.
-/

@[expose] public noncomputable section

open Filter Module Set TopologicalSpace LineDeriv Distribution TauCeti
open scoped ContDiff Topology Distributions RealInnerProductSpace

namespace Grassmannian.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E}

/-- The two terms in the product rule cancel the derivative of the
coefficient when the distribution is evaluated on a real test. -/
private theorem divergence_term (T : 𝓓'(Ω, ℂ)) (v : E) (a φ : 𝓓(Ω, ℝ)) :
    (smulLeftCLM a.contDiff (∂_{v} T) +
      smulLeftCLM (∂_{v} a).contDiff T) φ =
    -T (TestFunction.smulLeftCLM' a.contDiff (∂_{v} φ)) := by
  have hprod : ∂_{v} (TestFunction.smulLeftCLM' a.contDiff φ) =
      TestFunction.smulLeftCLM' a.contDiff (∂_{v} φ) +
      TestFunction.smulLeftCLM' (∂_{v} a).contDiff φ := by
    ext y
    rw [TestFunction.lineDerivOp_apply, TestFunction.coe_smulLeftCLM,
      IsAddApply.add_apply, TestFunction.smulLeftCLM'_apply, TestFunction.smulLeftCLM'_apply,
      TestFunction.lineDerivOp_apply φ, TestFunction.lineDerivOp_apply_eq_fderiv a]
    exact TestFunction.lineDeriv_fun_smul_of_differentiableOn
      (a.contDiff.differentiable (by simp)).differentiableOn φ le_top y v
  rw [IsAddApply.add_apply, smulLeftCLM_apply, lineDerivOp_apply_apply, hprod, map_neg,
    map_add, smulLeftCLM_apply]
  abel

variable [FiniteDimensional ℝ E]

/-- Let T annihilate the derivatives of test functions along X. At every
point of the smooth wave front set its covector annihilates X. -/
theorem characteristic_of_weak_field {X : E → E} (hs : ContDiffOn ℝ ∞ X Ω)
    (T : 𝓓'(Ω, ℂ)) (h : ∀ φ ψ : 𝓓(Ω, ℝ),
      (∀ y ∈ Ω, ψ y = fderiv ℝ φ y (X y)) → T ψ = 0)
    {x ξ : E} (hw : (x, ξ) ∈ T.waveFrontSet) : ⟪ξ, X x⟫ = 0 := by
  have hx := (mem_waveFrontSet_iff.mp hw).1
  obtain ⟨χ, hχ⟩ := TestFunction.exists_eventually_eq_one_nhds (n := ⊤) hx
  obtain ⟨U, hu, ho, hxU⟩ := mem_nhds_iff.mp hχ
  let b := stdOrthonormalBasis ℝ E
  let ι := Fin (finrank ℝ E)
  have hs' (i : ι) : ContDiffOn ℝ ∞ (fun y ↦ ⟪b i, X y⟫) Ω := contDiffOn_const.inner ℝ hs
  let a : ι → 𝓓(Ω, ℝ) := fun i ↦ TestFunction.smulLeftCLMOfContDiffOn (hs' i) χ
  have hexp (y : E) (hy : y ∈ U) : ∑ i, a i y • b i = X y := by
    simpa only [a, TestFunction.smulLeftCLMOfContDiffOn_apply,
      show χ y = 1 from hu hy, smul_eq_mul, mul_one] using b.sum_repr' (X y)
  let k : ι ⊕ ι → ℕ := Sum.elim (fun _ ↦ 1) (fun _ ↦ 0)
  let m : ∀ j, Fin (k j) → E := fun j _ ↦ Sum.elim b b j
  let A : ι ⊕ ι → 𝓓(Ω, ℝ) := Sum.elim a (fun i ↦ ∂_{b i} (a i))
  have horder : ∀ j ∈ Finset.univ, k j ≤ 1 := by rintro (i|i) _ <;> simp [k]
  let P := ∑ j, (1 : ℂ) • smulLeftCLM (A j).contDiff (∂^{m j} T)
  have hv : IsVanishingOn P U := by
    intro φ hφ
    let ψ : 𝓓(Ω, ℝ) := ∑ i, TestFunction.smulLeftCLM' (a i).contDiff (∂_{b i} φ)
    have hψ : T ψ = 0 := by
      apply h φ
      intro y _
      simp only [ψ, FunLike.coe_sum, Finset.sum_apply, TestFunction.smulLeftCLM'_apply,
        TestFunction.lineDerivOp_apply_eq_fderiv]
      by_cases hy : y ∈ U
      · rw [← hexp y hy, map_sum]
        simp only [map_smul]
      · simp [fderiv_of_notMem_tsupport ℝ (show y ∉ tsupport φ from fun h' ↦ hy (hφ h'))]
    have hp : P φ = -T ψ := by
      unfold P ψ
      rw [Fintype.sum_sum_type, ← Finset.sum_add_distrib, FunLike.coe_sum, Finset.sum_apply,
        map_sum, ← Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro i _
      rw [one_smul, one_smul]
      exact divergence_term T (b i) (a i) φ
    rw [hp, hψ, neg_zero]
  have hnot : (x, ξ) ∉ P.waveFrontSet :=
    fun hp ↦ (notMem_dsupport_iff x).mpr ⟨U, hv, ho, hxU⟩ ((waveFrontSet_subset_dsupport P hp).1)
  have hchar := (waveFrontSet_subset_waveFrontSet_sum_smul_smulLeftCLM_iteratedLineDerivOp_union
    Finset.univ (fun _ ↦ 1) (fun j ↦ (A j).contDiff) m horder T hw).resolve_left hnot
  have hsym := (mem_characteristicSet_iff.mp hchar).2
  rw [principalSymbol_def, constCoeffPrincipalSymbol_def, Finset.sum_filter,
    Fintype.sum_sum_type] at hsym
  rw [real_inner_comm, ← hexp x hxU, sum_inner]
  apply Complex.ofReal_injective
  have hprod (i : ι) : ∏ j, (⟪m (.inl i) j, ξ⟫ : ℂ) = (⟪b i, ξ⟫ : ℂ) := by
    change (∏ _ : Fin 1, (⟪b i, ξ⟫ : ℂ)) = _
    simp
  simp only [hprod] at hsym
  simpa [k, A, real_inner_smul_left] using hsym

end Grassmannian.Microlocal
