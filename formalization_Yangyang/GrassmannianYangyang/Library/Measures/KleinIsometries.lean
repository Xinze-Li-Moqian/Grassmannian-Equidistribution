module

public import GrassmannianYangyang.Library.Measures.KleinModel
public import Mathlib.Analysis.Convex.Hull
public import Mathlib.LinearAlgebra.Determinant
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Poincaré disk isometries, cocompact limit sets, and primitive axis stabilizers

Provides:
- `classify_poincare_isometry`: every Poincaré isometry `Disk ≃ Disk` is a holomorphic or
  antiholomorphic Möbius map;
- `det_fderiv_antiholomorphic_mobius_neg`: antiholomorphic Möbius maps have negative real Jacobian
  determinant;
- `limitSet_eq_sphere_of_cocompact` and `disk_subset_convexHull_sphere`: a cocompact group of
  Poincaré isometries has full limit set `S¹` and full Klein convex core;
- `exists_primitive_stabilizer_gen`: for a free, properly discontinuous group of holomorphic
  Möbius maps on `Disk`, every closed axis has a primitive generator fixing both ideal endpoints.
-/

@[expose] public noncomputable section

open Complex Filter MeasureTheory Set Topology
open scoped ComplexConjugate ENNReal Topology

namespace GrassmannianYangyang.Library.Measures

private lemma mul_conj_eq_one_of_norm_eq_one' {a : ℂ} (ha : ‖a‖ = 1) : a * conj a = 1 := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, ha]; norm_num

/-! ### Section 2: Classification of Poincaré disk isometries and Klein projective formula -/

private lemma diskDist_zero (z : Disk) :
    diskDist z ⟨0, Metric.mem_ball_self zero_lt_one⟩ =
      2 * Real.arsinh (‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2)) := by
  simp [diskDist]

private lemma norm_eq_of_diskDist_zero_eq {z w : Disk}
    (h : diskDist z ⟨0, Metric.mem_ball_self zero_lt_one⟩ =
      diskDist w ⟨0, Metric.mem_ball_self zero_lt_one⟩) : ‖z.val‖ = ‖w.val‖ := by
  rw [diskDist_zero, diskDist_zero] at h
  have h1 : ‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2) = ‖w.val‖ / Real.sqrt (1 - ‖w.val‖ ^ 2) :=
    Real.arsinh_injective (mul_left_cancel₀ (by norm_num) h)
  have hz : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk z, norm_nonneg z.val]
  have hw : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk w, norm_nonneg w.val]
  have hsq : ‖z.val‖ ^ 2 / (1 - ‖z.val‖ ^ 2) = ‖w.val‖ ^ 2 / (1 - ‖w.val‖ ^ 2) := by
    have := congrArg (· ^ 2) h1
    simpa [div_pow, Real.sq_sqrt hz.le, Real.sq_sqrt hw.le] using this
  have h2 : ‖z.val‖ ^ 2 * (1 - ‖w.val‖ ^ 2) = (1 - ‖z.val‖ ^ 2) * ‖w.val‖ ^ 2 := by
    field_simp [hz.ne', hw.ne'] at hsq; exact hsq
  nlinarith [norm_nonneg z.val, norm_nonneg w.val]

private lemma origin_fixing_preserves_inner (g : Disk → Disk)
    (hg0 : g ⟨0, Metric.mem_ball_self zero_lt_one⟩ = ⟨0, Metric.mem_ball_self zero_lt_one⟩)
    (hdist : ∀ z w : Disk, diskDist (g z) (g w) = diskDist z w) :
    (∀ z : Disk, ‖(g z).val‖ = ‖z.val‖) ∧
      ∀ z w : Disk, ((g z).val * conj (g w).val).re = (z.val * conj w.val).re := by
  have hnorm : ∀ z : Disk, ‖(g z).val‖ = ‖z.val‖ := fun z ↦ by
    have h1 := hdist z ⟨0, Metric.mem_ball_self zero_lt_one⟩
    rw [hg0] at h1
    exact norm_eq_of_diskDist_zero_eq h1
  have heucl : ∀ z w : Disk, ‖(g z).val - (g w).val‖ = ‖z.val - w.val‖ := by
    intro z w
    have hd := hdist z w
    simp only [diskDist] at hd
    have h1 := Real.arsinh_injective (mul_left_cancel₀ (by norm_num) hd)
    have hz : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk z, norm_nonneg z.val]
    have hw : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk w, norm_nonneg w.val]
    have hden : Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) ≠ 0 :=
      (Real.sqrt_pos.mpr (mul_pos hz hw)).ne'
    rw [hnorm z, hnorm w] at h1
    exact (div_left_inj₀ hden).mp h1
  refine ⟨hnorm, fun z w ↦ ?_⟩
  have h1 := congrArg (· ^ 2) (heucl z w)
  have h2 : ∀ a b : ℂ, ‖a - b‖ ^ 2 = ‖a‖ ^ 2 + ‖b‖ ^ 2 - 2 * (a * conj b).re := fun a b ↦ by
    simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, mul_re, conj_re, conj_im]
    ring
  rw [h2, h2, hnorm z, hnorm w] at h1
  linarith

private lemma classify_origin_fixing_isometry (g : Disk → Disk)
    (hg0 : g ⟨0, Metric.mem_ball_self zero_lt_one⟩ = ⟨0, Metric.mem_ball_self zero_lt_one⟩)
    (hdist : ∀ z w : Disk, diskDist (g z) (g w) = diskDist z w) :
    ∃ u : Circle, (∀ z : Disk, (g z).val = u.val * z.val) ∨
      (∀ z : Disk, (g z).val = u.val * conj z.val) := by
  obtain ⟨hnorm, hre⟩ := origin_fixing_preserves_inner g hg0 hdist
  let e1 : Disk := ⟨(1 / 2 : ℂ), by simp [Metric.mem_ball]; norm_num⟩
  let e2 : Disk := ⟨(Complex.I / 2 : ℂ), by simp [Metric.mem_ball]; norm_num⟩
  have hu_norm : ‖2 * (g e1).val‖ = 1 := by
    rw [norm_mul, Complex.norm_ofNat, hnorm e1]; simp [e1]
  have hv_norm : ‖2 * (g e2).val‖ = 1 := by
    rw [norm_mul, Complex.norm_ofNat, hnorm e2]; simp [e2]
  let u : Circle := ⟨2 * (g e1).val, by rw [Circle, Metric.mem_sphere, dist_zero_right]; exact hu_norm⟩
  set v : ℂ := 2 * (g e2).val
  have huv_re : (v * conj u.val).re = 0 := by
    have h1 := hre e2 e1
    have h0 : (e2.val * conj e1.val).re = 0 := by simp [e1, e2]
    have h2 : (v * conj u.val).re = 4 * ((g e2).val * conj (g e1).val).re := by
      change ((2 * (g e2).val) * conj (2 * (g e1).val)).re = _
      rw [map_mul, map_ofNat]
      have : 2 * (g e2).val * (2 * conj (g e1).val) =
          ((4 : ℝ) : ℂ) * ((g e2).val * conj (g e1).val) := by push_cast; ring
      rw [this, Complex.re_ofReal_mul]
    rw [h2, h1, h0, mul_zero]
  have huv_norm : ‖v * conj u.val‖ = 1 := by
    rw [norm_mul, Complex.norm_conj, hv_norm, hu_norm, mul_one]
  have huv_im_sq : (v * conj u.val).im ^ 2 = 1 := by
    have hns : (v * conj u.val).re ^ 2 + (v * conj u.val).im ^ 2 = 1 := by
      have := Complex.sq_norm (v * conj u.val)
      rw [Complex.normSq_apply, huv_norm] at this; nlinarith
    rw [huv_re] at hns; linarith
  have hu_conj : conj u.val * u.val = 1 := by
    rw [mul_comm]; exact mul_conj_eq_one_of_norm_eq_one' hu_norm
  have hval_from_re : ∀ z : Disk,
      ((g z).val * conj u.val).re = z.val.re ∧ ((g z).val * conj v).re = z.val.im := fun z ↦ by
    constructor
    · have h1 := hre z e1
      have h2 : ((g z).val * conj u.val).re = 2 * ((g z).val * conj (g e1).val).re := by
        change ((g z).val * conj (2 * (g e1).val)).re = _
        rw [map_mul, map_ofNat]
        have : (g z).val * (2 * conj (g e1).val) = ((2 : ℝ) : ℂ) * ((g z).val * conj (g e1).val) := by
          push_cast; ring
        rw [this, Complex.re_ofReal_mul]
      rw [h2, h1]; simp only [e1, mul_re, conj_re, conj_im]; norm_num; ring
    · have h1 := hre z e2
      have h2 : ((g z).val * conj v).re = 2 * ((g z).val * conj (g e2).val).re := by
        change ((g z).val * conj (2 * (g e2).val)).re = _
        rw [map_mul, map_ofNat]
        have : (g z).val * (2 * conj (g e2).val) = ((2 : ℝ) : ℂ) * ((g z).val * conj (g e2).val) := by
          push_cast; ring
        rw [this, Complex.re_ofReal_mul]
      rw [h2, h1]; simp only [e2, mul_re, conj_re, conj_im]; norm_num; ring
  refine ⟨u, ?_⟩
  rcases sq_eq_one_iff.mp huv_im_sq with him | him
  · left
    have hv_eq : v = Complex.I * u.val := by
      have h1 : v * conj u.val = Complex.I := Complex.ext (by simp [huv_re]) (by simp [him])
      calc v = (v * conj u.val) * u.val := by rw [mul_assoc, hu_conj, mul_one]
        _ = Complex.I * u.val := by rw [h1]
    intro z
    have hre_z := (hval_from_re z).1
    have him_z : ((g z).val * conj u.val).im = z.val.im := by
      have h2 := (hval_from_re z).2
      rw [hv_eq, map_mul, Complex.conj_I] at h2
      simp only [mul_re, mul_im, neg_re, neg_im, Complex.I_re, Complex.I_im,
        conj_re, conj_im] at h2 ⊢
      linarith
    have hprod : (g z).val * conj u.val = z.val := Complex.ext hre_z him_z
    calc (g z).val = ((g z).val * conj u.val) * u.val := by rw [mul_assoc, hu_conj, mul_one]
      _ = u.val * z.val := by rw [hprod, mul_comm]
  · right
    have hv_eq : v = -(Complex.I * u.val) := by
      have h1 : v * conj u.val = -Complex.I := Complex.ext (by simp [huv_re]) (by simp [him])
      calc v = (v * conj u.val) * u.val := by rw [mul_assoc, hu_conj, mul_one]
        _ = -(Complex.I * u.val) := by rw [h1]; ring
    intro z
    have hre_z := (hval_from_re z).1
    have him_z : ((g z).val * conj u.val).im = -z.val.im := by
      have h2 := (hval_from_re z).2
      rw [hv_eq, map_neg, map_mul, Complex.conj_I] at h2
      simp only [mul_re, mul_im, neg_re, neg_im, Complex.I_re, Complex.I_im,
        conj_re, conj_im] at h2 ⊢
      linarith
    have hprod : (g z).val * conj u.val = conj z.val :=
      Complex.ext (by simp [hre_z]) (by simp [him_z])
    calc (g z).val = ((g z).val * conj u.val) * u.val := by rw [mul_assoc, hu_conj, mul_one]
      _ = u.val * conj z.val := by rw [hprod, mul_comm]

/-- Every Poincaré isometry `f : Disk ≃ Disk` is either a holomorphic Möbius map
`z ↦ u * mobMove a z` or an antiholomorphic Möbius map `z ↦ u * conj (mobMove a z)`. -/
theorem classify_poincare_isometry (f : Disk ≃ Disk)
    (hdist : ∀ z w : Disk, diskDist (f z) (f w) = diskDist z w) :
    ∃ (a : Disk) (u : Circle),
      (∀ z : Disk, (f z).val = u.val * mobMove a z.val) ∨
      (∀ z : Disk, (f z).val = u.val * conj (mobMove a z.val)) := by
  let a : Disk := f.symm ⟨0, Metric.mem_ball_self zero_lt_one⟩
  let g : Disk → Disk := fun w ↦ f ⟨mobBack a w.val, mobBack_mem_disk a w⟩
  have hg0 : g ⟨0, Metric.mem_ball_self zero_lt_one⟩ = ⟨0, Metric.mem_ball_self zero_lt_one⟩ := by
    have hback0 : (⟨mobBack a 0, mobBack_mem_disk a ⟨0, Metric.mem_ball_self zero_lt_one⟩⟩ : Disk) = a :=
      Subtype.ext (by simp [mobBack])
    change f ⟨mobBack a 0, _⟩ = _
    rw [hback0]; exact f.apply_symm_apply _
  have hgdist : ∀ z w : Disk, diskDist (g z) (g w) = diskDist z w := fun z w ↦ by
    change diskDist (f ⟨mobBack a z.val, _⟩) (f ⟨mobBack a w.val, _⟩) = diskDist z w
    rw [hdist, diskDist_mobBack]
  rcases classify_origin_fixing_isometry g hg0 hgdist with ⟨u, hhol | hanti⟩
  · refine ⟨a, u, Or.inl fun z ↦ ?_⟩
    have hz := hhol ⟨mobMove a z.val, mobMove_mem_disk a z⟩
    have hbm : (⟨mobBack a (mobMove a z.val),
        mobBack_mem_disk a ⟨mobMove a z.val, mobMove_mem_disk a z⟩⟩ : Disk) = z :=
      Subtype.ext (mobBack_mobMove a (norm_lt_one_of_mem_disk z).le)
    simpa [g, hbm] using hz
  · refine ⟨a, u, Or.inr fun z ↦ ?_⟩
    have hz := hanti ⟨mobMove a z.val, mobMove_mem_disk a z⟩
    have hbm : (⟨mobBack a (mobMove a z.val),
        mobBack_mem_disk a ⟨mobMove a z.val, mobMove_mem_disk a z⟩⟩ : Disk) = z :=
      Subtype.ext (mobBack_mobMove a (norm_lt_one_of_mem_disk z).le)
    simpa [g, hbm] using hz


/-- The real Jacobian determinant of an antiholomorphic Möbius map `z ↦ u * conj (mobMove a z)`
at `z = a` is strictly negative. -/
theorem det_fderiv_antiholomorphic_mobius_neg (a : Disk) (u : Circle) :
    LinearMap.det (fderiv ℝ (fun z : ℂ ↦ u.val * conj (mobMove a z)) a.val).toLinearMap < 0 := by
  have ha : 0 < 1 - ‖a.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk a, norm_nonneg a.val]
  have hden : 1 - conj a.val * a.val ≠ 0 := by
    simpa [star_def] using one_sub_star_mul_ne_zero a (norm_lt_one_of_mem_disk a).le
  have hmob_deriv : HasDerivAt (mobMove a) ((1 - conj a.val * a.val)⁻¹) a.val := by
    have hnum : HasDerivAt (fun z : ℂ ↦ z - a.val) 1 a.val := (hasDerivAt_id a.val).sub_const a.val
    have hden' : HasDerivAt (fun z : ℂ ↦ 1 - conj a.val * z) (-conj a.val) a.val := by
      simpa using ((hasDerivAt_id a.val).const_mul (conj a.val)).const_sub (1 : ℂ)
    have hd := hnum.div hden' hden
    have heq : (1 * (1 - conj a.val * a.val) - (a.val - a.val) * -conj a.val) /
        (1 - conj a.val * a.val) ^ 2 = (1 - conj a.val * a.val)⁻¹ := by
      field_simp [hden]; ring
    have hfun : (fun z : ℂ ↦ (z - a.val) / (1 - conj a.val * z)) = mobMove a := rfl
    rw [heq] at hd
    exact hfun ▸ hd
  have hreal_c : (1 - conj a.val * a.val)⁻¹ = (((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) : ℂ) := by
    rw [Complex.conj_mul', ← Complex.ofReal_pow, ← Complex.ofReal_one,
      ← Complex.ofReal_sub, ← Complex.ofReal_inv]
  have hf1 : HasFDerivAt (mobMove a)
      (((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) • ContinuousLinearMap.id ℝ ℂ) a.val := by
    have h := hmob_deriv.hasFDerivAt.restrictScalars ℝ
    have heq : ContinuousLinearMap.restrictScalars ℝ
        (ContinuousLinearMap.toSpanSingleton ℂ (1 - conj a.val * a.val)⁻¹) =
        ((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) • ContinuousLinearMap.id ℝ ℂ := by
      ext v
      change v * (1 - conj a.val * a.val)⁻¹ = ((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) • v
      rw [hreal_c, Complex.real_smul, mul_comm]
    exact heq ▸ h
  have hf2 : HasFDerivAt (fun z : ℂ ↦ u.val * conj (mobMove a z))
      ((ContinuousLinearMap.mulLeftRight ℝ ℂ u.val 1).comp
        (Complex.conjCLE.toContinuousLinearMap.comp
          (((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) • ContinuousLinearMap.id ℝ ℂ))) a.val := by
    have hmul : HasFDerivAt (fun z : ℂ ↦ u.val * z)
        (ContinuousLinearMap.mulLeftRight ℝ ℂ u.val 1) (conj (mobMove a a.val)) := by
      have h := (ContinuousLinearMap.mulLeftRight ℝ ℂ u.val 1).hasFDerivAt
        (x := conj (mobMove a a.val))
      exact h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun z ↦ by
        simp [ContinuousLinearMap.mulLeftRight_apply])
    exact hmul.comp a.val (Complex.conjCLE.hasFDerivAt.comp a.val hf1)
  rw [hf2.fderiv]
  set L : ℂ →ₗ[ℝ] ℂ := ((ContinuousLinearMap.mulLeftRight ℝ ℂ u.val 1).comp
    (Complex.conjCLE.toContinuousLinearMap.comp
      (((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) • ContinuousLinearMap.id ℝ ℂ))).toLinearMap
  have hdet : LinearMap.det L = -(1 - ‖a.val‖ ^ 2)⁻¹ ^ 2 := by
    rw [← LinearMap.det_toMatrix Complex.basisOneI L, Matrix.det_fin_two]
    have hL0 : L (Complex.basisOneI 0) = ((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) • u.val := by
      simp [L, Complex.real_smul, mul_comm]
    have hL1 : L (Complex.basisOneI 1) = -(((1 - ‖a.val‖ ^ 2)⁻¹ : ℝ) • (u.val * Complex.I)) := by
      simp [L, Complex.real_smul]; ring
    have hu : u.val.re ^ 2 + u.val.im ^ 2 = 1 := by
      have := Complex.sq_norm u.val
      rw [Complex.normSq_apply, norm_eq_one_of_mem_circle u] at this; nlinarith
    have hre0 : ∀ z : ℂ, Complex.basisOneI.repr z 0 = z.re := fun z ↦ by
      simp [Complex.basisOneI]
    have him1 : ∀ z : ℂ, Complex.basisOneI.repr z 1 = z.im := fun z ↦ by
      simp [Complex.basisOneI]
    simp only [LinearMap.toMatrix_apply, hL0, hL1, hre0, him1]
    simp only [Complex.real_smul, mul_re, mul_im, Complex.ofReal_re, Complex.ofReal_im,
      neg_re, neg_im, Complex.I_re, Complex.I_im]
    have halg : (((1 - ‖a.val‖ ^ 2)⁻¹ * u.val.re) * (-((1 - ‖a.val‖ ^ 2)⁻¹ * u.val.re)) -
        (-((1 - ‖a.val‖ ^ 2)⁻¹ * (-u.val.im))) * ((1 - ‖a.val‖ ^ 2)⁻¹ * u.val.im)) =
        -((1 - ‖a.val‖ ^ 2)⁻¹ ^ 2 * (u.val.re ^ 2 + u.val.im ^ 2)) := by ring
    nlinarith [halg, hu]
  rw [hdet]
  have hpos : 0 < (1 - ‖a.val‖ ^ 2)⁻¹ ^ 2 := sq_pos_of_pos (inv_pos.mpr ha)
  linarith


/-! ### Section 1: Cocompact limit set and convex core -/

private lemma diskDist_zero_continuous :
    Continuous (fun y : Disk ↦ diskDist y ⟨0, Metric.mem_ball_self zero_lt_one⟩) := by
  unfold diskDist
  refine continuous_const.mul (Real.continuous_arsinh.comp ?_)
  refine (continuous_subtypeVal.sub continuous_const).norm.div ?_ fun y ↦ ?_
  · exact Real.continuous_sqrt.comp
      ((continuous_const.sub (continuous_subtypeVal.norm.pow 2)).mul continuous_const)
  · have hy : 0 < 1 - ‖y.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk y, norm_nonneg y.val]
    exact (Real.sqrt_pos.mpr (by simpa using hy)).ne'

private lemma norm_sub_le_of_diskDist_le {z w : Disk} {R : ℝ} (hR : 0 ≤ R)
    (hd : diskDist z w ≤ R) :
    ‖z.val - w.val‖ ≤ Real.sinh (R / 2) * Real.sqrt (1 - ‖w.val‖ ^ 2) := by
  have hsinh : ‖z.val - w.val‖ /
      Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) ≤ Real.sinh (R / 2) := by
    rw [diskDist] at hd
    have hars : Real.arsinh (‖z.val - w.val‖ /
        Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))) ≤ R / 2 := by linarith
    have hmono := Real.sinh_le_sinh.mpr hars
    rwa [Real.sinh_arsinh] at hmono
  have hp1 : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk z, norm_nonneg z.val]
  have hp2 : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk w, norm_nonneg w.val]
  have hsq_pos : 0 < Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) :=
    Real.sqrt_pos.mpr (mul_pos hp1 hp2)
  have hmul := (div_le_iff₀ hsq_pos).mp hsinh
  have hle1 : 1 - ‖z.val‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg z.val]
  have hsq_le : Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) ≤ Real.sqrt (1 - ‖w.val‖ ^ 2) :=
    Real.sqrt_le_sqrt (by nlinarith [hp2])
  have hsinh_nn : 0 ≤ Real.sinh (R / 2) := Real.sinh_nonneg_iff.mpr (by linarith)
  exact hmul.trans (mul_le_mul_of_nonneg_left hsq_le hsinh_nn)

/-- A cocompact group of Poincaré isometries on `Disk`, viewed in the Klein disk `D`,
has limit set equal to the entire unit circle. -/
theorem limitSet_eq_sphere_of_cocompact {Γ : Type*} [Group Γ]
    (f : Γ →* (Disk ≃ₜ Disk))
    (hf_dist : ∀ (γ : Γ) (z w : Disk), diskDist (f γ z) (f γ w) = diskDist z w)
    (d : Γ →* (Disk ≃ₜ Disk))
    (hd_eq : ∀ (γ : Γ) (x : Disk), d γ x = kleinDiskHomeo (f γ (kleinDiskHomeo.symm x)))
    {K : Set Disk} (hK_comp : IsCompact K)
    (hK_cov : ∀ x : Disk, ∃ γ : Γ, d γ x ∈ K) :
    let o : Disk := ⟨0, Metric.mem_ball_self zero_lt_one⟩
    Metric.sphere (0 : ℂ) 1 ∩ closure (range (fun γ : Γ ↦ (d γ o).val)) =
      Metric.sphere (0 : ℂ) 1 := by
  intro o
  refine inter_eq_left.mpr fun w hw ↦ ?_
  have hw1 : ‖w‖ = 1 := by simpa [Metric.mem_sphere, dist_zero_right] using hw
  have hK_disk : IsCompact (kleinDiskHomeo.symm '' K) :=
    hK_comp.image kleinDiskHomeo.symm.continuous
  obtain ⟨R, hR⟩ : ∃ R : ℝ, 0 ≤ R ∧ ∀ y ∈ kleinDiskHomeo.symm '' K, diskDist y o ≤ R := by
    rcases (kleinDiskHomeo.symm '' K).eq_empty_or_nonempty with hemp | hne
    · exact ⟨0, le_rfl, by simp [hemp]⟩
    · obtain ⟨y₀, _, hy₀⟩ := hK_disk.exists_isMaxOn hne diskDist_zero_continuous.continuousOn
      exact ⟨max (diskDist y₀ o) 0, le_max_right _ _, fun y hy ↦ (hy₀ hy).trans (le_max_left _ _)⟩
  have hcov_f : ∀ z : Disk, ∃ γ : Γ, f γ z ∈ kleinDiskHomeo.symm '' K := by
    intro z
    obtain ⟨γ, hγ⟩ := hK_cov (kleinDiskHomeo z)
    refine ⟨γ, d γ (kleinDiskHomeo z), hγ, ?_⟩
    rw [hd_eq, kleinDiskHomeo.symm_apply_apply, kleinDiskHomeo.symm_apply_apply]
  have hpt : ∀ n : ℕ, ∃ γ : Γ,
      ‖(f γ o).val - (((1 - 1 / ((n : ℝ) + 2) : ℝ) : ℂ) * w)‖ ≤
        Real.sinh (R / 2) * Real.sqrt (1 - (1 - 1 / ((n : ℝ) + 2)) ^ 2) := by
    intro n
    set r : ℝ := 1 - 1 / ((n : ℝ) + 2)
    have hr0 : 0 < r := by
      have h1 : (1 : ℝ) / ((n : ℝ) + 2) < 1 := by rw [div_lt_one (by positivity)]; linarith
      linarith
    have hr1 : r < 1 := by
      have h1 : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
    let zn : Disk := ⟨(r : ℂ) * w, by
      rw [Metric.mem_ball, dist_zero_right, norm_mul, Complex.norm_real,
        Real.norm_of_nonneg hr0.le, hw1, mul_one]; exact hr1⟩
    obtain ⟨γ, hγ⟩ := hcov_f zn
    refine ⟨γ⁻¹, ?_⟩
    have hd_le : diskDist (f γ⁻¹ o) zn ≤ R := by
      have h1 := hf_dist γ (f γ⁻¹ o) zn
      have h2 : f γ (f γ⁻¹ o) = o := by
        change (f γ * f γ⁻¹) o = o
        rw [← map_mul, mul_inv_cancel, map_one]; rfl
      rw [h2] at h1
      have hsymm : diskDist o (f γ zn) = diskDist (f γ zn) o := by
        simp only [diskDist, norm_sub_rev, mul_comm (1 - ‖o.val‖ ^ 2)]
      rw [← h1, hsymm]; exact hR.2 _ hγ
    have hzn_norm : ‖zn.val‖ = r := by
      simp [zn, Complex.norm_real, Real.norm_of_nonneg hr0.le, hw1]
    have hbound := norm_sub_le_of_diskDist_le hR.1 hd_le
    rwa [hzn_norm] at hbound
  choose γ hγ using hpt
  have hrad : Tendsto (fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 2)) atTop (𝓝 (1 : ℝ)) := by
    have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
      ((tendsto_const_div_atTop_nhds_zero_nat 1).comp (tendsto_add_atTop_nat 2)).congr fun n ↦ by
        simp only [Function.comp_apply]; push_cast; rfl
    simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub h0
  have hzn_lim : Tendsto (fun n : ℕ ↦ ((1 - 1 / ((n : ℝ) + 2) : ℝ) : ℂ) * w) atTop (𝓝 w) := by
    simpa using ((Complex.continuous_ofReal.tendsto 1).comp hrad).mul_const w
  have herr : Tendsto (fun n : ℕ ↦
      Real.sinh (R / 2) * Real.sqrt (1 - (1 - 1 / ((n : ℝ) + 2)) ^ 2)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun n : ℕ ↦ 1 - (1 - 1 / ((n : ℝ) + 2)) ^ 2) atTop (𝓝 0) := by
      simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub (hrad.pow 2)
    simpa using tendsto_const_nhds.mul ((Real.continuous_sqrt.tendsto 0).comp h1)
  have hf_lim : Tendsto (fun n : ℕ ↦ (f (γ n) o).val) atTop (𝓝 w) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [(Metric.tendsto_nhds.mp hzn_lim) (ε / 2) (half_pos hε),
      (Metric.tendsto_nhds.mp herr) (ε / 2) (half_pos hε)] with n h1 h2
    rw [dist_eq_norm] at h1 ⊢
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (mul_nonneg
      (Real.sinh_nonneg_iff.mpr (by linarith [hR.1])) (Real.sqrt_nonneg _))] at h2
    calc ‖(f (γ n) o).val - w‖
        ≤ ‖(f (γ n) o).val - ((1 - 1 / ((n : ℝ) + 2) : ℝ) : ℂ) * w‖ +
          ‖((1 - 1 / ((n : ℝ) + 2) : ℝ) : ℂ) * w - w‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add (lt_of_le_of_lt (hγ n) h2) h1
      _ = ε := add_halves ε
  have hk_cont : Continuous kleinFun := by
    unfold kleinFun
    refine (Complex.continuous_ofReal.comp ?_).mul continuous_id
    exact continuous_const.div (continuous_const.add (continuous_norm.pow 2)) fun z ↦ by positivity
  have hlim := (hk_cont.tendsto w).comp hf_lim
  rw [kleinFun_eq_self_of_norm_eq_one hw1] at hlim
  have hlim' : Tendsto (fun n ↦ (d (γ n) o).val) atTop (𝓝 w) := hlim.congr fun n ↦ by
    have ho_eq : kleinDiskHomeo.symm o = o := Subtype.ext (by simp [kleinDiskHomeo, kleinInvFun, o])
    change kleinFun (f (γ n) o).val = (d (γ n) o).val
    rw [hd_eq, ho_eq]; rfl
  exact mem_closure_of_tendsto hlim' (Eventually.of_forall fun n ↦ mem_range_self (γ n))

/-- Every point of the open unit disk lies in `convexHull ℝ (Metric.sphere (0 : ℂ) 1)`. -/
theorem disk_subset_convexHull_sphere (x : Disk) :
    x.val ∈ convexHull ℝ (Metric.sphere (0 : ℂ) 1) := by
  by_cases hx : x.val = 0
  · rw [hx]
    have h1 : (1 : ℂ) ∈ Metric.sphere (0 : ℂ) 1 := by simp
    have h2 : (-1 : ℂ) ∈ Metric.sphere (0 : ℂ) 1 := by simp
    have h0 : (1 / 2 : ℝ) • (1 : ℂ) + (1 / 2 : ℝ) • (-1 : ℂ) = 0 := by
      simp only [Complex.real_smul]; push_cast; ring
    have hmem := (convex_convexHull ℝ _) (subset_convexHull ℝ _ h1) (subset_convexHull ℝ _ h2)
      (a := (1 / 2 : ℝ)) (b := (1 / 2 : ℝ)) (by norm_num) (by norm_num) (by norm_num)
    rwa [h0] at hmem
  · have hpos : 0 < ‖x.val‖ := norm_pos_iff.mpr hx
    have hlt : ‖x.val‖ < 1 := norm_lt_one_of_mem_disk x
    set u : ℂ := ((‖x.val‖⁻¹ : ℝ) : ℂ) * x.val
    have hu1 : u ∈ Metric.sphere (0 : ℂ) 1 := by
      rw [Metric.mem_sphere, dist_zero_right, norm_mul, Complex.norm_real,
        Real.norm_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
    have hu2 : -u ∈ Metric.sphere (0 : ℂ) 1 := by simpa [Metric.mem_sphere] using hu1
    set a : ℝ := (1 + ‖x.val‖) / 2
    set b : ℝ := (1 - ‖x.val‖) / 2
    have hx_eq : x.val = a • u + b • (-u) := by
      simp only [a, b, u, Complex.real_smul, mul_neg]
      have h1 : (((1 + ‖x.val‖) / 2 : ℝ) : ℂ) * (((‖x.val‖⁻¹ : ℝ) : ℂ) * x.val) +
          -((((1 - ‖x.val‖) / 2 : ℝ) : ℂ) * (((‖x.val‖⁻¹ : ℝ) : ℂ) * x.val)) =
          (((‖x.val‖ * ‖x.val‖⁻¹ : ℝ) : ℂ)) * x.val := by push_cast; ring
      rw [h1, mul_inv_cancel₀ hpos.ne', Complex.ofReal_one, one_mul]
    rw [hx_eq]
    exact (convex_convexHull ℝ _) (subset_convexHull ℝ _ hu1) (subset_convexHull ℝ _ hu2)
      (by simp only [a]; linarith) (by simp only [b]; linarith) (by simp only [a, b]; ring)

/-- The open unit disk is dense in the closed unit disk. -/
lemma dense_open_in_closedDisk : Dense {x : ClosedDisk | ‖x.val‖ < 1} := by
  intro x
  rw [mem_closure_iff_seq_limit]
  refine ⟨fun n ↦ ⟨((1 - 1 / ((n : ℝ) + 2) : ℝ) : ℂ) * x.val, ?_⟩, ?_, ?_⟩
  · rw [Metric.mem_closedBall, dist_zero_right, norm_mul, Complex.norm_real]
    have hr0 : 0 ≤ 1 - 1 / ((n : ℝ) + 2) := by
      have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
      linarith
    have hr1 : 1 - 1 / ((n : ℝ) + 2) ≤ 1 := by
      have : (0 : ℝ) ≤ 1 / ((n : ℝ) + 2) := by positivity
      linarith
    rw [Real.norm_of_nonneg hr0]
    exact (mul_le_mul hr1 (norm_le_one_of_mem_closedDisk x.property) (norm_nonneg _) zero_le_one).trans_eq (one_mul 1)
  · intro n
    show ‖((1 - 1 / ((n : ℝ) + 2) : ℝ) : ℂ) * x.val‖ < 1
    rw [norm_mul, Complex.norm_real]
    have hr0 : 0 ≤ 1 - 1 / ((n : ℝ) + 2) := by
      have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
      linarith
    have hr1 : 1 - 1 / ((n : ℝ) + 2) < 1 := by
      have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
    rw [Real.norm_of_nonneg hr0]
    exact (mul_le_of_le_one_right hr0 (norm_le_one_of_mem_closedDisk x.property)).trans_lt hr1
  · rw [tendsto_subtype_rng]
    have hrad : Tendsto (fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 2)) atTop (𝓝 (1 : ℝ)) := by
      have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
        ((tendsto_const_div_atTop_nhds_zero_nat 1).comp (tendsto_add_atTop_nat 2)).congr fun n ↦ by
          simp only [Function.comp_apply]; push_cast; rfl
      simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub h0
    simpa using ((Complex.continuous_ofReal.tendsto 1).comp hrad).mul_const x.val


end GrassmannianYangyang.Library.Measures
