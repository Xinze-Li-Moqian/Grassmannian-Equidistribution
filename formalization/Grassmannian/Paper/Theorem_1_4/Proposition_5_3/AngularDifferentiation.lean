module

public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GaussBonnet.Euler
public import Mathlib.Probability.Kernel.Defs
import Grassmannian.Paper.Theorem_1_4.Proposition_5_3.AngularFrameError
import Grassmannian.MeasureTheory.Probability.BallDifferentiation
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Probability.Kernel.Composition.MapComap
import Mathlib.Probability.Kernel.MeasurableIntegral

/-! # Angular differentiation for arbitrary conditional fibre laws

Proof of `GE-S4-diff` (`Grassmannian.Surfaces.angularDifferentiation`).
A single Banach-valued application of Lebesgue differentiation per chart gives
simultaneous convergence for every first direction in the closed unit disk.
-/

public noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology Real Module Bundle TauCeti TauCeti.Manifold
open Grassmannian.Surfaces.Angular
open scoped Manifold ContDiff ENNReal NNReal Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

section Helpers

open Classical

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M]

/-- Inner disintegration step over `w ∂ν` for a single chart's `ε`-regularized integral. -/
private theorem chart_eps_disintegrate_inner (g : SmoothMetric B M)
    (ν : Measure (UnitSphere g)) (κ : Kernel M (UnitSphere g)) [IsMarkovKernel κ]
    (hd : (area g : Measure M).bind κ = ν)
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (φ : M → ℝ) (hφ_nn : ∀ x, 0 ≤ φ x) (hφ_le : ∀ x, φ x ≤ 1)
    (ζ : UnitSphere g → ℂ) (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    (ε : ℝ) (hεpos : 0 < ε) (z : UnitSphere g) :
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    (∫ w, ball (baseProjection g z) (baseProjection g w) * φ (baseProjection g z) *
      |(ζ z * star (ζ w)).im| ∂ν) =
    ∫ y, ball (baseProjection g z) y * φ (baseProjection g z) *
      (∫ w, |(ζ z * star (ζ w)).im| ∂κ y) ∂(area g : Measure M) := by
  let A₀ : Measure M := (area g : Measure M); intro ball
  have hinv_nn : 0 ≤ 1 / (π * ε ^ 2) := by positivity
  have hball_le : ∀ x y : M, ball x y ≤ 1 / (π * ε ^ 2) := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact le_rfl; exact hinv_nn]
  have hball_nn : ∀ x y : M, 0 ≤ ball x y := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact hinv_nn; exact le_rfl]
  have hfw_m : Measurable (fun w : UnitSphere g ↦
      ball (baseProjection g z) (baseProjection g w) * φ (baseProjection g z) *
        |(ζ z * star (ζ w)).im|) :=
    (((measurable_ball_kernel g ε).comp
      (measurable_const.prodMk (baseProjection g).continuous.measurable)).mul measurable_const).mul
      ((measurable_angKer hζ_meas).comp (measurable_const.prodMk measurable_id))
  rw [← hd, integral_bind_nonneg κ hfw_m
    (fun w ↦ mul_nonneg (mul_nonneg (hball_nn _ _) (hφ_nn _)) (abs_nonneg _))
    (fun w ↦ mul3_le_of_le_one (hball_nn _ _) (hφ_nn _) (abs_nonneg _) (hφ_le _)
      (abs_im_mul_star_le_one hζ_bd z w) (hball_le _ _))]
  refine integral_congr_ae ?_; filter_upwards [hf] with y hfy
  rw [integral_congr_ae (hfy.mono fun w hw ↦ by rw [hw]), integral_const_mul]

/-- Keep the first angular coordinate as a free variable in the closed unit disk.
Differentiation in the sup norm allows this coordinate to depend on the base point. -/
private theorem chart_term_tendsto (g : SmoothMetric B M)
    (ν : Measure (UnitSphere g)) [IsFiniteMeasure ν] (κ : Kernel M (UnitSphere g)) [IsMarkovKernel κ]
    (hd : (area g : Measure M).bind κ = ν)
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (hmarg : ν.map (baseProjection g) = (area g : Measure M))
    (hball : ∃ C₀ : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      |(∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M)) - 1| ≤
        C₀ * ε ^ 2)
    (U : Set M) (hU : IsOpen U) (φ : M → ℝ) (hφ_cont : Continuous φ)
    (hφ_nn : ∀ x, 0 ≤ φ x) (hφ_le : ∀ x, φ x ≤ 1)
    (e f : M → UnitSphere g)
    (he_sm : ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e x).val) U)
    (hf_sm : ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (f x).val) U)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0) :
    let ζ : UnitSphere g → ℂ := fun z ↦
      if baseProjection g z ∈ U then
        ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩
      else 0
    let ball : ℝ → M → M → ℝ := fun ε x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    Tendsto (fun ε : ℝ ↦
      ∫ z, ∫ w, ball ε (baseProjection g z) (baseProjection g w) *
        φ (baseProjection g z) * |(ζ z * star (ζ w)).im| ∂ν ∂ν)
      (𝓝[>] 0)
      (𝓝 (∫ x, φ x * (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x) ∂(area g : Measure M))) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
  have hd_eq : ∀ x y : M, gDist g x y = dist x y := gDist_eq_dist g
  let A₀ : Measure M := (area g : Measure M)
  intro ζ ball
  obtain ⟨hζ_meas, hζ_bd⟩ := measurable_masked_frame_coord g U hU e f he_sm hf_sm hef
  obtain ⟨_, hhalf, _⟩ := area_doubling g hball
  have hball_int_le : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M, ∫ y, ball ε x y ∂A₀ ≤ 2 := by
    filter_upwards [hhalf, self_mem_nhdsWithin] with ε hε _ x
    have hfun : (fun y : M ↦ ball ε x y) =
        (Metric.ball x ε).indicator (fun _ ↦ 1 / (π * ε ^ 2)) := by
      funext y; simp only [ball, Set.indicator, Metric.mem_ball, dist_comm, hd_eq]
    rw [hfun, integral_indicator_const _ Metric.isOpen_ball.measurableSet, smul_eq_mul, mul_one_div]
    linarith [(hε x).2]
  let D := Metric.closedBall (0 : ℂ) 1
  let J : C(ℂ, C(D, ℝ)) := ContinuousMap.curry
    ⟨fun q : ℂ × D ↦ |(q.2.val * star q.1).im|, by fun_prop⟩
  let F (x : M) := ∫ w, J (ζ w) ∂κ x
  have hJ : StronglyMeasurable (fun w ↦ J (ζ w)) :=
    J.continuous.comp_stronglyMeasurable hζ_meas.stronglyMeasurable
  have hJb (w : UnitSphere g) : ‖J (ζ w)‖ ≤ 1 := by
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun v ↦ ?_
    change ‖|(v.val * star (ζ w)).im|‖ ≤ 1
    rw [Real.norm_eq_abs, abs_abs]
    refine (Complex.abs_im_le_norm _).trans ?_
    rw [norm_mul, norm_star]
    exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hζ_bd w)
      (by simpa only [D, Metric.mem_closedBall, dist_zero_right] using v.property)
  have hF : StronglyMeasurable F := hJ.integral_kernel
  have hFb (x : M) : ‖F x‖ ≤ 1 := by
    simpa only [probReal_univ, mul_one] using norm_integral_le_of_norm_le_const (μ := κ x)
      (Eventually.of_forall hJb)
  let v (z : UnitSphere g) : D := ⟨ζ z, by simpa [D] using hζ_bd z⟩
  have heval (y : M) (z : UnitSphere g) :
      F y (v z) = ∫ w, |(ζ z * star (ζ w)).im| ∂κ y :=
    ContinuousMap.integral_apply
      (Integrable.of_bound hJ.aestronglyMeasurable 1 (Eventually.of_forall hJb)) _
  let p := baseProjection g
  have hp := p.continuous.measurable
  have hv : Measurable v := hζ_meas.subtype_mk
  have hm : StronglyMeasurable (fun q : UnitSphere g × M ↦ F q.2 (v q.1)) :=
    continuous_eval.comp_stronglyMeasurable
      ((hF.comp_measurable measurable_snd).prodMk
        (hv.stronglyMeasurable.comp_measurable measurable_fst))
  have hpos (y : M) (z : UnitSphere g) : 0 ≤ F y (v z) := by
    rw [heval]; exact integral_nonneg fun _ ↦ abs_nonneg _
  have hle (y : M) (z : UnitSphere g) : F y (v z) ≤ 1 :=
    (le_abs_self _).trans (((F y).norm_coe_le_norm _).trans (hFb y))
  have hlim : (∫ z, φ (p z) * F (p z) (v z) ∂ν) =
      ∫ x, φ x * (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x) ∂A₀ := by
    rw [← hd, integral_bind_nonneg κ (f := fun z ↦ φ (p z) * F (p z) (v z))
      ((hφ_cont.measurable.comp hp).mul (hm.measurable.comp (measurable_id.prodMk hp)))
      (fun z ↦ mul_nonneg (hφ_nn _) (hpos _ _))
      (fun z ↦ mul_le_of_le_one (hφ_nn _) (hpos _ _) (hle _ _) (hφ_le _))]
    refine integral_congr_ae ?_
    filter_upwards [hf] with x hx
    rw [← integral_const_mul]
    exact integral_congr_ae (hx.mono fun z hz ↦ by dsimp only [p]; rw [hz, heval])
  have hball_int (ε : ℝ) (x : M) : Integrable (ball ε x) A₀ :=
    Integrable.of_bound ((measurable_ball_kernel g ε).comp
      (measurable_const.prodMk measurable_id)).aestronglyMeasurable (1 / (π * ε ^ 2))
      (Eventually.of_forall fun y ↦ by
        change ‖ball ε x y‖ ≤ _
        dsimp only [ball]; split_ifs <;> simp [Real.norm_eq_abs]; positivity)
  rw [← hlim]
  refine Tendsto.congr' ?_ (tendsto_integral_filter_of_dominated_convergence
    (F := fun ε z ↦ ∫ y, ball ε (p z) y * φ (p z) * F y (v z) ∂A₀) (fun _ ↦ (2 : ℝ))
    ?_ ?_ (integrable_const 2) ?_)
  · filter_upwards [self_mem_nhdsWithin] with ε hε
    refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
    simp_rw [heval]
    exact (chart_eps_disintegrate_inner g ν κ hd hf φ hφ_nn hφ_le ζ hζ_meas hζ_bd ε hε z).symm
  · exact Eventually.of_forall fun ε ↦
      (((((measurable_ball_kernel g ε).comp ((hp.comp measurable_fst).prodMk measurable_snd)).mul
        (hφ_cont.measurable.comp (hp.comp measurable_fst))).stronglyMeasurable.mul
        hm).integral_prod_right').aestronglyMeasurable
  · filter_upwards [hball_int_le] with ε hε
    refine Eventually.of_forall fun z ↦ ?_
    have hb (y : M) : 0 ≤ ball ε (p z) y := by dsimp only [ball]; split_ifs <;> positivity
    rw [Real.norm_of_nonneg (integral_nonneg fun y ↦ mul_nonneg
      (mul_nonneg (hb y) (hφ_nn _)) (hpos _ _))]
    exact (integral_mono_of_nonneg (Eventually.of_forall fun y ↦ mul_nonneg
      (mul_nonneg (hb y) (hφ_nn _)) (hpos _ _)) (hball_int ε (p z))
      (Eventually.of_forall fun y ↦ mul3_le_of_le_one (hb y) (hφ_nn _) (hpos _ _)
        (hφ_le _) (hle _ _) le_rfl)).trans (hε _)
  · have ht := ae_tendsto_ball_average g hball F hF hFb
    rw [← hmarg] at ht
    filter_upwards [ae_of_ae_map hp.aemeasurable ht] with z hz
    rw [hmarg] at hz
    have hev := ((ContinuousMap.evalCLM ℝ (v z) (M := ℝ)).continuous.tendsto (F (p z))).comp hz
    refine (tendsto_const_nhds.mul hev).congr' (Eventually.of_forall fun ε ↦ ?_)
    have hi : Integrable (fun y ↦ ball ε (p z) y • F y) A₀ := by
      refine (hball_int ε (p z)).mono'
        (((hball_int ε (p z)).aestronglyMeasurable.smul hF.aestronglyMeasurable)) ?_
      refine Eventually.of_forall fun y ↦ ?_
      rw [norm_smul]
      exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hFb y)
        (by dsimp only [ball]; split_ifs <;> simp [Real.norm_eq_abs])
    change φ (p z) * (∫ y, ball ε (p z) y • F y ∂A₀) (v z) = _
    rw [ContinuousMap.integral_apply hi, ← integral_const_mul]
    exact integral_congr_ae (Eventually.of_forall fun y ↦ by
      change φ (p z) * (ball ε (p z) y * F y (v z)) = _
      rw [← mul_assoc, mul_comm (φ _)])

omit [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
/-- Partition of unity reassembly of the limit chart angular energies into `energy κ`. -/
private theorem sum_chart_limit_eq_energy (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (hfib : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    {n : ℕ} (U : Fin n → Set M) (φ : Fin n → M → ℝ) (e f : Fin n → M → UnitSphere g)
    (hsum_φ : ∀ x : M, ∑ i : Fin n, φ i x = 1)
    (hchart : ∀ i : Fin n, IsOpen (U i) ∧ ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, ℝ) ∞ (φ i) ∧
      (∀ x : M, 0 ≤ φ i x) ∧ tsupport (φ i) ⊆ U i ∧
      ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e i x).val) (U i) ∧
      ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (f i x).val) (U i) ∧
      ∀ x ∈ U i, baseProjection g (e i x) = x ∧ baseProjection g (f i x) = x ∧
        sDot g (e i x) (f i x) = 0) :
    let ζ : Fin n → UnitSphere g → ℂ := fun i z ↦
      if baseProjection g z ∈ U i then
        ⟨sDot g z (e i (baseProjection g z)), sDot g z (f i (baseProjection g z))⟩
      else 0
    (∑ i : Fin n, ∫ x, φ i x * (∫ z, ∫ w, |(ζ i z * star (ζ i w)).im| ∂κ x ∂κ x)
      ∂(area g : Measure M)) =
      ∫ x, ∫ z, ∫ w, √(1 - sDot g z w ^ 2) ∂κ x ∂κ x ∂(area g : Measure M) := by
  intro ζ
  have hφ_le : ∀ (i : Fin n) (x : M), φ i x ≤ 1 := fun i x ↦ by
    have hle := Finset.single_le_sum (fun j _ ↦ (hchart j).2.2.1 x) (Finset.mem_univ i)
    rwa [hsum_φ x] at hle
  have hint_i : ∀ i ∈ (Finset.univ : Finset (Fin n)), Integrable (fun x : M ↦ φ i x *
      (∫ z, ∫ w, |(ζ i z * star (ζ i w)).im| ∂κ x ∂κ x)) (area g : Measure M) := fun i _ ↦ by
    obtain ⟨hUi, hφi_sm, hφi_nn, _, hei_sm, hfi_sm, hefi⟩ := hchart i
    obtain ⟨hζ_m, hζ_b⟩ := measurable_masked_frame_coord g (U i) hUi (e i) (f i) hei_sm hfi_sm hefi
    have hm_in : StronglyMeasurable (fun x : M ↦ ∫ z, ∫ w, |(ζ i z * star (ζ i w)).im| ∂κ x ∂κ x) :=
      StronglyMeasurable.integral_kernel_prod_right
        (StronglyMeasurable.integral_kernel_prod_right' (κ := κ.comap Prod.fst measurable_fst)
          ((measurable_angKer hζ_m).stronglyMeasurable.comp_measurable
            (measurable_fst.snd.prodMk measurable_snd)))
    exact Integrable.of_bound
      (hφi_sm.continuous.stronglyMeasurable.mul hm_in).aestronglyMeasurable 1
      (Eventually.of_forall fun x ↦ by
        have h0 : 0 ≤ ∫ z, ∫ w, |(ζ i z * star (ζ i w)).im| ∂κ x ∂κ x :=
          integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ abs_nonneg _
        rw [Real.norm_of_nonneg (mul_nonneg (hφi_nn x) h0)]
        exact mul_le_of_le_one (hφi_nn x) h0 (integral2_angKer_le_one κ hζ_b x x) (hφ_le i x))
  rw [← integral_finset_sum_aux Finset.univ hint_i]
  refine integral_congr_ae ?_; filter_upwards [hfib] with x hfx
  have hterm_x : ∀ i : Fin n, φ i x * (∫ z, ∫ w, |(ζ i z * star (ζ i w)).im| ∂κ x ∂κ x) =
      φ i x * (∫ z, ∫ w, √(1 - sDot g z w ^ 2) ∂κ x ∂κ x) := fun i ↦ by
    by_cases hφ0 : φ i x = 0
    · simp [hφ0]
    · congr 1
      have hxU : x ∈ U i := (hchart i).2.2.2.1 (subset_tsupport (φ i) hφ0)
      obtain ⟨he, hf_i, hdot_i⟩ := (hchart i).2.2.2.2.2.2 x hxU
      refine integral_congr_ae ?_; filter_upwards [hfx] with z hzp
      refine integral_congr_ae ?_; filter_upwards [hfx] with w hwp
      simp only [ζ, hzp, hwp, hxU, ↓reduceIte]
      exact (frame_coords_unit_and_sine g he hf_i hdot_i hzp).2 w hwp
  simp_rw [hterm_x, ← Finset.sum_mul, hsum_φ x, one_mul]

/-- Splitting the `ε`-integral of the frame sum `F` into the finite sum of chart `ε`-integrals. -/
private theorem sum_chart_eps_eq_F (g : SmoothMetric B M) (ν : Measure (UnitSphere g))
    [IsFiniteMeasure ν] {n : ℕ} (U : Fin n → Set M) (φ : Fin n → M → ℝ)
    (e f : Fin n → M → UnitSphere g) {r ε : ℝ} (hεpos : 0 < ε) (hεr : ε < r)
    (hsum_φ : ∀ x : M, ∑ i : Fin n, φ i x = 1)
    (hchart : ∀ i : Fin n, IsOpen (U i) ∧ ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, ℝ) ∞ (φ i) ∧
      (∀ x : M, 0 ≤ φ i x) ∧ tsupport (φ i) ⊆ U i ∧
      ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e i x).val) (U i) ∧
      ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (f i x).val) (U i) ∧
      (∀ x ∈ U i, baseProjection g (e i x) = x ∧ baseProjection g (f i x) = x ∧
        sDot g (e i x) (f i x) = 0) ∧
      ∀ x y : M, x ∈ tsupport (φ i) → gDist g x y < r → y ∈ U i) :
    let ζ : Fin n → UnitSphere g → ℂ := fun i z ↦
      if baseProjection g z ∈ U i then
        ⟨sDot g z (e i (baseProjection g z)), sDot g z (f i (baseProjection g z))⟩
      else 0
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    (∑ i : Fin n, ∫ z, ∫ w, ball (baseProjection g z) (baseProjection g w) *
      φ i (baseProjection g z) * |(ζ i z * star (ζ i w)).im| ∂ν ∂ν) =
    ∫ z, ∫ w, ball (baseProjection g z) (baseProjection g w) *
      (∑ i : Fin n, φ i (baseProjection g z) *
        |sDot g z (e i (baseProjection g z)) * sDot g w (f i (baseProjection g w)) -
          sDot g z (f i (baseProjection g z)) * sDot g w (e i (baseProjection g w))|) ∂ν ∂ν := by
  intro ζ ball
  have hinv_nn : 0 ≤ 1 / (π * ε ^ 2) := by positivity
  have hφ_le : ∀ (i : Fin n) (x : M), φ i x ≤ 1 := fun i x ↦ by
    have hle := Finset.single_le_sum (fun j _ ↦ (hchart j).2.2.1 x) (Finset.mem_univ i)
    rwa [hsum_φ x] at hle
  have hball_m : Measurable (Function.uncurry ball) := measurable_ball_kernel g ε
  have hbn : ∀ x y, 0 ≤ ball x y := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact hinv_nn; exact le_rfl]
  have hbl : ∀ x y, ball x y ≤ 1 / (π * ε ^ 2) := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact le_rfl; exact hinv_nn]
  have hpt_eq : ∀ z w : UnitSphere g,
      ball (baseProjection g z) (baseProjection g w) *
        (∑ i : Fin n, φ i (baseProjection g z) *
          |sDot g z (e i (baseProjection g z)) * sDot g w (f i (baseProjection g w)) -
            sDot g z (f i (baseProjection g z)) * sDot g w (e i (baseProjection g w))|) =
      ∑ i : Fin n, ball (baseProjection g z) (baseProjection g w) *
        φ i (baseProjection g z) * |(ζ i z * star (ζ i w)).im| := fun z w ↦ by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ ↦ ?_
    by_cases hzero : ball (baseProjection g z) (baseProjection g w) * φ i (baseProjection g z) = 0
    · rw [← mul_assoc, hzero, zero_mul, zero_mul]
    · have hdist_lt : gDist g (baseProjection g z) (baseProjection g w) < ε := by
        by_contra hge; exact left_ne_zero_of_mul hzero (by simp [ball, hge])
      have hz_supp : baseProjection g z ∈ tsupport (φ i) :=
        subset_tsupport (φ i) (right_ne_zero_of_mul hzero)
      have hzU : baseProjection g z ∈ U i := (hchart i).2.2.2.1 hz_supp
      have hwU : baseProjection g w ∈ U i :=
        (hchart i).2.2.2.2.2.2.2 _ _ hz_supp (hdist_lt.trans hεr)
      rw [← mul_assoc]; congr 1
      simp only [ζ, hzU, hwU, ↓reduceIte, Complex.mul_im, Complex.star_def,
        Complex.conj_re, Complex.conj_im]
      rw [← abs_neg]; congr 1; ring
  simp_rw [hpt_eq]
  have hint_w : ∀ (i : Fin n) (z : UnitSphere g), Integrable (fun w ↦
      ball (baseProjection g z) (baseProjection g w) * φ i (baseProjection g z) *
        |(ζ i z * star (ζ i w)).im|) ν := fun i z ↦ by
    obtain ⟨hUi, _, hφi_nn, _, hei_sm, hfi_sm, hefi, _⟩ := hchart i
    obtain ⟨hζ_m, hζ_b⟩ := measurable_masked_frame_coord g (U i) hUi (e i) (f i) hei_sm hfi_sm hefi
    exact Integrable.of_bound
      ((((hball_m.comp (measurable_const.prodMk (baseProjection g).continuous.measurable)).mul
        measurable_const).mul ((continuous_abs.comp (Complex.continuous_im.comp
          (continuous_const.mul continuous_star))).measurable.comp hζ_m)).aestronglyMeasurable)
      (1 / (π * ε ^ 2)) (Eventually.of_forall fun w ↦ by
        rw [Real.norm_of_nonneg (mul_nonneg (mul_nonneg (hbn _ _) (hφi_nn _)) (abs_nonneg _))]
        exact mul3_le_of_le_one (hbn _ _) (hφi_nn _) (abs_nonneg _) (hφ_le i _)
          (abs_im_mul_star_le_one hζ_b z w) (hbl _ _))
  have hint_z : ∀ i ∈ (Finset.univ : Finset (Fin n)), Integrable (fun z ↦
      ∫ w, ball (baseProjection g z) (baseProjection g w) * φ i (baseProjection g z) *
        |(ζ i z * star (ζ i w)).im| ∂ν) ν := fun i _ ↦ by
    obtain ⟨hUi, hφi_sm, hφi_nn, _, hei_sm, hfi_sm, hefi, _⟩ := hchart i
    obtain ⟨hζ_m, hζ_b⟩ := measurable_masked_frame_coord g (U i) hUi (e i) (f i) hei_sm hfi_sm hefi
    have hm_pair : Measurable (fun q : UnitSphere g × UnitSphere g ↦
        ball (baseProjection g q.1) (baseProjection g q.2) * φ i (baseProjection g q.1) *
          |(ζ i q.1 * star (ζ i q.2)).im|) :=
      ((hball_m.comp (((baseProjection g).continuous.measurable.comp measurable_fst).prodMk
        ((baseProjection g).continuous.measurable.comp measurable_snd))).mul
        (hφi_sm.continuous.measurable.comp
          ((baseProjection g).continuous.measurable.comp measurable_fst))).mul
        (measurable_angKer hζ_m)
    exact Integrable.of_bound hm_pair.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable
      ((1 / (π * ε ^ 2)) * ν.real univ) (Eventually.of_forall fun z ↦ by
        have hnn_w : ∀ w : UnitSphere g, 0 ≤ ball (baseProjection g z) (baseProjection g w) *
            φ i (baseProjection g z) * |(ζ i z * star (ζ i w)).im| := fun w ↦
          mul_nonneg (mul_nonneg (hbn _ _) (hφi_nn _)) (abs_nonneg _)
        rw [Real.norm_of_nonneg (integral_nonneg hnn_w)]
        exact (integral_mono (hint_w i z) (integrable_const _) fun w ↦
          mul3_le_of_le_one (hbn _ _) (hφi_nn _) (abs_nonneg _) (hφ_le i _)
            (abs_im_mul_star_le_one hζ_b z w) (hbl _ _)).trans
          (by rw [integral_const, smul_eq_mul, mul_comm]))
  simp_rw [integral_finset_sum_aux Finset.univ (fun i _ ↦ hint_w i _)]
  exact (integral_finset_sum_aux Finset.univ hint_z).symm

end Helpers

open Classical

/-- Differentiation of the angular kernel for arbitrary conditional probability laws. -/
theorem angularDifferentiation
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (ν : Measure (UnitSphere g)) (κ : Kernel M (UnitSphere g))
    (T : M → UnitSphere g → UnitSphere g) :
    let dot (z w : UnitSphere g) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : UnitSphere g) := √(1 - dot z w ^ 2)
    let d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
      baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}
    let Transport (T : M → UnitSphere g → UnitSphere g) :=
      Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > (0 : ℝ) ∧ ∀ w : UnitSphere g, ∀ x : M,
        d (baseProjection g w) x < r →
          (baseProjection g w = x → T x w = w) ∧ (baseProjection g w ≠ x →
            ∃ (z : UnitSphere g) (v : ℝ → UnitSphere g), baseProjection g z = baseProjection g w ∧
              baseProjection g (geodesicFlow g (d (baseProjection g w) x) z) = x ∧
              v 0 = w ∧ v (d (baseProjection g w) x) = T x w ∧ Continuous v ∧
              ∀ t : ℝ, baseProjection g (v t) = baseProjection g (geodesicFlow g t z) ∧
                dot (v t) (geodesicFlow g t z) = dot w z)
    let ball (ε : ℝ) (x y : M) := if d x y < ε then 1 / (π * ε ^ 2) else 0
    let kernel (T : M → UnitSphere g → UnitSphere g) (ε : ℝ) (z w : UnitSphere g) :=
      ball ε (baseProjection g z) (baseProjection g w) * sine z (T (baseProjection g z) w)
    let total (ν : Measure (UnitSphere g)) (T : M → UnitSphere g → UnitSphere g) (ε : ℝ) :=
      ∫ z, ∫ w, kernel T ε z w ∂ν ∂ν
    let energy (κ : Kernel M (UnitSphere g)) :=
      ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂(area g : Measure M)
    let Disintegration (ν : Measure (UnitSphere g)) (κ : Kernel M (UnitSphere g)) :=
      IsMarkovKernel κ ∧ (area g : Measure M).bind κ = ν ∧
        (∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    Transport T → IsFiniteMeasure ν → ν.map (reversal g) = ν →
      (∀ t : ℝ, ν.map (geodesicFlow g t) = ν) → ν.map (baseProjection g) = (area g : Measure M) →
      Disintegration ν κ →
      Tendsto (total ν T) (𝓝[>] 0) (𝓝 (energy κ)) := by
  intro dot sine d Transport ball kernel total energy Disintegration
    hT hfin _hrev _hflow hmarg ⟨hmarkov, hbind, hfib⟩
  obtain ⟨hball, n, U, φ, e, f, C, r, _hC, hr, hsum_φ, hchart, _hangle, herr⟩ :=
    _root_.Grassmannian.Surfaces.angularFrameError g χ hg T hT
  let F : UnitSphere g → UnitSphere g → ℝ := fun z w ↦
    ∑ i : Fin n, φ i (baseProjection g z) *
      |dot z (e i (baseProjection g z)) * dot w (f i (baseProjection g w)) -
        dot z (f i (baseProjection g z)) * dot w (e i (baseProjection g w))|
  have hdiff_zero : Tendsto (fun ε : ℝ ↦ total ν T ε -
      ∫ z, ∫ w, ball ε (baseProjection g z) (baseProjection g w) * F z w ∂ν ∂ν) (𝓝[>] 0) (𝓝 0) :=
    Metric.tendsto_nhds.mpr fun δ hδ ↦ Filter.Eventually.mono (herr δ hδ) fun ε hε ↦ by
      simpa only [Real.dist_eq, sub_zero] using hε ν hfin hmarg
  let ζ : Fin n → UnitSphere g → ℂ := fun i z ↦
    if baseProjection g z ∈ U i then
      ⟨sDot g z (e i (baseProjection g z)), sDot g z (f i (baseProjection g z))⟩
    else 0
  have hφ_le : ∀ (i : Fin n) (x : M), φ i x ≤ 1 := fun i x ↦ by
    have hle := Finset.single_le_sum (fun j _ ↦ (hchart j).2.2.1 x) (Finset.mem_univ i)
    rwa [hsum_φ x] at hle
  have hsum_tendsto : Tendsto (fun ε : ℝ ↦
      ∑ i : Fin n, ∫ z, ∫ w, ball ε (baseProjection g z) (baseProjection g w) *
        φ i (baseProjection g z) * |(ζ i z * star (ζ i w)).im| ∂ν ∂ν)
      (𝓝[>] 0) (𝓝 (∑ i : Fin n, ∫ x, φ i x * (∫ z, ∫ w, |(ζ i z * star (ζ i w)).im| ∂κ x ∂κ x)
        ∂(area g : Measure M))) :=
    tendsto_finset_sum_aux Finset.univ fun i _ ↦
      let ⟨hUi, hφi_sm, hφi_nn, _, _, hei_sm, hfi_sm, hefi, _⟩ := hchart i
      chart_term_tendsto g ν κ hbind hfib hmarg hball (U i) hUi (φ i) hφi_sm.continuous
        hφi_nn (hφ_le i) (e i) (f i) hei_sm hfi_sm hefi
  have hlim_eq : (∑ i : Fin n, ∫ x, φ i x *
      (∫ z, ∫ w, |(ζ i z * star (ζ i w)).im| ∂κ x ∂κ x) ∂(area g : Measure M)) = energy κ :=
    sum_chart_limit_eq_energy g κ hfib U φ e f hsum_φ fun i ↦
      let ⟨h1, h2, h3, _, h5, h6, h7, h8, _⟩ := hchart i; ⟨h1, h2, h3, h5, h6, h7, h8⟩
  rw [hlim_eq] at hsum_tendsto
  have hF_tendsto : Tendsto (fun ε : ℝ ↦
      ∫ z, ∫ w, ball ε (baseProjection g z) (baseProjection g w) * F z w ∂ν ∂ν)
      (𝓝[>] 0) (𝓝 (energy κ)) :=
    hsum_tendsto.congr' (Filter.Eventually.mono (Ioo_mem_nhdsGT hr) fun ε hε ↦
      sum_chart_eps_eq_F g ν U φ e f hε.1 hε.2 hsum_φ fun i ↦
        let ⟨h1, h2, h3, _, h5, h6, h7, h8, h9⟩ := hchart i; ⟨h1, h2, h3, h5, h6, h7, h8, h9⟩)
  simpa only [sub_add_cancel, zero_add] using hdiff_zero.add hF_tendsto

end Grassmannian.Surfaces
