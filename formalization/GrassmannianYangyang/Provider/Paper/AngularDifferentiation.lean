module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import Mathlib.Probability.Kernel.Defs
import GrassmannianYangyang.Frozen.Paper.AngularFrameError
import GrassmannianYangyang.Frozen.Paper.SineSeries
import GrassmannianYangyang.Library.Angular.BallDifferentiation
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Probability.Kernel.Composition.MapComap
import Mathlib.Probability.Kernel.MeasurableIntegral

/-! # Angular differentiation for arbitrary conditional fibre laws

Provider for `GE-S4-diff` (`GrassmannianYangyang.angularDifferentiation`).
Combines `GE-S4-frame`, `GE-S4-sine`, and `Library.Angular.BallDifferentiation`
to differentiate the regularized angular energy along `ε → 0⁺`.
-/

public noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology Real Module Bundle TauCeti TauCeti.Manifold
open GrassmannianYangyang.Library.Angular
open scoped Manifold ContDiff ENNReal NNReal GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

section Helpers

open Classical

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M]

omit [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
/-- Fourier series representation of the limit chart angular energy. -/
private theorem chart_limit_series (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (U : Set M) (φ : M → ℝ) (hφ_cont : Continuous φ) (hφ_nn : ∀ x, 0 ≤ φ x)
    (hφ_le : ∀ x, φ x ≤ 1) (hφ_supp : tsupport φ ⊆ U) (e f : M → UnitSphere g)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0)
    (ζ : UnitSphere g → ℂ)
    (hζ_eq : ∀ z, baseProjection g z ∈ U →
      ζ z = ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩)
    (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1) :
    let c := fun (m : ℕ) (q : M) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ q
    ∫ x, φ x * (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x) ∂(area g : Measure M) =
      (2 / π) * (∫ x, φ x ∂(area g : Measure M)) -
        ∑' m : ℕ, (4 / π) * (∫ x, φ x * (c m x * star (c m x)).re ∂(area g : Measure M)) /
          (4 * (m + 1 : ℝ) ^ 2 - 1) := by
  intro c; let A₀ : Measure M := (area g : Measure M)
  obtain ⟨_, b, hb_sum, hb_le⟩ := _root_.GrassmannianYangyang.sineSeries
  have hc_meas : ∀ m : ℕ, StronglyMeasurable (c m) := fun m ↦
    (((continuous_pow _).measurable.comp hζ_meas).stronglyMeasurable).integral_kernel
  have hc_bd : ∀ (m : ℕ) (x : M), ‖c m x‖ ≤ 1 := norm_fourier_coeff_le_one κ hζ_bd
  have hsum_x : HasSum (fun m : ℕ ↦
      ∫ x, φ x * ((4 / π) * (c m x * star (c m x)).re / (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂A₀)
      (∫ x, φ x * (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x) ∂A₀) := by
    refine hasSum_integral_of_dominated_convergence (fun m _ ↦ b m)
      (fun m ↦ (hφ_cont.measurable.mul (((Complex.continuous_re.comp
        (continuous_fst.mul (continuous_star.comp continuous_snd))).measurable.comp
        ((hc_meas m).measurable.prodMk (hc_meas m).measurable)).const_mul _ |>.div_const _))
        |>.aestronglyMeasurable)
      (fun m ↦ Eventually.of_forall fun x ↦ by
        rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hφ_nn x)]
        have hre : |(c m x * star (c m x)).re| ≤ 1 := (Complex.abs_re_le_norm _).trans (by
          rw [norm_mul, norm_star]
          exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hc_bd m x) (hc_bd m x))
        exact mul_le_of_le_one (abs_nonneg _) (hφ_nn x) (hφ_le x)
          (sineSeries_majorant_bound b hb_le m hre) |> fun h ↦ by rwa [mul_comm] at h)
      (Eventually.of_forall fun _ ↦ hb_sum) (integrable_const _) ?_
    filter_upwards [hf] with x hfx
    by_cases hφ0 : φ x = 0
    · simp [hφ0, hasSum_zero]
    · exact (hasSum_chart_fibre g κ U e f hef ζ hζ_eq hζ_meas hζ_bd
        (hφ_supp (subset_tsupport φ hφ0)) (hφ_supp (subset_tsupport φ hφ0)) hfx hfx).mul_left (φ x)
  have hrhs : ∫ x, φ x * (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x) ∂A₀ =
      (2 / π) * (∫ x, φ x ∂A₀) - ∫ x, φ x * (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x) ∂A₀ := by
    have hm_in : StronglyMeasurable (fun x : M ↦ ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x) :=
      StronglyMeasurable.integral_kernel_prod_right
        (StronglyMeasurable.integral_kernel_prod_right' (κ := κ.comap Prod.fst measurable_fst)
          ((measurable_angKer hζ_meas).stronglyMeasurable.comp_measurable
            (measurable_fst.snd.prodMk measurable_snd)))
    have hint1 : Integrable (fun x : M ↦ φ x * (2 / π)) A₀ :=
      Integrable.of_bound (hφ_cont.measurable.mul_const _).aestronglyMeasurable (2 / π)
        (Eventually.of_forall fun x ↦ by
          rw [Real.norm_of_nonneg (mul_nonneg (hφ_nn x) (by positivity)), mul_comm]
          exact mul_le_of_le_one (by positivity) (hφ_nn x) (hφ_le x) le_rfl)
    have hint2 : Integrable (fun x : M ↦ φ x * (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x)) A₀ :=
      Integrable.of_bound (hφ_cont.stronglyMeasurable.mul hm_in).aestronglyMeasurable 1
        (Eventually.of_forall fun x ↦ by
          have h0 : 0 ≤ ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ x ∂κ x :=
            integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ abs_nonneg _
          rw [Real.norm_of_nonneg (mul_nonneg (hφ_nn x) h0)]
          exact mul_le_of_le_one (hφ_nn x) h0 (integral2_angKer_le_one κ hζ_bd x x) (hφ_le x))
    simp_rw [mul_sub]; rw [integral_sub hint1 hint2, integral_mul_const, mul_comm]
  have htsum := hsum_x.tsum_eq
  rw [hrhs] at htsum
  have hterm_eq : ∀ m : ℕ,
      ∫ x, φ x * ((4 / π) * (c m x * star (c m x)).re / (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂A₀ =
        (4 / π) * (∫ x, φ x * (c m x * star (c m x)).re ∂A₀) /
          (4 * (m + 1 : ℝ) ^ 2 - 1) := fun m ↦ by
    have hrew : (fun x : M ↦ φ x * ((4 / π) * (c m x * star (c m x)).re /
          (4 * (m + 1 : ℝ) ^ 2 - 1))) =
        fun x ↦ ((4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)) * (φ x * (c m x * star (c m x)).re) := by
      funext x; ring
    rw [hrew, integral_const_mul]; ring
  simp_rw [hterm_eq] at htsum; linarith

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

/-- Double disintegration of a single chart's `ε`-regularized angular integral. -/
private theorem chart_eps_disintegrate (g : SmoothMetric B M)
    (ν : Measure (UnitSphere g)) (κ : Kernel M (UnitSphere g)) [IsMarkovKernel κ]
    (hd : (area g : Measure M).bind κ = ν)
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (φ : M → ℝ) (hφ_cont : Continuous φ) (hφ_nn : ∀ x, 0 ≤ φ x) (hφ_le : ∀ x, φ x ≤ 1)
    (ζ : UnitSphere g → ℂ) (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    (ε : ℝ) (hεpos : 0 < ε) :
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    (∫ z, ∫ w, ball (baseProjection g z) (baseProjection g w) *
      φ (baseProjection g z) * |(ζ z * star (ζ w)).im| ∂ν ∂ν) =
    ∫ x, ∫ y, ball x y * φ x * (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x)
      ∂(area g : Measure M) ∂(area g : Measure M) := by
  let A₀ : Measure M := (area g : Measure M); intro ball
  have hinv_nn : 0 ≤ 1 / (π * ε ^ 2) := by positivity
  have hball_le : ∀ x y : M, ball x y ≤ 1 / (π * ε ^ 2) := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact le_rfl; exact hinv_nn]
  have hball_nn : ∀ x y : M, 0 ≤ ball x y := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact hinv_nn; exact le_rfl]
  have hball_meas : Measurable (Function.uncurry ball) := measurable_ball_kernel g ε
  have hm_kw : StronglyMeasurable
      (fun q : UnitSphere g × M ↦ ∫ w, |(ζ q.1 * star (ζ w)).im| ∂κ q.2) :=
    StronglyMeasurable.integral_kernel_prod_right' (κ := κ.comap Prod.snd measurable_snd)
      ((measurable_angKer hζ_meas).stronglyMeasurable.comp_measurable
        (measurable_fst.fst.prodMk measurable_snd))
  rw [integral_congr_ae (Eventually.of_forall
    (chart_eps_disintegrate_inner g ν κ hd hf φ hφ_nn hφ_le ζ hζ_meas hζ_bd ε hεpos))]
  have hm_int : Measurable (fun z : UnitSphere g ↦
      ∫ y, ball (baseProjection g z) y * φ (baseProjection g z) *
        (∫ w, |(ζ z * star (ζ w)).im| ∂κ y) ∂A₀) :=
    (((((hball_meas.comp (((baseProjection g).continuous.measurable.comp measurable_fst).prodMk
      measurable_snd)).mul (hφ_cont.measurable.comp
      ((baseProjection g).continuous.measurable.comp measurable_fst))).stronglyMeasurable.mul
      hm_kw)).integral_prod_right').measurable
  rw [← hd, integral_bind_nonneg κ hm_int
    (fun z ↦ integral_nonneg fun y ↦ mul_nonneg (mul_nonneg (hball_nn _ _) (hφ_nn _))
      (integral_nonneg fun _ ↦ abs_nonneg _))
    (fun z ↦ (integral_mono_of_nonneg (Eventually.of_forall fun y ↦
      mul_nonneg (mul_nonneg (hball_nn _ _) (hφ_nn _)) (integral_nonneg fun _ ↦ abs_nonneg _))
      (integrable_const (1 / (π * ε ^ 2))) (Eventually.of_forall fun y ↦
        mul3_le_of_le_one (hball_nn _ _) (hφ_nn _) (integral_nonneg fun _ ↦ abs_nonneg _)
          (hφ_le _) (integral_angKer_le_one κ hζ_bd z y) (hball_le _ _))).trans
      (by rw [integral_const, smul_eq_mul, mul_comm]))]
  refine integral_congr_ae ?_; filter_upwards [hf] with x hfx
  have heq_z : ∀ᵐ z ∂κ x,
      (∫ y, ball (baseProjection g z) y * φ (baseProjection g z) *
        (∫ w, |(ζ z * star (ζ w)).im| ∂κ y) ∂A₀) =
      ∫ y, ball x y * φ x * (∫ w, |(ζ z * star (ζ w)).im| ∂κ y) ∂A₀ :=
    hfx.mono fun z hz ↦ by simp_rw [hz]
  rw [integral_congr_ae heq_z]
  have hint_prod : Integrable
      (fun q : UnitSphere g × M ↦ ball x q.2 * φ x * (∫ w, |(ζ q.1 * star (ζ w)).im| ∂κ q.2))
      ((κ x).prod A₀) :=
    Integrable.of_bound
      ((((hball_meas.comp (measurable_const.prodMk measurable_snd)).mul
        measurable_const).stronglyMeasurable.mul hm_kw).aestronglyMeasurable)
      (1 / (π * ε ^ 2)) (Eventually.of_forall fun ⟨z, y⟩ ↦ by
        have h0 : 0 ≤ ∫ w, |(ζ z * star (ζ w)).im| ∂κ y := integral_nonneg fun _ ↦ abs_nonneg _
        rw [Real.norm_of_nonneg (mul_nonneg (mul_nonneg (hball_nn x y) (hφ_nn x)) h0)]
        exact mul3_le_of_le_one (hball_nn x y) (hφ_nn x) h0 (hφ_le x)
          (integral_angKer_le_one κ hζ_bd z y) (hball_le x y))
  rw [integral_integral_swap hint_prod]
  exact integral_congr_ae (Eventually.of_forall fun y ↦ by dsimp only; rw [integral_const_mul])

/-- Uniform norm bound `‖∫ y, ball ε x y • c m y ∂A₀‖ ≤ 2` for small `ε`. -/
private theorem chart_ball_avg_bound (g : SmoothMetric B M)
    {c : M → ℂ} (hc_bd : ∀ x, ‖c x‖ ≤ 1) {ε : ℝ} (hεpos : 0 < ε) (x : M)
    (hball_le2 : ∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M) ≤ 2) :
    ‖∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) • c y ∂(area g : Measure M)‖ ≤ 2 := by
  let A₀ : Measure M := (area g : Measure M)
  let bfun : M → ℝ := fun y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
  have hbn : ∀ y, 0 ≤ bfun y := fun y ↦ by dsimp only [bfun]; split_ifs <;> positivity
  have hbi : Integrable bfun A₀ :=
    Integrable.of_bound
      ((measurable_ball_kernel g ε).comp
        (measurable_const.prodMk measurable_id)).aestronglyMeasurable
      (1 / (π * ε ^ 2)) (Eventually.of_forall fun y ↦ by
        rw [Real.norm_of_nonneg (hbn y)]
        dsimp only [bfun]; split_ifs <;> [exact le_rfl; positivity])
  exact (norm_integral_le_integral_norm _).trans ((integral_mono_of_nonneg
    (Eventually.of_forall fun _ ↦ norm_nonneg _) hbi (Eventually.of_forall fun y ↦ by
      change ‖bfun y • c y‖ ≤ bfun y; rw [norm_smul, Real.norm_of_nonneg (hbn y)]
      exact mul_le_of_le_one (hbn y) (norm_nonneg _) (hc_bd y) le_rfl)).trans hball_le2)

/-- Inner dominated convergence sum over `y` for fixed `x`. -/
private theorem chart_eps_hasSum_y (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (U : Set M) (φ : M → ℝ) (hφ_nn : ∀ x, 0 ≤ φ x)
    (hφ_le : ∀ x, φ x ≤ 1) (hφ_supp : tsupport φ ⊆ U) (e f : M → UnitSphere g)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0)
    (ζ : UnitSphere g → ℂ)
    (hζ_eq : ∀ z, baseProjection g z ∈ U →
      ζ z = ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩)
    (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    {r ε : ℝ} (hεpos : 0 < ε) (hεr : ε < r)
    (hmargin : ∀ x y : M, x ∈ tsupport φ → gDist g x y < r → y ∈ U)
    {x : M} (hfx : ∀ᵐ z ∂κ x, baseProjection g z = x) :
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    let c := fun (m : ℕ) (q : M) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ q
    HasSum (fun m : ℕ ↦
      φ x * (∫ y, ball x y * ((4 / π) * (c m x * star (c m y)).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂(area g : Measure M)))
      (∫ y, ball x y * φ x * (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x)
        ∂(area g : Measure M)) := by
  let A₀ : Measure M := (area g : Measure M); intro ball c
  obtain ⟨_, b, hb_sum, hb_le⟩ := _root_.GrassmannianYangyang.sineSeries
  have hinv_nn : 0 ≤ 1 / (π * ε ^ 2) := by positivity
  have hball_le : ∀ a y : M, ball a y ≤ 1 / (π * ε ^ 2) := fun a y ↦ by
    dsimp only [ball]; split_ifs <;> [exact le_rfl; exact hinv_nn]
  have hball_nn : ∀ a y : M, 0 ≤ ball a y := fun a y ↦ by
    dsimp only [ball]; split_ifs <;> [exact hinv_nn; exact le_rfl]
  have hball_meas : Measurable (Function.uncurry ball) := measurable_ball_kernel g ε
  have hc_meas : ∀ m : ℕ, StronglyMeasurable (c m) := fun m ↦
    (((continuous_pow _).measurable.comp hζ_meas).stronglyMeasurable).integral_kernel
  have hc_bd : ∀ (m : ℕ) (q : M), ‖c m q‖ ≤ 1 := norm_fourier_coeff_le_one κ hζ_bd
  have hdom_y : HasSum (fun m : ℕ ↦
      ∫ y, ball x y * φ x * ((4 / π) * (c m x * star (c m y)).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂A₀)
      (∫ y, ball x y * φ x * (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x) ∂A₀) := by
    refine hasSum_integral_of_dominated_convergence (fun m _ ↦ (1 / (π * ε ^ 2)) * b m)
      (fun m ↦ ((((hball_meas.comp (measurable_const.prodMk measurable_id)).mul
        measurable_const).mul (((Complex.continuous_re.comp
          (continuous_const.mul continuous_star)).measurable.comp
          (hc_meas m).measurable).const_mul _ |>.div_const _)).aestronglyMeasurable))
      (fun m ↦ Eventually.of_forall fun y ↦ by
        rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_nonneg (hball_nn x y),
          abs_of_nonneg (hφ_nn x)]
        have hre : |(c m x * star (c m y)).re| ≤ 1 := (Complex.abs_re_le_norm _).trans (by
          rw [norm_mul, norm_star]
          exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hc_bd m y) (hc_bd m x))
        exact mul_le_mul (mul_le_of_le_one (hball_nn x y) (hφ_nn x) (hφ_le x) (hball_le x y))
          (sineSeries_majorant_bound b hb_le m hre) (abs_nonneg _) hinv_nn)
      (Eventually.of_forall fun _ ↦ hb_sum.mul_left _) (integrable_const _) ?_
    filter_upwards [hf] with y hfy
    by_cases hzero : ball x y * φ x = 0
    · simp [hzero, hasSum_zero]
    · have hdist_lt : gDist g x y < ε := by
        by_contra hge; exact left_ne_zero_of_mul hzero (by simp [ball, hge])
      have hx_supp : x ∈ tsupport φ := subset_tsupport φ (right_ne_zero_of_mul hzero)
      exact (hasSum_chart_fibre g κ U e f hef ζ hζ_eq hζ_meas hζ_bd
        (hφ_supp hx_supp) (hmargin x y hx_supp (hdist_lt.trans hεr)) hfx hfy).mul_left
        (ball x y * φ x)
  refine hdom_y.congr_fun fun m ↦ ?_
  have hrew : (fun y : M ↦ ball x y * φ x * ((4 / π) * (c m x * star (c m y)).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1))) =
      fun y ↦ φ x * (ball x y * ((4 / π) * (c m x * star (c m y)).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1))) := by funext y; ring
  rw [hrew, integral_const_mul]

/-- Dominated convergence sum over `(x, y)` for a single chart's `ε`-regularized series. -/
private theorem chart_eps_hasSum_xy (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (U : Set M) (φ : M → ℝ) (hφ_cont : Continuous φ) (hφ_nn : ∀ x, 0 ≤ φ x)
    (hφ_le : ∀ x, φ x ≤ 1) (hφ_supp : tsupport φ ⊆ U) (e f : M → UnitSphere g)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0)
    (ζ : UnitSphere g → ℂ)
    (hζ_eq : ∀ z, baseProjection g z ∈ U →
      ζ z = ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩)
    (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    {r ε : ℝ} (hεpos : 0 < ε) (hεr : ε < r)
    (hmargin : ∀ x y : M, x ∈ tsupport φ → gDist g x y < r → y ∈ U)
    (hε2 : ∀ x : M,
      ∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M) ≤ 2) :
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    let c := fun (m : ℕ) (q : M) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ q
    HasSum (fun m : ℕ ↦
      ∫ x, φ x * (∫ y, ball x y * ((4 / π) * (c m x * star (c m y)).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂(area g : Measure M)) ∂(area g : Measure M))
      (∫ x, ∫ y, ball x y * φ x * (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x)
        ∂(area g : Measure M) ∂(area g : Measure M)) := by
  let A₀ : Measure M := (area g : Measure M); intro ball c
  obtain ⟨_, b, hb_sum, hb_le⟩ := _root_.GrassmannianYangyang.sineSeries
  have hinv_nn : 0 ≤ 1 / (π * ε ^ 2) := by positivity
  have hball_le : ∀ x y : M, ball x y ≤ 1 / (π * ε ^ 2) := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact le_rfl; exact hinv_nn]
  have hball_nn : ∀ x y : M, 0 ≤ ball x y := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact hinv_nn; exact le_rfl]
  have hball_meas : Measurable (Function.uncurry ball) := measurable_ball_kernel g ε
  have hc_meas : ∀ m : ℕ, StronglyMeasurable (c m) := fun m ↦
    (((continuous_pow _).measurable.comp hζ_meas).stronglyMeasurable).integral_kernel
  have hc_bd : ∀ (m : ℕ) (x : M), ‖c m x‖ ≤ 1 := norm_fourier_coeff_le_one κ hζ_bd
  have hinner_y : ∀ᵐ x ∂A₀, HasSum (fun m : ℕ ↦
      φ x * (∫ y, ball x y * ((4 / π) * (c m x * star (c m y)).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂A₀))
      (∫ y, ball x y * φ x * (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x) ∂A₀) :=
    hf.mono fun x hfx ↦ chart_eps_hasSum_y g κ hf U φ hφ_nn hφ_le hφ_supp e f hef ζ hζ_eq
      hζ_meas hζ_bd hεpos hεr hmargin hfx
  refine hasSum_integral_of_dominated_convergence (fun m _ ↦ 2 * b m) (fun m ↦ ?_) (fun m ↦ ?_)
    (Eventually.of_forall fun _ ↦ hb_sum.mul_left 2) (integrable_const _) hinner_y
  · have hm_pair : Measurable (fun q : M × M ↦ ball q.1 q.2 *
        ((4 / π) * (c m q.1 * star (c m q.2)).re / (4 * (m + 1 : ℝ) ^ 2 - 1))) :=
      hball_meas.mul (((Complex.continuous_re.comp (continuous_fst.mul
        (continuous_star.comp continuous_snd))).measurable.comp
        (((hc_meas m).measurable.comp measurable_fst).prodMk
          ((hc_meas m).measurable.comp measurable_snd))).const_mul _ |>.div_const _)
    exact (hφ_cont.stronglyMeasurable.mul
      hm_pair.stronglyMeasurable.integral_prod_right').aestronglyMeasurable
  · refine Eventually.of_forall fun x ↦ ?_
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hφ_nn x)]
    have hbi : Integrable (fun y ↦ ball x y) A₀ :=
      Integrable.of_bound
        (hball_meas.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable
        (1 / (π * ε ^ 2)) (Eventually.of_forall fun y ↦ by
          change ‖ball x y‖ ≤ 1 / (π * ε ^ 2)
          rw [Real.norm_of_nonneg (hball_nn x y)]; exact hball_le x y)
    have hint_le : |∫ y, ball x y * ((4 / π) * (c m x * star (c m y)).re /
        (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂A₀| ≤ 2 * b m :=
      abs_integral_le_integral_abs.trans ((integral_mono_of_nonneg
        (Eventually.of_forall fun _ ↦ abs_nonneg _) (hbi.mul_const (b m))
        (Eventually.of_forall fun y ↦ by
          dsimp only; rw [abs_mul, abs_of_nonneg (hball_nn x y)]
          have hre : |(c m x * star (c m y)).re| ≤ 1 := (Complex.abs_re_le_norm _).trans (by
            rw [norm_mul, norm_star]
            exact mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hc_bd m y) (hc_bd m x))
          exact mul_le_mul_of_nonneg_left
            (sineSeries_majorant_bound b hb_le m hre) (hball_nn x y))).trans
        (by
          rw [integral_mul_const]
          exact mul_le_mul_of_nonneg_right (hε2 x) ((abs_nonneg _).trans (hb_le m 0))))
    exact (mul_le_of_le_one (abs_nonneg _) (hφ_nn x) (hφ_le x) hint_le) |>
      fun h ↦ by rwa [mul_comm] at h

/-- Splitting the `2/π - ang` integrand in the chart `ε`-integral. -/
private theorem chart_eps_rhs_split (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (φ : M → ℝ) (hφ_cont : Continuous φ) (hφ_nn : ∀ x, 0 ≤ φ x)
    (hφ_le : ∀ x, φ x ≤ 1) (ζ : UnitSphere g → ℂ) (hζ_meas : Measurable ζ)
    (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1) {ε : ℝ} (hεpos : 0 < ε)
    (hε2 : ∀ x : M,
      ∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M) ≤ 2) :
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    (∫ x, ∫ y, ball x y * φ x * (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x)
      ∂(area g : Measure M) ∂(area g : Measure M)) =
    (2 / π) * (∫ x, φ x * (∫ y, ball x y ∂(area g : Measure M)) ∂(area g : Measure M)) -
      (∫ x, ∫ y, ball x y * φ x * (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂κ y ∂κ x)
        ∂(area g : Measure M) ∂(area g : Measure M)) := by
  let A₀ : Measure M := (area g : Measure M)
  intro ball
  let ang : UnitSphere g → UnitSphere g → ℝ := fun z w ↦ |(ζ z * star (ζ w)).im|
  have hinv_nn : 0 ≤ 1 / (π * ε ^ 2) := by positivity
  have hball_le : ∀ x y : M, ball x y ≤ 1 / (π * ε ^ 2) := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact le_rfl; exact hinv_nn]
  have hball_nn : ∀ x y : M, 0 ≤ ball x y := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact hinv_nn; exact le_rfl]
  have hball_meas : Measurable (Function.uncurry ball) := measurable_ball_kernel g ε
  have hm_ang_xy : StronglyMeasurable (fun q : M × M ↦ ∫ z, ∫ w, ang z w ∂κ q.2 ∂κ q.1) :=
    StronglyMeasurable.integral_kernel_prod_right' (κ := κ.comap Prod.fst measurable_fst)
      ((StronglyMeasurable.integral_kernel_prod_right' (κ := κ.comap Prod.snd measurable_snd)
        ((measurable_angKer hζ_meas).stronglyMeasurable.comp_measurable
          (measurable_fst.fst.prodMk measurable_snd))).comp_measurable
        (measurable_snd.prodMk measurable_fst.snd))
  have hang_xy_le : ∀ x y : M, ∫ z, ∫ w, ang z w ∂κ y ∂κ x ≤ 1 := integral2_angKer_le_one κ hζ_bd
  have hsub_y : ∀ x : M,
      (∫ y, ball x y * φ x * (2 / π - ∫ z, ∫ w, ang z w ∂κ y ∂κ x) ∂A₀) =
      (2 / π) * (φ x * ∫ y, ball x y ∂A₀) -
        ∫ y, ball x y * φ x * (∫ z, ∫ w, ang z w ∂κ y ∂κ x) ∂A₀ := fun x ↦ by
    simp_rw [mul_sub]
    have hint_a : Integrable (fun y : M ↦ ball x y * φ x * (2 / π)) A₀ :=
      Integrable.of_bound ((((hball_meas.comp (measurable_const.prodMk measurable_id)).mul
        measurable_const).mul measurable_const).aestronglyMeasurable) ((1 / (π * ε ^ 2)) * (2 / π))
        (Eventually.of_forall fun y ↦ by
          rw [Real.norm_of_nonneg (mul_nonneg (mul_nonneg (hball_nn x y) (hφ_nn x))
            (by positivity))]
          exact mul_le_mul_of_nonneg_right
            (mul_le_of_le_one (hball_nn x y) (hφ_nn x) (hφ_le x) (hball_le x y)) (by positivity))
    have hint_b : Integrable (fun y : M ↦ ball x y * φ x * (∫ z, ∫ w, ang z w ∂κ y ∂κ x)) A₀ :=
      Integrable.of_bound ((((hball_meas.comp (measurable_const.prodMk measurable_id)).mul
        measurable_const).stronglyMeasurable.mul
        (hm_ang_xy.comp_measurable (measurable_const.prodMk measurable_id))).aestronglyMeasurable)
        (1 / (π * ε ^ 2)) (Eventually.of_forall fun y ↦ by
          have h0 : 0 ≤ ∫ z, ∫ w, ang z w ∂κ y ∂κ x :=
            integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ abs_nonneg _
          rw [Real.norm_of_nonneg (mul_nonneg (mul_nonneg (hball_nn x y) (hφ_nn x)) h0)]
          exact mul3_le_of_le_one (hball_nn x y) (hφ_nn x) h0 (hφ_le x) (hang_xy_le x y)
            (hball_le x y))
    rw [integral_sub hint_a hint_b]; congr 1
    have hrew : (fun y : M ↦ ball x y * φ x * (2 / π)) =
        fun y ↦ ((2 / π) * φ x) * ball x y := by funext y; ring
    rw [hrew, integral_const_mul]; ring
  change ∫ x, ∫ y, ball x y * φ x * (2 / π - ∫ z, ∫ w, ang z w ∂κ y ∂κ x) ∂A₀ ∂A₀ = _
  simp_rw [hsub_y]
  have hint_x1 : Integrable (fun x : M ↦ (2 / π) * (φ x * ∫ y, ball x y ∂A₀)) A₀ :=
    Integrable.of_bound (stronglyMeasurable_const.mul (hφ_cont.stronglyMeasurable.mul
      hball_meas.stronglyMeasurable.integral_prod_right')).aestronglyMeasurable ((2 / π) * 2)
      (Eventually.of_forall fun x ↦ by
        have h0 : 0 ≤ ∫ y, ball x y ∂A₀ := integral_nonneg fun y ↦ hball_nn x y
        rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (mul_nonneg (hφ_nn x) h0))]
        exact mul_le_mul_of_nonneg_left
          ((mul_le_of_le_one h0 (hφ_nn x) (hφ_le x) (hε2 x)) |> fun h ↦ by rwa [mul_comm] at h)
          (by positivity))
  have hint_x2 : Integrable
      (fun x : M ↦ ∫ y, ball x y * φ x * (∫ z, ∫ w, ang z w ∂κ y ∂κ x) ∂A₀) A₀ :=
    Integrable.of_bound
      ((((hball_meas.mul (hφ_cont.measurable.comp measurable_fst)).stronglyMeasurable.mul
        hm_ang_xy)).integral_prod_right').aestronglyMeasurable 2 (Eventually.of_forall fun x ↦ by
        have hbi : Integrable (fun y ↦ ball x y) A₀ :=
          Integrable.of_bound
            (hball_meas.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable
            (1 / (π * ε ^ 2)) (Eventually.of_forall fun y ↦ by
              rw [Real.norm_of_nonneg (hball_nn x y)]; exact hball_le x y)
        have hnn_y : ∀ y : M, 0 ≤ ball x y * φ x * (∫ z, ∫ w, ang z w ∂κ y ∂κ x) := fun y ↦
          mul_nonneg (mul_nonneg (hball_nn x y) (hφ_nn x))
            (integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ abs_nonneg _)
        rw [Real.norm_of_nonneg (integral_nonneg hnn_y)]
        exact (integral_mono_of_nonneg (Eventually.of_forall hnn_y) hbi
          (Eventually.of_forall fun y ↦ mul3_le_of_le_one (hball_nn x y) (hφ_nn x)
            (integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ abs_nonneg _)
            (hφ_le x) (hang_xy_le x y) le_rfl)).trans (hε2 x))
  rw [integral_sub hint_x1 hint_x2, integral_const_mul]

/-- Pulling the real part and constant factor outside the `y`-average for mode `m`. -/
private theorem chart_eps_term_eq (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ] (φ : M → ℝ) (ζ : UnitSphere g → ℂ) (hζ_meas : Measurable ζ)
    (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1) {ε : ℝ} (hεpos : 0 < ε) (m : ℕ) :
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    let c := fun (m : ℕ) (q : M) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ q
    ∫ x, φ x * (∫ y, ball x y * ((4 / π) * (c m x * star (c m y)).re /
      (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂(area g : Measure M)) ∂(area g : Measure M) =
    (4 / π) * (∫ x, φ x * (c m x * star (∫ y, ball x y • c m y ∂(area g : Measure M))).re
      ∂(area g : Measure M)) / (4 * (m + 1 : ℝ) ^ 2 - 1) := by
  let A₀ : Measure M := (area g : Measure M)
  intro ball c
  have hinv_nn : 0 ≤ 1 / (π * ε ^ 2) := by positivity
  have hball_le : ∀ x y : M, ball x y ≤ 1 / (π * ε ^ 2) := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact le_rfl; exact hinv_nn]
  have hball_nn : ∀ x y : M, 0 ≤ ball x y := fun x y ↦ by
    dsimp only [ball]; split_ifs <;> [exact hinv_nn; exact le_rfl]
  have hball_meas : Measurable (Function.uncurry ball) := measurable_ball_kernel g ε
  have hc_meas : StronglyMeasurable (c m) :=
    (((continuous_pow _).measurable.comp hζ_meas).stronglyMeasurable).integral_kernel
  have hinner_eq : ∀ x : M,
      (∫ y, ball x y * ((4 / π) * (c m x * star (c m y)).re / (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂A₀) =
      ((4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)) *
        (c m x * star (∫ y, ball x y • c m y ∂A₀)).re := fun x ↦ by
    have hint_cm : Integrable (fun y : M ↦ ball x y • c m y) A₀ :=
      Integrable.of_bound
        (((hball_meas.comp (measurable_const.prodMk measurable_id)).stronglyMeasurable.smul
          hc_meas).aestronglyMeasurable) (1 / (π * ε ^ 2)) (Eventually.of_forall fun y ↦ by
            rw [norm_smul, Real.norm_of_nonneg (hball_nn x y)]
            exact mul_le_of_le_one (hball_nn x y) (norm_nonneg _)
              (norm_fourier_coeff_le_one κ hζ_bd m y) (hball_le x y))
    have hre_int := ContinuousLinearMap.integral_comp_comm Complex.reCLM
      ((integrable_star_complex hint_cm).const_mul (c m x))
    have hrew : (fun y : M ↦ ball x y * ((4 / π) * (c m x * star (c m y)).re /
          (4 * (m + 1 : ℝ) ^ 2 - 1))) =
        fun y ↦ ((4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)) * (c m x * star (ball x y • c m y)).re := by
      funext y
      simp only [Complex.real_smul, Complex.star_def, map_mul, Complex.conj_ofReal,
        Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
      ring
    rw [hrew, integral_const_mul]; congr 1
    simpa only [Complex.reCLM_apply, integral_const_mul, integral_conj, Complex.star_def] using
      hre_int
  change ∫ x, φ x * (∫ y, ball x y * ((4 / π) * (c m x * star (c m y)).re /
    (4 * (m + 1 : ℝ) ^ 2 - 1)) ∂A₀) ∂A₀ = _
  simp_rw [hinner_eq]
  have hrew2 : (fun x : M ↦ φ x * (((4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)) *
        (c m x * star (∫ y, ball x y • c m y ∂A₀)).re)) =
      fun x ↦ ((4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)) *
        (φ x * (c m x * star (∫ y, ball x y • c m y ∂A₀)).re) := by funext x; ring
  rw [hrew2, integral_const_mul]; ring

/-- Fourier series expansion of a single chart's `ε`-regularized integral for small `ε`. -/
private theorem chart_eps_series (g : SmoothMetric B M)
    (ν : Measure (UnitSphere g)) (κ : Kernel M (UnitSphere g)) [IsMarkovKernel κ]
    (hd : (area g : Measure M).bind κ = ν)
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (U : Set M) (φ : M → ℝ) (hφ_cont : Continuous φ) (hφ_nn : ∀ x, 0 ≤ φ x)
    (hφ_le : ∀ x, φ x ≤ 1) (hφ_supp : tsupport φ ⊆ U)
    (e f : M → UnitSphere g)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0)
    (ζ : UnitSphere g → ℂ)
    (hζ_eq : ∀ z, baseProjection g z ∈ U →
      ζ z = ⟨sDot g z (e (baseProjection g z)), sDot g z (f (baseProjection g z))⟩)
    (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    {r ε : ℝ} (hεpos : 0 < ε) (hεr : ε < r)
    (hmargin : ∀ x y : M, x ∈ tsupport φ → gDist g x y < r → y ∈ U)
    (hε2 : ∀ x : M,
      ∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M) ≤ 2) :
    let ball : M → M → ℝ := fun x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    let c := fun (m : ℕ) (q : M) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ q
    (∫ z, ∫ w, ball (baseProjection g z) (baseProjection g w) *
      φ (baseProjection g z) * |(ζ z * star (ζ w)).im| ∂ν ∂ν) =
    (2 / π) * (∫ x, φ x * (∫ y, ball x y ∂(area g : Measure M)) ∂(area g : Measure M)) -
      ∑' m : ℕ, (4 / π) *
        (∫ x, φ x * (c m x * star (∫ y, ball x y • c m y ∂(area g : Measure M))).re
          ∂(area g : Measure M)) / (4 * (m + 1 : ℝ) ^ 2 - 1) := by
  intro ball c
  rw [chart_eps_disintegrate g ν κ hd hf φ hφ_cont hφ_nn hφ_le ζ hζ_meas hζ_bd ε hεpos]
  have htsum := (chart_eps_hasSum_xy g κ hf U φ hφ_cont hφ_nn hφ_le hφ_supp e f hef ζ
    hζ_eq hζ_meas hζ_bd hεpos hεr hmargin hε2).tsum_eq
  rw [chart_eps_rhs_split g κ φ hφ_cont hφ_nn hφ_le ζ hζ_meas hζ_bd hεpos hε2] at htsum
  simp_rw [chart_eps_term_eq g κ φ ζ hζ_meas hζ_bd hεpos] at htsum
  linarith

/-- Tannery limit of the Fourier series tail for a single chart as `ε → 0⁺`. -/
private theorem chart_tsum_tendsto (g : SmoothMetric B M) (κ : Kernel M (UnitSphere g))
    [IsMarkovKernel κ]
    (hball : ∃ C₀ : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      |(∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M)) - 1| ≤
        C₀ * ε ^ 2)
    (φ : M → ℝ) (hφ_cont : Continuous φ) (hφ_nn : ∀ x, 0 ≤ φ x) (hφ_le : ∀ x, φ x ≤ 1)
    (ζ : UnitSphere g → ℂ) (hζ_meas : Measurable ζ) (hζ_bd : ∀ z, ‖ζ z‖ ≤ 1)
    (hball_int_le : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      ∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M) ≤ 2) :
    let c := fun (m : ℕ) (q : M) ↦ ∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ q
    let ball : ℝ → M → M → ℝ := fun ε x y ↦ if gDist g x y < ε then 1 / (π * ε ^ 2) else 0
    Tendsto (fun ε : ℝ ↦
      ∑' m : ℕ, (4 / π) *
        (∫ x, φ x * (c m x * star (∫ y, ball ε x y • c m y ∂(area g : Measure M))).re
          ∂(area g : Measure M)) / (4 * (m + 1 : ℝ) ^ 2 - 1))
      (𝓝[>] 0) (𝓝 (∑' m : ℕ, (4 / π) *
        (∫ x, φ x * (c m x * star (c m x)).re ∂(area g : Measure M)) /
        (4 * (m + 1 : ℝ) ^ 2 - 1))) := by
  let A₀ : Measure M := (area g : Measure M)
  intro c ball
  obtain ⟨_, b, hb_sum, hb_le⟩ := _root_.GrassmannianYangyang.sineSeries
  have hc_meas : ∀ m : ℕ, StronglyMeasurable (c m) := fun m ↦
    (((continuous_pow _).measurable.comp hζ_meas).stronglyMeasurable).integral_kernel
  have hc_bd : ∀ (m : ℕ) (x : M), ‖c m x‖ ≤ 1 := norm_fourier_coeff_le_one κ hζ_bd
  have hpt_bd : ∀ (m : ℕ) {ε : ℝ} (hεpos : 0 < ε) (hε2 : ∀ x : M, ∫ y, ball ε x y ∂A₀ ≤ 2) (x : M),
      |φ x * (c m x * star (∫ y, ball ε x y • c m y ∂A₀)).re| ≤ 2 := fun m {ε} hεpos hε2 x ↦ by
    have havg_bd := chart_ball_avg_bound g (hc_bd m) hεpos x (hε2 x)
    rw [abs_mul, abs_of_nonneg (hφ_nn x)]
    have hre : |(c m x * star (∫ y, ball ε x y • c m y ∂A₀)).re| ≤ 2 :=
      (Complex.abs_re_le_norm _).trans (by
        rw [norm_mul, norm_star]
        exact (mul_le_of_le_one (norm_nonneg _) (norm_nonneg _) (hc_bd m x) havg_bd) |>
          fun h ↦ by rwa [mul_comm] at h)
    exact (mul_le_of_le_one (abs_nonneg _) (hφ_nn x) (hφ_le x) hre) |>
      fun h ↦ by rwa [mul_comm] at h
  refine tendsto_tsum_of_dominated_convergence (hb_sum.mul_left (2 * A₀.real univ)) (fun m ↦ ?_) ?_
  · refine (tendsto_const_nhds.mul ?_).div_const _
    refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ (2 : ℝ))
      (Eventually.of_forall fun ε ↦ (hφ_cont.stronglyMeasurable.mul
        (Complex.continuous_re.comp_stronglyMeasurable ((hc_meas m).mul
          (continuous_star.comp_stronglyMeasurable
            (((measurable_ball_kernel g ε).stronglyMeasurable.smul
              ((hc_meas m).comp_measurable measurable_snd)).integral_prod_right')))))
        |>.aestronglyMeasurable)
      ?_ (integrable_const 2) ?_
    · filter_upwards [self_mem_nhdsWithin, hball_int_le] with ε hεpos hε2
      exact Eventually.of_forall fun x ↦ hpt_bd m hεpos hε2 x
    · filter_upwards [ae_tendsto_ball_average g hball (c m) (hc_meas m) (hc_bd m)] with x hx
      exact tendsto_const_nhds.mul (Complex.continuous_re.continuousAt.tendsto.comp
        (tendsto_const_nhds.mul (continuous_star.continuousAt.tendsto.comp hx)))
  · filter_upwards [self_mem_nhdsWithin, hball_int_le] with ε hεpos hε2 m
    have hden : 0 < 4 * (m + 1 : ℝ) ^ 2 - 1 := by
      have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m; nlinarith
    have hint_bd : |∫ x, φ x * (c m x * star (∫ y, ball ε x y • c m y ∂A₀)).re ∂A₀| ≤
        2 * A₀.real univ :=
      abs_integral_le_integral_abs.trans ((integral_mono_of_nonneg
        (Eventually.of_forall fun _ ↦ abs_nonneg _) (integrable_const 2)
        (Eventually.of_forall fun x ↦ hpt_bd m hεpos hε2 x)).trans
        (by rw [integral_const, smul_eq_mul, mul_comm]))
    have h0 := hb_le m 0
    simp only [mul_zero, Real.cos_zero, mul_one] at h0
    have hb_ge : (4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1) ≤ b m := by
      simpa [abs_of_pos (show (0 : ℝ) < (4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1) by positivity)] using h0
    rw [Real.norm_eq_abs, abs_div, abs_mul,
      abs_of_pos (show (0 : ℝ) < 4 / π by positivity), abs_of_pos hden]
    calc (4 / π) * |∫ x, φ x * (c m x * star (∫ y, ball ε x y • c m y ∂A₀)).re ∂A₀| /
          (4 * (m + 1 : ℝ) ^ 2 - 1)
        ≤ (4 / π) * (2 * A₀.real univ) / (4 * (m + 1 : ℝ) ^ 2 - 1) := by gcongr
      _ = (2 * A₀.real univ) * ((4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)) := by ring
      _ ≤ (2 * A₀.real univ) * b m := mul_le_mul_of_nonneg_left hb_ge (by positivity)

/-- Single-chart angular differentiation via Fourier series + Lebesgue differentiation + DCT. -/
private theorem chart_term_tendsto (g : SmoothMetric B M)
    (ν : Measure (UnitSphere g)) (κ : Kernel M (UnitSphere g)) [IsMarkovKernel κ]
    (hd : (area g : Measure M).bind κ = ν)
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x)
    (hball : ∃ C₀ : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      |(∫ y, (if gDist g x y < ε then 1 / (π * ε ^ 2) else 0) ∂(area g : Measure M)) - 1| ≤
        C₀ * ε ^ 2)
    (U : Set M) (hU : IsOpen U) (φ : M → ℝ) (hφ_cont : Continuous φ)
    (hφ_nn : ∀ x, 0 ≤ φ x) (hφ_le : ∀ x, φ x ≤ 1) (hφ_supp : tsupport φ ⊆ U)
    (e f : M → UnitSphere g)
    (he_sm : ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e x).val) U)
    (hf_sm : ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (f x).val) U)
    (hef : ∀ x ∈ U, baseProjection g (e x) = x ∧ baseProjection g (f x) = x ∧
      sDot g (e x) (f x) = 0)
    (r : ℝ) (hr : 0 < r)
    (hmargin : ∀ x y : M, x ∈ tsupport φ → gDist g x y < r → y ∈ U) :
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
  rw [chart_limit_series g κ hf U φ hφ_cont hφ_nn hφ_le hφ_supp e f hef ζ
    (fun z hz ↦ by simp [ζ, hz]) hζ_meas hζ_bd]
  have heps_eq : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      (∫ z, ∫ w, ball ε (baseProjection g z) (baseProjection g w) *
        φ (baseProjection g z) * |(ζ z * star (ζ w)).im| ∂ν ∂ν) =
      (2 / π) * (∫ x, φ x * (∫ y, ball ε x y ∂A₀) ∂A₀) -
        ∑' m : ℕ, (4 / π) * (∫ x, φ x * ((∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ x) *
          star (∫ y, ball ε x y • (∫ z, (ζ z) ^ (2 * (m + 1)) ∂κ y) ∂A₀)).re ∂A₀) /
          (4 * (m + 1 : ℝ) ^ 2 - 1) := by
    filter_upwards [self_mem_nhdsWithin, Ioo_mem_nhdsGT hr, hball_int_le] with ε hεpos hεr hε2
    exact chart_eps_series g ν κ hd hf U φ hφ_cont hφ_nn hφ_le hφ_supp e f hef ζ
      (fun z hz ↦ by simp [ζ, hz]) hζ_meas hζ_bd hεpos hεr.2 hmargin hε2
  refine Tendsto.congr' (heps_eq.mono fun _ h ↦ h.symm) ?_
  have hconst_lim : Tendsto (fun ε : ℝ ↦ (2 / π) * (∫ x, φ x * (∫ y, ball ε x y ∂A₀) ∂A₀))
      (𝓝[>] 0) (𝓝 ((2 / π) * (∫ x, φ x ∂A₀))) := by
    refine tendsto_const_nhds.mul ?_
    obtain ⟨C₀, hC₀⟩ := hball
    refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ (2 : ℝ))
      (Eventually.of_forall fun ε ↦ (hφ_cont.stronglyMeasurable.mul
        (measurable_ball_kernel g ε).stronglyMeasurable.integral_prod_right').aestronglyMeasurable)
      ?_ (integrable_const 2) ?_
    · filter_upwards [hball_int_le] with ε hε2
      refine Eventually.of_forall fun x ↦ ?_
      have h0 : 0 ≤ ∫ y, ball ε x y ∂A₀ :=
        integral_nonneg fun y ↦ by dsimp only [ball]; split_ifs <;> positivity
      rw [Real.norm_of_nonneg (mul_nonneg (hφ_nn x) h0)]
      exact (mul_le_of_le_one h0 (hφ_nn x) (hφ_le x) (hε2 x)) |> fun h ↦ by rwa [mul_comm] at h
    · refine Eventually.of_forall fun x ↦ ?_
      have h1 : Tendsto (fun ε : ℝ ↦ ∫ y, ball ε x y ∂A₀) (𝓝[>] 0) (𝓝 1) := by
        rw [Metric.tendsto_nhds]; intro δ hδ
        have hsm : ∀ᶠ ε in 𝓝[>] (0 : ℝ), |C₀| * ε ^ 2 < δ := by
          have h0 : Tendsto (fun ε : ℝ ↦ |C₀| * ε ^ 2) (𝓝 (0 : ℝ)) (𝓝 (|C₀| * (0 : ℝ) ^ 2)) :=
            tendsto_const_nhds.mul ((continuous_pow 2).continuousAt.tendsto)
          rw [zero_pow (by norm_num), mul_zero] at h0
          exact (h0.mono_left nhdsWithin_le_nhds).eventually (Iio_mem_nhds hδ)
        filter_upwards [hC₀, hsm] with ε hε hsm
        rw [Real.dist_eq]
        exact (hε x).trans_lt
          ((mul_le_mul_of_nonneg_right (le_abs_self C₀) (sq_nonneg ε)).trans_lt hsm)
      simpa [mul_one] using tendsto_const_nhds.mul h1
  exact hconst_lim.sub
    (chart_tsum_tendsto g κ hball φ hφ_cont hφ_nn hφ_le ζ hζ_meas hζ_bd hball_int_le)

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
    _root_.GrassmannianYangyang.angularFrameError g χ hg T hT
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
      let ⟨hUi, hφi_sm, hφi_nn, _, hφi_supp, hei_sm, hfi_sm, hefi, hmargini⟩ := hchart i
      chart_term_tendsto g ν κ hbind hfib hball (U i) hUi (φ i) hφi_sm.continuous
        hφi_nn (hφ_le i) hφi_supp (e i) (f i) hei_sm hfi_sm hefi r hr hmargini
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

end GrassmannianYangyang.Provider
