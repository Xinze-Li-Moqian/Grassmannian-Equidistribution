module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Series
public import TauCeti.Analysis.Distribution.SingularSupport

/-!
# A positive-frequency distribution with genuine singularities

On a Euclidean angular chart take all positive coefficients equal to one.
Multiplication by 1 − exp(iθ) telescopes the distributional series and gives
exp(iθ). This prevents a continuous representative at angle zero.
-/

@[expose] public section

noncomputable section

open Filter Set Complex MeasureTheory LineDeriv TopologicalSpace Distribution TestFunction
open scoped Distributions ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {e : (B × ℝ) ≃L[ℝ] E}

/-- The boundary distribution with positive Fourier coefficients one
and zero constant coefficient. -/
def hardySeries (Ω : Opens E) (e : (B × ℝ) ≃L[ℝ] E) : 𝓓'(Ω, ℂ) :=
  angularSeries Ω e (fun _ _ ↦ 1)

theorem hardySeries_expansion (Ω : Opens E) (he : MeasurePreserving e volume volume) :
    HasPositiveAngularExpansion (hardySeries Ω e) e (fun _ _ ↦ 1) :=
  angularSeries_expansion Ω he (fun _ ↦ aestronglyMeasurable_const)
    zero_le_one (fun _ ↦ .of_forall fun _ ↦ (norm_one : ‖(1 : ℂ)‖ = 1).le)

theorem hasSum_hardySeries (he : MeasurePreserving e volume volume) (φ : 𝓓(Ω, ℂ)) :
    HasSum (fun k ↦ ∫ z, mode k (angleCoord e z) * φ z) ((hardySeries Ω e).complexPairing φ) := by
  simpa only [hardySeries, angularTerm, one_mul] using
    hasSum_angularSeries (a := fun _ _ ↦ 1) he (fun _ ↦ aestronglyMeasurable_const)
      (A := 1) (fun _ ↦ .of_forall fun _ ↦ (norm_one : ‖(1 : ℂ)‖ = 1).le) φ

omit [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
theorem contDiff_mode (k : ℕ) (e : (B × ℝ) ≃L[ℝ] E) :
    ContDiff ℝ ∞ (fun z ↦ mode k (angleCoord e z)) := by
  unfold mode
  exact (contDiff_const.mul (ofRealCLM.contDiff.comp (angleCoord e).contDiff)).cexp

/-- Every spatial derivative vanishes distributionally. -/
theorem hardySeries_horizontal (Ω : Opens E) (he : MeasurePreserving e volume volume)
    {v : E} (hv : angleCoord e v = 0) : ∂_{v} (hardySeries Ω e) = 0 := by
  have hφ (φ : 𝓓(Ω, ℂ)) : (hardySeries Ω e).complexPairing (∂_{v} φ) = 0 := by
    have hi (k : ℕ) : (∫ z, mode k (angleCoord e z) * (∂_{v} φ) z) = 0 := by
      let f := fun z ↦ mode k (angleCoord e z)
      have hf : ContDiff ℝ ∞ f := contDiff_mode k e
      have hd (z) : fderiv ℝ f z v = 0 := by
        have hh := ((ofRealCLM.hasFDerivAt.comp z (angleCoord e).hasFDerivAt).const_mul
          (I * ((k : ℂ) + 1))).cexp
        have heq : fderiv ℝ f z = _ := hh.fderiv
        rw [heq]
        simp [hv]
      have hint (ψ : 𝓓(Ω, ℂ)) : Integrable (fun z ↦ f z * ψ z) :=
        (hf.continuous.mul ψ.continuous).integrable_of_hasCompactSupport ψ.hasCompactSupport.mul_left
      have hh : Integrable (fun z ↦ fderiv ℝ f z v * φ z) := by simp [hd]
      have hg : Integrable (fun z ↦ f z * fderiv ℝ φ z v) := by
        simpa only [coe_lineDerivOp_eq_fderiv] using hint (∂_{v} φ)
      rw [coe_lineDerivOp_eq_fderiv]
      exact (integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable hh hg (hint φ)
        (fun z _ ↦ hf.differentiable (by simp) z)
        (fun z _ ↦ φ.contDiff.differentiable (by simp) z)).trans (by simp [hd])
    have h := hasSum_hardySeries he (∂_{v} φ)
    simp only [hi] at h
    exact h.unique hasSum_zero
  ext φ
  rw [← complexPairing_postcompCLM_ofRealCLM, complexPairing_lineDerivOp, hφ, neg_zero]
  rfl

/-- The geometric series equation tested against an arbitrary complex test. -/
theorem hardySeries_equation (he : MeasurePreserving e volume volume) (φ : 𝓓(Ω, ℂ)) :
    (hardySeries Ω e).complexPairing
        (φ - bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) (contDiff_mode 0 e) φ) =
      ∫ z, mode 0 (angleCoord e z) * φ z := by
  have hs := (hasSum_nat_add_iff' 1).mpr (hasSum_hardySeries he φ)
  let ψ := bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) (contDiff_mode 0 e) φ
  have ht := hasSum_hardySeries he ψ
  have h (k : ℕ) (t : ℝ) : mode (k + 1) t = mode k t * mode 0 t := by
    rw [mode, mode, mode, ← exp_add]
    congr 1
    push_cast
    ring
  have hh := hs.unique (ht.congr_fun fun k ↦ by
    refine integral_congr_ae (.of_forall fun z ↦ ?_)
    simp only [h, ψ, bilinLeftCLM_apply, ContinuousLinearMap.mul_apply']
    ring)
  rw [Finset.sum_range_one] at hh
  change (hardySeries Ω e).complexPairing (φ - ψ) = _
  rw [map_sub, ← hh, sub_sub_cancel]

/-- A continuous local representative cannot satisfy the geometric
series identity at an angle where its multiplier is zero. -/
theorem hardySeries_singular {p : E} (hp : p ∈ Ω) (he : MeasurePreserving e volume volume)
    (hz : angleCoord e p = 0) : p ∈ (hardySeries Ω e).singularSupport := by
  by_contra hs
  obtain ⟨U, ho, hpU, f, hf, hr⟩ := (notMem_singularSupport_iff hp).mp hs
  let W := U ∩ (Ω : Set E)
  have hw : IsOpen W := ho.inter Ω.isOpen
  have hwU : W ⊆ U := inter_subset_left
  have hwΩ : W ⊆ (Ω : Set E) := inter_subset_right
  let h := fun z ↦ mode 0 (angleCoord e z)
  have hc : ContinuousOn h W := (contDiff_mode 0 e).continuous.continuousOn
  have hg := hf.continuousOn.mono hwU
  have heq : EqOn (fun z ↦ (1 - h z) * f z) h W := by
    apply hw.eqOn_of_integral_smul_eq (μ := volume) hwΩ ((continuousOn_const.sub hc).mul hg) hc
    intro φ hφ
    let ψ := postcompCLM (𝕜 := ℝ) ofRealCLM φ
    let χ := ψ - bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) (contDiff_mode 0 e) ψ
    have hχ (z : E) : χ z = (φ z : ℂ) * (1 - h z) := by
      simp [χ, ψ, postcompCLM_apply, bilinLeftCLM_apply, h, mul_sub]
    have ht : tsupport χ ⊆ W := by
      refine Set.Subset.trans (closure_minimal ?_ (isClosed_tsupport φ)) hφ
      intro z hz'
      apply subset_tsupport
      intro he'
      exact hz' (by rw [hχ, he']; simp)
    have hh := complexPairing_eq_integral (hg.locallyIntegrableOn (μ := volume) hw.measurableSet)
      (T := hardySeries Ω e) (fun ψ hψ ↦ hr ψ (hψ.trans hwU)) ht
    have hval : (hardySeries Ω e).complexPairing χ = ∫ z, h z * ψ z :=
      hardySeries_equation he ψ
    rw [hval] at hh
    simp only [hχ, ψ, postcompCLM_apply, Function.comp_apply, ofRealCLM_apply, mul_assoc] at hh
    simpa [real_smul, mul_comm, mul_left_comm, mul_assoc] using hh.symm
  have hv := heq (show p ∈ W from ⟨hpU, hp⟩)
  simp [h, mode, hz] at hv

end GrassmannianEquidistribution.Microlocal
