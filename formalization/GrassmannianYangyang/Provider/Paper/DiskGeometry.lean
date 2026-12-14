module

public import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
public import Mathlib.Analysis.SpecialFunctions.Artanh
public import Mathlib.Topology.ContinuousMap.Basic

open Filter Function Set
open scoped ComplexConjugate Topology UpperHalfPlane

public noncomputable section

namespace GrassmannianYangyang.Provider


local notation "Disk" => Metric.ball (0 : ℂ) 1

/-- The Cayley transform transfers the proper upper-half-plane metric to the disk. -/
private def cayley (z : ℂ) : ℂ := Complex.I * (1 + z) / (1 - z)

private def uncayley (w : ℂ) : ℂ := (w - Complex.I) / (w + Complex.I)

private theorem disk_norm_lt (z : Disk) : ‖z.val‖ < 1 := by
  simpa only [Metric.mem_ball, dist_zero_right] using z.property

private theorem disk_gap_pos (z : Disk) : 0 < 1 - ‖z.val‖ ^ 2 := by
  nlinarith [disk_norm_lt z, norm_nonneg z.val]

private theorem cayley_den_ne (z : Disk) : 1 - z.val ≠ 0 := by
  intro hz
  have h := disk_norm_lt z
  rw [← eq_of_sub_eq_zero hz, norm_one] at h
  exact (lt_irrefl 1) h

private theorem uncayley_den_ne (w : ℍ) : (w : ℂ) + Complex.I ≠ 0 := by
  intro hw
  have him := congrArg Complex.im hw
  simp only [Complex.add_im, Complex.I_im, Complex.zero_im] at him
  exact (not_lt_of_ge w.im_pos.le) (by change (w : ℂ).im < 0; linarith)

private theorem cayley_im (z : Disk) :
    (cayley z.val).im = (1 - ‖z.val‖ ^ 2) / ‖1 - z.val‖ ^ 2 := by
  simp only [cayley, Complex.div_im, Complex.mul_re, Complex.mul_im, Complex.I_re,
    Complex.I_im, Complex.add_re, Complex.add_im, Complex.one_re, Complex.one_im,
    Complex.sub_re, Complex.sub_im, Complex.sq_norm]
  rw [Complex.normSq_apply z.val]
  ring

private theorem uncayley_norm_lt (w : ℍ) : ‖uncayley w‖ < 1 := by
  have hw : (0 : ℝ) < (w : ℂ).im := w.im_pos
  rw [uncayley, norm_div, div_lt_one (norm_pos_iff.mpr (uncayley_den_ne w)),
    ← sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)]
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
    Complex.add_re, Complex.add_im, Complex.I_re, Complex.I_im]
  nlinarith

private theorem uncayley_cayley (z : Disk) : uncayley (cayley z.val) = z.val := by
  have hz := cayley_den_ne z
  have hI : Complex.I ≠ 0 := Complex.I_ne_zero
  have hden : cayley z.val + Complex.I ≠ 0 := by
    rw [cayley, div_add' _ _ _ hz]
    convert div_ne_zero (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hI) hz using 2; ring
  apply (div_eq_iff hden).mpr
  change cayley z.val - Complex.I = z.val * (cayley z.val + Complex.I)
  unfold cayley
  field_simp
  ring

private theorem cayley_uncayley (w : ℍ) : cayley (uncayley w) = w := by
  have hw := uncayley_den_ne w
  have hI : Complex.I ≠ 0 := Complex.I_ne_zero
  have hden : 1 - uncayley w ≠ 0 := by
    rw [uncayley, sub_div' hw]
    convert div_ne_zero (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hI) hw using 2; ring
  apply (div_eq_iff hden).mpr
  change Complex.I * (1 + uncayley w) = (w : ℂ) * (1 - uncayley w)
  unfold uncayley
  field_simp
  ring

private def cayleyHomeomorph : Disk ≃ₜ ℍ where
  toFun z := ⟨cayley z.val, by
    rw [cayley_im]
    exact div_pos (disk_gap_pos z) (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr (cayley_den_ne z)))⟩
  invFun w := ⟨uncayley w, by
    simpa [Metric.mem_ball, dist_zero_right] using uncayley_norm_lt w⟩
  left_inv z := Subtype.ext (uncayley_cayley z)
  right_inv w := UpperHalfPlane.ext (cayley_uncayley w)
  continuous_toFun := by
    apply UpperHalfPlane.isEmbedding_coe.continuous_iff.mpr
    change Continuous (fun z : Disk => cayley z.val)
    have hv : Continuous (fun z : Disk => z.val) := continuous_subtypeVal
    exact (continuous_const.mul (continuous_const.add hv)).div
      (continuous_const.sub hv) cayley_den_ne
  continuous_invFun := by
    have hu : Continuous (fun w : ℍ => uncayley w) :=
      (UpperHalfPlane.continuous_coe.sub continuous_const).div
        (UpperHalfPlane.continuous_coe.add continuous_const) uncayley_den_ne
    exact hu.subtype_mk _

private theorem cayley_norm_sub (z w : Disk) :
    ‖cayley z.val - cayley w.val‖ = 2 * ‖z.val - w.val‖ / (‖1 - z.val‖ * ‖1 - w.val‖) := by
  have h : cayley z.val - cayley w.val =
      2 * Complex.I * (z.val - w.val) / ((1 - z.val) * (1 - w.val)) := by
    unfold cayley
    field_simp [cayley_den_ne z, cayley_den_ne w]
    ring
  rw [h, norm_div, norm_mul (2 * Complex.I), norm_mul (2 : ℂ), norm_mul (1 - z.val)]
  norm_num [Complex.norm_I]

private def diskDistance (z w : Disk) : ℝ :=
  2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))

private theorem cayley_dist (z w : Disk) :
    dist (cayleyHomeomorph z) (cayleyHomeomorph w) = diskDistance z w := by
  rw [UpperHalfPlane.dist_eq, dist_eq_norm]
  change 2 * Real.arsinh (‖cayley z.val - cayley w.val‖ /
    (2 * Real.sqrt ((cayley z.val).im * (cayley w.val).im))) = diskDistance z w
  rw [cayley_norm_sub, cayley_im, cayley_im, div_mul_div_comm,
    Real.sqrt_div (mul_nonneg (disk_gap_pos z).le (disk_gap_pos w).le)]
  rw [← mul_pow, Real.sqrt_sq (by positivity)]
  have hz : ‖1 - z.val‖ ≠ 0 := norm_ne_zero_iff.mpr (cayley_den_ne z)
  have hw : ‖1 - w.val‖ ≠ 0 := norm_ne_zero_iff.mpr (cayley_den_ne w)
  have hgap : Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) ≠ 0 :=
    (Real.sqrt_pos.2 (mul_pos (disk_gap_pos z) (disk_gap_pos w))).ne'
  unfold diskDistance
  congr 2
  field_simp

private theorem disk_proper_metric :
    ∃ m : MetricSpace Disk,
      m.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace =
        inferInstanceAs (TopologicalSpace Disk) ∧
      @ProperSpace Disk m.toPseudoMetricSpace ∧
      ∀ z w : Disk, m.toDist.dist z w = diskDistance z w := by
  let m := MetricSpace.induced cayleyHomeomorph cayleyHomeomorph.injective inferInstance
  have htop : inferInstanceAs (TopologicalSpace Disk) =
      m.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace :=
    cayleyHomeomorph.isInducing.eq_induced
  let metric := m.replaceTopology htop
  have hcalc (z w : Disk) :
      metric.toDist.dist z w = dist (cayleyHomeomorph z) (cayleyHomeomorph w) := rfl
  refine ⟨metric, rfl, ?_, fun z w => (hcalc z w).trans (cayley_dist z w)⟩
  apply @ProperSpace.mk Disk metric.toPseudoMetricSpace
  intro x r
  have heq : @Metric.closedBall Disk metric.toPseudoMetricSpace x r =
      cayleyHomeomorph.symm '' Metric.closedBall (cayleyHomeomorph x) r := by
    ext u
    rw [cayleyHomeomorph.symm.image_eq_preimage_symm, Set.mem_preimage]
    exact Iff.rfl
  rw [heq]
  exact (isCompact_closedBall _ _).image cayleyHomeomorph.symm.continuous

local notation "Circle" => Metric.sphere (0 : ℂ) 1

/-- The disk automorphism that moves the given center to zero. -/
private def move (a z : ℂ) : ℂ := (z - a) / (1 - conj a * z)

private theorem move_den_ne {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    1 - conj a * z ≠ 0 := by
  have hnorm : ‖conj a * z‖ < 1 := by
    rw [norm_mul, Complex.norm_conj]
    exact (mul_le_of_le_one_right (norm_nonneg a) hz).trans_lt ha
  intro h
  rw [← eq_of_sub_eq_zero h, norm_one] at hnorm
  exact (lt_irrefl 1) hnorm

private theorem move_gap {a z : ℂ} (h : 1 - conj a * z ≠ 0) :
    1 - ‖move a z‖ ^ 2 = (1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2) / ‖1 - conj a * z‖ ^ 2 := by
  have hden := norm_ne_zero_iff.mpr h
  rw [move, norm_div, div_pow, sub_div' (pow_ne_zero 2 hden)]
  congr 1
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
    Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
    Complex.one_re, Complex.one_im]
  ring

private theorem move_norm_le {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    ‖move a z‖ ≤ 1 := by
  have h := move_gap (move_den_ne ha hz)
  have hg : 0 ≤ 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  have hz' : 0 ≤ 1 - ‖z‖ ^ 2 := by nlinarith [norm_nonneg z]
  have : 0 ≤ 1 - ‖move a z‖ ^ 2 := by rw [h]; positivity
  nlinarith [norm_nonneg (move a z)]

private theorem move_norm_lt {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    ‖move a z‖ < 1 := by
  have hg : 0 < 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  have hz' : 0 < 1 - ‖z‖ ^ 2 := by nlinarith [norm_nonneg z]
  have hne := move_den_ne ha hz.le
  have : 0 < 1 - ‖move a z‖ ^ 2 := by
    rw [move_gap hne]
    exact div_pos (mul_pos hg hz') (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr hne))
  nlinarith [norm_nonneg (move a z)]

private theorem move_norm_eq {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ = 1) :
    ‖move a z‖ = 1 := by
  have h := move_gap (move_den_ne ha hz.le)
  rw [hz] at h
  norm_num at h
  nlinarith [norm_nonneg (move a z)]

private theorem move_inverse {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    move (-a) (move a z) = z := by
  have h1 := move_den_ne ha hz
  have h2 := move_den_ne (a := -a) (by simpa only [norm_neg] using ha) (move_norm_le ha hz)
  unfold move at h2 ⊢
  apply (div_eq_iff h2).mpr
  rw [map_neg]
  have h1' : 1 - z * conj a ≠ 0 := by rwa [mul_comm z]
  field_simp [h1, h1']
  ring

private theorem move_norm_sub {a z w : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) (hw : ‖w‖ ≤ 1) :
    ‖move a z - move a w‖ = (1 - ‖a‖ ^ 2) * ‖z - w‖ /
      (‖1 - conj a * z‖ * ‖1 - conj a * w‖) := by
  have h := congrArg Complex.ofReal (Complex.sq_norm a)
  have hreal : ((‖a‖ ^ 2 : ℝ) : ℂ) = conj a * a := by
    simpa only [Complex.normSq_eq_conj_mul_self] using h
  have hsub : move a z - move a w =
      (1 - (‖a‖ ^ 2 : ℝ) : ℂ) * (z - w) /
        ((1 - conj a * z) * (1 - conj a * w)) := by
    rw [hreal]
    unfold move
    have h1 : 1 - z * conj a ≠ 0 := by rw [mul_comm z]; exact move_den_ne ha hz
    have h2 : 1 - w * conj a ≠ 0 := by rw [mul_comm w]; exact move_den_ne ha hw
    field_simp [move_den_ne ha hz, move_den_ne ha hw, h1, h2]
    ring
  rw [hsub, norm_div, norm_mul, norm_mul, ← Complex.ofReal_one, ← Complex.ofReal_sub,
    Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg]
  nlinarith [norm_nonneg a]

private theorem tanh_gap (t : ℝ) :
    1 - Real.tanh t ^ 2 = (Real.cosh t ^ 2)⁻¹ := by
  have hc := (Real.cosh_pos t).ne'
  rw [Real.tanh_eq_sinh_div_cosh, div_pow]
  field_simp
  nlinarith [Real.cosh_sq_sub_sinh_sq t]

private theorem radial_ratio (s t : ℝ) :
    |Real.tanh t - Real.tanh s| /
      Real.sqrt ((1 - Real.tanh s ^ 2) * (1 - Real.tanh t ^ 2)) = |Real.sinh (t - s)| := by
  have hs := Real.cosh_pos s
  have ht := Real.cosh_pos t
  have hsub : Real.tanh t - Real.tanh s =
      Real.sinh (t - s) / (Real.cosh s * Real.cosh t) := by
    rw [Real.tanh_eq_sinh_div_cosh, Real.tanh_eq_sinh_div_cosh, Real.sinh_sub]
    field_simp [hs.ne', ht.ne']
  rw [hsub, abs_div, abs_of_pos (mul_pos hs ht), tanh_gap, tanh_gap, ← mul_inv, ← mul_pow,
    Real.sqrt_inv, Real.sqrt_sq (mul_pos hs ht).le, div_inv_eq_mul]
  exact div_mul_cancel₀ _ (mul_pos hs ht).ne'

private theorem tendsto_tanh_half_atTop :
    Tendsto (fun t : ℝ => Real.tanh (t / 2)) atTop (𝓝 1) := by
  have h := Real.tendsto_exp_neg_atTop_nhds_zero
  have ht := (tendsto_const_nhds (x := (1 : ℝ))).sub h
  have hb := (tendsto_const_nhds (x := (1 : ℝ))).add h
  convert ht.div hb (by norm_num) using 1
  · ext t
    change Real.tanh (t / 2) = (1 - Real.exp (-t)) / (1 + Real.exp (-t))
    rw [Real.tanh_eq, Real.exp_neg]
    have he := (Real.exp_pos (t / 2)).ne'
    have hs : Real.exp (-t) = (Real.exp (t / 2))⁻¹ ^ 2 := by
      rw [Real.exp_neg, inv_pow, pow_two, ← Real.exp_add]
      rw [show t / 2 + t / 2 = t by ring]
    rw [hs]
    field_simp [he]
  · norm_num

private theorem tendsto_tanh_half_atBot :
    Tendsto (fun t : ℝ => Real.tanh (t / 2)) atBot (𝓝 (-1)) := by
  simpa only [Function.comp_def, neg_div, Real.tanh_neg, neg_neg] using
    (tendsto_tanh_half_atTop.comp tendsto_neg_atBot_atTop).neg

private theorem same_direction_of_norm_sub {z w : ℂ} (hz : 0 < ‖z‖) (hw : 0 < ‖w‖)
    (h : ‖z - w‖ = |‖z‖ - ‖w‖|) :
    z / (‖z‖ : ℂ) = w / (‖w‖ : ℂ) := by
  let r := ‖z‖
  let s := ‖w‖
  have hr : r ^ 2 = Complex.normSq z := Complex.sq_norm z
  have hs : s ^ 2 = Complex.normSq w := Complex.sq_norm w
  have hzw : Complex.normSq (z - w) = (r - s) ^ 2 := by
    rw [← Complex.sq_norm, h, sq_abs]
  have hreal : ‖(s : ℂ) * z - (r : ℂ) * w‖ ^ 2 =
      r * s * (Complex.normSq (z - w) - (r - s) ^ 2) := by
    rw [Complex.sq_norm]
    simp only [Complex.normSq_apply, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.sub_re, Complex.sub_im] at hr hs ⊢
    linear_combination (r * s - s ^ 2) * hr + (r * s - r ^ 2) * hs
  have hz' : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hz.ne'
  have hw' : (s : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hw.ne'
  apply (div_eq_div_iff hz' hw').mpr
  have hzero : (s : ℂ) * z - (r : ℂ) * w = 0 := by
    rw [hzw, sub_self, mul_zero] at hreal
    exact norm_eq_zero.mp (sq_eq_zero_iff.mp hreal)
  simpa only [mul_comm] using sub_eq_zero.mp hzero

private theorem circle_norm (u : Circle) : ‖u.val‖ = 1 := by
  simpa only [Metric.mem_sphere, dist_zero_right] using u.property

private def moveDisk (a : ℂ) (ha : ‖a‖ < 1) (z : Disk) : Disk :=
  ⟨move a z.val, by simpa [Metric.mem_ball, dist_zero_right] using move_norm_lt ha (disk_norm_lt z)⟩

private theorem move_disk_dist (a : ℂ) (ha : ‖a‖ < 1) (z w : Disk) :
    diskDistance (moveDisk a ha z) (moveDisk a ha w) = diskDistance z w := by
  have hz := disk_norm_lt z
  have hw := disk_norm_lt w
  have ha0 : 0 < 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  have hz0 : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_nonneg z.val]
  have hw0 : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_nonneg w.val]
  have hd1 := norm_pos_iff.mpr (move_den_ne ha hz.le)
  have hd2 := norm_pos_iff.mpr (move_den_ne ha hw.le)
  simp only [diskDistance, moveDisk]
  rw [move_norm_sub ha hz.le hw.le, move_gap (move_den_ne ha hz.le),
    move_gap (move_den_ne ha hw.le), div_mul_div_comm]
  have hf :
      ((1 - ‖a‖ ^ 2) * (1 - ‖z.val‖ ^ 2)) * ((1 - ‖a‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) =
        (1 - ‖a‖ ^ 2) ^ 2 * ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) := by ring
  rw [hf, ← mul_pow, Real.sqrt_div (by positivity), Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq ha0.le, Real.sqrt_sq (mul_pos hd1 hd2).le]
  congr 2
  have hgap := Real.sqrt_pos.2 (mul_pos hz0 hw0)
  have hd1' : ‖1 - z.val * conj a‖ ≠ 0 := by simpa only [mul_comm z.val] using hd1.ne'
  have hd2' : ‖1 - w.val * conj a‖ ≠ 0 := by simpa only [mul_comm w.val] using hd2.ne'
  field_simp [ha0.ne', hgap.ne', hd1.ne', hd2.ne', hd1', hd2']

private def radialPoint (u : Circle) (t : ℝ) : Disk :=
  ⟨(Real.tanh (t / 2) : ℂ) * u.val, by
    rw [Metric.mem_ball, dist_zero_right, norm_mul, circle_norm u, mul_one,
      Complex.norm_real, Real.norm_eq_abs]
    exact Real.abs_tanh_lt_one _⟩

private theorem radial_point_dist (u : Circle) (s t : ℝ) :
    diskDistance (radialPoint u s) (radialPoint u t) = |t - s| := by
  simp only [diskDistance, radialPoint, norm_mul, circle_norm u, mul_one,
    Complex.norm_real, Real.norm_eq_abs, sq_abs, ← sub_mul, ← Complex.ofReal_sub,
    abs_sub_comm (Real.tanh (s / 2)) (Real.tanh (t / 2))]
  rw [radial_ratio, Real.abs_sinh, Real.arsinh_sinh, ← sub_div, abs_div]
  norm_num
  ring

private def signedLine : C(Disk × Circle × ℝ, Disk) where
  toFun x := moveDisk (-x.1.val) (by simpa only [norm_neg] using disk_norm_lt x.1)
    (radialPoint x.2.1 x.2.2)
  continuous_toFun := by
    have ha : Continuous (fun x : Disk × Circle × ℝ => -x.1.val) :=
      (continuous_subtypeVal.comp continuous_fst).neg
    have ht : Continuous (fun x : Disk × Circle × ℝ => x.2.2 / 2) :=
      (continuous_snd.comp continuous_snd).div_const 2
    have hu : Continuous (fun x : Disk × Circle × ℝ => x.2.1.val) :=
      continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)
    have htanh : Continuous Real.tanh := by
      rw [show Real.tanh = fun x => Real.sinh x / Real.cosh x from
        funext Real.tanh_eq_sinh_div_cosh]
      exact Real.continuous_sinh.div Real.continuous_cosh (fun t => (Real.cosh_pos t).ne')
    have hz : Continuous (fun x : Disk × Circle × ℝ => (radialPoint x.2.1 x.2.2).val) :=
      (Complex.continuous_ofReal.comp (htanh.comp ht)).mul hu
    apply Continuous.subtype_mk
    refine (hz.sub ha).div (continuous_const.sub ((continuous_star.comp ha).mul hz)) ?_
    intro x
    exact move_den_ne (by simpa only [norm_neg] using disk_norm_lt x.1)
      (disk_norm_lt (radialPoint x.2.1 x.2.2)).le

private theorem signed_line_val (a : Disk) (u : Circle) (t : ℝ) :
    (signedLine (a, u, t)).val =
      ((Real.tanh (t / 2) : ℂ) * u.val + a.val) /
        (1 + (star a.val) * ((Real.tanh (t / 2) : ℂ) * u.val)) := by
  change move (-a.val) ((Real.tanh (t / 2) : ℂ) * u.val) = _
  simp [move, map_neg, sub_neg_eq_add, neg_mul]

private theorem signed_line_zero (a : Disk) (u : Circle) : signedLine (a, u, 0) = a := by
  apply Subtype.ext
  rw [signed_line_val]
  simp

private theorem signed_line_dist (a : Disk) (u : Circle) (s t : ℝ) :
    diskDistance (signedLine (a, u, s)) (signedLine (a, u, t)) = |t - s| := by
  have ha : ‖-a.val‖ < 1 := by simpa only [norm_neg] using disk_norm_lt a
  change diskDistance (moveDisk (-a.val) ha (radialPoint u s))
    (moveDisk (-a.val) ha (radialPoint u t)) = _
  rw [move_disk_dist, radial_point_dist]

private theorem move_continuousAt {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    ContinuousAt (move a) z := by
  have hnum : Continuous (fun w : ℂ => w - a) := continuous_id.sub continuous_const
  have hden : Continuous (fun w : ℂ => 1 - conj a * w) :=
    continuous_const.sub (continuous_const.mul continuous_id)
  exact hnum.continuousAt.div hden.continuousAt (move_den_ne ha hz)

private theorem signed_line_atTop (a : Disk) (u : Circle) :
    Tendsto (fun t : ℝ => (signedLine (a, u, t)).val) atTop (𝓝 (move (-a.val) u.val)) := by
  have h : Tendsto (fun t : ℝ => ((Real.tanh (t / 2) : ℂ) * u.val)) atTop (𝓝 u.val) := by
    simpa only [Function.comp_def, Complex.ofReal_one, one_mul] using
      (Complex.continuous_ofReal.continuousAt.tendsto.comp tendsto_tanh_half_atTop).mul_const u.val
  have hcont : ContinuousAt (move (-a.val)) u.val :=
    move_continuousAt (by simpa only [norm_neg] using disk_norm_lt a) (circle_norm u).le
  exact hcont.tendsto.comp h

private theorem signed_line_atBot (a : Disk) (u : Circle) :
    Tendsto (fun t : ℝ => (signedLine (a, u, t)).val) atBot (𝓝 (move (-a.val) (-u.val))) := by
  have h : Tendsto (fun t : ℝ => ((Real.tanh (t / 2) : ℂ) * u.val)) atBot (𝓝 (-u.val)) := by
    simpa only [Function.comp_def, Complex.ofReal_neg, Complex.ofReal_one, neg_mul, one_mul] using
      (Complex.continuous_ofReal.continuousAt.tendsto.comp tendsto_tanh_half_atBot).mul_const u.val
  have hcont : ContinuousAt (move (-a.val)) (-u.val) :=
    move_continuousAt (by simpa only [norm_neg] using disk_norm_lt a)
      (by simpa only [norm_neg] using (circle_norm u).le)
  exact hcont.tendsto.comp h

private theorem signed_line_through (a y : Disk) (hay : a ≠ y) :
    ∃ (u : Circle) (t : ℝ), 0 < t ∧ signedLine (a, u, t) = y := by
  let z := move a.val y.val
  have ha := disk_norm_lt a
  have hy := disk_norm_lt y
  have hne : z ≠ 0 := by
    intro hz
    have hz' := (div_eq_zero_iff.mp hz).resolve_right (move_den_ne ha hy.le)
    exact hay (Subtype.ext (sub_eq_zero.mp hz').symm)
  have hz0 : 0 < ‖z‖ := norm_pos_iff.mpr hne
  have hzl : ‖z‖ < 1 := move_norm_lt ha hy
  let u : Circle := ⟨z / (‖z‖ : ℂ), by
    rw [Metric.mem_sphere, dist_zero_right, norm_div, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hz0, div_self hz0.ne']⟩
  refine ⟨u, 2 * Real.artanh ‖z‖, mul_pos (by norm_num) (Real.artanh_pos ⟨hz0, hzl⟩), ?_⟩
  apply Subtype.ext
  change move (-a.val) ((Real.tanh (2 * Real.artanh ‖z‖ / 2) : ℂ) * u.val) = y.val
  rw [mul_div_cancel_left₀ _ (by norm_num : (2 : ℝ) ≠ 0), Real.tanh_artanh ⟨by linarith, hzl⟩]
  change move (-a.val) ((‖z‖ : ℂ) * (z / (‖z‖ : ℂ))) = y.val
  rw [mul_comm (↑‖z‖ : ℂ), div_mul_cancel₀ _ (Complex.ofReal_ne_zero.mpr hz0.ne')]
  exact move_inverse ha hy.le

private def diskGap (r : ℝ) : ℝ := 1 - r ^ 2

private theorem exp_scaled_arsinh {a b : ℝ} (hb : 0 < b) :
    Real.exp (Real.arsinh (a / Real.sqrt b)) =
      (a + Real.sqrt (a ^ 2 + b)) / Real.sqrt b := by
  have hs := Real.sqrt_pos.2 hb
  have hsq := Real.sq_sqrt hb.le
  have hr : 1 + (a / Real.sqrt b) ^ 2 = (a ^ 2 + b) / (Real.sqrt b) ^ 2 := by
    field_simp [hs.ne']; nlinarith
  rw [Real.exp_arsinh, hr, Real.sqrt_div (by positivity), Real.sqrt_sq hs.le, add_div]

private theorem exp_radial_arsinh {r : ℝ} (hr : 0 ≤ r) (h1 : r < 1) :
    Real.exp (Real.arsinh (r / Real.sqrt (diskGap r))) =
      (1 + r) / Real.sqrt (diskGap r) := by
  have hg : 0 < diskGap r := by unfold diskGap; nlinarith
  rw [exp_scaled_arsinh hg]
  have he : r ^ 2 + diskGap r = 1 := by unfold diskGap; ring
  rw [he, Real.sqrt_one, add_comm r 1]

/-- Scalar bounds for the exponential of the negative Gromov product at zero. -/
private theorem ratio_gromov_bounds {r s u : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s)
    (hr₁ : r < 1) (hs₁ : s < 1) (hu : 0 ≤ u) (habs : |r - s| ≤ u) :
    let m := max u (max (1 - r) (1 - s))
    let ratio := (u + Real.sqrt (u ^ 2 + diskGap r * diskGap s)) / ((1 + r) * (1 + s))
    m / 8 ≤ ratio ∧ ratio ≤ 4 * m := by
  dsimp only
  let m := max u (max (1 - r) (1 - s))
  let N := Real.sqrt (u ^ 2 + diskGap r * diskGap s)
  let den := (1 + r) * (1 + s)
  change m / 8 ≤ (u + N) / den ∧ (u + N) / den ≤ 4 * m
  have hmr : 1 - r ≤ m := (le_max_left _ _).trans (le_max_right _ _)
  have hms : 1 - s ≤ m := (le_max_right _ _).trans (le_max_right _ _)
  have hmu : u ≤ m := le_max_left _ _
  have hm := hu.trans hmu
  have hR : 0 ≤ 1 - r := by linarith
  have hS : 0 ≤ 1 - s := by linarith
  have hgr : 0 ≤ diskGap r := by unfold diskGap; nlinarith
  have hgs : 0 ≤ diskGap s := by unfold diskGap; nlinarith
  have hgr_low : 1 - r ≤ diskGap r := by
    unfold diskGap
    nlinarith [mul_nonneg hr hR]
  have hgs_low : 1 - s ≤ diskGap s := by
    unfold diskGap
    nlinarith [mul_nonneg hs hS]
  have hgr_high : diskGap r ≤ 2 * m := by unfold diskGap; nlinarith [sq_nonneg (1 - r)]
  have hgs_high : diskGap s ≤ 2 * m := by unfold diskGap; nlinarith [sq_nonneg (1 - s)]
  have hprod_low := mul_le_mul hgr_low hgs_low hS hgr
  have hprod_high := mul_le_mul hgr_high hgs_high hgs (by positivity : 0 ≤ 2 * m)
  have hN : 0 ≤ N := Real.sqrt_nonneg _
  have hNsq : N ^ 2 = u ^ 2 + diskGap r * diskGap s := Real.sq_sqrt (by positivity)
  have hNu : u ≤ N := by
    rw [← sq_le_sq₀ hu hN, hNsq]
    exact le_add_of_nonneg_right (mul_nonneg hgr hgs)
  have hNup : N ≤ u + 2 * m := by
    rw [← sq_le_sq₀ hN (by positivity), hNsq]
    nlinarith [mul_nonneg hu hm]
  have hlower (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hprod : a * b ≤ N ^ 2)
      (hab : |a - b| ≤ u) : a ≤ 2 * (u + N) := by
    by_cases h : a / 2 ≤ b
    · have hab' := mul_le_mul_of_nonneg_left h ha
      have hsq : (a / 2) ^ 2 ≤ N ^ 2 := by nlinarith
      have hle := (sq_le_sq₀ (by positivity : 0 ≤ a / 2) hN).mp hsq
      linarith
    · have ha' : a - b ≤ u := (le_abs_self _).trans hab
      linarith
  have hab' : |(1 - r) - (1 - s)| ≤ u := by
    rw [show (1 - r) - (1 - s) = -(r - s) by ring, abs_neg]
    exact habs
  have hba' : |(1 - s) - (1 - r)| ≤ u := by
    rw [abs_sub_comm]
    exact hab'
  have hr_low := hlower (1 - r) (1 - s) hR hS (by nlinarith) hab'
  have hs_low := hlower (1 - s) (1 - r) hS hR (by nlinarith) hba'
  have hm_low : m ≤ 2 * (u + N) := max_le (by linarith) (max_le hr_low hs_low)
  have hden₁ : 1 ≤ den := by
    dsimp [den]
    nlinarith [mul_nonneg hr hs]
  have hden₄ : den ≤ 4 := by
    exact (mul_le_mul (by linarith : 1 + r ≤ 2) (by linarith : 1 + s ≤ 2)
      (by linarith : 0 ≤ 1 + s) (by norm_num : 0 ≤ (2 : ℝ))).trans (by norm_num)
  have hd : 0 < den := zero_lt_one.trans_le hden₁
  constructor
  · rw [le_div_iff₀ hd]
    have hprod := mul_le_mul_of_nonneg_left hden₄ (by positivity : 0 ≤ m / 8)
    linarith
  · rw [div_le_iff₀ hd]
    have hprod := mul_le_mul_of_nonneg_left hden₁ (by positivity : 0 ≤ 4 * m)
    linarith

private theorem four_point_from_ratio {mx my mz qx qy qz : ℝ}
    (hx : mx / 8 ≤ qx) (hy : my / 8 ≤ qy) (hz : qz ≤ 4 * mz)
    (hm : mz ≤ 2 * max mx my) : qz ≤ 64 * max qx qy := by
  have hmax : max mx my ≤ 8 * max qx qy := by
    apply max_le
    · linarith [le_max_left qx qy]
    · linarith [le_max_right qx qy]
  linarith

private def diskZero : Disk := ⟨0, Metric.mem_ball_self zero_lt_one⟩

private def gromovProduct (x y o : Disk) : ℝ :=
  (diskDistance x o + diskDistance y o - diskDistance x y) / 2

private def radialMax (x y : Disk) : ℝ :=
  max ‖x.val - y.val‖ (max (1 - ‖x.val‖) (1 - ‖y.val‖))

private theorem radial_max_triangle (x y z : Disk) :
    radialMax x z ≤ 2 * max (radialMax x y) (radialMax y z) := by
  let M := max (radialMax x y) (radialMax y z)
  have hx : ‖x.val - y.val‖ ≤ M := (le_max_left _ _).trans (le_max_left _ _)
  have hy : ‖y.val - z.val‖ ≤ M := (le_max_left _ _).trans (le_max_right _ _)
  have hx' : 1 - ‖x.val‖ ≤ M :=
    (le_max_left _ _).trans ((le_max_right _ _).trans (le_max_left _ _))
  have hz' : 1 - ‖z.val‖ ≤ M :=
    (le_max_right _ _).trans ((le_max_right _ _).trans (le_max_right _ _))
  have hM : 0 ≤ M := (norm_nonneg _).trans hx
  refine max_le ?_ (max_le (by linarith) (by linarith))
  have ht : ‖x.val - z.val‖ ≤ ‖x.val - y.val‖ + ‖y.val - z.val‖ := by
    simpa only [dist_eq_norm] using dist_triangle x.val y.val z.val
  linarith

private theorem exp_neg_gromov_zero (x y : Disk) :
    Real.exp (-gromovProduct x y diskZero) =
      (‖x.val - y.val‖ + Real.sqrt (‖x.val - y.val‖ ^ 2 +
        diskGap ‖x.val‖ * diskGap ‖y.val‖)) / ((1 + ‖x.val‖) * (1 + ‖y.val‖)) := by
  have hx : 0 < diskGap ‖x.val‖ := disk_gap_pos x
  have hy : 0 < diskGap ‖y.val‖ := disk_gap_pos y
  have hcalc (z : Disk) :
      diskDistance z diskZero / 2 = Real.arsinh (‖z.val‖ / Real.sqrt (diskGap ‖z.val‖)) := by
    simp [diskDistance, diskZero, diskGap]
  have hxy : diskDistance x y / 2 =
      Real.arsinh (‖x.val - y.val‖ / Real.sqrt (diskGap ‖x.val‖ * diskGap ‖y.val‖)) := by
    simp [diskDistance, diskGap]
  have hneg : -gromovProduct x y diskZero =
      diskDistance x y / 2 - diskDistance x diskZero / 2 - diskDistance y diskZero / 2 := by
    unfold gromovProduct
    ring
  rw [hneg, Real.exp_sub, Real.exp_sub, hxy, hcalc x, hcalc y, exp_scaled_arsinh (mul_pos hx hy),
    exp_radial_arsinh (norm_nonneg _) (disk_norm_lt x),
    exp_radial_arsinh (norm_nonneg _) (disk_norm_lt y), Real.sqrt_mul hx.le]
  have hsx := (Real.sqrt_pos.2 hx).ne'
  have hsy := (Real.sqrt_pos.2 hy).ne'
  have hx' : 1 + ‖x.val‖ ≠ 0 := by positivity
  have hy' : 1 + ‖y.val‖ ≠ 0 := by positivity
  field_simp [hsx, hsy, hx', hy']

private theorem exp_neg_gromov_bounds (x y : Disk) :
    radialMax x y / 8 ≤ Real.exp (-gromovProduct x y diskZero) ∧
      Real.exp (-gromovProduct x y diskZero) ≤ 4 * radialMax x y := by
  rw [exp_neg_gromov_zero]
  have hnorm : |‖x.val‖ - ‖y.val‖| ≤ ‖x.val - y.val‖ := abs_norm_sub_norm_le _ _
  exact ratio_gromov_bounds (norm_nonneg _) (norm_nonneg _) (disk_norm_lt x) (disk_norm_lt y)
    (norm_nonneg _) hnorm

private theorem gromov_four_point (x y z o : Disk) :
    min (gromovProduct x y o) (gromovProduct y z o) - Real.log 64 ≤ gromovProduct x z o := by
  let a := moveDisk o.val (disk_norm_lt o)
  have ho : a o = diskZero := by
    apply Subtype.ext
    simp [a, moveDisk, diskZero, move]
  have hg (v w : Disk) : gromovProduct (a v) (a w) diskZero = gromovProduct v w o := by
    rw [← ho]
    simp only [gromovProduct, a, move_disk_dist]
  have h := four_point_from_ratio (exp_neg_gromov_bounds (a x) (a y)).1
    (exp_neg_gromov_bounds (a y) (a z)).1 (exp_neg_gromov_bounds (a x) (a z)).2
    (radial_max_triangle (a x) (a y) (a z))
  rw [hg, hg, hg] at h
  have hlog : Real.exp (Real.log 64 - min (gromovProduct x y o) (gromovProduct y z o)) =
      64 * max (Real.exp (-gromovProduct x y o)) (Real.exp (-gromovProduct y z o)) := by
    have hn (v w : ℝ) : -min v w = max (-v) (-w) := by
      rcases le_total v w with h | h
      · rw [min_eq_left h, max_eq_left (neg_le_neg h)]
      · rw [min_eq_right h, max_eq_right (neg_le_neg h)]
    have hm (v w : ℝ) : Real.exp (max v w) = max (Real.exp v) (Real.exp w) := by
      rcases le_total v w with h | h
      · rw [max_eq_right h, max_eq_right (Real.exp_monotone h)]
      · rw [max_eq_left h, max_eq_left (Real.exp_monotone h)]
    rw [sub_eq_add_neg, Real.exp_add, Real.exp_log (by norm_num), hn, hm]
  rw [← hlog, Real.exp_le_exp] at h
  linarith

local notation "Ray" => Ici (0 : ℝ)

private def directionOne : Circle := ⟨1, by simp⟩

private theorem radial_point_norm (u : Circle) (t : Ray) :
    ‖(radialPoint u t.val).val‖ = Real.tanh (t.val / 2) := by
  have ht : 0 ≤ t.val / 2 := div_nonneg t.property (by norm_num)
  have hnon : 0 ≤ Real.tanh (t.val / 2) := by
    rw [Real.tanh_eq_sinh_div_cosh]
    exact div_nonneg (Real.sinh_nonneg_iff.mpr ht) (Real.cosh_pos _).le
  simp only [radialPoint, norm_mul, Complex.norm_real, Real.norm_eq_abs, circle_norm,
    mul_one, abs_of_nonneg hnon]

private theorem disk_norm_of_distance (x : Disk) (t : Ray) (ht : diskDistance x diskZero = t.val) :
    ‖x.val‖ = Real.tanh (t.val / 2) := by
  let r := ‖x.val‖
  have hgap : 0 < diskGap r := disk_gap_pos x
  have hs := Real.sqrt_pos.2 hgap
  have hi : Real.arsinh (r / Real.sqrt (diskGap r)) = t.val / 2 := by
    simp only [diskDistance, diskZero, sub_zero, norm_zero, zero_pow (by decide : (2 : ℕ) ≠ 0),
      sub_zero, mul_one] at ht
    change 2 * Real.arsinh (r / Real.sqrt (diskGap r)) = t.val at ht
    linarith
  have hsq : (Real.sqrt (diskGap r)) ^ 2 = 1 - r ^ 2 := Real.sq_sqrt hgap.le
  have hf : 1 + (r / Real.sqrt (diskGap r)) ^ 2 = (Real.sqrt (diskGap r))⁻¹ ^ 2 := by
    field_simp [hs.ne']; linarith
  rw [← hi, Real.tanh_arsinh, hf, Real.sqrt_sq (by positivity), div_inv_eq_mul,
    div_mul_cancel₀ _ hs.ne']

private theorem move_signed_line (a : Disk) (u : Circle) (t : ℝ) :
    move a.val (signedLine (a, u, t)).val = (radialPoint u t).val := by
  change move a.val (move (-a.val) (radialPoint u t).val) = _
  have ha : ‖-a.val‖ < 1 := by simpa only [norm_neg] using disk_norm_lt a
  simpa only [neg_neg] using move_inverse ha (disk_norm_lt (radialPoint u t)).le

private theorem signed_line_rays (a : Disk) (c : C(Ray, Disk))
    (hstart : c ⟨0, show (0 : ℝ) ≤ 0 from le_rfl⟩ = a)
    (hdist : ∀ s t : Ray, diskDistance (c s) (c t) = |t.val - s.val|) :
    (∃! u : Circle, ∀ t : Ray, c t = signedLine (a, u, t.val)) ∧
      ∀ b : Circle, Tendsto (fun t : Ray => (c t).val) atTop (𝓝 b.val) →
        ∀ t : Ray, (c t).val =
          move (-a.val) ((Real.tanh (t.val / 2) : ℂ) * move a.val b.val) := by
  let zero : Ray := ⟨0, show (0 : ℝ) ≤ 0 from le_rfl⟩
  let one : Ray := ⟨1, show (0 : ℝ) ≤ 1 from zero_le_one⟩
  let z : Ray → Disk := fun t => moveDisk a.val (disk_norm_lt a) (c t)
  have hz0 : z zero = diskZero := by
    change moveDisk a.val (disk_norm_lt a) (c zero) = diskZero
    rw [show c zero = a from hstart]
    apply Subtype.ext
    simp [diskZero, moveDisk, move]
  have zd (s t : Ray) : diskDistance (z s) (z t) = |t.val - s.val| :=
    (move_disk_dist a.val (disk_norm_lt a) (c s) (c t)).trans (hdist s t)
  have radius (t : Ray) : ‖(z t).val‖ = Real.tanh (t.val / 2) := by
    apply disk_norm_of_distance
    rw [← hz0, zd]
    change |0 - t.val| = t.val
    rw [zero_sub, abs_neg, abs_of_nonneg t.property]
  have radius_pos (t : Ray) (ht : 0 < t.val) : 0 < ‖(z t).val‖ := by
    rw [radius, Real.tanh_eq_sinh_div_cosh]
    exact div_pos (Real.sinh_pos_iff.mpr (div_pos ht (by norm_num))) (Real.cosh_pos _)
  have vone : 0 < ‖(z one).val‖ := radius_pos one zero_lt_one
  let u : Circle := ⟨(z one).val / (‖(z one).val‖ : ℂ), by
    rw [Metric.mem_sphere, dist_zero_right, norm_div, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos vone, div_self vone.ne']⟩
  have hzrad (t : Ray) (ht : 0 < t.val) : (z t).val = (radialPoint u t.val).val := by
    have hcomparison := (zd t one).trans (radial_point_dist directionOne t.val one.val).symm
    have hrt := radius t
    have hr1 := radius one
    have heq :
        ‖(z t).val - (z one).val‖ =
          ‖(radialPoint directionOne t.val).val - (radialPoint directionOne one.val).val‖ := by
      unfold diskDistance at hcomparison
      rw [hrt, hr1, radial_point_norm directionOne t,
        radial_point_norm directionOne one] at hcomparison
      have hsqrt : 0 < Real.sqrt
          ((1 - Real.tanh (t.val / 2) ^ 2) * (1 - Real.tanh (one.val / 2) ^ 2)) := by
        rw [tanh_gap, tanh_gap]
        positivity
      exact (div_left_inj₀ hsqrt.ne').mp (Real.arsinh_injective (by linarith))
    have hreverse : ‖(z t).val - (z one).val‖ = |‖(z t).val‖ - ‖(z one).val‖| := by
      rw [heq, hrt, hr1]
      simp only [radialPoint, directionOne, mul_one, ← Complex.ofReal_sub,
        Complex.norm_real, Real.norm_eq_abs]
    have hquot := same_direction_of_norm_sub (radius_pos t ht) vone hreverse
    have htne : (↑‖(z t).val‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (radius_pos t ht).ne'
    calc
      (z t).val = ((z t).val / (↑‖(z t).val‖ : ℂ)) * (↑‖(z t).val‖ : ℂ) :=
        (div_mul_cancel₀ _ htne).symm
      _ = u.val * (↑‖(z t).val‖ : ℂ) := by rw [hquot]
      _ = (radialPoint u t.val).val := by rw [radius, mul_comm]; rfl
  have hline (t : Ray) : c t = signedLine (a, u, t.val) := by
    have ht : 0 ≤ t.val := t.property
    rcases ht.lt_or_eq with hpos | hzero
    · apply Subtype.ext
      calc
        (c t).val = move (-a.val) (z t).val :=
          (move_inverse (disk_norm_lt a) (disk_norm_lt (c t)).le).symm
        _ = (signedLine (a, u, t.val)).val := by rw [hzrad t hpos]; rfl
    · have he : t = zero := Subtype.ext hzero.symm
      rw [he, show zero.val = 0 from rfl, signed_line_zero]
      exact hstart
  constructor
  · refine ⟨u, hline, ?_⟩
    intro v hv
    have he := congrArg (fun w : Disk => move a.val w.val) ((hv one).symm.trans (hline one))
    change move a.val (signedLine (a, v, one.val)).val =
      move a.val (signedLine (a, u, one.val)).val at he
    rw [move_signed_line, move_signed_line] at he
    apply Subtype.ext
    change (Real.tanh (one.val / 2) : ℂ) * v.val =
      (Real.tanh (one.val / 2) : ℂ) * u.val at he
    apply (mul_left_cancel₀ _ he)
    apply Complex.ofReal_ne_zero.mpr
    rw [← radius]
    exact vone.ne'
  · intro b hb t
    have hend : Tendsto (fun s : Ray => (c s).val) atTop (𝓝 (move (-a.val) u.val)) := by
      have hd := tendsto_comp_val_Ici_atTop (a := (0 : ℝ)) |>.mpr (signed_line_atTop a u)
      exact hd.congr (fun s => congrArg Subtype.val (hline s).symm)
    have hb' : b.val = move (-a.val) u.val := tendsto_nhds_unique hb hend
    have hu : move a.val b.val = u.val := by
      rw [hb']
      have hneg : ‖-a.val‖ < 1 := by simpa only [norm_neg] using disk_norm_lt a
      simpa only [neg_neg] using move_inverse hneg (circle_norm u).le
    rw [hu, hline t]
    rfl

/-- The Poincaré metric on the open disk is proper and compatible with the disk
topology. Its Möbius parametrizations give all rays and ordered geodesics, and its
Gromov product satisfies the four-point inequality with constant `log 64`. -/
theorem diskGeometry :
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let ray : Set ℝ := Ici 0
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh
        (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    let gp : disk → disk → disk → ℝ := fun z w o ↦ (d z o + d w o - d z w) / 2
    let move : disk → ℂ → ℂ := fun a z ↦ (z - a.val) / (1 - (star a.val) * z)
    let back : disk → ℂ → ℂ := fun a z ↦ (z + a.val) / (1 + (star a.val) * z)
    (∃ μ : MetricSpace disk,
      μ.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace =
        inferInstanceAs (TopologicalSpace disk) ∧
      @ProperSpace disk μ.toPseudoMetricSpace ∧
      ∀ x y : disk, μ.toDist.dist x y = d x y) ∧
    (∀ x y z o : disk, min (gp x y o) (gp y z o) - Real.log 64 ≤ gp x z o) ∧
    ∃ line : C(disk × circle × ℝ, disk),
      (∀ (a : disk) (u : circle) (t : ℝ),
        (line (a, u, t)).val = back a ((Real.tanh (t / 2) : ℂ) * u.val)) ∧
      (∀ (a : disk) (u : circle), line (a, u, 0) = a ∧
        (∀ s t : ℝ, d (line (a, u, s)) (line (a, u, t)) = |t - s|) ∧
        back a (-u.val) ∈ circle ∧ back a u.val ∈ circle ∧
        Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atBot (𝓝 (back a (-u.val))) ∧
        Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (back a u.val))) ∧
      (∀ x y : disk, x ≠ y →
        ∃ (u : circle) (t : ℝ), 0 < t ∧ line (x, u, t) = y) ∧
      (∀ (a : disk) (c : C(ray, disk)), c ⟨0, le_rfl (a := (0 : ℝ))⟩ = a →
        (∀ s t : ray, d (c s) (c t) = |t.val - s.val|) →
        (∃! u : circle, ∀ t : ray, c t = line (a, u, t.val)) ∧
        ∀ b : circle, Tendsto (fun t : ray ↦ (c t).val) atTop (𝓝 b.val) →
          ∀ t : ray, (c t).val = back a ((Real.tanh (t.val / 2) : ℂ) * move a b.val)) :=
  by
    dsimp only
    refine ⟨disk_proper_metric, gromov_four_point, signedLine, signed_line_val, ?_,
      signed_line_through, ?_⟩
    · intro a u
      have hneg : ‖-a.val‖ < 1 := by simpa only [norm_neg] using disk_norm_lt a
      refine ⟨signed_line_zero a u, signed_line_dist a u, ?_, ?_, ?_, ?_⟩
      · have h := move_norm_eq hneg (z := -u.val) (by simpa only [norm_neg] using circle_norm u)
        simpa only [Metric.mem_sphere, dist_zero_right, move, map_neg,
          sub_neg_eq_add, neg_mul, starRingEnd_apply] using h
      · have h := move_norm_eq hneg (circle_norm u)
        simpa only [Metric.mem_sphere, dist_zero_right, move, map_neg,
          sub_neg_eq_add, neg_mul, starRingEnd_apply] using h
      · simpa only [move, map_neg, sub_neg_eq_add, neg_mul, starRingEnd_apply] using
          signed_line_atBot a u
      · simpa only [move, map_neg, sub_neg_eq_add, neg_mul, starRingEnd_apply] using
          signed_line_atTop a u
    · intro a c hstart hd
      simpa only [move, map_neg, sub_neg_eq_add, neg_mul, starRingEnd_apply] using
        signed_line_rays a c hstart hd

end GrassmannianYangyang.Provider
