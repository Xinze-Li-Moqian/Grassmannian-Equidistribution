module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita
public import TauCeti.Geometry.Manifold.Riemannian.Distance
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Sectional.Basic
import GrassmannianYangyang.Provider.Paper.HyperbolicDiskMobius
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Artanh
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.Geometry.Manifold.IsManifold.Basic
import TauCeti.Geometry.Manifold.Riemannian.Covering.CartanHadamard
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Completeness
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.ConstantCurvature
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

public noncomputable section

open Bundle Complex CovariantDerivative Filter MeasureTheory Set TauCeti
open TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold Topology

namespace GrassmannianYangyang.Provider

local notation "Disk" => Metric.ball (0 : ℂ) 1
local notation "IC" => 𝓘(ℝ, ℂ)

private def diskOpens : TopologicalSpace.Opens ℂ := ⟨Disk, Metric.isOpen_ball⟩

private theorem norm_lt_one_of_mem_disk {z : ℂ} (hz : z ∈ Disk) : ‖z‖ < 1 := by
  simpa only [Metric.mem_ball, dist_zero_right] using hz

private theorem hasDerivAt_artanh_on {x : ℝ} (hx : x ∈ Ioo (-1 : ℝ) 1) :
    HasDerivAt Real.artanh (1 / (1 - x ^ 2)) x := by
  have hleft : 0 < 1 + x := by linarith [hx.1]
  have hright : 0 < 1 - x := by linarith [hx.2]
  have hp := ((hasDerivAt_id x).const_add (1 : ℝ)).log hleft.ne'
  have hm := ((hasDerivAt_id x).const_sub (1 : ℝ)).log hright.ne'
  have hdiff := (hp.sub hm).div_const 2
  have heq : (1 / (1 + x) - -1 / (1 - x)) / 2 = 1 / (1 - x ^ 2) := by
    have hprod : 1 - x ^ 2 ≠ 0 := by
      rw [show 1 - x ^ 2 = (1 + x) * (1 - x) by ring]
      exact mul_ne_zero hleft.ne' hright.ne'
    field_simp [hleft.ne', hright.ne', hprod]
    ring
  apply (show HasDerivAt (fun y ↦ (Real.log (1 + y) - Real.log (1 - y)) / 2)
    (1 / (1 - x ^ 2)) x by
      simpa only [heq, id_eq, Pi.sub_apply] using hdiff).congr_of_eventuallyEq
  filter_upwards [isOpen_Ioo.mem_nhds hx] with y hy
  have hy₁ : 0 < 1 + y := by linarith [hy.1]
  have hy₂ : 0 < 1 - y := by linarith [hy.2]
  rw [Real.artanh, Real.log_sqrt (div_nonneg hy₁.le hy₂.le), Real.log_div hy₁.ne' hy₂.ne']

private def radialScale (s : ℝ) : ℝ :=
  ∫ t in Ioc (0 : ℝ) 1, 2 / (1 - s * t ^ 2)

private theorem radialDenominator_pos {s t : ℝ} (hs : s < 1) (ht : t ∈ Icc (0 : ℝ) 1) :
    0 < 1 - s * t ^ 2 := by
  rcases le_or_gt s 0 with h | h
  · have := mul_nonpos_of_nonpos_of_nonneg h (sq_nonneg t)
    linarith
  · have ht' : t ^ 2 ≤ 1 := by nlinarith [ht.1, ht.2]
    have := mul_le_of_le_one_right h.le ht'
    linarith

private theorem radialScale_smooth :
    ContDiffOn ℝ ∞ radialScale (Iio 1) := by
  apply ContDiffOn.parametric_integral (f := fun s (t : ℝ) ↦ 2 / (1 - s * t ^ 2))
    isOpen_Iio isCompact_Icc Ioc_subset_Icc_self
  · apply ContDiffOn.div
    · exact contDiffOn_const
    · exact contDiffOn_const.sub (contDiff_fst.contDiffOn.mul (contDiff_snd.pow 2).contDiffOn)
    · exact fun ⟨s, t⟩ h ↦ (radialDenominator_pos h.1 h.2).ne'
  · exact ((measure_mono Ioc_subset_Icc_self).trans_lt isCompact_Icc.measure_lt_top).ne

private theorem radialScale_zero : radialScale 0 = 2 := by
  norm_num [radialScale]

private theorem radialScale_radius {r : ℝ} (hr : r ∈ Ioo (0 : ℝ) 1) :
    radialScale (r ^ 2) = 2 * Real.artanh r / r := by
  have hderiv : ∀ t ∈ uIcc (0 : ℝ) 1,
      HasDerivAt (fun q ↦ 2 * Real.artanh (r * q) / r) (2 / (1 - r ^ 2 * t ^ 2)) t := by
    intro t ht
    rw [uIcc_of_le zero_le_one] at ht
    have hrt : r * t ∈ Ioo (-1 : ℝ) 1 := by
      exact ⟨(by norm_num : (-1 : ℝ) < 0).trans_le (mul_nonneg hr.1.le ht.1),
        (mul_le_of_le_one_right hr.1.le ht.2).trans_lt hr.2⟩
    have h := (((hasDerivAt_artanh_on hrt).comp t
      ((hasDerivAt_id t).const_mul r)).const_mul 2).div_const r
    have heq : 2 * (1 / (1 - (r * t) ^ 2) * r) / r = 2 / (1 - r ^ 2 * t ^ 2) := by
      rw [mul_pow, ← mul_assoc, mul_div_cancel_right₀ _ hr.1.ne', mul_one_div]
    simpa only [heq, mul_one, Function.comp_apply] using h
  have hint : IntervalIntegrable (fun t : ℝ ↦ 2 / (1 - r ^ 2 * t ^ 2)) volume 0 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le zero_le_one]
    refine continuousOn_const.div (continuousOn_const.sub
      (continuousOn_const.mul (continuous_id.pow 2).continuousOn)) ?_
    intro t ht
    exact (radialDenominator_pos (by nlinarith [hr.1, hr.2]) ht).ne'
  rw [radialScale, ← intervalIntegral.integral_of_le zero_le_one,
    intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
  simp

private def radialMap (z : ℂ) : ℂ :=
  radialScale (‖z‖ ^ 2) • z

private theorem radialMap_smooth : ContDiffOn ℝ ∞ radialMap Disk := by
  apply ContDiffOn.smul (radialScale_smooth.comp (contDiff_norm_sq ℝ).contDiffOn ?_)
    contDiffOn_id
  intro z hz
  have hz' : ‖z‖ < 1 := by simpa only [Metric.mem_ball, dist_zero_right] using hz
  exact show ‖z‖ ^ 2 < 1 by nlinarith [norm_nonneg z]

private theorem norm_radialMap {z : ℂ} (hz : ‖z‖ < 1) :
    ‖radialMap z‖ = 2 * Real.artanh ‖z‖ := by
  by_cases hzero : z = 0
  · simp [hzero, radialMap]
  have hr : 0 < ‖z‖ := norm_pos_iff.mpr hzero
  rw [radialMap, norm_smul, radialScale_radius ⟨hr, hz⟩, Real.norm_eq_abs,
    abs_of_nonneg (div_nonneg (mul_nonneg (by norm_num) (Real.artanh_nonneg hr.le)) hr.le),
    div_mul_cancel₀ _ hr.ne']

private def inverseRadius (z : ℂ) : ℝ :=
  Real.tanh (‖z‖ / 2)

private theorem inverseRadius_nonneg (z : ℂ) : 0 ≤ inverseRadius z := by
  unfold inverseRadius
  rw [Real.tanh_eq_sinh_div_cosh]
  exact div_nonneg (Real.sinh_nonneg_iff.mpr (by positivity)) (Real.cosh_pos _).le

private theorem inverseRadius_lt_one (z : ℂ) : inverseRadius z < 1 :=
  Real.tanh_lt_one _

private theorem inverseRadius_continuous : Continuous inverseRadius := by
  unfold inverseRadius
  simp only [Real.tanh_eq_sinh_div_cosh]
  have h : Continuous (fun z : ℂ ↦ ‖z‖ / 2) := continuous_norm.div_const 2
  exact (Real.continuous_sinh.comp h).div (Real.continuous_cosh.comp h)
    (fun _ ↦ (Real.cosh_pos _).ne')

private def radialInverse (z : ℂ) : ℂ :=
  (inverseRadius z / ‖z‖) • z

private theorem norm_radialInverse (z : ℂ) : ‖radialInverse z‖ = inverseRadius z := by
  by_cases hz : z = 0
  · simp [radialInverse, inverseRadius, hz]
  rw [radialInverse, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (div_nonneg (inverseRadius_nonneg z) (norm_nonneg z)),
    div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hz)]

private theorem radialInverse_continuous : Continuous radialInverse := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z = 0
  · subst z
    rw [ContinuousAt, show radialInverse 0 = 0 by simp [radialInverse]]
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    simp_rw [norm_radialInverse]
    have ht : Tendsto inverseRadius (𝓝 (0 : ℂ)) (𝓝 (inverseRadius 0)) :=
      inverseRadius_continuous.continuousAt
    rwa [show inverseRadius (0 : ℂ) = 0 by simp [inverseRadius]] at ht
  · exact (inverseRadius_continuous.continuousAt.div continuous_norm.continuousAt
      (norm_ne_zero_iff.mpr hz)).smul continuousAt_id

private theorem radialInverse_radialMap {z : ℂ} (hz : ‖z‖ < 1) :
    radialInverse (radialMap z) = z := by
  by_cases hzero : z = 0
  · simp [hzero, radialMap, radialInverse]
  have hr : 0 < ‖z‖ := norm_pos_iff.mpr hzero
  have ht : inverseRadius (radialMap z) = ‖z‖ := by
    rw [inverseRadius, norm_radialMap hz, mul_div_cancel_left₀ _ two_ne_zero,
      Real.tanh_artanh ⟨(by norm_num : (-1 : ℝ) < 0).trans hr, hz⟩]
  rw [radialInverse, ht, norm_radialMap hz, radialMap, radialScale_radius ⟨hr, hz⟩, smul_smul]
  have ha : 0 < Real.artanh ‖z‖ := Real.artanh_pos ⟨hr, hz⟩
  rw [div_mul_div_cancel₀ (by positivity : (2 : ℝ) * Real.artanh ‖z‖ ≠ 0),
    div_self hr.ne', one_smul]

private theorem radialMap_radialInverse (z : ℂ) : radialMap (radialInverse z) = z := by
  by_cases hzero : z = 0
  · simp [hzero, radialMap, radialInverse]
  have htr : 2 * Real.artanh (inverseRadius z) = ‖z‖ := by
    rw [inverseRadius, Real.artanh_tanh]
    ring
  have hr : 0 < ‖z‖ := norm_pos_iff.mpr hzero
  have hi : 0 < inverseRadius z := by
    refine (inverseRadius_nonneg z).lt_of_ne ?_
    intro he
    rw [← he, Real.artanh_zero, mul_zero] at htr
    exact hr.ne' htr.symm
  rw [radialMap, norm_radialInverse, radialScale_radius ⟨hi, inverseRadius_lt_one z⟩,
    htr, radialInverse, smul_smul, div_mul_div_cancel₀ hi.ne', div_self hr.ne', one_smul]

private def radialHomeomorph : Disk ≃ₜ ℂ where
  toFun z := radialMap z
  invFun z := ⟨radialInverse z, Metric.mem_ball.mpr
    (by rw [dist_zero_right, norm_radialInverse]; exact inverseRadius_lt_one z)⟩
  left_inv z := Subtype.ext (radialInverse_radialMap
    (by simpa only [Metric.mem_ball, dist_zero_right] using z.property))
  right_inv := radialMap_radialInverse
  continuous_toFun := radialMap_smooth.continuousOn.domRestrict
  continuous_invFun := radialInverse_continuous.subtype_mk _

private def radialPartial : OpenPartialHomeomorph ℂ ℂ where
  toFun := radialMap
  invFun := radialInverse
  source := Disk
  target := univ
  map_source' := fun _ _ ↦ trivial
  map_target' := fun z _ ↦ Metric.mem_ball.mpr
    (by rw [dist_zero_right, norm_radialInverse]; exact inverseRadius_lt_one z)
  left_inv' := fun _ hz ↦ radialInverse_radialMap (norm_lt_one_of_mem_disk hz)
  right_inv' := fun z _ ↦ radialMap_radialInverse z
  open_source := Metric.isOpen_ball
  open_target := isOpen_univ
  continuousOn_toFun := radialMap_smooth.continuousOn
  continuousOn_invFun := radialInverse_continuous.continuousOn

private def radialDiffeomorph
    (hinj : ∀ z ∈ Disk, Function.Injective (fderiv ℝ radialMap z)) :
    diskOpens ≃ₘ^∞⟮IC, IC⟯ ℂ where
  toEquiv := radialHomeomorph.toEquiv
  contMDiff_toFun z := contMDiffAt_subtype_iff.mpr
    ((radialMap_smooth z z.property).contDiffAt
      (Metric.isOpen_ball.mem_nhds z.property)).contMDiffAt
  contMDiff_invFun := by
    apply (TauCeti.ContMDiff.subtypeVal_comp_iff diskOpens _).mp
    intro w
    have hw : w ∈ radialPartial.target := mem_univ _
    have hz : radialInverse w ∈ Disk := radialPartial.map_target hw
    let D := fderiv ℝ radialMap (radialInverse w)
    have hD : Function.Injective D := hinj _ hz
    let A := ContinuousLinearEquiv.ofBijective D (LinearMap.ker_eq_bot.mpr hD)
      (LinearMap.range_eq_top.mpr (LinearMap.injective_iff_surjective.mp hD))
    have hs := (radialMap_smooth _ hz).contDiffAt (Metric.isOpen_ball.mem_nhds hz)
    have ha : HasFDerivAt radialPartial (A : ℂ →L[ℝ] ℂ) (radialPartial.symm w) :=
      (hs.differentiableAt (by simp)).hasFDerivAt
    exact (radialPartial.contDiffAt_symm hw ha hs).contMDiffAt

private def diskDiffeomorph (μ : OpenPartialHomeomorph ℂ ℂ)
    (hsrc : μ.source = Disk) (htgt : μ.target = Disk)
    (hf : ∀ z ∈ Disk, ContDiffAt ℝ ∞ μ z)
    (hg : ∀ z ∈ Disk, ContDiffAt ℝ ∞ μ.symm z) :
    diskOpens ≃ₘ^∞⟮IC, IC⟯ diskOpens where
  toFun z := ⟨μ z, show μ z ∈ Disk from htgt ▸ μ.map_source (hsrc.symm ▸ z.property)⟩
  invFun z := ⟨μ.symm z, show μ.symm z ∈ Disk from hsrc ▸ μ.map_target (htgt.symm ▸ z.property)⟩
  left_inv z := Subtype.ext (μ.left_inv (hsrc.symm ▸ z.property))
  right_inv z := Subtype.ext (μ.right_inv (htgt.symm ▸ z.property))
  contMDiff_toFun := (TauCeti.ContMDiff.subtypeVal_comp_iff diskOpens _).mp fun z ↦
    contMDiffAt_subtype_iff.mpr (hf z z.property).contMDiffAt
  contMDiff_invFun := (TauCeti.ContMDiff.subtypeVal_comp_iff diskOpens _).mp fun z ↦
    contMDiffAt_subtype_iff.mpr (hg z z.property).contMDiffAt

private theorem radialMap_contDiffAt {z : ℂ} (hz : ‖z‖ < 1) : ContDiffAt ℝ ∞ radialMap z :=
  radialMap_smooth.contDiffAt (Metric.isOpen_ball.mem_nhds
    (by simpa only [Metric.mem_ball, dist_zero_right] using hz))

private theorem radialMap_fderiv_perpendicular {z : ℂ} (hz : ‖z‖ < 1) {v : ℂ}
    (hv : ⟪z, v⟫_ℝ = 0) :
    fderiv ℝ radialMap z v = radialScale (‖z‖ ^ 2) • v := by
  have hs : ‖z‖ ^ 2 ∈ Iio (1 : ℝ) := by
    change ‖z‖ ^ 2 < 1
    nlinarith [norm_nonneg z]
  have hF := ((radialScale_smooth.contDiffAt (isOpen_Iio.mem_nhds hs)).differentiableAt
    (by simp)).hasFDerivAt.comp z (hasStrictFDerivAt_norm_sq z).hasFDerivAt
  have hmul := (hF.smul (hasFDerivAt_id z)).fderiv
  change fderiv ℝ radialMap z = _ at hmul
  rw [hmul]
  simp [hv, innerSL_apply_apply]

private theorem radialMap_fderiv_radial {z : ℂ} (hz₀ : z ≠ 0) (hz₁ : ‖z‖ < 1) :
    fderiv ℝ radialMap z z = (2 / (1 - ‖z‖ ^ 2)) • z := by
  have hr : 0 < ‖z‖ := norm_pos_iff.mpr hz₀
  have hρ : (‖z‖ : ℝ) ∈ Ioo (-1 : ℝ) 1 := ⟨(by norm_num : (-1 : ℝ) < 0).trans hr, hz₁⟩
  have hpath : HasDerivAt (fun t : ℝ ↦ t • z) z 1 := by
    simpa only [id_eq, one_smul] using (hasDerivAt_id (1 : ℝ)).smul_const z
  have h := ((radialMap_contDiffAt hz₁).differentiableAt (by simp)).hasFDerivAt
  have hcomp := h.comp_hasDerivAt_of_eq (1 : ℝ) hpath (one_smul ℝ z).symm
  have hformula : (fun t : ℝ ↦ radialMap (t • z)) =ᶠ[𝓝 1]
      fun t ↦ (2 * Real.artanh (t * ‖z‖) / ‖z‖) • z := by
    have hpos : ∀ᶠ t : ℝ in 𝓝 1, 0 < t :=
      isOpen_Ioi.mem_nhds (by norm_num : (1 : ℝ) ∈ Ioi 0)
    have hlt : ∀ᶠ t : ℝ in 𝓝 1, t * ‖z‖ < 1 :=
      ((continuous_id.mul continuous_const).continuousAt (x := (1 : ℝ))).eventually_lt
        continuousAt_const (by simpa only [Pi.mul_apply, id_eq, one_mul] using hz₁)
    filter_upwards [hpos, hlt] with t ht htr
    have htr₀ : 0 < t * ‖z‖ := mul_pos ht hr
    rw [radialMap, norm_smul, Real.norm_eq_abs, abs_of_pos ht,
      radialScale_radius ⟨htr₀, htr⟩, smul_smul]
    congr 1
    field_simp [ht.ne', hr.ne']
  have hs : HasDerivAt (fun t : ℝ ↦ t * ‖z‖) ‖z‖ 1 := by
    simpa only [id_eq, one_mul] using (hasDerivAt_id (1 : ℝ)).mul_const ‖z‖
  have hs' : HasDerivAt (fun t : ℝ ↦ Real.artanh (t * ‖z‖))
      ((1 / (1 - ‖z‖ ^ 2)) * ‖z‖) 1 :=
    (hasDerivAt_artanh_on hρ).comp_of_eq 1 hs (one_mul _).symm
  have heq : 2 * (1 / (1 - ‖z‖ ^ 2) * ‖z‖) / ‖z‖ = 2 / (1 - ‖z‖ ^ 2) := by
    rw [← mul_assoc, mul_div_cancel_right₀ _ hr.ne', mul_one_div]
  have ht := ((hs'.const_mul 2).div_const ‖z‖).smul_const z
  exact (hcomp.congr_of_eventuallyEq hformula.symm).unique (by simpa only [heq] using ht)

private theorem radialMap_fderiv_zero (v : ℂ) : fderiv ℝ radialMap 0 v = (2 : ℝ) • v := by
  have h := radialMap_fderiv_perpendicular (z := 0) (by simp) (v := v) (by simp)
  rw [norm_zero, (show (0 : ℝ) ^ 2 = 0 by norm_num), radialScale_zero] at h
  exact h

private def diskWeight (z : ℂ) : ℝ := 2 / (1 - ‖z‖ ^ 2)

private theorem diskWeight_pos {z : ℂ} (hz : ‖z‖ < 1) : 0 < diskWeight z := by
  exact div_pos (by norm_num) (by nlinarith [norm_nonneg z])

private theorem norm_linear_map_of_radial
    {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] (L : ℂ →L[ℝ] F)
    {z : ℂ} (hz : z ≠ 0) {c : ℝ} (hc : 0 ≤ c)
    (hr : ‖L z‖ = c * ‖z‖)
    (hn : ∀ w : ℂ, ⟪z, w⟫_ℝ = 0 → ‖L w‖ = c * ‖w‖)
    (ho : ∀ w : ℂ, ⟪z, w⟫_ℝ = 0 → ⟪L z, L w⟫_ℝ = 0) (v : ℂ) :
    ‖L v‖ = c * ‖v‖ := by
  let a := ⟪z, v⟫_ℝ / ‖z‖ ^ 2
  let w := v - a • z
  have hz' : ‖z‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.mpr hz)
  have hw : ⟪z, w⟫_ℝ = 0 := by
    change ⟪z, v - a • z⟫_ℝ = 0
    rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq]
    exact sub_eq_zero.mpr ((div_mul_cancel₀ _ hz').symm)
  have hv : a • z + w = v := by simp [w]
  rw [← hv, ← sq_eq_sq₀ (norm_nonneg _) (mul_nonneg hc (norm_nonneg _))]
  rw [L.map_add, L.map_smul, mul_pow, norm_add_sq_real, norm_add_sq_real,
    real_inner_smul_left, real_inner_smul_left, ho w hw, hw, hn w hw, norm_smul, norm_smul, hr]
  ring

private theorem angular_scale {ρ r s : ℝ} (hρ : ρ ∈ Ioo (0 : ℝ) 1)
    (hr : r = 2 * Real.artanh ρ) (hs : r = s * ρ) :
    |TauCeti.curvatureSine (-1 * r ^ 2) 1| * s = 2 / (1 - ρ ^ 2) := by
  have hrpos : 0 < r := by
    rw [hr]
    exact mul_pos (by norm_num) (Real.artanh_pos hρ)
  have hρ' : ρ ∈ Ioo (-1 : ℝ) 1 := ⟨(by norm_num : (-1 : ℝ) < 0).trans hρ.1, hρ.2⟩
  have hpos : 0 < 1 - ρ ^ 2 := by nlinarith [hρ.1, hρ.2]
  have hmodel := congrArg abs (TauCeti.mul_curvatureSine_mul_sq (-1) r 1)
  rw [abs_mul, abs_of_pos hrpos, mul_one,
    TauCeti.curvatureSine_of_neg (by norm_num : (-1 : ℝ) < 0)] at hmodel
  rw [show -(-1 : ℝ) = 1 by norm_num, Real.sqrt_one, one_mul, div_one,
    abs_of_nonneg (Real.sinh_nonneg_iff.mpr hrpos.le)] at hmodel
  have hsinh : Real.sinh r = (2 / (1 - ρ ^ 2)) * ρ := by
    rw [hr, Real.sinh_two_mul, Real.sinh_artanh hρ', Real.cosh_artanh hρ']
    rw [mul_assoc, div_mul_div_comm, mul_one, ← sq, Real.sq_sqrt hpos.le]
    ring
  apply mul_right_cancel₀ hρ.1.ne'
  calc
    _ = r * |TauCeti.curvatureSine (-1 * r ^ 2) 1| := by rw [hs]; ring
    _ = _ := hmodel.trans hsinh

section Exponential

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {N : Type*} [MetricSpace N] [ChartedSpace B N]
  [IsManifold 𝓘(ℝ, B) ∞ N]
  [RiemannianBundle (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) N] [CompleteSpace N]

local notation "I" => 𝓘(ℝ, B)

private def expDerivative (p : N) (v : TangentSpace I p) :
    TangentSpace I p →L[ℝ] TangentSpace I (riemannianExp I N p v) :=
  mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I N p) v

private theorem expDerivative_radial_normal (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    {u w : TangentSpace I p} (hw : ⟪u, w⟫_ℝ = 0) {s c : ℝ} (hs : 0 < s)
    (hc : |curvatureSine (-1 * ‖s • u‖ ^ 2) 1| * s = c) :
    let D := expDerivative p (s • u)
    ‖D u‖ = ‖u‖ ∧ ‖D (s • w)‖ = c * ‖w‖ ∧ ⟪D u, D (s • w)⟫_ℝ = 0 := by
  let D := expDerivative p (s • u)
  have hd : s • u ∈ expDomain I N p := by simp [expDomain_eq_univ_of_completeSpace]
  have hrad := norm_mfderiv_riemannianExp_radial hd
  change ‖D (s • u)‖ = ‖s • u‖ at hrad
  rw [map_smul, norm_smul, norm_smul, Real.norm_eq_abs, abs_of_pos hs] at hrad
  have hnormal : ⟪s • w, s • u⟫_ℝ = 0 := by
    have hw' : ⟪w, u⟫_ℝ = 0 := (real_inner_comm u w).trans hw
    rw [real_inner_smul_left, real_inner_smul_right, hw', mul_zero, mul_zero]
  have hang := norm_mfderiv_riemannianExp_of_inner_eq_zero_of_hasSectionalCurvatureAt hd
    (fun _ _ ↦ hK.hasSectionalCurvatureAt _) (s • w) hnormal
  change ‖D (s • w)‖ = |curvatureSine (-1 * ‖s • u‖ ^ 2) 1| * ‖s • w‖ at hang
  have hwNorm : ‖s • w‖ = s * ‖w‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hs]
  rw [hwNorm, ← mul_assoc, hc] at hang
  exact ⟨mul_left_cancel₀ hs.ne' hrad, hang, inner_mfderiv_riemannianExp_radial_angular hd hw⟩

private theorem expDerivative_norm_zero (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1)) (w : TangentSpace I p) :
    ‖expDerivative p 0 w‖ = ‖w‖ := by
  have hd : (0 : TangentSpace I p) ∈ expDomain I N p := by
    simp [expDomain_eq_univ_of_completeSpace]
  have h := norm_mfderiv_riemannianExp_of_inner_eq_zero_of_hasSectionalCurvatureAt hd
    (fun _ _ ↦ hK.hasSectionalCurvatureAt _) w (by simp)
  change ‖expDerivative p 0 w‖ = _ at h
  simpa only [norm_zero, zero_pow (by decide : (2 : ℕ) ≠ 0), mul_zero,
    curvatureSine_zero_left, abs_one, one_mul] using h

private theorem radial_exponential_norm (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (L : ℂ ≃ₗᵢ[ℝ] TangentSpace I p) (z v : ℂ) (hz : ‖z‖ < 1) :
    ‖expDerivative p (L (radialMap z)) (L (fderiv ℝ radialMap z v))‖ =
      diskWeight z * ‖v‖ := by
  by_cases hzero : z = 0
  · subst z
    rw [radialMap_fderiv_zero, show radialMap (0 : ℂ) = 0 by simp [radialMap],
      L.map_zero, L.map_smul, map_smul, norm_smul, expDerivative_norm_zero p hK,
      L.norm_map]
    norm_num [diskWeight]
  let s := radialScale (‖z‖ ^ 2)
  have hzpos : 0 < ‖z‖ := norm_pos_iff.mpr hzero
  have hs : 0 < s := by
    change 0 < radialScale (‖z‖ ^ 2)
    rw [radialScale_radius ⟨hzpos, hz⟩]
    exact div_pos (mul_pos (by norm_num) (Real.artanh_pos ⟨hzpos, hz⟩)) hzpos
  have heq : L (radialMap z) = s • L z := by
    simp only [radialMap, map_smul, s]
  rw [heq]
  let D := expDerivative p (s • L z)
  let T := (D.comp L.toContinuousLinearEquiv.toContinuousLinearMap).comp (fderiv ℝ radialMap z)
  have hscale : |curvatureSine (-1 * ‖s • L z‖ ^ 2) 1| * s = diskWeight z := by
    have hr : ‖s • L z‖ = s * ‖z‖ := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos hs, LinearIsometryEquiv.norm_map]
    have ha : ‖s • L z‖ = 2 * Real.artanh ‖z‖ := by
      rw [hr, show s = radialScale (‖z‖ ^ 2) from rfl, radialScale_radius ⟨hzpos, hz⟩,
        div_mul_cancel₀ _ hzpos.ne']
    exact angular_scale ⟨hzpos, hz⟩ ha hr
  have hdiag (w : ℂ) (hw : ⟪z, w⟫_ℝ = 0) :=
    expDerivative_radial_normal p hK (u := L z) (w := L w)
      (by simpa using hw) hs hscale
  have hradial : T z = diskWeight z • D (L z) := by
    change D (L (fderiv ℝ radialMap z z)) = _
    rw [radialMap_fderiv_radial hzero hz, map_smul, map_smul]
    rfl
  have hnormal (w : ℂ) (hw : ⟪z, w⟫_ℝ = 0) : T w = D (s • L w) := by
    change D (L (fderiv ℝ radialMap z w)) = _
    rw [radialMap_fderiv_perpendicular hz hw, map_smul]
  apply norm_linear_map_of_radial T hzero (diskWeight_pos hz).le
  · rw [hradial, norm_smul, Real.norm_eq_abs, abs_of_pos (diskWeight_pos hz),
      (hdiag 0 (inner_zero_right z)).1, LinearIsometryEquiv.norm_map]
  · intro w hw
    rw [hnormal w hw, (hdiag w hw).2.1, LinearIsometryEquiv.norm_map]
  · intro w hw
    rw [hradial, hnormal w hw, real_inner_smul_left, (hdiag w hw).2.2, mul_zero]

private theorem radialMap_fderiv_injective (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (L : ℂ ≃ₗᵢ[ℝ] TangentSpace I p) (z : ℂ) (hz : z ∈ Disk) :
    Function.Injective (fderiv ℝ radialMap z) := by
  apply (LinearMap.ker_eq_bot (f := (fderiv ℝ radialMap z).toLinearMap)).mp
  rw [LinearMap.ker_eq_bot']
  intro v hv
  have hz' := norm_lt_one_of_mem_disk hz
  have h := radial_exponential_norm p hK L z v hz'
  change fderiv ℝ radialMap z v = 0 at hv
  rw [hv, map_zero, map_zero, norm_zero] at h
  exact norm_eq_zero.mp ((mul_eq_zero.mp h.symm).resolve_left (diskWeight_pos hz').ne')

variable [SimplyConnectedSpace N]

omit [IsRiemannianManifold I N] [CompleteSpace N] [SimplyConnectedSpace N] in
private theorem curvature_nonpos
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (x : N) (u w : TangentSpace I x) (huw : LinearIndependent ℝ ![u, w]) :
    (leviCivitaConnection I N).sectionalCurvature (isMetricCompatible_leviCivitaConnection I)
      x u w ≤ 0 := ((hK.hasSectionalCurvatureAt x).sectionalCurvature_eq u w huw).trans_le
        (by norm_num)

private def exponentialDiskChart (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (L : ℂ ≃ₗᵢ[ℝ] TangentSpace I p) : diskOpens ≃ₘ^∞⟮IC, I⟯ N :=
  ((radialDiffeomorph (radialMap_fderiv_injective p hK L)).trans
    L.toContinuousLinearEquiv.toDiffeomorph).trans
      (cartanHadamardDiffeomorph (curvature_nonpos hK) p)

private theorem exponentialDiskChart_apply (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (L : ℂ ≃ₗᵢ[ℝ] TangentSpace I p) (z : diskOpens) :
    exponentialDiskChart p hK L z = riemannianExp I N p (L (radialMap z)) := by
  simp only [exponentialDiskChart, Diffeomorph.coe_trans, coe_cartanHadamardDiffeomorph]
  rfl

private theorem exponentialMap_norm (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (L : ℂ ≃ₗᵢ[ℝ] TangentSpace I p) (z : ℂ) (hz : z ∈ Disk) (v : ℂ) :
    ‖mfderiv IC I (riemannianExp I N p ∘ (L ∘ radialMap)) z v‖ =
      diskWeight z * ‖v‖ := by
  have hrad : ContDiffAt ℝ ∞ radialMap z :=
    (radialMap_smooth z hz).contDiffAt (Metric.isOpen_ball.mem_nhds hz)
  have hexp := (cartanHadamardDiffeomorph (curvature_nonpos hK) p).contMDiff.mdifferentiableAt
    (by simp : (∞ : ℕ∞ω) ≠ 0) (x := L (radialMap z))
  rw [coe_cartanHadamardDiffeomorph] at hexp
  have hlin : MDifferentiableAt IC 𝓘(ℝ, TangentSpace I p) (L ∘ radialMap) z :=
    ((L.toContinuousLinearEquiv.contDiff.comp_contDiffAt z hrad).differentiableAt
      (by simp)).mdifferentiableAt
  have hdiff : mfderiv IC 𝓘(ℝ, TangentSpace I p) (L ∘ radialMap) z v =
      L (fderiv ℝ radialMap z v) := by
    have h := mfderiv_eq_fderiv (𝕜 := ℝ) (f := L ∘ radialMap) (x := z)
    calc
      _ = fderiv ℝ (L.toContinuousLinearEquiv.toContinuousLinearMap ∘ radialMap) z v :=
        DFunLike.congr_fun h (show TangentSpace IC z from v)
      _ = _ := by
        rw [L.toContinuousLinearEquiv.toContinuousLinearMap.fderiv_comp_left
          (hrad.differentiableAt (by simp)), ContinuousLinearMap.comp_apply]
        rfl
  calc
    _ = ‖expDerivative p (L (radialMap z))
        (mfderiv IC 𝓘(ℝ, TangentSpace I p) (L ∘ radialMap) z v)‖ :=
      congrArg norm (mfderiv_comp_apply z hexp hlin v)
    _ = _ := by
      rw [hdiff]
      exact radial_exponential_norm p hK L z v (norm_lt_one_of_mem_disk hz)

private theorem exponentialDiskChart_norm (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (L : ℂ ≃ₗᵢ[ℝ] TangentSpace I p) (z : diskOpens) (v : TangentSpace IC z) :
    ‖mfderiv IC I (exponentialDiskChart p hK L) z v‖ =
      diskWeight z * @Norm.norm ℂ inferInstance v := by
  have hfun : ⇑(exponentialDiskChart p hK L) =
      (riemannianExp I N p ∘ (L ∘ radialMap)) ∘ Subtype.val :=
    funext (exponentialDiskChart_apply p hK L)
  rw [hfun, mfderiv_comp_subtype_val_apply]
  exact exponentialMap_norm p hK L z z.property v

private def diskConjugate (Φ : diskOpens ≃ₘ^∞⟮IC, I⟯ N)
    (τ : diskOpens ≃ₘ^∞⟮IC, IC⟯ diskOpens)
    (hmetric : ∀ z (v : TangentSpace IC z),
      ‖mfderiv IC I Φ (τ z) (mfderiv IC IC τ z v)‖ = ‖mfderiv IC I Φ z v‖) :
    RiemannianIsometry I I N N where
  toDiffeomorph := (Φ.symm.trans τ).trans Φ
  inner_mfderiv' := by
    let F := (Φ.symm.trans τ).trans Φ
    have hcomp : F ∘ Φ = Φ ∘ τ := by
      funext z
      simp [F]
    have hnorm (x : N) (v : TangentSpace I x) : ‖mfderiv I I F x v‖ = ‖v‖ := by
      obtain ⟨z, rfl⟩ := Φ.surjective x
      let A := Φ.mfderivToContinuousLinearEquiv (by simp) z
      obtain ⟨u, rfl⟩ := A.surjective v
      rw [show Φ.toEquiv z = Φ z from rfl,
        show A u = mfderiv IC I Φ z u from Φ.mfderivToContinuousLinearEquiv_apply (by simp) z u]
      calc
        _ = ‖mfderiv IC I (F ∘ Φ) z u‖ := by
          rw [mfderiv_comp_apply z ((F.mdifferentiable (by simp)) _)
            ((Φ.mdifferentiable (by simp)) _)]
        _ = ‖mfderiv IC I (Φ ∘ τ) z u‖ :=
          congrArg (fun f ↦ ‖mfderiv IC I f z u‖) hcomp
        _ = _ := by
          rw [mfderiv_comp_apply z ((Φ.mdifferentiable (by simp)) _)
            ((τ.mdifferentiable (by simp)) _)]
          exact hmetric z u
    intro x u v
    change ⟪mfderiv I I F x u, mfderiv I I F x v⟫_ℝ = ⟪u, v⟫_ℝ
    rw [real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
      ← map_add, hnorm, hnorm, hnorm,
      real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two]

private theorem mobius_weighted_norm {μ : OpenPartialHomeomorph ℂ ℂ}
    (hsrc : μ.source = Disk) (htgt : μ.target = Disk)
    (hf : ∀ z ∈ Disk, ContDiffAt ℝ ∞ μ z)
    (hg : ∀ z ∈ Disk, ContDiffAt ℝ ∞ μ.symm z)
    (hderiv : ∀ z ∈ Disk, ∀ v : ℂ,
      (1 - ‖z‖ ^ 2) * ‖fderiv ℝ μ z v‖ = (1 - ‖μ z‖ ^ 2) * ‖v‖)
    (z : diskOpens) (v : TangentSpace IC z) :
    let τ := diskDiffeomorph μ hsrc htgt hf hg
    diskWeight (τ z) * @Norm.norm ℂ inferInstance (mfderiv IC IC τ z v) =
      diskWeight z * @Norm.norm ℂ inferInstance v := by
  let τ := diskDiffeomorph μ hsrc htgt hf hg
  have heq : Subtype.val ∘ τ = μ ∘ Subtype.val := rfl
  have hdiff := mfderiv_apply_of_subtype_val_comp_eq («I» := IC) (I' := IC) (x := z) heq v
  rw [mfderiv_eq_fderiv] at hdiff
  change mfderiv IC IC τ z v = fderiv ℝ μ z v at hdiff
  change diskWeight (μ z) * @Norm.norm ℂ inferInstance (mfderiv IC IC τ z v) = _
  rw [hdiff]
  have ha : 1 - ‖(z : ℂ)‖ ^ 2 ≠ 0 := (sub_pos.mpr (by
    nlinarith [norm_lt_one_of_mem_disk z.property, norm_nonneg (z : ℂ)])).ne'
  have hμz : ‖μ z‖ < 1 := norm_lt_one_of_mem_disk (τ z).property
  have hb : 1 - ‖μ z‖ ^ 2 ≠ 0 := (sub_pos.mpr (by nlinarith [norm_nonneg (μ z)])).ne'
  unfold diskWeight
  field_simp [ha, hb]
  linear_combination hderiv z z.property v

private theorem exponential_radius (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) (-1))
    (v : TangentSpace I p) :
    Manifold.riemannianEDist I p (riemannianExp I N p v) = ENNReal.ofReal ‖v‖ := by
  have ht : geodesicInterval I N p v = univ :=
    (isGeodesicallyCompleteAt_of_completeSpace p).geodesicInterval_eq_univ v
  have hzero : (0 : ℝ) ∈ geodesicInterval I N p v := ht ▸ mem_univ _
  have hone : (1 : ℝ) ∈ geodesicInterval I N p v := ht ▸ mem_univ _
  have hlen := pathELength_riemannianExp_smul_of_mem_geodesicInterval hzero hone
  have hgeo := isGeodesicCurveOn_riemannianExp_smul_Icc zero_lt_one hzero hone
  rw [cartanHadamard_pathELength_eq_edist (curvature_nonpos hK) hgeo
    (p := p) (q := riemannianExp I N p v) (by simp) (by simp),
    IsRiemannianManifold.out («I» := I)] at hlen
  simpa [← ofReal_norm] using hlen

end Exponential

universe u v

/-- A complete simply connected Riemannian surface of curvature minus one admits global
Poincaré disk coordinates with the intrinsic two-point distance formula. -/
theorem hyperbolicDiskModel
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (Module.finrank ℝ B = 2)]
    {N : Type v} [MetricSpace N] [ChartedSpace B N] [IsManifold 𝓘(ℝ, B) ∞ N]
    [RiemannianBundle (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsRiemannianManifold 𝓘(ℝ, B) N] [CompleteSpace N] [SimplyConnectedSpace N]
    (hK : (leviCivitaConnection 𝓘(ℝ, B) N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection 𝓘(ℝ, B)) (-1)) :
    ∃ e : N ≃ₜ Metric.ball (0 : ℂ) 1, ∀ x y : N,
      let z : ℂ := (e x).val
      let w : ℂ := (e y).val
      Manifold.riemannianEDist 𝓘(ℝ, B) x y =
        ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))) := by
  let p : N := Classical.choice inferInstance
  have hdim : Module.finrank ℝ (TangentSpace 𝓘(ℝ, B) p) = 2 :=
    (TauCeti.finrank_tangentSpace p).trans (Fact.out : Module.finrank ℝ B = 2)
  let L : ℂ ≃ₗᵢ[ℝ] TangentSpace 𝓘(ℝ, B) p :=
    Complex.isometryOfOrthonormal
      ((stdOrthonormalBasis ℝ (TangentSpace 𝓘(ℝ, B) p)).reindex (finCongr hdim))
  let Φ := exponentialDiskChart p hK L
  let z₀ : diskOpens := ⟨0, by simp [diskOpens]⟩
  have hzero : Φ z₀ = p := by
    rw [exponentialDiskChart_apply]
    simp [z₀, radialMap]
  have hradius (z : diskOpens) :
      Manifold.riemannianEDist 𝓘(ℝ, B) (Φ z₀) (Φ z) =
        ENNReal.ofReal (2 * Real.artanh ‖(z : ℂ)‖) := by
    rw [hzero, exponentialDiskChart_apply, exponential_radius p hK, L.norm_map,
      norm_radialMap (norm_lt_one_of_mem_disk z.property)]
  have hformula (a b : diskOpens) :
      Manifold.riemannianEDist 𝓘(ℝ, B) (Φ a) (Φ b) =
        ENNReal.ofReal (2 * Real.arsinh
          (‖(a : ℂ) - b‖ / Real.sqrt ((1 - ‖(a : ℂ)‖ ^ 2) * (1 - ‖(b : ℂ)‖ ^ 2)))) := by
    obtain ⟨μ, hsrc, htgt, hμa, hf, hg, hderiv, hratio⟩ :=
      Internal.diskMobiusGeometry a (norm_lt_one_of_mem_disk a.property)
    let τ := diskDiffeomorph μ hsrc htgt hf hg
    have hpres (z : diskOpens) (v : TangentSpace IC z) :
        ‖mfderiv IC 𝓘(ℝ, B) Φ (τ z) (mfderiv IC IC τ z v)‖ =
          ‖mfderiv IC 𝓘(ℝ, B) Φ z v‖ :=
      (exponentialDiskChart_norm p hK L (τ z) _).trans
        ((mobius_weighted_norm hsrc htgt hf hg hderiv z v).trans
          (exponentialDiskChart_norm p hK L z v).symm)
    let S := diskConjugate Φ τ hpres
    have hSa (z : diskOpens) : S (Φ z) = Φ (τ z) := by
      change Φ (τ (Φ.symm (Φ z))) = Φ (τ z)
      rw [Φ.symm_apply_apply]
    have hτa : τ a = z₀ := Subtype.ext hμa
    have hdist := S.riemannianEDist_eq (Φ a) (Φ b)
    rw [hSa, hSa, hτa, hradius] at hdist
    rw [← hdist, ← hratio b b.property]
    have hb : ‖μ b‖ ∈ Ioo (-1 : ℝ) 1 :=
      ⟨(by norm_num : (-1 : ℝ) < 0).trans_le (norm_nonneg _),
        norm_lt_one_of_mem_disk (τ b).property⟩
    rw [← Real.sinh_artanh hb, Real.arsinh_sinh]
    rfl
  refine ⟨Φ.toHomeomorph.symm, ?_⟩
  intro x y
  let a := Φ.toHomeomorph.symm x
  let b := Φ.toHomeomorph.symm y
  have hx : Φ a = x := Φ.toHomeomorph.apply_symm_apply x
  have hy : Φ b = y := Φ.toHomeomorph.apply_symm_apply y
  have h := hformula a b
  rw [hx, hy] at h
  exact h

end GrassmannianYangyang.Provider
