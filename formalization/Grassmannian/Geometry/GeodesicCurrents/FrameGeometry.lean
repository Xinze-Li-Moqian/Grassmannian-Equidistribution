module

public import Grassmannian.Geometry.GeodesicCurrents.KleinModel
public import Mathlib.Analysis.Complex.UpperHalfPlane.ProperAction
public import Mathlib.Tactic

@[expose] public section

open Complex Set
open scoped Matrix MatrixGroups ComplexConjugate Topology

namespace Grassmannian.Surfaces.Measures

noncomputable section

/-- Complex coordinates of one real column of a hyperbolic frame. -/
def frameColumn (g : SL(2, ℝ)) (j : Fin 2) : ℂ :=
  ⟨g 0 j, g 1 j⟩

theorem frameColumn_ne_zero (g : SL(2, ℝ)) (j : Fin 2) : frameColumn g j ≠ 0 := by
  intro h
  have hre := congrArg Complex.re h
  have him := congrArg Complex.im h
  change g 0 j = 0 at hre
  change g 1 j = 0 at him
  have hdet : (g : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := g.property
  rw [Matrix.det_fin_two] at hdet
  fin_cases j
  · change g 0 0 = 0 at hre
    change g 1 0 = 0 at him
    simp [hre, him] at hdet
  · change g 0 1 = 0 at hre
    change g 1 1 = 0 at him
    simp [hre, him] at hdet

theorem continuous_frameColumn (j : Fin 2) : Continuous (fun g : SL(2, ℝ) ↦ frameColumn g j) := by
  have he : (fun g : SL(2, ℝ) ↦ frameColumn g j) =
      fun g ↦ (g 0 j : ℂ) + (g 1 j : ℂ) * Complex.I := by
    funext g
    apply Complex.ext <;> simp [frameColumn]
  rw [he]
  fun_prop

/-- Cayley image of a nonzero real projective vector on the ideal circle. -/
def frameEnd (g : SL(2, ℝ)) (j : Fin 2) : Circle :=
  ⟨conj (frameColumn g j) / frameColumn g j, by
    rw [Metric.mem_sphere, dist_zero_right, norm_div, Complex.norm_conj,
      div_self (norm_ne_zero_iff.mpr (frameColumn_ne_zero _ _))]⟩

theorem continuous_frameEnd (j : Fin 2) : Continuous (fun g : SL(2, ℝ) ↦ frameEnd g j) := by
  apply Continuous.subtype_mk
  exact (Complex.continuous_conj.comp (continuous_frameColumn j)).div (continuous_frameColumn j)
    (fun g ↦ frameColumn_ne_zero g j)

theorem frameEnd_ne (g : SL(2, ℝ)) : frameEnd g 0 ≠ frameEnd g 1 := by
  intro h
  have hz := congrArg Subtype.val h
  change conj (frameColumn g 0) / frameColumn g 0 =
    conj (frameColumn g 1) / frameColumn g 1 at hz
  have hs := (div_eq_div_iff (frameColumn_ne_zero g 0) (frameColumn_ne_zero g 1)).mp hz
  have hi := congrArg Complex.im hs
  have hdet : (g : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := g.property
  rw [Matrix.det_fin_two] at hdet
  simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im, frameColumn] at hi
  linarith

/-- The unoriented line of a frame, given by its two projective columns. -/
def frameLine (g : SL(2, ℝ)) : KleinLine :=
  endpointLineHomeo (mkE (frameEnd g 0) (frameEnd g 1) (frameEnd_ne g))

theorem continuous_frameLine : Continuous frameLine := by
  apply endpointLineHomeo.continuous.comp
  apply Continuous.subtype_mk
  exact (((continuous_subtypeVal.comp (continuous_frameEnd 0)).add
    (continuous_subtypeVal.comp (continuous_frameEnd 1))).prodMk
    ((continuous_subtypeVal.comp (continuous_frameEnd 0)).mul
      (continuous_subtypeVal.comp (continuous_frameEnd 1))))

/-- A Borel representative of a real projective line at a Cayley endpoint. -/
def frameEndSection (a : Circle) : ℂ :=
  if a.val = -1 then Complex.I else 1 + conj a.val

theorem measurable_frameEndSection : Measurable frameEndSection := by
  unfold frameEndSection
  exact Measurable.ite (measurableSet_eq_fun measurable_subtypeVal measurable_const)
    measurable_const (measurable_const.add (Complex.continuous_conj.measurable.comp measurable_subtypeVal))

theorem frameEndSection_ne (a : Circle) : frameEndSection a ≠ 0 := by
  unfold frameEndSection
  split_ifs with h
  · exact Complex.I_ne_zero
  · intro hh
    apply h
    have hc := congrArg conj hh
    simp only [map_add, map_one, Complex.conj_conj, map_zero] at hc
    linear_combination hc

theorem frameEndSection_represents (a : Circle) :
    conj (frameEndSection a) / frameEndSection a = a.val := by
  have hu : a.val * conj a.val = 1 := by
    rw [mul_comm, show conj a.val = star a.val from rfl, star_mul_eq_norm_sq, norm_eq_one_of_mem_circle]
    norm_num
  apply (div_eq_iff (frameEndSection_ne a)).mpr
  unfold frameEndSection
  split_ifs with h
  · simp [h]
  · simp only [map_add, map_one, Complex.conj_conj]
    rw [mul_add, mul_one, hu, add_comm]

/-- Time in the frame fiber, measured from the frame with equally long columns. -/
def frameTime (g : SL(2, ℝ)) : ℝ :=
  Real.log (‖frameColumn g 0‖ / ‖frameColumn g 1‖)

theorem continuous_frameTime : Continuous frameTime := by
  apply Continuous.log
  · exact ((continuous_frameColumn 0).norm).div (continuous_frameColumn 1).norm
      (fun g ↦ norm_ne_zero_iff.mpr (frameColumn_ne_zero g 1))
  · exact fun g ↦ div_ne_zero (norm_ne_zero_iff.mpr (frameColumn_ne_zero g 0))
      (norm_ne_zero_iff.mpr (frameColumn_ne_zero g 1))

theorem frameEnd_dist (g : SL(2, ℝ)) :
    ‖(frameEnd g 0).val - (frameEnd g 1).val‖ =
      2 / (‖frameColumn g 0‖ * ‖frameColumn g 1‖) := by
  let p := frameColumn g 0
  let q := frameColumn g 1
  have hdet : (g : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := g.property
  rw [Matrix.det_fin_two] at hdet
  have he : conj p * q - conj q * p = 2 * Complex.I := by
    apply Complex.ext
    · simp [Complex.mul_re]
      ring
    · simp only [Complex.sub_im, Complex.mul_im, Complex.conj_re, Complex.conj_im,
        Complex.I_re, Complex.I_im]
      norm_num [p, q, frameColumn]
      linear_combination 2 * hdet
  change ‖conj p / p - conj q / q‖ = _
  rw [div_sub_div _ _ (frameColumn_ne_zero g 0) (frameColumn_ne_zero g 1), mul_comm p (conj q), he, norm_div,
    norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_ofNat]

theorem frameLine_foot (g : SL(2, ℝ)) :
    (frameLine g).val.1 = ((frameEnd g 0).val + (frameEnd g 1).val) / 2 := rfl

theorem isCompact_frameWindow {C : Set KleinLine} (hC : IsCompact C) (R : ℝ) :
    IsCompact {g : SL(2, ℝ) | frameLine g ∈ C ∧ |frameTime g| ≤ R} := by
  rcases C.eq_empty_or_nonempty with rfl | hCne
  · simp
  obtain ⟨l, hl, hmax⟩ := hC.exists_isMaxOn hCne
    ((continuous_fst.comp continuous_subtypeVal).norm.continuousOn :
      ContinuousOn (fun l : KleinLine ↦ ‖l.val.1‖) C)
  let r := ‖l.val.1‖
  have hr : r < 1 := l.property.1
  let δ := Real.sqrt (4 * (1 - r ^ 2))
  have hδ : 0 < δ := Real.sqrt_pos.mpr (mul_pos (by norm_num)
    (sub_pos.mpr (by nlinarith [show 0 ≤ r from norm_nonneg _])))
  let M := Real.sqrt ((2 / δ) * Real.exp R)
  let K := {P : Matrix (Fin 2) (Fin 2) ℝ | ∀ i j, |P i j| ≤ M}
  have hK : IsCompact K := by
    have h₁ : IsCompact {x : Fin 2 → ℝ | ∀ j, x j ∈ Icc (-M) M} := by
      have he : {x : Fin 2 → ℝ | ∀ j, x j ∈ Icc (-M) M} =
          univ.pi (fun _ : Fin 2 ↦ Icc (-M) M) := by
        ext x
        exact (Set.mem_univ_pi).symm
      rw [he]
      exact isCompact_univ_pi (fun _ ↦ isCompact_Icc)
    have h₂ : IsCompact (univ.pi (fun _ : Fin 2 ↦ {x : Fin 2 → ℝ | ∀ j, x j ∈ Icc (-M) M})) :=
      isCompact_univ_pi (fun _ ↦ h₁)
    have he : K = univ.pi (fun _ : Fin 2 ↦ {x : Fin 2 → ℝ | ∀ j, x j ∈ Icc (-M) M}) := by
      ext P
      change (∀ i j, |P i j| ≤ M) ↔ _
      let T (_ : Fin 2) : Set (Fin 2 → ℝ) := {x | ∀ j, x j ∈ Icc (-M) M}
      change _ ↔ (fun i j ↦ P i j) ∈ univ.pi T
      refine Iff.trans ?_ (Set.mem_univ_pi (t := T)).symm
      exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ abs_le
    exact he ▸ h₂
  refine (Matrix.SpecialLinearGroup.isClosedEmbedding_val.isCompact_preimage hK).of_isClosed_subset
    ((hC.isClosed.preimage continuous_frameLine).inter (isClosed_le continuous_frameTime.abs continuous_const))
    ?_
  intro g hg
  let p := frameColumn g 0
  let q := frameColumn g 1
  have hp : 0 < ‖p‖ := norm_pos_iff.mpr (frameColumn_ne_zero g 0)
  have hq : 0 < ‖q‖ := norm_pos_iff.mpr (frameColumn_ne_zero g 1)
  have hfoot : ‖(frameLine g).val.1‖ ≤ r := hmax hg.1
  have hmid : ‖(frameEnd g 0).val - (frameEnd g 1).val‖ ^ 2 =
      4 * (1 - ‖(frameLine g).val.1‖ ^ 2) := by
    have h0 := norm_eq_one_of_mem_circle (frameEnd g 0)
    have h1 := norm_eq_one_of_mem_circle (frameEnd g 1)
    let u : ℂ := (frameEnd g 0).val
    let v : ℂ := (frameEnd g 1).val
    have hn₀ : Complex.normSq u = 1 := by rw [← Complex.sq_norm, h0, one_pow]
    have hn₁ : Complex.normSq v = 1 := by rw [← Complex.sq_norm, h1, one_pow]
    simp only [Complex.normSq_apply] at hn₀ hn₁
    calc
      _ = 4 * (1 - ‖((frameEnd g 0).val + (frameEnd g 1).val) / 2‖ ^ 2) := by
        change ‖u - v‖ ^ 2 = 4 * (1 - ‖(u + v) / 2‖ ^ 2)
        simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
          Complex.div_re, Complex.div_im, Complex.add_re, Complex.add_im]
        norm_num [Complex.normSq_apply]
        nlinarith only [hn₀, hn₁]
      _ = _ := congrArg (fun z : ℂ ↦ 4 * (1 - ‖z‖ ^ 2)) (frameLine_foot g).symm
  have hs : δ ≤ ‖(frameEnd g 0).val - (frameEnd g 1).val‖ := by
    apply Real.sqrt_le_iff.mpr
    refine ⟨norm_nonneg _, ?_⟩
    rw [hmid]
    nlinarith [norm_nonneg (frameLine g).val.1, show 0 ≤ r from norm_nonneg _]
  have hs' : δ ≤ 2 / (‖p‖ * ‖q‖) := hs.trans_eq (frameEnd_dist g)
  have hprod : ‖p‖ * ‖q‖ ≤ 2 / δ := by
    rwa [le_div_iff₀ (show 0 < ‖p‖ * ‖q‖ from mul_pos hp hq), mul_comm,
      ← le_div_iff₀ hδ] at hs'
  have hratio : ‖p‖ / ‖q‖ ≤ Real.exp R := by
    rw [← Real.log_le_iff_le_exp (div_pos hp hq)]
    exact (abs_le.mp hg.2).2
  have hratio' : ‖q‖ / ‖p‖ ≤ Real.exp R := by
    rw [← Real.log_le_iff_le_exp (div_pos hq hp), show ‖q‖ / ‖p‖ = (‖p‖ / ‖q‖)⁻¹ by
      rw [inv_div], Real.log_inv]
    exact neg_le.mp (by simpa only [frameTime, p, q, neg_neg] using (abs_le.mp hg.2).1)
  have hpM : ‖p‖ ≤ M := by
    apply Real.le_sqrt_of_sq_le
    calc
      ‖p‖ ^ 2 = (‖p‖ / ‖q‖) * (‖p‖ * ‖q‖) := by field_simp
      _ ≤ Real.exp R * (2 / δ) := mul_le_mul hratio hprod (mul_nonneg hp.le hq.le) (Real.exp_pos _).le
      _ = _ := mul_comm _ _
  have hqM : ‖q‖ ≤ M := by
    apply Real.le_sqrt_of_sq_le
    calc
      ‖q‖ ^ 2 = (‖q‖ / ‖p‖) * (‖p‖ * ‖q‖) := by field_simp
      _ ≤ Real.exp R * (2 / δ) := mul_le_mul hratio' hprod (mul_nonneg hp.le hq.le) (Real.exp_pos _).le
      _ = _ := mul_comm _ _
  intro i j
  fin_cases i <;> fin_cases j
  · exact (Complex.abs_re_le_norm p).trans hpM
  · exact (Complex.abs_re_le_norm q).trans hqM
  · exact (Complex.abs_im_le_norm p).trans hpM
  · exact (Complex.abs_im_le_norm q).trans hqM

/-- Nonzero real projective vectors have the same Cayley endpoint exactly
when one is a nonzero real multiple of the other. -/
theorem exists_real_mul_of_same_frameEnd {p q : ℂ} (hp : p ≠ 0) (hq : q ≠ 0)
    (h : conj p / p = conj q / q) :
    ∃ r : ℝ, r ≠ 0 ∧ p = (r : ℂ) * q := by
  have he := (div_eq_div_iff hp hq).mp h
  have hz : conj (p / q) = p / q := by
    rw [map_div₀]
    apply (div_eq_div_iff ((map_ne_zero _).mpr hq) hq).mpr
    simpa [mul_comm] using he
  have him : (p / q).im = 0 := by
    have := congrArg Complex.im hz
    rw [Complex.conj_im] at this
    linarith
  have hre : (((p / q).re : ℝ) : ℂ) = p / q := by
    apply Complex.ext
    · simp
    · simp [him]
  refine ⟨(p / q).re, ?_, ?_⟩
  · intro h
    have he : p / q = 0 := by rw [← hre, h, Complex.ofReal_zero]
    exact (div_ne_zero hp hq) he
  · rw [hre, div_mul_cancel₀ _ hq]

/-- Frames with the same ordered ideal endpoints differ by one determinant-one
diagonal matrix. -/
theorem frames_diagonal_of_same_endpoints (g h : SL(2, ℝ))
    (h0 : frameEnd g 0 = frameEnd h 0) (h1 : frameEnd g 1 = frameEnd h 1) :
    ∃ r : ℝ, r ≠ 0 ∧ (g : Matrix (Fin 2) (Fin 2) ℝ) =
      (h : Matrix (Fin 2) (Fin 2) ℝ) * !![r, 0; 0, r⁻¹] := by
  obtain ⟨r, hr, he⟩ := exists_real_mul_of_same_frameEnd (frameColumn_ne_zero g 0)
    (frameColumn_ne_zero h 0) (congrArg Subtype.val h0)
  obtain ⟨s, hs, he'⟩ := exists_real_mul_of_same_frameEnd (frameColumn_ne_zero g 1)
    (frameColumn_ne_zero h 1) (congrArg Subtype.val h1)
  have h00 : g 0 0 = r * h 0 0 := by
    simpa [frameColumn, Complex.mul_re] using congrArg Complex.re he
  have h10 : g 1 0 = r * h 1 0 := by
    simpa [frameColumn, Complex.mul_im] using congrArg Complex.im he
  have h01 : g 0 1 = s * h 0 1 := by
    simpa [frameColumn, Complex.mul_re] using congrArg Complex.re he'
  have h11 : g 1 1 = s * h 1 1 := by
    simpa [frameColumn, Complex.mul_im] using congrArg Complex.im he'
  have hdet : (g : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := g.property
  have hdet' : (h : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := h.property
  simp only [Matrix.det_fin_two] at hdet hdet'
  have hrs : r * s = 1 := by
    rw [h00, h10, h01, h11] at hdet
    linear_combination hdet - r * s * hdet'
  have hsinv : s = r⁻¹ := by
    apply mul_left_cancel₀ hr
    rw [hrs, mul_inv_cancel₀ hr]
  refine ⟨r, hr, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, h00, h10, h01, h11, hsinv, mul_comm]

/-- Real homogeneous representatives of distinct ideal points have a nonzero
determinant. -/
theorem frameEndSection_det_ne_zero {a b : Circle} (hne : a ≠ b) :
    (frameEndSection a).re * (frameEndSection b).im -
      (frameEndSection a).im * (frameEndSection b).re ≠ 0 := by
  let p := frameEndSection a
  let q := frameEndSection b
  intro h
  have hcross : conj p * q = conj q * p := by
    apply Complex.ext
    · simp [Complex.mul_re]
      ring
    · simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im]
      linear_combination 2 * h
  have he : conj p / p = conj q / q :=
    (div_eq_div_iff (frameEndSection_ne a) (frameEndSection_ne b)).mpr hcross
  apply hne
  apply Subtype.ext
  simpa only [p, q, frameEndSection_represents] using he

def frameSectionMatrix (a b : Circle) : Matrix (Fin 2) (Fin 2) ℝ :=
  let p := frameEndSection a
  let q := frameEndSection b
  let r := p.re * q.im - p.im * q.re
  let s : ℝ := if 0 < r then 1 else -1
  !![p.re, s * q.re; p.im, s * q.im]

private theorem det_frameSectionMatrix_pos {a b : Circle} (hne : a ≠ b) :
    0 < (frameSectionMatrix a b).det := by
  let p := frameEndSection a
  let q := frameEndSection b
  let r := p.re * q.im - p.im * q.re
  have hn : r ≠ 0 := frameEndSection_det_ne_zero hne
  have he : (frameSectionMatrix a b).det = |r| := by
    rw [Matrix.det_fin_two]
    change p.re * ((if 0 < r then (1 : ℝ) else -1) * q.im) -
      ((if 0 < r then (1 : ℝ) else -1) * q.re) * p.im = _
    split_ifs with hr
    · rw [abs_of_pos hr]
      dsimp [r]
      ring
    · rw [abs_of_nonpos (le_of_not_gt hr)]
      dsimp [r]
      ring
  rw [he]
  exact abs_pos.mpr hn

/-- A choice of a determinant-one frame with the specified ordered endpoints. -/
def frameSection (a b : Circle) (hne : a ≠ b) : SL(2, ℝ) :=
  let M := frameSectionMatrix a b
  ⟨(Real.sqrt M.det)⁻¹ • M, by
    have hd : 0 < M.det := det_frameSectionMatrix_pos hne
    rw [Matrix.det_smul, Fintype.card_fin, inv_pow, Real.sq_sqrt hd.le, inv_mul_cancel₀ hd.ne']⟩

theorem frameSection_endpoints (a b : Circle) (hne : a ≠ b) :
    frameEnd (frameSection a b hne) 0 = a ∧ frameEnd (frameSection a b hne) 1 = b := by
  let p := frameEndSection a
  let q := frameEndSection b
  let r := p.re * q.im - p.im * q.re
  let s : ℝ := if 0 < r then 1 else -1
  let d := (Real.sqrt (frameSectionMatrix a b).det)⁻¹
  have hd : d ≠ 0 := inv_ne_zero (Real.sqrt_pos.mpr (det_frameSectionMatrix_pos hne)).ne'
  have hs : s ≠ 0 := by dsimp [s]; split_ifs <;> norm_num
  have hmul (z : ℂ) (u : ℝ) (hu : u ≠ 0) :
      conj ((u : ℂ) * z) / ((u : ℂ) * z) = conj z / z := by
    rw [map_mul, Complex.conj_ofReal, mul_div_mul_left _ _ (Complex.ofReal_ne_zero.mpr hu)]
  have hp : frameColumn (frameSection a b hne) 0 = (d : ℂ) * p := by
    apply Complex.ext <;> simp [frameColumn, frameSection, frameSectionMatrix, d, p, Complex.mul_re,
      Complex.mul_im]
  have hq : frameColumn (frameSection a b hne) 1 = ((d * s : ℝ) : ℂ) * q := by
    apply Complex.ext <;> simp [frameColumn, frameSection, frameSectionMatrix, d, s, q, r, p,
      Complex.mul_re, Complex.mul_im]
  constructor <;> apply Subtype.ext
  · change conj (frameColumn (frameSection a b hne) 0) / _ = _
    rw [hp, hmul _ _ hd]
    exact frameEndSection_represents a
  · change conj (frameColumn (frameSection a b hne) 1) / _ = _
    rw [hq, hmul _ _ (mul_ne_zero hd hs)]
    exact frameEndSection_represents b

end

end Grassmannian.Surfaces.Measures
