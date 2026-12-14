module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.Area
import GrassmannianYangyang.Frozen.Paper.AbelMeans
import GrassmannianYangyang.Frozen.Paper.Disintegration
import GrassmannianYangyang.Library.Measures.Disintegration
import Mathlib.Probability.Kernel.Composition.MapComap
import Mathlib.Probability.Kernel.Composition.IntegralCompProd
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.ParametricIntegral
import TauCeti.MeasureTheory.Integral.Bind

/-!
# The boundary value on a product gap

The continuous-test disintegration is first restricted to the base of the gap.
Identifying its kernel with the one used in the mode densities permits comparison
of the radial integrals and their limits in the same angular coordinates.
-/

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal Topology

namespace GrassmannianYangyang.Provider

/-- A kernel concentrated on the fibres of a measurable map has its joint law
determined by its second marginal. -/
private theorem gap_graph_measure {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableEq X] (m : Measure X) [IsFiniteMeasure m] (κ : Kernel X Y) [IsMarkovKernel κ]
    (base : Y → X) (hb : Measurable base)
    (hκ : ∀ᵐ x ∂m, ∀ᵐ y ∂κ x, base y = x) :
    m ⊗ₘ κ = (m.bind κ).map (fun y ↦ (base y, y)) := by
  let ρ := m ⊗ₘ κ
  have hρ : ρ.snd = m.bind κ := Measure.snd_compProd ..
  have ha : ∀ᵐ p : X × Y ∂ρ, base p.2 = p.1 :=
    Measure.ae_compProd_of_ae_ae
      (measurableSet_eq_fun (hb.comp measurable_snd) measurable_fst) hκ
  calc
    ρ = ρ.map id := Measure.map_id.symm
    _ = ρ.map (fun p : X × Y ↦ (base p.2, p.2)) := by
      apply Measure.map_congr
      filter_upwards [ha] with p hp
      exact Prod.ext hp.symm rfl
    _ = _ := by
      have hf : Measurable (fun y : Y ↦ (base y, y)) := hb.prodMk measurable_id
      rw [← hρ, Measure.snd, Measure.map_map hf measurable_snd]
      rfl

/-- Uniqueness of a fibre-supported probability kernel with a prescribed base
measure and second marginal. -/
private theorem gap_fiber_kernel_ae_eq {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableEq X] [StandardBorelSpace Y] [Nonempty Y]
    (m : Measure X) [IsFiniteMeasure m] (κ η : Kernel X Y) [IsMarkovKernel κ] [IsMarkovKernel η]
    (base : Y → X) (hb : Measurable base)
    (hκ : ∀ᵐ x ∂m, ∀ᵐ y ∂κ x, base y = x)
    (hη : ∀ᵐ x ∂m, ∀ᵐ y ∂η x, base y = x)
    (hbind : m.bind κ = m.bind η) : κ =ᵐ[m] η := by
  have hjoint : m ⊗ₘ κ = m ⊗ₘ η := by
    rw [gap_graph_measure m κ base hb hκ, gap_graph_measure m η base hb hη, hbind]
  have hf : (m ⊗ₘ κ).fst = m := Measure.fst_compProd ..
  have hη' := eq_condKernel_of_measure_eq_compProd η
    (show m ⊗ₘ κ = (m ⊗ₘ κ).fst ⊗ₘ η by rw [hf, hjoint])
  rw [hf] at hη'
  exact (condKernel_compProd m κ).symm.trans (Filter.EventuallyEq.symm hη')

/-- Binding a kernel after restricting its base is equivalent to restricting
the resulting measure to the corresponding fibres. -/
private theorem gap_bind_restrict_base {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (m : Measure X) (κ : Kernel X Y) (base : Y → X) (hb : Measurable base)
    (hκ : ∀ᵐ x ∂m, ∀ᵐ y ∂κ x, base y = x) {U : Set X} (hU : MeasurableSet U) :
    (m.restrict U).bind κ = (m.bind κ).restrict (base ⁻¹' U) := by
  ext A hA
  rw [Measure.restrict_apply hA, Measure.bind_apply hA κ.aemeasurable,
    Measure.bind_apply (hA.inter (hb hU)) κ.aemeasurable, ← lintegral_indicator hU]
  apply lintegral_congr_ae
  filter_upwards [hκ] with x hx
  by_cases he : x ∈ U
  · rw [indicator_of_mem he, measure_inter_conull]
    exact hx.mono fun y hy ↦ by simpa only [hy] using he
  · rw [indicator_of_notMem he]
    symm
    apply measure_mono_null inter_subset_right
    rw [measure_eq_zero_iff_ae_notMem]
    exact hx.mono fun y hy ↦ by simpa only [mem_preimage, hy] using he

/-- Push a measurable family of probabilities forward by a parametrization
that can depend on the base. -/
private def gap_push_kernel {X T Y : Type*} [MeasurableSpace X] [MeasurableSpace T]
    [MeasurableSpace Y] (κ : X → ProbabilityMeasure T) (hκ : Measurable κ)
    (r : X × T → Y) : Kernel X Y :=
  (Kernel.id ×ₖ (⟨fun x ↦ (κ x).toMeasure, measurable_subtypeVal.comp hκ⟩ :
    Kernel X T)).map r

private theorem gap_push_kernel_apply {X T Y : Type*}
    [MeasurableSpace X] [MeasurableSpace T] [MeasurableSpace Y]
    (κ : X → ProbabilityMeasure T) (hκ : Measurable κ) {r : X × T → Y} (hr : Measurable r)
    (x : X) : gap_push_kernel κ hκ r x = (κ x).toMeasure.map (fun t ↦ r (x, t)) := by
  unfold gap_push_kernel
  let η : Kernel X T := ⟨fun x ↦ (κ x).toMeasure, measurable_subtypeVal.comp hκ⟩
  let _ : IsMarkovKernel η := ⟨fun x ↦ (κ x).prop⟩
  ext A hA
  change ((Kernel.id ×ₖ η).map r) x A = _
  have hx : Measurable (fun t ↦ r (x, t)) := hr.comp measurable_prodMk_left
  rw [Kernel.map_apply' _ hr _ hA, Kernel.id_prod_apply' _ _ (hr hA), Measure.map_apply hx hA]
  rfl

private theorem gap_push_kernel_markov {X T Y : Type*}
    [MeasurableSpace X] [MeasurableSpace T] [MeasurableSpace Y]
    (κ : X → ProbabilityMeasure T) (hκ : Measurable κ) {r : X × T → Y}
    (hr : Measurable r) : IsMarkovKernel (gap_push_kernel κ hκ r) := by
  constructor
  intro x
  rw [gap_push_kernel_apply κ hκ hr x]
  exact (Measure.isProbabilityMeasure_map_iff
    (hr.comp measurable_prodMk_left).aemeasurable).mpr inferInstance

/-- The restricted binding law follows from equality on continuous real
tests, for the whole Borel sigma-algebra. -/
private theorem gap_local_bind {X T Y : Type*} [MeasurableSpace X] [MeasurableSpace T]
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
    [HasOuterApproxClosed Y] (m : Measure X) [IsFiniteMeasure m]
    (μ : Measure Y) [IsFiniteMeasure μ] {U : Set X} (hU : MeasurableSet U)
    (base : Y → X) (κ : X → ProbabilityMeasure T) (hκ : Measurable κ)
    {r : X × T → Y} (hr : Measurable r) (r₀ : X → T → Y)
    (hrr : ∀ x ∈ U, ∀ t, r (x, t) = r₀ x t)
    (hlaw : ∀ f : C(Y, ℝ),
      (∫ y in base ⁻¹' U, f y ∂μ) =
        ∫ x in U, (∫ t, f (r₀ x t) ∂(κ x).toMeasure) ∂m) :
    (m.restrict U).bind (gap_push_kernel κ hκ r) = μ.restrict (base ⁻¹' U) := by
  let η := gap_push_kernel κ hκ r
  let _ : IsMarkovKernel η := gap_push_kernel_markov κ hκ hr
  change (m.restrict U).bind η = _
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  rw [Measure.integral_bind η.aemeasurable
    (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  have ht := hlaw f.toContinuousMap
  change (∫ y in base ⁻¹' U, f y ∂μ) =
    ∫ x in U, (∫ t, f (r₀ x t) ∂(κ x).toMeasure) ∂m at ht
  rw [ht]
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem hU] with x hx
  change ∫ y, f y ∂η x = _
  have hrx : Measurable (fun t ↦ r (x, t)) := hr.comp measurable_prodMk_left
  rw [gap_push_kernel_apply κ hκ hr x,
    integral_map hrx.aemeasurable f.continuous.aestronglyMeasurable]
  simp only [hrr x hx]

open GrassmannianEquidistribution Surface Bundle Real Module
open scoped ContDiff Manifold TauCeti.MetricCInfty
open scoped GrassmannianEquidistribution.SmoothMetric

section Radial

local notation "Θ" => AddCircle (2 * π)

private theorem gap_measurable_kernel (r : ℝ) : Measurable (radialHerglotz r) := by
  simp_rw [show radialHerglotz r =
    fun t ↦ (1 + r * angularVector t) / (1 - r * angularVector t) from
    funext (radialHerglotz_eq r)]
  fun_prop

private def gap_radial {Y : Type*} [MeasurableSpace Y] (η : Kernel Y Θ)
    (a : Y → Θ) (r : ℝ) (y : Y) : ℂ :=
  ∫ φ, radialHerglotz r (a y - φ) ∂η y

private theorem gap_radial_measurable {Y : Type*} [MeasurableSpace Y]
    (η : Kernel Y Θ) [IsMarkovKernel η] {a : Y → Θ} (ha : Measurable a) (r : ℝ) :
    StronglyMeasurable (gap_radial η a r) := by
  exact ((gap_measurable_kernel r).comp
    ((ha.comp measurable_fst).sub measurable_snd)).stronglyMeasurable.integral_kernel_prod_right'

private theorem gap_radial_bound {Y : Type*} [MeasurableSpace Y] (η : Kernel Y Θ)
    [IsMarkovKernel η] (a : Y → Θ) {G A : Set Θ} (hG : IsOpen G) (hA : IsCompact A)
    (hAG : A ⊆ G) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ y, a y ∈ A → (∀ᵐ φ ∂η y, φ ∉ G) →
      ∀ r ∈ Icc (0 : ℝ) 1, ‖gap_radial η a r y‖ ≤ C := by
  obtain ⟨C, hC⟩ := bounded_herglotz_on_gap hG hA hAG 0
  refine ⟨max C 0, le_max_right _ _, fun y hy hφ r hr ↦ ?_⟩
  simpa only [gap_radial, probReal_univ, mul_one] using
    norm_integral_le_of_norm_le_const (C := max C 0) (hφ.mono fun φ hφ' ↦ by
      simpa only [angularHerglotzDerivative_zero] using
        (hC r hr _ hy φ hφ').trans (le_max_left C 0))

private theorem gap_radial_tendsTo {Y : Type*} [MeasurableSpace Y] (η : Kernel Y Θ)
    [IsMarkovKernel η] (a : Y → Θ) {G A : Set Θ} (hG : IsOpen G) (hA : IsCompact A)
    (hAG : A ⊆ G)
    (hu : TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦
      angularHerglotzDerivative 0 r (p.1 - p.2))
      (fun p ↦ angularHerglotzDerivative 0 1 (p.1 - p.2)) (𝓝[<] 1) (A ×ˢ Gᶜ))
    (y : Y) (hy : a y ∈ A) (hφ : ∀ᵐ φ ∂η y, φ ∉ G) :
    Tendsto (fun r ↦ gap_radial η a r y) (𝓝[<] 1) (𝓝 (gap_radial η a 1 y)) := by
  obtain ⟨C, hC⟩ := bounded_herglotz_on_gap hG hA hAG 0
  apply tendsto_integral_filter_of_dominated_convergence (fun _ ↦ C)
  · exact Eventually.of_forall fun r ↦
      ((gap_measurable_kernel r).comp (measurable_const.sub measurable_id)).aestronglyMeasurable
  · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Ioi_mem_nhds (zero_lt_one' ℝ))] with r hr hr'
    filter_upwards [hφ] with φ hφ'
    simpa only [angularHerglotzDerivative_zero] using hC r ⟨hr'.le, hr.le⟩ _ hy φ hφ'
  · exact integrable_const _
  · filter_upwards [hφ] with φ hφ'
    simpa only [angularHerglotzDerivative_zero] using
      hu.tendsto_at (show (a y, φ) ∈ A ×ˢ Gᶜ from ⟨hy, hφ'⟩)

private theorem gap_boundary_continuous (ν : Measure Θ) [IsProbabilityMeasure ν]
    {G : Set Θ} (hG : IsOpen G) (hν : ∀ᵐ φ ∂ν, φ ∉ G) :
    ContinuousOn (fun θ ↦ ∫ φ, radialHerglotz 1 (θ - φ) ∂ν) G := by
  intro θ hθ
  obtain ⟨A, hA, hθA, hAG⟩ := exists_compact_subset hG hθ
  obtain ⟨C, hC⟩ := bounded_herglotz_on_gap hG hA hAG 0
  have he : (1 : ℝ) ∈ Icc 0 1 := ⟨zero_le_one, le_rfl⟩
  apply ContinuousAt.continuousWithinAt
  apply tendsto_integral_filter_of_dominated_convergence (fun _ ↦ C)
  · exact Eventually.of_forall fun t ↦
      ((gap_measurable_kernel 1).comp (measurable_const.sub measurable_id)).aestronglyMeasurable
  · filter_upwards [mem_interior_iff_mem_nhds.mp hθA] with t ht
    filter_upwards [hν] with φ hφ
    simpa only [angularHerglotzDerivative_zero] using hC 1 he t ht φ hφ
  · exact integrable_const _
  · filter_upwards [hν] with φ hφ
    have ho : (θ - φ) ≠ 0 := sub_ne_zero.mpr fun h ↦ hφ (h ▸ hθ)
    have ht := continuousAt_angularHerglotzDerivative 0 (radial_off_diagonal zero_le_one ho)
    have ht' := ht.comp (f := fun t : Θ ↦ ((1 : ℝ), t - φ)) (by fun_prop)
    change Tendsto (fun t : Θ ↦ angularHerglotzDerivative 0 1 (t - φ)) (𝓝 θ)
      (𝓝 (angularHerglotzDerivative 0 1 (θ - φ))) at ht'
    simpa only [angularHerglotzDerivative_zero] using ht'

private theorem gap_kernel_deriv_at (t : ℝ) (φ : Θ) (hne : (t : Θ) ≠ φ) :
    HasDerivAt (fun s : ℝ ↦ radialHerglotz 1 ((s : Θ) - φ))
      (angularHerglotzDerivative 1 1 ((t : Θ) - φ)) t := by
  let θ := (t : Θ) - φ
  let f := fun s : ℝ ↦ radialHerglotz 1 (θ + (s : Θ))
  have hd : DifferentiableAt ℝ f 0 := by
    unfold f
    simp_rw [radialHerglotz_eq, angularVector_add, angularVector_coe]
    refine DifferentiableAt.div (by fun_prop) (by fun_prop) ?_
    simpa using sub_ne_zero.mpr
      (radial_off_diagonal (r := 1) zero_le_one (sub_ne_zero.mpr hne)).symm
  have ht : HasDerivAt f (angularHerglotzDerivative 1 1 θ) (t - t) := by
    rw [sub_self, angularHerglotzDerivative, iteratedDeriv_one]
    exact hd.hasDerivAt
  convert ht.comp_sub_const t t using 1
  ext s
  unfold f θ
  rw [AddCircle.coe_sub]
  congr 1
  abel

/-- Differentiate the boundary integral against a probability carried by
the complement of the open gap. -/
private theorem gap_boundary_deriv (ν : Measure Θ) [IsProbabilityMeasure ν]
    {G : Set Θ} (hG : IsOpen G) (hν : ∀ᵐ φ ∂ν, φ ∉ G) {t : ℝ} (ht : (t : Θ) ∈ G) :
    Integrable (fun φ ↦ angularHerglotzDerivative 1 1 ((t : Θ) - φ)) ν ∧
    HasDerivAt (fun s : ℝ ↦ ∫ φ, radialHerglotz 1 ((s : Θ) - φ) ∂ν)
      (∫ φ, angularHerglotzDerivative 1 1 ((t : Θ) - φ) ∂ν) t := by
  obtain ⟨A, hA, htA, hAG⟩ := exists_compact_subset hG ht
  have htA' := interior_subset htA
  have hr : (1 : ℝ) ∈ Icc 0 1 := ⟨zero_le_one, le_rfl⟩
  obtain ⟨C, hC⟩ := bounded_herglotz_on_gap hG hA hAG 1
  obtain ⟨C₀, hC₀⟩ := bounded_herglotz_on_gap hG hA hAG 0
  have hs : {s : ℝ | (s : Θ) ∈ A} ∈ 𝓝 t :=
    (AddCircle.continuous_mk' (2 * π)).continuousAt.preimage_mem_nhds
      (mem_interior_iff_mem_nhds.mp htA)
  have hm (s : ℝ) : Measurable (fun φ ↦ radialHerglotz 1 ((s : Θ) - φ)) :=
    (gap_measurable_kernel 1).comp
      (show Measurable (fun φ : Θ ↦ (s : Θ) - φ) from by fun_prop)
  refine hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := ν)
    (F := fun s : ℝ ↦ fun φ ↦ radialHerglotz 1 ((s : Θ) - φ))
    (F' := fun s : ℝ ↦ fun φ ↦ angularHerglotzDerivative 1 1 ((s : Θ) - φ))
    hs (Eventually.of_forall fun s ↦ (hm s).aestronglyMeasurable) ?_ ?_
    (hν.mono fun φ hφ s hs' ↦ hC 1 hr _ hs' φ hφ) (integrable_const C) ?_
  · apply Integrable.of_bound (hm t).aestronglyMeasurable C₀
    filter_upwards [hν] with φ hφ
    simpa only [angularHerglotzDerivative_zero] using hC₀ 1 hr _ htA' φ hφ
  · have hc : ContinuousOn (fun φ ↦ angularHerglotzDerivative 1 1 ((t : Θ) - φ)) Gᶜ :=
      (continuousOn_herglotz_on_gap hAG 1).comp
        (f := fun φ ↦ ((1 : ℝ), (t : Θ), φ)) (by fun_prop) (fun _ h ↦ ⟨hr, htA', h⟩)
    have hmeas := hc.aestronglyMeasurable (μ := ν) hG.measurableSet.compl
    rwa [Measure.restrict_eq_self_of_ae_mem (show ∀ᵐ φ ∂ν, φ ∈ Gᶜ from hν)] at hmeas
  · exact hν.mono fun φ hφ s hs' ↦ gap_kernel_deriv_at s φ (fun h ↦ hφ (h ▸ hAG hs'))

private theorem gap_sin_half_ne {t : ℝ} (ht : (t : Θ) ≠ 0) : Real.sin (t / 2) ≠ 0 := by
  apply Real.sin_ne_zero_iff.mpr
  intro k hk
  apply ht
  exact (AddCircle.coe_eq_zero_iff (p := 2 * π)).mpr ⟨k, by rw [zsmul_eq_mul]; linarith⟩

private theorem gap_kernel_cot {t : ℝ} (ht : (t : Θ) ≠ 0) :
    radialHerglotz 1 (t : Θ) = Complex.I * (Real.cot (t / 2) : ℂ) := by
  have hd := sub_ne_zero.mpr (radial_off_diagonal (r := 1) zero_le_one ht).symm
  rw [radialHerglotz_eq, div_eq_iff hd]
  simp only [Complex.ofReal_one, one_mul, angularVector_coe, Complex.exp_ofReal_mul_I]
  rw [show Real.sin t = 2 * Real.sin (t / 2) * Real.cos (t / 2) by
      nth_rw 1 [show t = 2 * (t / 2) by ring]
      rw [Real.sin_two_mul],
    show Real.cos t = 1 - 2 * Real.sin (t / 2)^2 by
      nth_rw 1 [show t = 2 * (t / 2) by ring]
      rw [Real.cos_two_mul_eq_one_sub]]
  apply Complex.ext <;>
    simp only [Complex.add_re, Complex.add_im, Complex.one_re, Complex.one_im,
      Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.sub_re, Complex.sub_im, Real.cot_eq_cos_div_sin] <;>
    field_simp [gap_sin_half_ne ht] <;>
    nlinarith [Real.sin_sq_add_cos_sq (t / 2),
      congrArg (fun c : ℝ ↦ Real.sin (t / 2) * c) (Real.sin_sq_add_cos_sq (t / 2))]

private theorem gap_derivative_cot {t u : ℝ} (hne : (t : Θ) ≠ (u : Θ)) :
    angularHerglotzDerivative 1 1 ((t : Θ) - (u : Θ)) =
      -Complex.I / 2 * (((Real.sin ((t - u) / 2) ^ 2)⁻¹ : ℝ) : ℂ) := by
  have hc : ((t - u : ℝ) : Θ) ≠ 0 := by rw [AddCircle.coe_sub]; exact sub_ne_zero.mpr hne
  let f := fun s : ℝ ↦ (s - u) / 2
  have hf : HasDerivAt f (1 / 2) t := by
    simpa [f] using ((hasDerivAt_id t).sub_const u).div_const (2 : ℝ)
  have hq :
      HasDerivAt (fun s ↦ Real.cot (f s)) (-(Real.sin (f t) ^ 2)⁻¹ / 2) t := by
    simp_rw [Real.cot_eq_cos_div_sin]
    have hs : Real.sin (f t) ≠ 0 := gap_sin_half_ne hc
    apply (((Real.hasDerivAt_cos (f t)).comp t hf).div
      ((Real.hasDerivAt_sin (f t)).comp t hf) hs).congr_deriv
    simp only [Function.comp_apply]
    field_simp [hs]
    nlinarith [Real.sin_sq_add_cos_sq (f t)]
  have hq' :
      HasDerivAt (fun s ↦ Complex.I * (Real.cot (f s) : ℂ))
        (-Complex.I / 2 * (((Real.sin (f t) ^ 2)⁻¹ : ℝ) : ℂ)) t := by
    convert hq.ofReal_comp.const_mul Complex.I using 1
    push_cast
    ring
  have hnear : ∀ᶠ s : ℝ in 𝓝 t, (s : Θ) ≠ (u : Θ) :=
    (AddCircle.continuous_mk' (2 * π)).continuousAt.eventually_ne hne
  have heq : (fun s : ℝ ↦ radialHerglotz 1 ((s : Θ) - (u : Θ))) =ᶠ[𝓝 t]
      (fun s : ℝ ↦ Complex.I * (Real.cot (f s) : ℂ)) := by
    filter_upwards [hnear] with s hs
    rw [← AddCircle.coe_sub]
    apply gap_kernel_cot
    rw [AddCircle.coe_sub]
    exact sub_ne_zero.mpr hs
  exact (gap_kernel_deriv_at t (u : Θ) hne).unique (hq'.congr_of_eventuallyEq heq)

/-- A compactly supported test only sees a compact set of gap angles.
Dominated convergence therefore identifies the local distribution with
the boundary integral for any finite reference measure. -/
private theorem gap_radial_representative {Y E : Type*}
    [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [ChartedSpace E Y] [IsManifold 𝓘(ℝ, E) ∞ Y]
    [MeasurableSpace Y] [BorelSpace Y] (ℓ : Measure Y) [IsFiniteMeasure ℓ]
    (η : Kernel Y Θ) [IsMarkovKernel η] (a : Y → Θ) (ha : Measurable a)
    {W : Set Y} (hW : IsOpen W) {G : Set Θ} (hG : IsOpen G)
    (hac : ContinuousOn a W) (haG : MapsTo a W G)
    (hgap : ∀ᵐ y ∂ℓ, y ∈ W → ∀ᵐ φ ∂η y, φ ∉ G)
    (hu : ∀ A : Set Θ, IsCompact A → A ⊆ G →
      TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦
        angularHerglotzDerivative 0 r (p.1 - p.2))
        (fun p ↦ angularHerglotzDerivative 0 1 (p.1 - p.2)) (𝓝[<] 1) (A ×ˢ Gᶜ))
    (F : Y → ℂ) (hF : ContinuousOn F W)
    (hpair : ∀ ψ : Y → ℝ, CMDiff ∞ ψ → tsupport ψ ⊆ W →
      Tendsto (fun r : ℝ ↦ ∫ y, ψ y • gap_radial η a r y ∂ℓ) (𝓝[<] 1)
        (𝓝 (∫ y, ψ y • F y ∂ℓ))) :
    ∀ᵐ y ∂ℓ, y ∈ W → F y = gap_radial η a 1 y := by
  have hloc : LocallyIntegrableOn (gap_radial η a 1) W ℓ := by
    apply (locallyIntegrableOn_iff hW.isLocallyClosed).mpr
    intro T hTW hT
    obtain ⟨C, _, hC⟩ := gap_radial_bound η a hG (hT.image_of_continuousOn (hac.mono hTW))
      (image_subset_iff.mpr fun _ ht ↦ haG (hTW ht))
    apply Integrable.of_bound (gap_radial_measurable η ha 1).aestronglyMeasurable C
    filter_upwards [ae_restrict_of_ae hgap, ae_restrict_mem hT.measurableSet] with y hy hyT
    exact hC y (mem_image_of_mem a hyT) (hy (hTW hyT)) 1 ⟨zero_le_one, le_rfl⟩
  have hFloc := hF.locallyIntegrableOn (μ := ℓ) hW.measurableSet
  have hzero := hW.ae_eq_zero_of_integral_contMDiff_smul_eq_zero (I := 𝓘(ℝ, E))
    (hFloc.sub hloc) ?_
  · exact hzero.mono fun _ hy hw ↦ sub_eq_zero.mp (hy hw)
  · intro ψ hψ hψc hψW
    have hψi (f : Y → ℂ) (hf : LocallyIntegrableOn f W ℓ) :
        Integrable (fun y ↦ ψ y • f y) ℓ := by
      rw [← integrableOn_iff_integrable_of_support_subset (s := tsupport ψ)]
      · exact (hf.integrableOn_compact_subset hψW hψc).bdd_smul
          ‖(⟨ψ, hψ.continuous⟩ : C(Y, ℝ))‖ hψ.continuous.aestronglyMeasurable
          (ae_of_all _ fun y ↦ ContinuousMap.norm_coe_le_norm
            (⟨ψ, hψ.continuous⟩ : C(Y, ℝ)) y)
      · intro y hy
        by_contra hy'
        exact hy (by simp [image_eq_zero_of_notMem_tsupport hy'])
    simp only [Pi.sub_apply, smul_sub]
    rw [integral_sub (hψi F hFloc) (hψi _ hloc)]
    apply sub_eq_zero.mpr
    symm
    apply tendsto_nhds_unique ?_ (hpair ψ hψ hψW)
    let A := a '' tsupport ψ
    have hA : IsCompact A := hψc.image_of_continuousOn (hac.mono hψW)
    have hAG : A ⊆ G := image_subset_iff.mpr fun _ ht ↦ haG (hψW ht)
    obtain ⟨C, _, hC⟩ := gap_radial_bound η a hG hA hAG
    refine tendsto_integral_filter_of_dominated_convergence (fun y ↦ ‖ψ y‖ * C) ?_ ?_ ?_ ?_
    · exact Eventually.of_forall fun r ↦
        (hψ.continuous.stronglyMeasurable.smul (gap_radial_measurable η ha r)).aestronglyMeasurable
    · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
        (Ioi_mem_nhds (zero_lt_one' ℝ))] with r hr hr'
      filter_upwards [hgap] with y hy
      by_cases hyT : y ∈ tsupport ψ
      · rw [norm_smul]
        exact mul_le_mul_of_nonneg_left
          (hC y (mem_image_of_mem a hyT) (hy (hψW hyT)) r ⟨hr'.le, hr.le⟩) (norm_nonneg _)
      · simp [image_eq_zero_of_notMem_tsupport hyT]
    · exact (hψ.continuous.integrable_of_hasCompactSupport hψc).norm.mul_const _
    · filter_upwards [hgap] with y hy
      by_cases hyT : y ∈ tsupport ψ
      · exact (gap_radial_tendsTo η a hG hA hAG (hu A hA hAG) y
          (mem_image_of_mem a hyT) (hy (hψW hyT))).const_smul _
      · simp [image_eq_zero_of_notMem_tsupport hyT]

end Radial

section Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

/-- Smooth angular coordinates on the sphere of a smooth metric. -/
@[reducible] private def gap_charted_space :
    letI : R := ⟨g.toRiemannianMetric⟩
    ChartedSpace ℰ S := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let c (z : S) := (AngularFrame.exists_centered_of_order (n := ∞) o z).choose
  exact
    { atlas := range fun d : AngularFrame o ∞ ↦ d.chart ι
      chartAt := fun z ↦ (c z).chart ι
      mem_chart_source := fun z ↦ (AngularFrame.exists_centered_of_order (n := ∞) o z).choose_spec.1
      chart_mem_atlas := fun z ↦ ⟨c z, rfl⟩ }

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem gap_isManifold :
    letI := gap_charted_space g o
    IsManifold 𝓘(ℝ, ℰ) ∞ S := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := gap_charted_space g o
  have : FiniteDimensional ℝ ℰ := .of_injective
    ((ι : (B × ℝ) ≃L[ℝ] ℰ).symm.toLinearMap) ((ι : (B × ℝ) ≃L[ℝ] ℰ).symm.injective)
  apply isManifold_of_contDiffOn
  rintro _ _ ⟨c, rfl⟩ ⟨d, rfl⟩ w hw
  exact (c.change_regular ι d hw.1).contDiffWithinAt

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem gap_real_smooth_test (ψ : S → ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI := gap_charted_space g o
    ContMDiff 𝓘(ℝ, ℰ) 𝓘(ℝ, ℝ) ∞ ψ → SmoothTest o (fun z ↦ (ψ z : ℂ)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := gap_charted_space g o
  let _ := gap_isManifold g o
  intro h z c hz
  have hmem : c.chart ι ∈ atlas ℰ S := ⟨c, rfl⟩
  have hc := contMDiffAt_symm_of_mem_maximalAtlas
    (IsManifold.subset_maximalAtlas (I := 𝓘(ℝ, ℰ)) (n := ∞) hmem)
    ((c.chart ι).map_source hz)
  exact Complex.ofRealCLM.contDiff.contDiffAt.comp _
    (((h _).comp _ hc).contDiffAt)

/-- The prescribed local law both identifies the fixed mode-density kernel
and excludes all lifts of the open gap from the real-angle probability. -/
private theorem gap_real_conditionals (μ : ProbabilityMeasure S)
    (h : μ ∈ admissible g) {U : Set M} {J : Set ℝ} {e : M → S}
    {κ : M → ProbabilityMeasure ℝ} (hU : IsOpen U)
    (he : ContinuousOn e U) (hebase : ∀ x ∈ U, (e x).val.proj = x)
    (hκ : Measurable κ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let r : M → ℝ → S := fun x t ↦ turn o t (e x)
    let W := Function.uncurry r '' (U ×ˢ J)
    IsOpen W → Disjoint W μ.toMeasure.support →
    (∀ f : C(S, ℝ), (∫ z in baseProjection g ⁻¹' U, f z ∂μ.toMeasure) =
      ∫ x in U, (∫ t, f (r x t) ∂(κ x).toMeasure) ∂(areaProbability g).toMeasure) →
    ∀ᵐ x ∂(areaProbability g).toMeasure, x ∈ U →
      fiberKernel g.base μ x = (κ x).toMeasure.map (r x) ∧
      (∀ᵐ t : ℝ ∂(κ x).toMeasure, (t : Θ) ∉ (fun s : ℝ ↦ (s : Θ)) '' J) := by
  classical
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro r W hW hgap hlaw
  let m := (areaProbability g).toMeasure
  let base := baseProjection g
  have hb : Measurable base := base.continuous.measurable
  let _ : Nonempty S := ⟨e (Classical.arbitrary M)⟩
  let r₁ := (U ×ˢ (univ : Set ℝ)).piecewise (Function.uncurry r) (fun _ ↦ Classical.arbitrary S)
  have hr₁ : Measurable r₁ := by
    apply ContinuousOn.measurable_piecewise _ continuousOn_const
      (hU.measurableSet.prod MeasurableSet.univ)
    have hc : ContinuousOn (fun p : M × ℝ ↦ ((p.2 : Θ), e p.1)) (U ×ˢ univ) :=
      ((AddCircle.continuous_mk' (2 * π)).comp continuous_snd).continuousOn.prodMk
        (he.comp continuous_fst.continuousOn fun _ hp ↦ hp.1)
    exact (continuous_turn o).comp_continuousOn hc
  have hrr : ∀ x ∈ U, ∀ t : ℝ, r₁ (x, t) = r x t := by
    intro x hx t
    exact piecewise_eq_of_mem _ _ _ (show (x, t) ∈ U ×ˢ (univ : Set ℝ) from ⟨hx, trivial⟩)
  let η := gap_push_kernel κ hκ r₁
  let _ : IsMarkovKernel η := gap_push_kernel_markov κ hκ hr₁
  have hη : (m.restrict U).bind η = μ.toMeasure.restrict (base ⁻¹' U) :=
    gap_local_bind m μ.toMeasure hU.measurableSet base κ hκ hr₁ r hrr hlaw
  have hη_apply (x : M) (hx : x ∈ U) : η x = (κ x).toMeasure.map (r x) := by
    rw [gap_push_kernel_apply κ hκ hr₁, show (fun t ↦ r₁ (x, t)) = r x from funext (hrr x hx)]
  have hr (x : M) : Measurable (r x) :=
    ((continuous_turn o).comp
      ((AddCircle.continuous_mk' (2 * π)).prodMk continuous_const)).measurable
  have hrbase (x : M) (hx : x ∈ U) (t : ℝ) : base (r x t) = x := hebase x hx
  have hη_fiber : ∀ᵐ x ∂m.restrict U, ∀ᵐ y ∂η x, base y = x := by
    filter_upwards [ae_restrict_mem hU.measurableSet] with x hx
    rw [hη_apply x hx, ae_map_iff (hr x).aemeasurable (measurableSet_eq_fun hb measurable_const)]
    exact ae_of_all _ (hrbase x hx)
  have hm : ae m = ae (area g).toMeasure :=
    Library.Measures.areaProbability_ae g
  obtain ⟨P, hP, hP_bind, -, hP_rev⟩ := disintegrationAdmissible g h
  let _ : IsMarkovKernel P := hP
  have hP_fiber : ∀ᵐ x ∂m, ∀ᵐ y ∂P x, base y = x := by
    rw [hm]
    exact hP_rev.mono fun _ hx ↦ hx.2.mono fun _ hy ↦ hy.1
  let Q := fiberKernel g.base μ
  let _ : IsMarkovKernel Q := fiberKernel_markov g.base μ
  have hQ_bind : m.bind Q = μ.toMeasure := Library.Measures.disintegrate_admissible g h
  have hQ_fiber : ∀ᵐ x ∂m, ∀ᵐ y ∂Q x, base y = x := by
    rw [hm]
    exact (Library.Measures.conditional_admissible g h).mono fun _ hx ↦ hx.2.2.mono fun _ hy ↦ hy.1
  let _ := Library.Measures.sphereStandardBorel g
  have hQP : Q =ᵐ[m] P :=
    gap_fiber_kernel_ae_eq m Q P base hb hQ_fiber hP_fiber (hQ_bind.trans hP_bind.symm)
  have hPη : P =ᵐ[m.restrict U] η := by
    apply gap_fiber_kernel_ae_eq (m.restrict U) P η base hb
      (ae_restrict_of_ae hP_fiber) hη_fiber
    rw [gap_bind_restrict_base m P base hb hP_fiber hU.measurableSet, hP_bind, hη]
  have hW₀ : μ.toMeasure W = 0 := by
    rw [measure_eq_zero_iff_ae_notMem]
    have hs : ∀ᵐ z ∂μ.toMeasure, z ∈ μ.toMeasure.support := Measure.support_mem_ae
    exact hs.mono fun _ hz hzW ↦ Set.disjoint_left.mp hgap hzW hz
  have hWη : (m.restrict U).bind η W = 0 := by
    rw [hη, Measure.restrict_apply hW.measurableSet]
    exact measure_mono_null inter_subset_left hW₀
  have hηW : ∀ᵐ x ∂m.restrict U, ∀ᵐ y ∂η x, y ∉ W := by
    apply Measure.ae_ae_of_ae_bind η.aemeasurable
    exact measure_eq_zero_iff_ae_notMem.mp hWη
  rw [← ae_restrict_iff' hU.measurableSet]
  filter_upwards [ae_restrict_mem hU.measurableSet, ae_restrict_of_ae hQP,
    hPη, hηW] with x hx hqp hpη hxW
  refine ⟨hqp.trans (hpη.trans (hη_apply x hx)), ?_⟩
  rw [hη_apply x hx, ae_map_iff (hr x).aemeasurable hW.measurableSet.compl] at hxW
  filter_upwards [hxW] with t ht
  rintro ⟨s, hs, hst⟩
  apply ht
  exact ⟨(x, s), ⟨hx, hs⟩, congrArg (fun a : Θ ↦ turn o a (e x)) hst⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- The inverse angle of a fiber rotation is continuous over the open base.
Off that base we only need a measurable extension. -/
private theorem gap_angle_coordinate {U : Set M} {e : M → S} (hU : IsOpen U)
    (he : ContinuousOn e U) (hb : ∀ x ∈ U, (e x).val.proj = x) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ a : S → Θ, Measurable a ∧ ContinuousOn a (g.base ⁻¹' U) ∧
      ∀ x ∈ U, ∀ θ : Θ, a (turn o θ (e x)) = θ := by
  classical
  let _ : R := ⟨g.toRiemannianMetric⟩
  let G := turnGraph o
  have hG : Continuous G :=
    continuous_fst.prodMk ((continuous_turn o).comp continuous_swap)
  have hinj : Function.Injective G := by
    rintro ⟨z, s⟩ ⟨w, t⟩ h
    obtain ⟨rfl, hst⟩ := Prod.mk.inj h
    exact Prod.ext rfl (UnitTangent.framedDirection_injective
      (I := 𝓘(ℝ, B)) (M := M) ⟨z.val.proj, basedFrame o z⟩ hst)
  let H := (hG.isClosedEmbedding hinj).toIsEmbedding.toHomeomorph
  let V := g.base ⁻¹' U
  have hV : IsOpen V := hU.preimage g.base.continuous
  let p : V → S × S := fun z ↦ (e (g.base z), z)
  have hp : Continuous p := by
    have hpe : Continuous (fun z : V ↦ e (g.base z)) :=
      continuousOn_iff_continuous_domRestrict.mp
        (he.comp g.base.continuous.continuousOn fun _ hz ↦ hz)
    exact hpe.prodMk continuous_subtypeVal
  have hpG (z : V) : p z ∈ range G := by
    obtain ⟨θ, hθ⟩ := exists_turn o (hb (g.base z) z.property).symm
    exact ⟨(e (g.base z), θ), Prod.ext rfl hθ⟩
  let a₀ : V → Θ := fun z ↦ (H.symm ⟨p z, hpG z⟩).2
  have ha₀ : Continuous a₀ := continuous_snd.comp (H.symm.continuous.comp (hp.codRestrict hpG))
  let a : S → Θ := fun z ↦ if hz : z ∈ V then a₀ ⟨z, hz⟩ else 0
  have ha : ContinuousOn a V := by
    rw [continuousOn_iff_continuous_domRestrict]
    apply ha₀.congr
    intro z
    change a₀ z = a z
    simp [a, z.property]
  have ham : Measurable a := by
    have heq := ContinuousOn.measurable_piecewise (g := fun _ ↦ (0 : Θ)) ha
      continuousOn_const hV.measurableSet
    convert heq using 1
    funext z
    by_cases hz : z ∈ V <;> simp [a, hz]
  refine ⟨a, ham, ha, ?_⟩
  intro x hx θ
  have hproj : g.base (turn o θ (e x)) = x := hb x hx
  have hz : turn o θ (e x) ∈ V := by change g.base _ ∈ U; rwa [hproj]
  rw [show a (turn o θ (e x)) = a₀ ⟨_, hz⟩ from dite_eq_left hz]
  change (H.symm ⟨(e (g.base (turn o θ (e x))), turn o θ (e x)), _⟩).2 = θ
  have heq : (⟨(e (g.base (turn o θ (e x))), turn o θ (e x)), hpG ⟨_, hz⟩⟩ :
    range G) = H (e x, θ) := Subtype.ext (Prod.ext (congrArg e hproj) rfl)
  rw [heq, H.symm_apply_apply]

omit [Fact (finrank ℝ B = 2)] [BorelSpace M] [ConnectedSpace M] in
/-- Evaluate each mode on the common set where the conditional law is known. -/
private theorem gap_mode_on_turn (μ : ProbabilityMeasure S) (z : S) (x : M) (θ : Θ)
    (κ : ProbabilityMeasure ℝ) (k : ℕ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    g.base z = x →
    fiberKernel g.base μ x = κ.toMeasure.map (fun t : ℝ ↦ turn o t z) →
    g.modeDensity o μ (k : ℤ) (turn o θ z) =
      angularVector θ ^ k * angularMoment (κ.toMeasure.map (fun t : ℝ ↦ (t : Θ))) k := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hx hκ
  have hm : Measurable (fun t : ℝ ↦ turn o t z) :=
    ((continuous_turn o).comp
      ((AddCircle.continuous_mk' (2 * π)).prodMk continuous_const)).measurable
  have hq : Measurable (fun t : ℝ ↦ (t : Θ)) := (AddCircle.continuous_mk' (2 * π)).measurable
  have hchar : Measurable (fun w : S ↦ angleCharacter o (k : ℤ) (w, z)) :=
    (measurable_angleCharacter o _).comp (measurable_id.prodMk measurable_const)
  rw [g.modeDensity_turn, fourier_radians, zpow_natCast,
    GrassmannianEquidistribution.SmoothMetric.modeDensity, hx, hκ,
    integral_map hm.aemeasurable hchar.aestronglyMeasurable, angularMoment,
    integral_map hq.aemeasurable (AddCircle.fourier (-(k : ℤ))).continuous.aestronglyMeasurable]
  congr 1
  exact integral_congr_ae (ae_of_all _ fun t ↦ angleCharacter_from_turn o _ z t)

/-- Use real smooth cutoffs to identify the local distributional limit
with the radial boundary value. -/
private theorem gap_surface_limit (η : Kernel S Θ) [IsMarkovKernel η]
    (a : S → Θ) (ham : Measurable a) {W : Set S} (hW : IsOpen W)
    {G : Set Θ} (hG : IsOpen G) (hac : ContinuousOn a W) (haG : MapsTo a W G)
    (hgap : ∀ᵐ z ∂(liouville g).toMeasure, z ∈ W → ∀ᵐ φ ∂η z, φ ∉ G)
    (hunif : ∀ A : Set Θ, IsCompact A → A ⊆ G →
      TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦
        angularHerglotzDerivative 0 r (p.1 - p.2))
        (fun p ↦ angularHerglotzDerivative 0 1 (p.1 - p.2)) (𝓝[<] 1) (A ×ˢ Gᶜ))
    (F : S → ℂ) (u : (S → ℂ) → ℂ) (radial : ℝ → S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    RepresentsOn o (liouville g) u F W →
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun r ↦ functionPairing (liouville g) (radial r) f) (𝓝[<] 1) (𝓝 (u f))) →
    (∀ r : ℝ, 0 < r → r < 1 →
      ∀ᵐ z ∂(liouville g).toMeasure, z ∈ W → radial r z = gap_radial η a r z) →
    ∀ᵐ z ∂(liouville g).toMeasure, z ∈ W → F z = gap_radial η a 1 z := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro huF hlmt hradial
  let ℓ : Measure S := liouville g
  let _ := gap_charted_space g o
  let _ := gap_isManifold g o
  apply gap_radial_representative (E := ℰ) ℓ η a ham hW hG hac haG hgap hunif F
  · exact fun z hz ↦ (huF.1 z hz).continuousAt.continuousWithinAt
  · intro ψ hψ hsupp
    let f : S → ℂ := fun z ↦ ψ z
    have hf : SmoothTest o f := gap_real_smooth_test g o ψ hψ
    have hfW : tsupport f ⊆ W := by
      have heq : Function.support f = Function.support ψ := by ext z; simp [f]
      rw [tsupport, heq]
      exact hsupp
    have hl := hlmt f hf
    rw [huF.2 f hf hfW] at hl
    have heq (z : S) (w : ℂ) : w * f z = ψ z • w := by
      rw [Complex.real_smul]; exact mul_comm _ _
    simp only [functionPairing, heq] at hl
    apply hl.congr'
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Ioi_mem_nhds (zero_lt_one' ℝ))] with r hr₁ hr₀
    apply integral_congr_ae
    filter_upwards [hradial r hr₀ hr₁] with z hz
    by_cases hz' : z ∈ tsupport ψ
    · exact congrArg (fun w : ℂ ↦ ψ z • w) (hz (hsupp hz'))
    · simp [image_eq_zero_of_notMem_tsupport hz']

/-- Transfer the almost everywhere identity to one circle, extend it by
continuity, and differentiate it on the open gap. -/
private theorem gap_fiber_formulas {x : M} (z₀ : S) (ν : Measure Θ) [IsProbabilityMeasure ν]
    (η : Kernel S Θ) (a : S → Θ) (κ : ProbabilityMeasure ℝ)
    (hmap : ν = κ.toMeasure.map (fun t : ℝ ↦ (t : Θ)))
    {G : Set Θ} (hG : IsOpen G) (hνG : ∀ᵐ φ ∂ν, φ ∉ G)
    (hκφ : ∀ᵐ φ : ℝ ∂κ.toMeasure, (φ : Θ) ∉ G)
    {W : Set S} {F : S → ℂ} (hxFa : ∀ᵐ z ∂(g.angular x).toMeasure,
      z ∈ W → F z = gap_radial η a 1 z)
    (θ : ℝ) (hθG : (θ : Θ) ∈ G) :
    letI : R := ⟨g.toRiemannianMetric⟩
    g.base z₀ = x →
    (∀ s : Θ, η (turn o s z₀) = ν) →
    (∀ s : Θ, a (turn o s z₀) = s) →
    (∀ s : Θ, s ∈ G → turn o s z₀ ∈ W) →
    (∀ w ∈ W, SmoothAtDirection o F w) →
    F (turn o θ z₀) = Complex.I * (↑(∫ φ, Real.cot ((θ - φ) / 2) ∂κ.toMeasure) : ℂ) ∧
    verticalDerivative o F (turn o θ z₀) =
      -Complex.I / 2 * (↑(∫ φ, (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ ∂κ.toMeasure) : ℂ) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hz₀ hη ha hturnW hF
  have hq : Measurable (fun t : ℝ ↦ (t : Θ)) := (AddCircle.continuous_mk' (2 * π)).measurable
  let b := fun θ : Θ ↦ ∫ φ, radialHerglotz 1 (θ - φ) ∂ν
  have hrx : Continuous (fun s : Θ ↦ turn o s z₀) :=
    (continuous_turn o).comp (continuous_id.prodMk continuous_const)
  have hFaHaar : ∀ᵐ s ∂AddCircle.haarAddCircle, s ∈ G → F (turn o s z₀) = b s := by
    have hmapping := map_turn_haar o z₀
    change AddCircle.haarAddCircle.map (fun s : Θ ↦ turn o s z₀) =
      (g.angular (g.base z₀)).toMeasure at hmapping
    rw [hz₀] at hmapping
    rw [← hmapping] at hxFa
    filter_upwards [ae_of_ae_map hrx.measurable.aemeasurable hxFa] with s hs hsG
    rw [hs (hturnW s hsG)]
    change ∫ φ, radialHerglotz 1 (a (turn o s z₀) - φ) ∂η (turn o s z₀) = b s
    rw [hη s, ha s]
  have hpoint : EqOn (fun s : Θ ↦ F (turn o s z₀)) b G := by
    apply Measure.eqOn_open_of_ae_eq (μ := AddCircle.haarAddCircle)
      ((ae_restrict_iff' hG.measurableSet).mpr hFaHaar) hG
    · intro s hs
      exact ((hF _ (hturnW s hs)).continuousAt.comp
        (f := fun s : Θ ↦ turn o s z₀) hrx.continuousAt).continuousWithinAt
    · exact gap_boundary_continuous ν hG hνG
  obtain ⟨hi, hd⟩ := gap_boundary_deriv ν hG hνG hθG
  have hshift : HasDerivAt (fun s : ℝ ↦ F (rotate o s (turn o θ z₀)))
      (∫ φ, angularHerglotzDerivative 1 1 ((θ : Θ) - φ) ∂ν) 0 := by
    have hh' : HasDerivAt (fun s : ℝ ↦ b ((s + θ : ℝ) : Θ))
        (∫ φ, angularHerglotzDerivative 1 1 ((θ : Θ) - φ) ∂ν) 0 :=
      HasDerivAt.comp_add_const 0 θ (by simpa only [zero_add] using hd)
    apply hh'.congr_of_eventuallyEq
    have hca : ContinuousAt (fun s : ℝ ↦ ((s + θ : ℝ) : Θ)) 0 :=
      ((AddCircle.continuous_mk' (2 * π)).comp (continuous_id.add continuous_const)).continuousAt
    have he : ∀ᶠ s : ℝ in 𝓝 0, ((s + θ : ℝ) : Θ) ∈ G :=
      hca.preimage_mem_nhds (hG.mem_nhds (by simpa using hθG))
    filter_upwards [he] with s hs
    rw [← turn_coe, ← turn_add, ← AddCircle.coe_add]
    exact hpoint hs
  refine ⟨?_, ?_⟩
  · rw [show F (turn o θ z₀) = b θ from hpoint hθG]
    unfold b
    have hm : Measurable (fun φ : Θ ↦ radialHerglotz 1 ((θ : Θ) - φ)) :=
      (gap_measurable_kernel 1).comp
        (show Measurable (fun φ : Θ ↦ (θ : Θ) - φ) from by fun_prop)
    rw [hmap, integral_map hq.aemeasurable hm.aestronglyMeasurable,
      ← integral_complex_ofReal (f := fun φ ↦ Real.cot ((θ - φ) / 2)),
      ← integral_const_mul]
    apply integral_congr_ae
    filter_upwards [hκφ] with φ hφ
    change radialHerglotz 1 ((θ : Θ) - (φ : Θ)) = _
    rw [← AddCircle.coe_sub, gap_kernel_cot]
    rw [AddCircle.coe_sub]
    exact sub_ne_zero.mpr (fun h ↦ hφ (h ▸ hθG))
  · rw [hmap] at hi
    rw [verticalDerivative, hshift.deriv, hmap, integral_map hq.aemeasurable
      hi.aestronglyMeasurable,
      ← integral_complex_ofReal (f := fun φ ↦ (Real.sin ((θ - φ) / 2) ^ 2)⁻¹),
      ← integral_const_mul]
    apply integral_congr_ae
    exact hκφ.mono fun φ hφ ↦ gap_derivative_cot (fun h ↦ hφ (h ▸ hθG))

/-- Boundary value and vertical derivative on a support gap. -/
theorem gapIdentity (μ : ProbabilityMeasure S) (U : Set M) (J : Set ℝ)
    (e : M → S) (κ : M → ProbabilityMeasure ℝ) (F : S → ℂ)
    (h : μ ∈ admissible g) (K : Set ℝ) (_hc : IsCompact K) (hk : K ⊆ J) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let recOn := fun (F : S → ℂ) (W : Set S) ↦
      ∃ u : (S → ℂ) → ℂ, IsDistribution o u ∧
        (∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))
            atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
    (let r : M → ℝ → S := fun x (t : ℝ) ↦ turn o t (e x)
     let W := Function.uncurry r '' (U ×ˢ J)
     IsOpen U ∧ IsOpen J ∧ ContinuousOn e U ∧ (∀ x : M, x ∈ U → (e x).val.proj = x) ∧
     IsOpen W ∧ Disjoint W μ.toMeasure.support ∧ recOn F W ∧
     Measurable κ ∧ ∀ f : C(S, ℝ),
       (∫ z in baseProjection g ⁻¹' U, f z ∂μ.toMeasure) =
       ∫ x in U, (∫ t, f (r x t) ∂(κ x).toMeasure) ∂(areaProbability g).toMeasure) →
    ∀ᵐ x ∂(area g).toMeasure, x ∈ U →
      (κ x).toMeasure J = 0 ∧ ∀ θ : ℝ, θ ∈ K →
      F (turn o θ (e x)) = Complex.I * (↑(∫ φ, Real.cot ((θ-φ)/2) ∂(κ x).toMeasure) : ℂ) ∧
      verticalDerivative o F (turn o θ (e x)) =
        -Complex.I/2 * (↑(∫ φ, (Real.sin ((θ-φ)/2)^2)⁻¹ ∂(κ x).toMeasure) : ℂ) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro recOn H
  obtain ⟨hU, hJ, he, heb, hW, hdisj, ⟨u, hud, hus, huF⟩, hκ, hlaw⟩ := H
  let W := (fun p : M × ℝ ↦ turn o p.2 (e p.1)) '' (U ×ˢ J)
  let q : ℝ → Θ := fun t ↦ t
  have hq : Measurable q := (AddCircle.continuous_mk' (2 * π)).measurable
  let G := q '' J
  have hG : IsOpen G := QuotientAddGroup.isOpenMap_coe _ hJ
  let m := (areaProbability g).toMeasure
  let ℓ : Measure S := liouville g
  have hb : Measurable g.base := g.base.continuous.measurable
  have hℓ : ℓ.map g.base = m := congrArg ProbabilityMeasure.toMeasure g.liouville_base
  let ν := gap_push_kernel κ hκ (fun p : M × ℝ ↦ q p.2)
  let _ : IsMarkovKernel ν := gap_push_kernel_markov κ hκ (hq.comp measurable_snd)
  have hν (x : M) : ν x = (κ x).toMeasure.map q :=
    gap_push_kernel_apply κ hκ (hq.comp measurable_snd) x
  let η := ν.comap g.base hb
  let _ : IsMarkovKernel η := inferInstance
  obtain ⟨a, ham, hac, ha⟩ := gap_angle_coordinate g o hU he heb
  have hWrep (z : S) (hz : z ∈ W) :
      g.base z ∈ U ∧ a z ∈ G ∧ turn o (a z) (e (g.base z)) = z := by
    obtain ⟨⟨x, t⟩, ⟨hx, ht⟩, rfl⟩ := hz
    have hbase : g.base (turn o (t : Θ) (e x)) = x := heb x hx
    rw [hbase, ha x hx t]
    exact ⟨hx, mem_image_of_mem q ht, rfl⟩
  have hturnW {x : M} (hx : x ∈ U) {s : Θ} (hs : s ∈ G) : turn o s (e x) ∈ W := by
    obtain ⟨t, ht, rfl⟩ := hs
    exact ⟨(x, t), ⟨hx, ht⟩, rfl⟩
  have hgood := gap_real_conditionals g o μ h hU he heb hκ hW hdisj hlaw
  have hgoodM := hgood
  rw [show (areaProbability g).toMeasure = ℓ.map g.base from hℓ.symm] at hgoodM
  have hgoodS := ae_of_ae_map hb.aemeasurable hgoodM
  have hgap : ∀ᵐ z ∂ℓ, z ∈ W → ∀ᵐ φ ∂η z, φ ∉ G := by
    filter_upwards [hgoodS] with z hz hzw
    change ∀ᵐ φ ∂ν (g.base z), φ ∉ G
    rw [hν, ae_map_iff hq.aemeasurable hG.measurableSet.compl]
    exact (hz (hWrep z hzw).1).2
  obtain ⟨⟨hformula, hlmt⟩, hunif⟩ := abelMeans g o μ h u
    ⟨hud, fun f hf ↦ by simpa only [verticalModes, Finset.mul_sum] using hus f hf⟩
  let radial := fun (r : ℝ) (z : S) ↦ 1 + 2 *
    ∑' k : ℕ, (r : ℂ) ^ (k + 1) * g.modeDensity o μ (k + 1) z
  have hradial (r : ℝ) (hr₀ : 0 < r) (hr₁ : r < 1) :
      ∀ᵐ z ∂ℓ, z ∈ W → radial r z = gap_radial η a r z := by
    filter_upwards [hgoodS] with z hz hzw
    obtain ⟨hx, _, hzrep⟩ := hWrep z hzw
    have hm (k : ℕ) : g.modeDensity o μ (k + 1) z =
        angularVector (a z) ^ (k + 1) * angularMoment (ν (g.base z)) (k + 1) := by
      conv_lhs => rw [← hzrep]
      rw [hν]
      simpa only [Nat.cast_add, Nat.cast_one] using gap_mode_on_turn g o μ
        (e (g.base z)) (g.base z) (a z) (κ (g.base z)) (k + 1) (heb _ hx) (hz hx).1
    change radial r z = ∫ φ, radialHerglotz r (a z - φ) ∂ν (g.base z)
    rw [hformula (ν (g.base z)) r hr₀ hr₁ (a z)]
    simp only [radial, hm, mul_pow, mul_assoc]
  have hFa := gap_surface_limit g o η a ham hW hG
    (hac.mono fun z hz ↦ (hWrep z hz).1) (fun z hz ↦ (hWrep z hz).2.1) hgap
    (fun A hA hAG ↦ hunif G A hG hA hAG 0) F u radial huF hlmt hradial
  have hFaAng : ∀ᵐ x ∂m, ∀ᵐ z ∂(g.angular x).toMeasure,
      z ∈ W → F z = gap_radial η a 1 z :=
    Measure.ae_ae_of_ae_bind (measurable_conditional_law g.angular).aemeasurable hFa
  rw [← Library.Measures.areaProbability_ae g]
  filter_upwards [hgood, hFaAng] with x hx hxFa hxU
  have hνG : ∀ᵐ φ ∂ν x, φ ∉ G := by
    rw [hν, ae_map_iff hq.aemeasurable hG.measurableSet.compl]
    exact (hx hxU).2
  have hκJ : (κ x).toMeasure J = 0 := by
    rw [measure_eq_zero_iff_ae_notMem]
    exact (hx hxU).2.mono fun t ht htJ ↦ ht (mem_image_of_mem q htJ)
  refine ⟨hκJ, fun θ hθ ↦ ?_⟩
  exact gap_fiber_formulas g o (e x) (ν x) η a (κ x) (hν x) hG hνG (hx hxU).2
    hxFa θ (mem_image_of_mem q (hk hθ)) (heb x hxU) (fun _ ↦ congrArg ν (heb x hxU))
    (ha x hxU) (fun _ hs ↦ hturnW hxU hs) huF.1

end Surface

end GrassmannianYangyang.Provider
