module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_7.Abel
public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.GapDerivative
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Probability.Kernel.Composition.MapComap
import TauCeti.Analysis.Distribution.ComplexPairing

/-!
# The representative on an open gap in `lem:support`

On a relatively compact angular subarc the radial integrals for F−1
converge against each compactly supported test by two applications of
bounded convergence. Uniqueness of the distributional limit then identifies
the boundary values, without any pointwise convergence assertion on the
support of the angular probability.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory TopologicalSpace ProbabilityTheory Real
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution
open Microlocal

local notation "Θ" => AddCircle (2 * π)

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {e : (B × ℝ) ≃L[ℝ] E}

open Distribution

/-- Local integral for the positive part F−1, also defined at r=1. -/
def angularIntegral (κ : Kernel B Θ) (e : (B × ℝ) ≃L[ℝ] E) (r : ℝ) (z : E) : ℂ :=
  (∫ φ, radialHerglotz r ((angleCoord e z : Θ) - φ) ∂κ (baseCoord e z)) - 1

variable (κ : Kernel B Θ) [IsMarkovKernel κ]

omit [FiniteDimensional ℝ B] [FiniteDimensional ℝ E] in
theorem measurable_angularIntegral (e : (B × ℝ) ≃L[ℝ] E) (r : ℝ) :
    StronglyMeasurable (angularIntegral κ e r) := by
  have hm : Measurable (fun p : E × Θ ↦ radialHerglotz r ((angleCoord e p.1 : Θ) - p.2)) :=
    (measurable_radialHerglotz _).comp
      ((((AddCircle.continuous_mk' (2 * π)).comp
        ((angleCoord e).continuous.comp continuous_fst)).sub continuous_snd).measurable)
  exact (hm.stronglyMeasurable.integral_kernel_prod_right'
    (κ := κ.comap (baseCoord e) (baseCoord e).continuous.measurable)).sub stronglyMeasurable_const

variable {J K : Set Θ}

omit [IsMarkovKernel κ] in
/-- A single exceptional set in the base suffices for the whole arc. -/
private theorem gap_ae (he : MeasurePreserving e volume volume)
    (hgap : ∀ᵐ x ∂volume, x ∈ baseCoord e '' (Ω : Set E) → ∀ᵐ φ ∂κ x, φ ∉ J) :
    ∀ᵐ z ∂volume, z ∈ Ω → ∀ᵐ φ ∂κ (baseCoord e z), φ ∉ J := by
  have hi : MeasurePreserving e.symm volume volume :=
    MeasurePreserving.symm e.toHomeomorph.toMeasurableEquiv he
  have hq : QuasiMeasurePreserving (baseCoord e) volume volume :=
    Measure.quasiMeasurePreserving_fst.comp hi.quasiMeasurePreserving
  exact (hq.ae hgap).mono fun z hz h ↦ hz (mem_image_of_mem _ h)

/-- A locally bounded radial family on the open set of test densities. -/
theorem angularIntegral_bound (he : MeasurePreserving e volume volume)
    (hJ : IsOpen J) (hK : IsCompact K) (hKJ : K ⊆ J)
    (ha : ∀ z ∈ Ω, (angleCoord e z : Θ) ∈ K)
    (hgap : ∀ᵐ x ∂volume, x ∈ baseCoord e '' (Ω : Set E) → ∀ᵐ φ ∂κ x, φ ∉ J) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᵐ z ∂volume, z ∈ Ω → ∀ r ∈ Icc (0 : ℝ) 1, ‖angularIntegral κ e r z‖ ≤ C := by
  obtain ⟨C, hC⟩ := bounded_herglotz_on_gap hJ hK hKJ 0
  refine ⟨|C| + 1, by positivity, ?_⟩
  filter_upwards [gap_ae κ he hgap] with z hz hzo r hr
  have hb : ∀ᵐ φ ∂κ (baseCoord e z),
      ‖radialHerglotz r ((angleCoord e z : Θ) - φ)‖ ≤ |C| := by
    filter_upwards [hz hzo] with φ hφ
    simpa only [angularHerglotzDerivative_zero] using
      (hC r hr _ (ha z hzo) φ hφ).trans (le_abs_self _)
  exact (norm_sub_le _ _).trans (add_le_add
    (by simpa only [probReal_univ, mul_one] using norm_integral_le_of_norm_le_const hb) norm_one.le)

omit [FiniteDimensional ℝ B] [BorelSpace B] [FiniteDimensional ℝ E] [MeasurableSpace E]
    [BorelSpace E] in
private theorem tendsto_angularIntegral (e : (B × ℝ) ≃L[ℝ] E)
    (hJ : IsOpen J) (hK : IsCompact K) (hKJ : K ⊆ J)
    (z : E) (ha : (angleCoord e z : Θ) ∈ K)
    (hgap : ∀ᵐ φ ∂κ (baseCoord e z), φ ∉ J) :
    Tendsto (fun r ↦ angularIntegral κ e r z) (𝓝[<] 1) (𝓝 (angularIntegral κ e 1 z)) := by
  obtain ⟨C, hC⟩ := bounded_herglotz_on_gap hJ hK hKJ 0
  unfold angularIntegral
  refine Tendsto.sub_const ?_ 1
  refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ C) ?_ ?_ (integrable_const _) ?_
  · exact Eventually.of_forall fun r ↦
      ((measurable_radialHerglotz r).comp (by fun_prop)).aestronglyMeasurable
  · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Ioi_mem_nhds (zero_lt_one' ℝ))] with r hr hr'
    filter_upwards [hgap] with φ hφ
    simpa only [angularHerglotzDerivative_zero] using hC r ⟨le_of_lt hr', le_of_lt hr⟩ _ ha φ hφ
  · filter_upwards [hgap] with φ hφ
    have ht := (uniform_herglotz_on_gap hJ hK hKJ 0).tendsto_at
      (show ((angleCoord e z : Θ), φ) ∈ K ×ˢ Jᶜ from ⟨ha, hφ⟩)
    simpa only [angularHerglotzDerivative_zero] using ht

theorem angularIntegral_distribution_eq (he : MeasurePreserving e volume volume)
    (hJ : IsOpen J) (hK : IsCompact K) (hKJ : K ⊆ J)
    (ha : ∀ z ∈ Ω, (angleCoord e z : Θ) ∈ K)
    (hgap : ∀ᵐ x ∂volume, x ∈ baseCoord e '' (Ω : Set E) → ∀ᵐ φ ∂κ x, φ ∉ J) :
    LocallyIntegrableOn (angularIntegral κ e 1) Ω volume ∧
      angularSeries Ω e (positiveCoefficients κ) = ofFun Ω (angularIntegral κ e 1) volume ⊤ := by
  obtain ⟨C, hC, hb⟩ := angularIntegral_bound κ he hJ hK hKJ ha hgap
  have hi : LocallyIntegrableOn (angularIntegral κ e 1) Ω volume := by
    apply (locallyIntegrableOn_iff Ω.isOpen.isLocallyClosed).mpr
    intro S hS hSC
    have : IsFiniteMeasure (volume.restrict S) := ⟨by simpa using hSC.measure_lt_top (μ := volume)⟩
    apply Integrable.of_bound (measurable_angularIntegral κ e 1).aestronglyMeasurable C
    filter_upwards [ae_restrict_of_ae hb, ae_restrict_mem hSC.measurableSet] with z hz hzs
    exact hz (hS hzs) 1 ⟨zero_le_one, le_rfl⟩
  have eQ (ψ : 𝓓(Ω, ℂ)) :
      (angularSeries Ω e (positiveCoefficients κ)).complexPairing ψ =
        (ofFun Ω (angularIntegral κ e 1) volume ⊤).complexPairing ψ := by
    rw [complexPairing_ofFun hi]
    apply tendsto_nhds_unique (angular_abel_limit κ he ψ)
    refine tendsto_integral_filter_of_dominated_convergence
      (F := fun r z ↦ angularIntegral κ e r z * ψ z)
      (fun z ↦ C * ‖ψ z‖)
      (Eventually.of_forall fun r ↦ ((measurable_angularIntegral κ e r).mul
        ψ.continuous.stronglyMeasurable).aestronglyMeasurable) ?_
      ((ψ.continuous.integrable_of_hasCompactSupport ψ.hasCompactSupport).norm.const_mul _) ?_
    · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
        (Ioi_mem_nhds (zero_lt_one' ℝ))] with r hr hr'
      filter_upwards [hb] with z hz
      by_cases h : z ∈ tsupport ψ
      · rw [norm_mul]
        exact mul_le_mul_of_nonneg_right
          (hz (ψ.tsupport_subset h) r ⟨le_of_lt hr', le_of_lt hr⟩) (norm_nonneg _)
      · simp [image_eq_zero_of_notMem_tsupport h]
    · filter_upwards [gap_ae κ he hgap] with z hz
      by_cases h : z ∈ tsupport ψ
      · have hzo := ψ.tsupport_subset h
        rw [mul_comm (ψ z)]
        exact (tendsto_angularIntegral κ e hJ hK hKJ z (ha z hzo) (hz hzo)).mul_const _
      · simp [image_eq_zero_of_notMem_tsupport h]
  refine ⟨hi, ?_⟩
  ext ψ
  rw [← complexPairing_postcompCLM_ofRealCLM, eQ, complexPairing_postcompCLM_ofRealCLM]

end GrassmannianEquidistribution
