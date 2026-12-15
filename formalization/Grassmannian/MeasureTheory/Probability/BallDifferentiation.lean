module

public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Mathlib.Probability.Kernel.Defs
import Grassmannian.Analysis.Fourier.SineSeries
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.MeasureTheory.Covering.Differentiation
import Mathlib.MeasureTheory.Covering.Vitali
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Probability.Kernel.MeasurableIntegral
import TauCeti.Geometry.Manifold.Riemannian.Distance
import TauCeti.Geometry.Manifold.Riemannian.Distance.Length
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.HopfRinow
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.GeodesicSpheres

/-! # Riemannian ball differentiation and local frame Fourier helpers

General library lemmas supporting angular differentiation on closed surfaces:
geodesic travel-time distance equals Riemannian distance, uniform ball doubling,
Lebesgue differentiation via `Vitali.vitaliFamily`, orthonormal frame identities,
and fibrewise Fourier cosine expansions.
-/

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology Real Module Bundle TauCeti TauCeti.Manifold
open scoped Manifold ContDiff ENNReal NNReal Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Angular

section Helpers

open Classical

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M]

/-- Fibrewise inner product of unit tangent vectors, matching the `dot` let-binding. -/
def sDot (g : SmoothMetric B M) (z w : UnitSphere g) : ℝ :=
  if h : z.val.proj = w.val.proj then g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0

/-- Geodesic travel-time distance matching the `d` let-binding. -/
def gDist (g : SmoothMetric B M) (x y : M) : ℝ :=
  sInf {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
    baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}

/-- Product of a nonnegative bound and a factor at most one stays within the bound. -/
lemma mul_le_of_le_one {a b c : ℝ} (ha : 0 ≤ a) (_hb : 0 ≤ b) (hb1 : b ≤ 1)
    (hac : a ≤ c) : a * b ≤ c :=
  (mul_le_mul_of_nonneg_left hb1 ha).trans (by rwa [mul_one])

/-- Product of a nonnegative bound and two factors at most one stays within the bound. -/
lemma mul3_le_of_le_one {a b c d : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hb1 : b ≤ 1) (hc1 : c ≤ 1) (had : a ≤ d) : a * b * c ≤ d :=
  mul_le_of_le_one (mul_nonneg ha hb) hc hc1 (mul_le_of_le_one ha hb hb1 had)

/-- Complex conjugation preserves integrability. -/
lemma integrable_star_complex {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℂ} (hf : Integrable f μ) : Integrable (fun x ↦ star (f x)) μ :=
  Complex.conjCLE.toContinuousLinearMap.integrable_comp hf

/-- Integration of a bounded nonnegative measurable function against a Markov kernel bind. -/
lemma integral_bind_nonneg {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} [IsFiniteMeasure μ] (κ : Kernel α β) [IsMarkovKernel κ]
    {f : β → ℝ} (hf_m : Measurable f) (hf_nn : ∀ b, 0 ≤ f b) {C : ℝ} (hf_le : ∀ b, f b ≤ C) :
    ∫ b, f b ∂(μ.bind κ) = ∫ a, ∫ b, f b ∂κ a ∂μ := by
  have : IsFiniteMeasure (μ.bind κ) :=
    ⟨by rw [Measure.bind_apply MeasurableSet.univ κ.measurable.aemeasurable]; simp [measure_lt_top]⟩
  have hint_b : Integrable f (μ.bind κ) :=
    Integrable.of_bound hf_m.aestronglyMeasurable (max C 0) (Eventually.of_forall fun b ↦ by
      rw [Real.norm_of_nonneg (hf_nn b)]; exact (hf_le b).trans (le_max_left _ _))
  have hint_a : ∀ a, Integrable f (κ a) := fun a ↦
    Integrable.of_bound hf_m.aestronglyMeasurable (max C 0) (Eventually.of_forall fun b ↦ by
      rw [Real.norm_of_nonneg (hf_nn b)]; exact (hf_le b).trans (le_max_left _ _))
  have hL : ∫⁻ b, ENNReal.ofReal (f b) ∂(μ.bind κ) =
      ∫⁻ a, ENNReal.ofReal (∫ b, f b ∂κ a) ∂μ := by
    rw [Measure.lintegral_bind κ.measurable.aemeasurable
      (f := fun b ↦ ENNReal.ofReal (f b)) (ENNReal.measurable_ofReal.comp hf_m).aemeasurable]
    refine lintegral_congr fun a ↦ ?_
    exact (ofReal_integral_eq_lintegral_ofReal (hint_a a) (Eventually.of_forall hf_nn)).symm
  have hint_int : Integrable (fun a ↦ ∫ b, f b ∂κ a) μ :=
    Integrable.of_bound (hf_m.stronglyMeasurable.integral_kernel).aestronglyMeasurable (max C 0)
      (Eventually.of_forall fun a ↦ by
        rw [Real.norm_of_nonneg (integral_nonneg hf_nn)]
        exact (integral_mono_of_nonneg (Eventually.of_forall hf_nn) (integrable_const (max C 0))
          (Eventually.of_forall fun b ↦ (hf_le b).trans (le_max_left _ _))).trans (by simp))
  rw [← ENNReal.ofReal_eq_ofReal_iff (integral_nonneg hf_nn)
        (integral_nonneg fun a ↦ integral_nonneg hf_nn),
    ofReal_integral_eq_lintegral_ofReal hint_b (Eventually.of_forall hf_nn),
    ofReal_integral_eq_lintegral_ofReal hint_int
      (Eventually.of_forall fun a ↦ integral_nonneg hf_nn),
    hL]

/-- Finite sums of integrable real-valued functions are integrable. -/
lemma integrable_finset_sum_aux {α ι : Type*} [MeasurableSpace α] {μ : Measure α}
    (s : Finset ι) {f : ι → α → ℝ} (hf : ∀ i ∈ s, Integrable (f i) μ) :
    Integrable (fun x ↦ ∑ i ∈ s, f i x) μ := by
  induction s using Finset.induction_on with
  | empty => exact integrable_zero _ _ _
  | insert a t ha ih =>
    simp_rw [Finset.sum_insert ha]
    exact (hf a (Finset.mem_insert_self a t)).add
      (ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi))

/-- Integral of a finite sum of integrable real-valued functions. -/
lemma integral_finset_sum_aux {α ι : Type*} [MeasurableSpace α] {μ : Measure α}
    (s : Finset ι) {f : ι → α → ℝ} (hf : ∀ i ∈ s, Integrable (f i) μ) :
    ∫ a, ∑ i ∈ s, f i a ∂μ = ∑ i ∈ s, ∫ a, f i a ∂μ := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a t ha ih =>
    simp_rw [Finset.sum_insert ha]
    have hfa : Integrable (f a) μ := hf a (Finset.mem_insert_self a t)
    have hft : Integrable (fun x ↦ ∑ i ∈ t, f i x) μ :=
      integrable_finset_sum_aux t fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)
    rw [integral_add hfa hft, ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)]

/-- Limit of a finite sum of real-valued functions along a filter. -/
lemma tendsto_finset_sum_aux {α ι : Type*} {l : Filter α}
    (s : Finset ι) {f : ι → α → ℝ} {a : ι → ℝ} (hf : ∀ i ∈ s, Tendsto (f i) l (𝓝 (a i))) :
    Tendsto (fun x ↦ ∑ i ∈ s, f i x) l (𝓝 (∑ i ∈ s, a i)) := by
  induction s using Finset.induction_on with
  | empty => simpa using tendsto_const_nhds
  | insert i s hi ih =>
    simp_rw [Finset.sum_insert hi]
    exact (hf i (Finset.mem_insert_self i s)).add
      (ih (fun j hj ↦ hf j (Finset.mem_insert_of_mem hj)))

/-- Domination of the `m`-th sine-series coefficient by a uniform cosine majorant. -/
lemma sineSeries_majorant_bound (b : ℕ → ℝ)
    (hb_le : ∀ (m : ℕ) (t : ℝ),
      |(4 / π) * Real.cos (2 * (m + 1) * t) / (4 * (m + 1 : ℝ) ^ 2 - 1)| ≤ b m)
    (m : ℕ) {r : ℝ} (hr : |r| ≤ 1) :
    |(4 / π) * r / (4 * (m + 1 : ℝ) ^ 2 - 1)| ≤ b m := by
  have hden : 0 < 4 * (m + 1 : ℝ) ^ 2 - 1 := by
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    nlinarith
  have h0 := hb_le m 0
  simp only [mul_zero, Real.cos_zero, mul_one] at h0
  rw [abs_div, abs_mul, abs_of_pos (show (0 : ℝ) < 4 / π by positivity), abs_of_pos hden]
  calc (4 / π) * |r| / (4 * (m + 1 : ℝ) ^ 2 - 1)
      ≤ (4 / π) * 1 / (4 * (m + 1 : ℝ) ^ 2 - 1) := by gcongr
    _ ≤ b m := by
      rw [mul_one]
      simpa [abs_of_pos (show (0 : ℝ) < (4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1) by positivity)] using h0

omit [MeasurableSpace M] [BorelSpace M] in
/-- On a closed connected Riemannian surface, the geodesic travel-time infimum equals `dist`. -/
theorem gDist_eq_dist (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
    ∀ x y : M, gDist g x y = dist x y := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  have hdim : finrank ℝ B = 2 := Fact.out
  intro x y
  let Sset : Set ℝ := {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
    baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}
  have hmem : dist x y ∈ Sset := by
    refine ⟨dist_nonneg, ?_⟩
    by_cases hxy : x = y
    · subst hxy
      have hnt : Nontrivial (TangentSpace 𝓘(ℝ, B) x) :=
        Module.nontrivial_of_finrank_pos (by change 0 < finrank ℝ B; omega)
      obtain ⟨v, hv⟩ := exists_ne (0 : TangentSpace 𝓘(ℝ, B) x)
      refine ⟨⟨TotalSpace.mk' B x (‖v‖⁻¹ • v), by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)]⟩, rfl, ?_⟩
      rw [dist_self, Flow.map_zero_apply]; rfl
    · have hexp_univ : expDomain 𝓘(ℝ, B) M x = univ :=
        ((tfae_expDomain_eq_univ (I := 𝓘(ℝ, B)) x).out 3 1).mp ‹CompleteSpace M›
      obtain ⟨v, hv_exp, hv_norm⟩ :=
        exists_riemannianExp_eq_and_norm_eq_dist (I := 𝓘(ℝ, B)) (M := M) hexp_univ y
      have hv0 : v ≠ 0 := fun h0 ↦ by
        rw [h0, norm_zero] at hv_norm
        exact hxy (dist_eq_zero.mp hv_norm.symm)
      let u : TangentSpace 𝓘(ℝ, B) x := ‖v‖⁻¹ • v
      refine ⟨⟨TotalSpace.mk' B x u, by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv0)]⟩, rfl, ?_⟩
      change (Grassmannian.UnitTangent.flow 𝓘(ℝ, B) M (dist x y) _).val.proj = y
      rw [Grassmannian.UnitTangent.velocity_lift]
      change maximalGeodesic 𝓘(ℝ, B) M x u (dist x y) = y
      rw [← riemannianExp_smul (I := 𝓘(ℝ, B)) x u (dist x y), ← hv_norm,
        show ‖v‖ • u = v by
          dsimp only [u]
          rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hv0), one_smul],
        hv_exp]
  apply le_antisymm (csInf_le ⟨0, fun t (ht : t ∈ Sset) ↦ ht.1⟩ hmem)
  refine le_csInf ⟨dist x y, hmem⟩ ?_
  rintro t ⟨ht0, z, hzx, hzy⟩
  let γ : ℝ → M := fun s ↦ baseProjection g (geodesicFlow g s z)
  have hgeo := Grassmannian.UnitTangent.geodesic (I := 𝓘(ℝ, B)) (M := M) z
  have hsmooth : ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) 1 γ (Icc 0 t) :=
    (hgeo.isGeodesicCurveOn.contMDiffOn.mono (subset_univ _)).of_le (by simp)
  have hγ0 : γ 0 = x := by dsimp only [γ]; rw [Flow.map_zero_apply]; exact hzx
  have hspeed : ∀ s ∈ Ioo 0 t, ‖curveVelocity 𝓘(ℝ, B) γ s‖ = 1 := fun s _ ↦ by
    have hv := Grassmannian.UnitTangent.velocity_lift (I := 𝓘(ℝ, B)) z s
    have hγeq : γ = fun r ↦ maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd r := funext fun r ↦ by
      change (Grassmannian.UnitTangent.flow 𝓘(ℝ, B) M r z).val.proj = _
      rw [Grassmannian.UnitTangent.velocity_lift]
    rw [hγeq]
    exact (congrArg (fun q : TangentBundle 𝓘(ℝ, B) M ↦ ‖q.snd‖) hv.symm).trans
      (Grassmannian.UnitTangent.flow 𝓘(ℝ, B) M s z).property
  have hlen : Manifold.pathELength 𝓘(ℝ, B) γ 0 t = ENNReal.ofReal (t - 0) :=
    TauCeti.Manifold.pathELength_eq_of_norm_curveVelocity_eq_one hspeed
  have hle := TauCeti.IsRiemannianManifold.dist_le_toReal_pathELength 𝓘(ℝ, B)
    hsmooth hγ0 hzy ht0 (by rw [hlen]; exact ENNReal.ofReal_ne_top)
  simpa only [hlen, sub_zero, ENNReal.toReal_ofReal ht0] using hle

/-- Pointwise Fourier cosine expansion of `|(ζ₁ * star ζ₂).im|` for unit complex numbers. -/
theorem hasSum_unit_complex_im_sine {ζ₁ ζ₂ : ℂ} (h₁ : ‖ζ₁‖ = 1) (h₂ : ‖ζ₂‖ = 1) :
    HasSum (fun m : ℕ ↦ (4 / π) * (ζ₁ ^ (2 * (m + 1)) * star (ζ₂ ^ (2 * (m + 1)))).re /
      (4 * (m + 1 : ℝ) ^ 2 - 1)) (2 / π - |(ζ₁ * star ζ₂).im|) := by
  have h1 : Complex.exp (Complex.arg ζ₁ * Complex.I) = ζ₁ := by
    have h := Complex.norm_mul_exp_arg_mul_I ζ₁; rwa [h₁, Complex.ofReal_one, one_mul] at h
  have h2 : Complex.exp (Complex.arg ζ₂ * Complex.I) = ζ₂ := by
    have h := Complex.norm_mul_exp_arg_mul_I ζ₂; rwa [h₂, Complex.ofReal_one, one_mul] at h
  have hprod : ζ₁ * star ζ₂ =
      Complex.exp (((Complex.arg ζ₁ - Complex.arg ζ₂ : ℝ) : ℂ) * Complex.I) := by
    calc ζ₁ * star ζ₂
        = Complex.exp (Complex.arg ζ₁ * Complex.I) *
            star (Complex.exp (Complex.arg ζ₂ * Complex.I)) := by rw [h1, h2]
      _ = Complex.exp (Complex.arg ζ₁ * Complex.I) *
            Complex.exp (star (Complex.arg ζ₂ * Complex.I)) := by
            simp only [Complex.star_def, ← Complex.exp_conj]
      _ = Complex.exp (Complex.arg ζ₁ * Complex.I + star (Complex.arg ζ₂ * Complex.I)) :=
            (Complex.exp_add _ _).symm
      _ = Complex.exp (((Complex.arg ζ₁ - Complex.arg ζ₂ : ℝ) : ℂ) * Complex.I) := by
            congr 1
            simp only [Complex.star_def, map_mul, Complex.conj_ofReal, Complex.conj_I]
            push_cast; ring
  have hcos : ∀ m : ℕ, (ζ₁ ^ (2 * (m + 1)) * star (ζ₂ ^ (2 * (m + 1)))).re =
      Real.cos (2 * (m + 1) * (Complex.arg ζ₁ - Complex.arg ζ₂)) := fun m ↦ by
    have hpow : ζ₁ ^ (2 * (m + 1)) * star (ζ₂ ^ (2 * (m + 1))) =
        (ζ₁ * star ζ₂) ^ (2 * (m + 1)) := by rw [mul_pow, ← star_pow]
    have harg : ((2 * (m + 1) : ℕ) : ℂ) *
        (((Complex.arg ζ₁ - Complex.arg ζ₂ : ℝ) : ℂ) * Complex.I) =
        ((2 * ((m : ℝ) + 1) * (Complex.arg ζ₁ - Complex.arg ζ₂) : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [hpow, hprod, ← Complex.exp_natCast_mul, harg, Complex.exp_ofReal_mul_I_re]
  rw [hprod, Complex.exp_ofReal_mul_I_im]
  simpa only [hcos] using
    (_root_.Grassmannian.Surfaces.sineSeries).1 (Complex.arg ζ₁ - Complex.arg ζ₂)

/-- Uniform doubling property of `area g` on small geodesic balls. -/
theorem area_doubling (g : SmoothMetric B M)
    (hball : ∃ C₀ : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      |(∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M)) - 1| ≤
        C₀ * ε ^ 2) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
    (∀ (x : M) {r : ℝ}, 0 < r → (area g : Measure M) (Metric.closedBall x r) =
      (area g : Measure M) (Metric.ball x r)) ∧
    (∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      (1 / 2 : ℝ) ≤ (area g : Measure M).real (Metric.ball x ε) / (π * ε ^ 2) ∧
        (area g : Measure M).real (Metric.ball x ε) / (π * ε ^ 2) ≤ 3 / 2) ∧
    (∀ x : M, ∀ᶠ r in 𝓝[>] (0 : ℝ),
      (area g : Measure M) (Metric.closedBall x (3 * r)) ≤
        (27 : ℝ≥0) * (area g : Measure M) (Metric.closedBall x r)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  have hd_eq : ∀ x y : M, gDist g x y = dist x y := gDist_eq_dist g
  let A₀ : Measure M := (area g : Measure M)
  have hclosed_eq_ball : ∀ (x : M) {r : ℝ}, 0 < r →
      A₀ (Metric.closedBall x r) = A₀ (Metric.ball x r) := fun x r hr ↦ by
    have hs : A₀ (Metric.sphere x r) = 0 :=
      riemannianVolume_sphere_eq_zero_of_completeSpace (I := 𝓘(ℝ, B)) x hr
    rw [← measure_sdiff_null hs, ← Metric.closedBall_sdiff_ball,
      sdiff_sdiff_eq_self Metric.ball_subset_closedBall]
  have hball_int : ∀ (x : M) {ε : ℝ}, 0 < ε →
      (∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂A₀) =
        A₀.real (Metric.ball x ε) / (π * ε ^ 2) := fun x ε _ ↦ by
    have hfun : (fun y : M ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) =
        (Metric.ball x ε).indicator (fun _ ↦ 1 / (π * ε ^ 2)) := by
      funext y; simp only [Set.indicator, Metric.mem_ball, dist_comm, hd_eq]
    rw [hfun, integral_indicator_const _ Metric.isOpen_ball.measurableSet, smul_eq_mul, mul_one_div]
  obtain ⟨C₀, hC₀⟩ := hball
  have hhalf : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      (1 / 2 : ℝ) ≤ A₀.real (Metric.ball x ε) / (π * ε ^ 2) ∧
        A₀.real (Metric.ball x ε) / (π * ε ^ 2) ≤ 3 / 2 := by
    have hsmall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), |C₀| * ε ^ 2 ≤ 1 / 2 := by
      have h0 : Tendsto (fun ε : ℝ ↦ |C₀| * ε ^ 2) (𝓝 (0 : ℝ)) (𝓝 (|C₀| * (0 : ℝ) ^ 2)) :=
        tendsto_const_nhds.mul ((continuous_pow 2).continuousAt.tendsto)
      rw [zero_pow (by norm_num), mul_zero] at h0
      exact (h0.mono_left nhdsWithin_le_nhds).eventually (Iic_mem_nhds (by norm_num))
    filter_upwards [hC₀, hsmall, self_mem_nhdsWithin] with ε hε hsm hεpos x
    have h1 := hε x
    rw [hball_int x hεpos, abs_le] at h1
    have hle : C₀ * ε ^ 2 ≤ 1 / 2 :=
      (mul_le_mul_of_nonneg_right (le_abs_self C₀) (sq_nonneg ε)).trans hsm
    constructor <;> linarith
  refine ⟨hclosed_eq_ball, hhalf, ?_⟩
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hhalf
  obtain ⟨δ, hδpos, hδ⟩ := hhalf
  intro x
  filter_upwards [Ioo_mem_nhdsGT (show 0 < δ / 3 by positivity)] with r hr
  have hrpos : 0 < r := hr.1; have h3rpos : 0 < 3 * r := by linarith
  have h1 := (hδ (by rw [Real.dist_eq, sub_zero, abs_of_pos hrpos]; linarith [hr.2]) hrpos x).1
  have h3 := (hδ (by rw [Real.dist_eq, sub_zero, abs_of_pos h3rpos]; linarith [hr.2]) h3rpos x).2
  have hreal : A₀.real (Metric.ball x (3 * r)) ≤ 27 * A₀.real (Metric.ball x r) := by
    have hlo : (1 / 2) * (π * r ^ 2) ≤ A₀.real (Metric.ball x r) :=
      (le_div_iff₀ (show 0 < π * r ^ 2 by positivity)).mp h1
    have hhi : A₀.real (Metric.ball x (3 * r)) ≤ (3 / 2) * (π * (3 * r) ^ 2) :=
      (div_le_iff₀ (show 0 < π * (3 * r) ^ 2 by positivity)).mp h3
    nlinarith [Real.pi_pos, sq_nonneg r]
  rw [hclosed_eq_ball x h3rpos, hclosed_eq_ball x hrpos,
    ← ENNReal.ofReal_toReal (measure_ne_top A₀ (Metric.ball x (3 * r))),
    ← ENNReal.ofReal_toReal (measure_ne_top A₀ (Metric.ball x r)),
    show ((27 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal 27 by norm_num,
    ← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 27)]
  exact ENNReal.ofReal_le_ofReal hreal

/-- Lebesgue differentiation of bounded Banach-valued maps against the ball kernel. -/
theorem ae_tendsto_ball_average {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (g : SmoothMetric B M)
    (hball : ∃ C₀ : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      |(∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M)) - 1| ≤
        C₀ * ε ^ 2)
    (f : M → E) (hf_meas : StronglyMeasurable f) (hf_bd : ∀ x : M, ‖f x‖ ≤ 1) :
    ∀ᵐ x ∂(area g : Measure M),
      Tendsto (fun ε : ℝ ↦
        ∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) • f y ∂(area g : Measure M))
        (𝓝[>] 0) (𝓝 (f x)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  have hd_eq : ∀ x y : M, gDist g x y = dist x y := gDist_eq_dist g
  let A₀ : Measure M := (area g : Measure M)
  obtain ⟨hclosed_eq_ball, hhalf, hdoub⟩ := area_doubling g hball
  let v : VitaliFamily A₀ := Vitali.vitaliFamily A₀ (27 : ℝ≥0) (fun x ↦ (hdoub x).frequently)
  obtain ⟨C₀, hC₀⟩ := hball
  filter_upwards [v.ae_tendsto_average (Integrable.of_bound hf_meas.aestronglyMeasurable 1
    (Eventually.of_forall hf_bd)).locallyIntegrable] with x hx
  have havg : Tendsto (fun ε : ℝ ↦ ⨍ y in Metric.closedBall x ε, f y ∂A₀) (𝓝[>] 0) (𝓝 (f x)) :=
    hx.comp ((v.tendsto_filterAt_iff).mpr ⟨by
      filter_upwards [self_mem_nhdsWithin, hdoub x] with ε hε hdb
      exact ⟨Metric.isClosed_closedBall,
        (Metric.nonempty_ball.mpr hε).mono Metric.ball_subset_interior_closedBall,
        ⟨ε, Subset.rfl, hdb⟩⟩,
      fun δ hδ ↦ Filter.Eventually.mono (Ioo_mem_nhdsGT hδ) fun ε hε ↦
        Metric.closedBall_subset_closedBall hε.2.le⟩)
  have hmass : Tendsto (fun ε : ℝ ↦ A₀.real (Metric.ball x ε) / (π * ε ^ 2)) (𝓝[>] 0) (𝓝 1) := by
    rw [Metric.tendsto_nhds]; intro δ hδ
    have hsm : ∀ᶠ ε in 𝓝[>] (0 : ℝ), |C₀| * ε ^ 2 < δ := by
      have h0 : Tendsto (fun ε : ℝ ↦ |C₀| * ε ^ 2) (𝓝 (0 : ℝ)) (𝓝 (|C₀| * (0 : ℝ) ^ 2)) :=
        tendsto_const_nhds.mul ((continuous_pow 2).continuousAt.tendsto)
      rw [zero_pow (by norm_num), mul_zero] at h0
      exact (h0.mono_left nhdsWithin_le_nhds).eventually (Iio_mem_nhds hδ)
    filter_upwards [hC₀, hsm, self_mem_nhdsWithin] with ε hε hsm _
    have hfun : (fun y : M ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) =
        (Metric.ball x ε).indicator (fun _ ↦ 1 / (π * ε ^ 2)) := funext fun y ↦ by
      simp only [Set.indicator, Metric.mem_ball, dist_comm, hd_eq]
    have hball_int : (∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂A₀) =
        A₀.real (Metric.ball x ε) / (π * ε ^ 2) := by
      rw [hfun, integral_indicator_const _ Metric.isOpen_ball.measurableSet,
        smul_eq_mul, mul_one_div]
    rw [Real.dist_eq, ← hball_int]
    exact (hε x).trans_lt ((mul_le_mul_of_nonneg_right (le_abs_self C₀) (sq_nonneg ε)).trans_lt hsm)
  have hsmul : Tendsto (fun ε : ℝ ↦
      (A₀.real (Metric.ball x ε) / (π * ε ^ 2)) • (⨍ y in Metric.closedBall x ε, f y ∂A₀))
      (𝓝[>] 0) (𝓝 (f x)) := by simpa only [one_smul] using hmass.smul havg
  refine hsmul.congr' ?_
  filter_upwards [self_mem_nhdsWithin, hhalf] with ε hεpos hεb
  have hεpos' : 0 < ε := hεpos
  have hpos_m : 0 < A₀.real (Metric.ball x ε) := by
    have hpi : 0 < π * ε ^ 2 := by positivity
    nlinarith [(le_div_iff₀ hpi).mp (hεb x).1]
  have hfun : (fun y : M ↦ (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) • f y) =
      (Metric.ball x ε).indicator (fun y ↦ (1 / (π * ε ^ 2)) • f y) := funext fun y ↦ by
    by_cases h : y ∈ Metric.ball x ε
    · have hd : gDist g x y < ε := by rwa [hd_eq, dist_comm]
      simp [Set.indicator_of_mem h, hd]
    · have hd : ¬ gDist g x y < ε := by rwa [hd_eq, dist_comm]
      simp [Set.indicator_of_notMem h, hd]
  rw [hfun, integral_indicator Metric.isOpen_ball.measurableSet, integral_smul]
  have hset_eq : (Metric.ball x ε : Set M) =ᵐ[A₀] Metric.closedBall x ε := by
    rw [MeasureTheory.ae_eq_set]
    exact ⟨by rw [sdiff_eq_empty.mpr Metric.ball_subset_closedBall, measure_empty], by
      rw [Metric.closedBall_sdiff_ball]
      exact riemannianVolume_sphere_eq_zero_of_completeSpace (I := 𝓘(ℝ, B)) x hεpos'⟩
  have hreal_eq : A₀.real (Metric.closedBall x ε) = A₀.real (Metric.ball x ε) := by
    rw [Measure.real, Measure.real, hclosed_eq_ball x hεpos']
  rw [setIntegral_congr_set hset_eq, setAverage_eq, hreal_eq, smul_smul]
  congr 1; field_simp [hpos_m.ne']

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Orthonormal frame coordinate norm equals `1` and determinant equals `√(1 - dot²)` on a fibre. -/
theorem frame_coords_unit_and_sine (g : SmoothMetric B M)
    {q : M} {e f : UnitSphere g}
    (heq : baseProjection g e = q) (hfq : baseProjection g f = q)
    (hdot_ef : sDot g e f = 0) {z : UnitSphere g} (hzq : baseProjection g z = q) :
    ‖(⟨sDot g z e, sDot g z f⟩ : ℂ)‖ = 1 ∧
      ∀ w : UnitSphere g, baseProjection g w = q →
        |((⟨sDot g z e, sDot g z f⟩ : ℂ) * star (⟨sDot g w e, sDot g w f⟩ : ℂ)).im| =
          √(1 - sDot g z w ^ 2) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hdim : finrank ℝ (TangentSpace 𝓘(ℝ, B) q) = 2 := Fact.out (p := finrank ℝ B = 2)
  have hnorm_cast : ∀ {u : UnitSphere g} (hu : baseProjection g u = q),
      ‖(hu ▸ u.val.snd : TangentSpace 𝓘(ℝ, B) q)‖ = 1 := by
    rintro ⟨⟨pu, su⟩, hsu⟩ hu
    change pu = q at hu; subst hu; exact hsu
  have hdot_cast : ∀ {u v : UnitSphere g} (hu : baseProjection g u = q)
      (hv : baseProjection g v = q),
      sDot g u v = @inner ℝ _ _ (hu ▸ u.val.snd : TangentSpace 𝓘(ℝ, B) q)
        (hv ▸ v.val.snd) := by
    intro u v hu hv
    unfold sDot
    have hp : u.val.proj = v.val.proj := hu.trans hv.symm
    rw [dite_eq_left hp]
    rcases u with ⟨⟨pu, su⟩, _⟩; rcases v with ⟨⟨pv, sv⟩, _⟩
    change pu = q at hu; change pv = q at hv; subst hu; subst hv; rfl
  let v : Fin 2 → TangentSpace 𝓘(ℝ, B) q := ![heq ▸ e.val.snd, hfq ▸ f.val.snd]
  have horth : Orthonormal ℝ v := by
    rw [orthonormal_iff_ite]
    intro i j
    fin_cases i <;> fin_cases j
    · change @inner ℝ _ _ (heq ▸ e.val.snd : TangentSpace 𝓘(ℝ, B) q) (heq ▸ e.val.snd) = 1
      rw [real_inner_self_eq_norm_sq, hnorm_cast heq]; norm_num
    · change @inner ℝ _ _ (heq ▸ e.val.snd : TangentSpace 𝓘(ℝ, B) q) (hfq ▸ f.val.snd) = 0
      rw [← hdot_cast heq hfq, hdot_ef]
    · change @inner ℝ _ _ (hfq ▸ f.val.snd : TangentSpace 𝓘(ℝ, B) q) (heq ▸ e.val.snd) = 0
      rw [real_inner_comm, ← hdot_cast heq hfq, hdot_ef]
    · change @inner ℝ _ _ (hfq ▸ f.val.snd : TangentSpace 𝓘(ℝ, B) q) (hfq ▸ f.val.snd) = 1
      rw [real_inner_self_eq_norm_sq, hnorm_cast hfq]; norm_num
  let ob : OrthonormalBasis (Fin 2) ℝ (TangentSpace 𝓘(ℝ, B) q) :=
    (basisOfOrthonormalOfCardEqFinrank horth (by simp [hdim])).toOrthonormalBasis
      (by simpa [coe_basisOfOrthonormalOfCardEqFinrank] using horth)
  have hunit : ∀ u : UnitSphere g, baseProjection g u = q →
      sDot g u e ^ 2 + sDot g u f ^ 2 = 1 := fun u huq ↦ by
    have hp := ob.sum_sq_inner_right (huq ▸ u.val.snd : TangentSpace 𝓘(ℝ, B) q)
    simp only [Fin.sum_univ_two, ob, Basis.coe_toOrthonormalBasis,
      coe_basisOfOrthonormalOfCardEqFinrank, v, Matrix.cons_val_zero, Matrix.cons_val_one,
      hnorm_cast huq, one_pow] at hp
    rw [hdot_cast huq heq, hdot_cast huq hfq]
    have h1 : @inner ℝ _ _ (heq ▸ e.val.snd : TangentSpace 𝓘(ℝ, B) q) (huq ▸ u.val.snd) =
        @inner ℝ _ _ (huq ▸ u.val.snd : TangentSpace 𝓘(ℝ, B) q) (heq ▸ e.val.snd) :=
      real_inner_comm _ _
    have h2 : @inner ℝ _ _ (hfq ▸ f.val.snd : TangentSpace 𝓘(ℝ, B) q) (huq ▸ u.val.snd) =
        @inner ℝ _ _ (huq ▸ u.val.snd : TangentSpace 𝓘(ℝ, B) q) (hfq ▸ f.val.snd) :=
      real_inner_comm _ _
    rw [h1, h2] at hp
    exact hp
  have hnorm_z : ‖(⟨sDot g z e, sDot g z f⟩ : ℂ)‖ = 1 := by
    rw [Complex.norm_def, Complex.normSq_apply, ← sq, ← sq, hunit z hzq, Real.sqrt_one]
  refine ⟨hnorm_z, fun w hwq ↦ ?_⟩
  have hnorm_w : ‖(⟨sDot g w e, sDot g w f⟩ : ℂ)‖ = 1 := by
    rw [Complex.norm_def, Complex.normSq_apply, ← sq, ← sq, hunit w hwq, Real.sqrt_one]
  have hre : ((⟨sDot g z e, sDot g z f⟩ : ℂ) * star (⟨sDot g w e, sDot g w f⟩ : ℂ)).re =
      sDot g z w := by
    have hp := ob.sum_inner_mul_inner (hzq ▸ z.val.snd : TangentSpace 𝓘(ℝ, B) q) (hwq ▸ w.val.snd)
    simp only [Fin.sum_univ_two, ob, Basis.coe_toOrthonormalBasis,
      coe_basisOfOrthonormalOfCardEqFinrank, v, Matrix.cons_val_zero, Matrix.cons_val_one,
      Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im] at hp ⊢
    rw [hdot_cast hzq hwq, hdot_cast hzq heq, hdot_cast hzq hfq, hdot_cast hwq heq,
      hdot_cast hwq hfq]
    have h1 : @inner ℝ _ _ (heq ▸ e.val.snd : TangentSpace 𝓘(ℝ, B) q) (hwq ▸ w.val.snd) =
        @inner ℝ _ _ (hwq ▸ w.val.snd : TangentSpace 𝓘(ℝ, B) q) (heq ▸ e.val.snd) :=
      real_inner_comm _ _
    have h2 : @inner ℝ _ _ (hfq ▸ f.val.snd : TangentSpace 𝓘(ℝ, B) q) (hwq ▸ w.val.snd) =
        @inner ℝ _ _ (hwq ▸ w.val.snd : TangentSpace 𝓘(ℝ, B) q) (hfq ▸ f.val.snd) :=
      real_inner_comm _ _
    rw [h1, h2] at hp
    linarith
  have hsq : ((⟨sDot g z e, sDot g z f⟩ : ℂ) * star (⟨sDot g w e, sDot g w f⟩ : ℂ)).re ^ 2 +
      ((⟨sDot g z e, sDot g z f⟩ : ℂ) * star (⟨sDot g w e, sDot g w f⟩ : ℂ)).im ^ 2 = 1 := by
    have hns := Complex.normSq_eq_norm_sq
      ((⟨sDot g z e, sDot g z f⟩ : ℂ) * star (⟨sDot g w e, sDot g w f⟩ : ℂ))
    rw [norm_mul, norm_star, hnorm_z, hnorm_w, mul_one, one_pow, Complex.normSq_apply,
      ← sq, ← sq] at hns
    exact hns
  rw [hre] at hsq
  rw [show 1 - sDot g z w ^ 2 =
      ((⟨sDot g z e, sDot g z f⟩ : ℂ) * star (⟨sDot g w e, sDot g w f⟩ : ℂ)).im ^ 2 by linarith,
    Real.sqrt_sq_eq_abs]

/-- Average the sine series against an arbitrary law with unit complex coordinates. -/
private theorem hasSum_angular_inner {X : Type*} [MeasurableSpace X]
    (ν : Measure X) [IsProbabilityMeasure ν] (ζ : X → ℂ)
    (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    (hfy : ∀ᵐ w ∂ν, ‖ζ w‖ = 1) {z : X} (h1 : ‖ζ z‖ = 1) :
    let c := fun m : ℕ ↦ ∫ w, (ζ w) ^ (2 * (m + 1)) ∂ν
    HasSum (fun m : ℕ ↦
      (4 / π) * ((ζ z) ^ (2 * (m + 1)) * star (c m)).re / (4 * (m + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ w, |(ζ z * star (ζ w)).im| ∂ν) := by
  intro c
  obtain ⟨_, b, hb_sum, hb_le⟩ := _root_.Grassmannian.Surfaces.sineSeries
  have him_le : ∀ w : X, |(ζ z * star (ζ w)).im| ≤ 1 := fun w ↦
    (Complex.abs_im_le_norm _).trans (by
      rw [norm_mul, norm_star]
      exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hζ_bd w) (hζ_bd z))
  have hdom : HasSum (fun m : ℕ ↦
      ∫ w, (4 / π) * ((ζ z) ^ (2 * (m + 1)) * star ((ζ w) ^ (2 * (m + 1)))).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1) ∂ν)
      (∫ w, (2 / π - |(ζ z * star (ζ w)).im|) ∂ν) := by
    refine hasSum_integral_of_dominated_convergence (fun m _ ↦ b m) (fun m ↦ ?_) (fun m ↦ ?_)
      (Eventually.of_forall fun _ ↦ hb_sum) (integrable_const _) ?_
    · exact ((Complex.continuous_re.comp (continuous_const.mul
        (continuous_star.comp (continuous_pow _)))).measurable.comp hζ_meas |>.const_mul _
        |>.div_const _).aestronglyMeasurable
    · filter_upwards [hfy] with w hwp
      exact sineSeries_majorant_bound b hb_le m ((Complex.abs_re_le_norm _).trans (by
        simp [norm_pow, h1, hwp]))
    · filter_upwards [hfy] with w hwp
      exact hasSum_unit_complex_im_sine h1 (hwp)
  have hrhs : ∫ w, (2 / π - |(ζ z * star (ζ w)).im|) ∂ν =
      2 / π - ∫ w, |(ζ z * star (ζ w)).im| ∂ν := by
    have hint : Integrable (fun w ↦ |(ζ z * star (ζ w)).im|) (ν) :=
      Integrable.of_bound
        ((continuous_abs.comp (Complex.continuous_im.comp (continuous_const.mul
          continuous_star))).measurable.comp hζ_meas).aestronglyMeasurable 1
        (Eventually.of_forall fun w ↦ by rw [Real.norm_eq_abs, abs_abs]; exact him_le w)
    rw [integral_sub (integrable_const _) hint, integral_const, smul_eq_mul]
    simp [Measure.real]
  rw [hrhs] at hdom
  refine hdom.congr_fun fun m ↦ ?_
  have hint_pow : Integrable (fun w ↦ (ζ w) ^ (2 * (m + 1))) (ν) :=
    Integrable.of_bound ((continuous_pow _).measurable.comp hζ_meas).aestronglyMeasurable 1
      (Eventually.of_forall fun w ↦ by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (hζ_bd w))
  rw [integral_div, integral_const_mul]
  congr 2
  have hre_int := (ContinuousLinearMap.integral_comp_comm Complex.reCLM
    ((integrable_star_complex hint_pow).const_mul ((ζ z) ^ (2 * (m + 1))))).symm
  simpa only [Complex.reCLM_apply, integral_const_mul, integral_conj, Complex.star_def, c] using
    hre_int

/-- The mixed series depends only on the laws of two unit complex coordinates. -/
theorem hasSum_angular_pair {X : Type*} [MeasurableSpace X]
    (μ ν : Measure X) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (ζ : X → ℂ) (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    (hfx : ∀ᵐ z ∂μ, ‖ζ z‖ = 1) (hfy : ∀ᵐ w ∂ν, ‖ζ w‖ = 1) :
    let c := fun (m : ℕ) (ρ : Measure X) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂ρ
    HasSum (fun m : ℕ ↦ (4 / π) * (c m μ * star (c m ν)).re / (4 * (m + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂ν ∂μ) := by
  intro c
  obtain ⟨_, b, hb_sum, hb_le⟩ := _root_.Grassmannian.Surfaces.sineSeries
  have hinner : ∀ᵐ z ∂μ, HasSum (fun m : ℕ ↦
      (4 / π) * ((ζ z) ^ (2 * (m + 1)) * star (c m ν)).re / (4 * (m + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ w, |(ζ z * star (ζ w)).im| ∂ν) := by
    exact hfx.mono fun z hz ↦ hasSum_angular_inner ν ζ hζ_meas hζ_bd hfy hz
  have houter : HasSum (fun m : ℕ ↦
      ∫ z, (4 / π) * ((ζ z) ^ (2 * (m + 1)) * star (c m ν)).re / (4 * (m + 1 : ℝ) ^ 2 - 1) ∂μ)
      (∫ z, (2 / π - ∫ w, |(ζ z * star (ζ w)).im| ∂ν) ∂μ) := by
    refine hasSum_integral_of_dominated_convergence (fun m _ ↦ b m) (fun m ↦ ?_) (fun m ↦ ?_)
      (Eventually.of_forall fun _ ↦ hb_sum) (integrable_const _) hinner
    · exact ((Complex.continuous_re.comp ((continuous_pow _).mul continuous_const)).measurable.comp
        hζ_meas |>.const_mul _ |>.div_const _).aestronglyMeasurable
    · refine Eventually.of_forall fun z ↦ sineSeries_majorant_bound b hb_le m
        ((Complex.abs_re_le_norm _).trans ?_)
      have hc_bd : ‖c m ν‖ ≤ 1 := (norm_integral_le_integral_norm _).trans
        ((integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ norm_nonneg _) (integrable_const 1)
          (Eventually.of_forall fun w ↦ by
            dsimp only; rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (hζ_bd w))).trans
          (by simp))
      rw [norm_mul, norm_pow, norm_star]
      exact mul_le_of_le_one (pow_nonneg (norm_nonneg _) _) (norm_nonneg _) hc_bd
        (pow_le_one₀ (norm_nonneg _) (hζ_bd z))
  have hrhs2 : ∫ z, (2 / π - ∫ w, |(ζ z * star (ζ w)).im| ∂ν) ∂μ =
      2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂ν ∂μ := by
    have hm_pair : Measurable (fun q : X × X ↦ |(ζ q.1 * star (ζ q.2)).im|) :=
      (continuous_abs.comp (Complex.continuous_im.comp (continuous_fst.mul
        (continuous_star.comp continuous_snd)))).measurable.comp
        ((hζ_meas.comp measurable_fst).prodMk (hζ_meas.comp measurable_snd))
    have hint_z : Integrable (fun z ↦ ∫ w, |(ζ z * star (ζ w)).im| ∂ν) (μ) :=
      Integrable.of_bound hm_pair.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable 1
        (Eventually.of_forall fun z ↦ by
          rw [Real.norm_of_nonneg (integral_nonneg fun _ ↦ abs_nonneg _)]
          exact (integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ abs_nonneg _)
            (integrable_const 1) (Eventually.of_forall fun w ↦ (Complex.abs_im_le_norm _).trans (by
              rw [norm_mul, norm_star]
              exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hζ_bd w) (hζ_bd z)))).trans
            (by simp))
    rw [integral_sub (integrable_const _) hint_z, integral_const, smul_eq_mul]; simp [Measure.real]
  rw [hrhs2] at houter
  refine houter.congr_fun fun m ↦ ?_
  have hint_pow : Integrable (fun z ↦ (ζ z) ^ (2 * (m + 1))) (μ) :=
    Integrable.of_bound ((continuous_pow _).measurable.comp hζ_meas).aestronglyMeasurable 1
      (Eventually.of_forall fun z ↦ by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (hζ_bd z))
  rw [integral_div, integral_const_mul]; congr 2
  simpa only [Complex.reCLM_apply, integral_mul_const, c] using
    (ContinuousLinearMap.integral_comp_comm Complex.reCLM (hint_pow.mul_const (star (c m ν)))).symm

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Inner fibre `HasSum` expansion over `κ y` for a fixed unit vector `z` over `x ∈ U`. -/
theorem hasSum_chart_fibre_inner (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (U : Set M) (e f : M → UnitSphere g)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0)
    (ζ : UnitSphere g → ℂ)
    (hζ_eq : ∀ z : UnitSphere g, baseProjection g z ∈ U →
      ζ z = ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩)
    (hζ_meas : Measurable ζ) (hζ_bd : ∀ z : UnitSphere g, ‖ζ z‖ ≤ 1)
    {y : M} (hyU : y ∈ U) (hfy : ∀ᵐ w ∂κ y, baseProjection g w = y)
    {z : UnitSphere g} (h1 : ‖ζ z‖ = 1) :
    let c := fun (m : ℕ) (q : M) ↦ ∫ w, (ζ w) ^ (2 * (m + 1)) ∂κ q
    HasSum (fun m : ℕ ↦
      (4 / π) * ((ζ z) ^ (2 * (m + 1)) * star (c m y)).re / (4 * (m + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ w, |(ζ z * star (ζ w)).im| ∂κ y) := by
  refine hasSum_angular_inner (κ y) ζ hζ_meas hζ_bd ?_ h1
  filter_upwards [hfy] with w hwp
  obtain ⟨heq, hfq, hdot_ef⟩ := hef y hyU
  rw [hζ_eq w (hwp ▸ hyU), hwp]
  exact (frame_coords_unit_and_sine g heq hfq hdot_ef hwp).1

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Fibrewise `HasSum` expansion for a single chart against `κ x` and `κ y`. -/
theorem hasSum_chart_fibre (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (U : Set M) (e f : M → UnitSphere g)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0)
    (ζ : UnitSphere g → ℂ)
    (hζ_eq : ∀ z : UnitSphere g, baseProjection g z ∈ U →
      ζ z = ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩)
    (hζ_meas : Measurable ζ) (hζ_bd : ∀ z : UnitSphere g, ‖ζ z‖ ≤ 1)
    {x y : M} (hxU : x ∈ U) (hyU : y ∈ U)
    (hfx : ∀ᵐ z ∂κ x, baseProjection g z = x) (hfy : ∀ᵐ w ∂κ y, baseProjection g w = y) :
    let c := fun (m : ℕ) (q : M) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ q
    HasSum (fun m : ℕ ↦ (4 / π) * (c m x * star (c m y)).re / (4 * (m + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x) := by
  have hunit {q : M} (hq : q ∈ U) (h : ∀ᵐ z ∂κ q, baseProjection g z = q) :
      ∀ᵐ z ∂κ q, ‖ζ z‖ = 1 := by
    filter_upwards [h] with z hz
    obtain ⟨heq, hfq, hdot_ef⟩ := hef q hq
    rw [hζ_eq z (hz ▸ hq), hz]
    exact (frame_coords_unit_and_sine g heq hfq hdot_ef hz).1
  exact hasSum_angular_pair (κ x) (κ y) ζ hζ_meas hζ_bd (hunit hxU hfx) (hunit hyU hfy)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Continuity of `w ↦ sDot g w (e (p w))` on the open cylinder `p⁻¹' U`. -/
theorem continuousAt_sDot_section (g : SmoothMetric B M)
    (U : Set M) (hU : IsOpen U) (e : M → UnitSphere g)
    (he_sm : ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e x).val) U)
    (he_proj : ∀ x ∈ U, baseProjection g (e x) = x)
    {z : UnitSphere g} (hz : baseProjection g z ∈ U) :
    ContinuousAt (fun w : UnitSphere g ↦ sDot g w (e (baseProjection g w))) z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  have hopen : IsOpen (baseProjection g ⁻¹' U) := hU.preimage (baseProjection g).continuous
  have hpe : ContinuousAt (fun w : UnitSphere g ↦ (e (baseProjection g w)).val) z :=
    (he_sm.continuousOn.continuousAt (hU.mem_nhds hz)).comp
      (baseProjection g).continuous.continuousAt
  have hinner := ContinuousAt.inner_bundle (x := z) (v := fun w : UnitSphere g ↦ w.val.snd)
    (w := fun w : UnitSphere g ↦
      if h : baseProjection g (e (baseProjection g w)) = w.val.proj then
        h ▸ (e (baseProjection g w)).val.snd else 0)
    continuous_subtypeVal.continuousAt ?_
  · refine hinner.congr ?_; filter_upwards [hopen.mem_nhds hz] with w hw
    have haux : ∀ (u : UnitSphere g) (hu : u.val.proj = w.val.proj),
        @inner ℝ _ _ w.val.snd
          (if h : u.val.proj = w.val.proj then h ▸ u.val.snd else 0) = sDot g w u := by
      rintro ⟨⟨pu, su⟩, _⟩ hu
      change pu = w.val.proj at hu; subst hu; unfold sDot; simp only [↓reduceDIte]; rfl
    exact haux (e (baseProjection g w)) (he_proj _ hw)
  · refine hpe.congr ?_; filter_upwards [hopen.mem_nhds hz] with w hw
    have haux : ∀ (u : UnitSphere g) (hu : u.val.proj = w.val.proj),
        u.val = TotalSpace.mk' B w.val.proj
          (if h : u.val.proj = w.val.proj then h ▸ u.val.snd else 0) := by
      rintro ⟨⟨pu, su⟩, _⟩ hu; change pu = w.val.proj at hu; subst hu; simp
    exact haux (e (baseProjection g w)) (he_proj _ hw)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Borel measurability and unit bound of the masked local frame coordinate `ζ`. -/
theorem measurable_masked_frame_coord (g : SmoothMetric B M)
    (U : Set M) (hU : IsOpen U) (e f : M → UnitSphere g)
    (he_sm : ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e x).val) U)
    (hf_sm : ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (f x).val) U)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0) :
    let ζ : UnitSphere g → ℂ := fun z ↦
      if baseProjection g z ∈ U then
        ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩
      else 0
    Measurable ζ ∧ ∀ z : UnitSphere g, ‖ζ z‖ ≤ 1 := by
  intro ζ
  have hopen : IsOpen (baseProjection g ⁻¹' U) := hU.preimage (baseProjection g).continuous
  have hcont_on : ContinuousOn ζ (baseProjection g ⁻¹' U) := by
    intro z hz
    have hdot_e := continuousAt_sDot_section g U hU e he_sm (fun x hx ↦ (hef x hx).1) hz
    have hdot_f := continuousAt_sDot_section g U hU f hf_sm (fun x hx ↦ (hef x hx).2.1) hz
    have hcont_at : ContinuousAt
        (fun w : UnitSphere g ↦ (⟨sDot g w (e (baseProjection g w)),
          sDot g w (f (baseProjection g w))⟩ : ℂ)) z := by
      have h1 : ContinuousAt (fun w : UnitSphere g ↦
          ((sDot g w (e (baseProjection g w)) : ℝ) : ℂ) +
            ((sDot g w (f (baseProjection g w)) : ℝ) : ℂ) * Complex.I) z :=
        (Complex.continuous_ofReal.continuousAt.comp hdot_e).add
          ((Complex.continuous_ofReal.continuousAt.comp hdot_f).mul continuousAt_const)
      refine h1.congr (Eventually.of_forall fun w ↦ ?_)
      apply Complex.ext <;> simp
    refine (hcont_at.congr ?_).continuousWithinAt
    filter_upwards [hopen.mem_nhds hz] with w hw
    have hw' : baseProjection g w ∈ U := hw
    change (⟨sDot g w (e (baseProjection g w)), sDot g w (f (baseProjection g w))⟩ : ℂ) = ζ w
    dsimp only [ζ]
    rw [ite_eq_left hw']
  refine ⟨?_, fun z ↦ ?_⟩
  · refine measurable_of_isOpen fun V hV ↦ ?_
    have hpre : ζ ⁻¹' V = (baseProjection g ⁻¹' U ∩ ζ ⁻¹' V) ∪
        ((baseProjection g ⁻¹' U)ᶜ ∩ ζ ⁻¹' V) := by
      ext z; by_cases h : z ∈ baseProjection g ⁻¹' U <;> simp [h]
    rw [hpre]
    refine (hcont_on.isOpen_inter_preimage hopen hV).measurableSet.union ?_
    by_cases h0 : (0 : ℂ) ∈ V
    · have heq : (baseProjection g ⁻¹' U)ᶜ ∩ ζ ⁻¹' V = (baseProjection g ⁻¹' U)ᶜ := by
        ext z; simp only [mem_inter_iff, mem_compl_iff, mem_preimage, ζ, and_iff_left_iff_imp]
        intro hz; simp [hz, h0]
      rw [heq]; exact hopen.measurableSet.compl
    · have heq : (baseProjection g ⁻¹' U)ᶜ ∩ ζ ⁻¹' V = ∅ := by
        ext z; simp only [mem_inter_iff, mem_compl_iff, mem_preimage, ζ, mem_empty_iff_false,
          iff_false, not_and]
        intro hz; simp [hz, h0]
      rw [heq]; exact MeasurableSet.empty
  · by_cases hz : baseProjection g z ∈ U
    · simp only [ζ, hz, ↓reduceIte]
      obtain ⟨he, hf, hdot_ef⟩ := hef _ hz
      rw [(frame_coords_unit_and_sine g he hf hdot_ef rfl).1]
    · simp [ζ, hz]

/-- Joint measurability of the `ε`-ball kernel on `M × M`. -/
theorem measurable_ball_kernel (g : SmoothMetric B M) (ε : ℝ) :
    Measurable (fun q : M × M ↦ if gDist g q.1 q.2 < ε then 1 / (π * ε ^ 2) else 0) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
  have hcont : Continuous (fun q : M × M ↦ gDist g q.1 q.2) := by
    simpa only [gDist_eq_dist g] using continuous_dist
  exact Measurable.ite (measurableSet_lt hcont.measurable measurable_const)
    measurable_const measurable_const

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [BorelSpace M] [ConnectedSpace M] in
/-- Even Fourier coefficients of a Markov kernel against a unit-bounded coordinate have norm ≤ 1. -/
lemma norm_fourier_coeff_le_one {g : SmoothMetric B M} (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] {ζ : UnitSphere g → ℂ} (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1) (m : ℕ) (x : M) :
    ‖∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ x‖ ≤ 1 :=
  (norm_integral_le_integral_norm _).trans ((integral_mono_of_nonneg
    (Eventually.of_forall fun _ ↦ norm_nonneg _) (integrable_const 1)
    (Eventually.of_forall fun z ↦ by
      dsimp only; rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (hζ_bd z))).trans (by simp))

/-- Imaginary part of `ζ z * star (ζ w)` has absolute value at most one when `‖ζ‖ ≤ 1`. -/
lemma abs_im_mul_star_le_one {α : Type*} {ζ : α → ℂ} (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    (z w : α) : |(ζ z * star (ζ w)).im| ≤ 1 :=
  (Complex.abs_im_le_norm _).trans (by
    rw [norm_mul, norm_star]
    exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hζ_bd w) (hζ_bd z))

/-- Joint measurability of the local frame sine kernel `|(ζ z * star (ζ w)).im|`. -/
lemma measurable_angKer {α : Type*} [MeasurableSpace α] {ζ : α → ℂ}
    (hζ_meas : Measurable ζ) :
    Measurable (fun q : α × α ↦ |(ζ q.1 * star (ζ q.2)).im|) :=
  (continuous_abs.comp (Complex.continuous_im.comp (continuous_fst.mul
    (continuous_star.comp continuous_snd)))).measurable.comp
    ((hζ_meas.comp measurable_fst).prodMk (hζ_meas.comp measurable_snd))

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [BorelSpace M] [ConnectedSpace M] in
/-- Single-fibre integral of the local frame sine kernel is at most one. -/
lemma integral_angKer_le_one {g : SmoothMetric B M} (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] {ζ : UnitSphere g → ℂ} (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1) (z : UnitSphere g) (y : M) :
    ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ≤ 1 :=
  (integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ abs_nonneg _) (integrable_const 1)
    (Eventually.of_forall fun w ↦ abs_im_mul_star_le_one hζ_bd z w)).trans (by simp)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [BorelSpace M] [ConnectedSpace M] in
/-- Double-fibre integral of the local frame sine kernel is at most one. -/
lemma integral2_angKer_le_one {g : SmoothMetric B M} (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] {ζ : UnitSphere g → ℂ} (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1) (x y : M) :
    ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x ≤ 1 :=
  (integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ integral_nonneg fun _ ↦ abs_nonneg _)
    (integrable_const 1)
    (Eventually.of_forall fun z ↦ integral_angKer_le_one κ hζ_bd z y)).trans (by simp)

end Helpers

end Grassmannian.Surfaces.Angular
