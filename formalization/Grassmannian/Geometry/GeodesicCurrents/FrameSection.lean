module

public import Grassmannian.Geometry.GeodesicCurrents.FrameFlow
public import Grassmannian.Geometry.GeodesicCurrents.FrameDynamics
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex
public import Mathlib.Tactic

@[expose] public noncomputable section

open Complex MeasureTheory Set Topology
open scoped ComplexConjugate Matrix MatrixGroups

namespace Grassmannian.Surfaces.Measures

open ClosingMatrix

/-- A Borel choice of square root on the ideal circle. -/
def circleDirection (q : ℂ) : ℂ :=
  if q = -1 then I else (1 + q) / (‖1 + q‖ : ℂ)

@[fun_prop] theorem measurable_circleDirection : Measurable circleDirection := by
  exact Measurable.ite (measurableSet_eq_fun measurable_id measurable_const) measurable_const
    ((measurable_const.add measurable_id).div
      (((continuous_const.add continuous_id).norm).measurable.complex_ofReal))

private theorem mul_conj_eq_cast_sq_norm (z : ℂ) :
    z * conj z = (‖z‖ : ℂ) ^ 2 := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, Complex.ofReal_pow]

theorem circleDirection_sq {q : ℂ} (hq : ‖q‖ = 1) : circleDirection q ^ 2 = q := by
  unfold circleDirection
  split_ifs with h
  · rw [h, I_sq]
  have hb : 1 + q ≠ 0 := fun z ↦ h (by linear_combination z)
  have hnb : (‖1 + q‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr hb)
  have hmul : q * conj q = 1 := by
    rw [mul_conj_eq_cast_sq_norm, hq]
    norm_num
  rw [div_pow, div_eq_iff (pow_ne_zero 2 hnb)]
  have hs : (1 + q) ^ 2 = q * ((‖1 + q‖ : ℂ) ^ 2) := by
    rw [norm_sq_cast_eq_mul_star, star_add, star_one]
    change _ = q * ((1 + q) * (1 + conj q))
    linear_combination -(1 + q) * hmul
  exact hs

theorem norm_circleDirection {q : ℂ} (hq : ‖q‖ = 1) : ‖circleDirection q‖ = 1 := by
  have h := congrArg norm (circleDirection_sq hq)
  rw [norm_pow, hq] at h
  nlinarith [norm_nonneg (circleDirection q)]

private theorem kleinFoot_perp (l : KleinLine) :
    l.val.1 * conj (circleDirection l.val.2) +
      conj l.val.1 * circleDirection l.val.2 = 0 := by
  let u := circleDirection l.val.2
  have hu : u * conj u = 1 := by
    rw [mul_conj_eq_cast_sq_norm, show ‖u‖ = 1 from norm_circleDirection l.property.2.1]
    norm_num
  have hu₂ : u ^ 2 = l.val.2 := circleDirection_sq l.property.2.1
  have hp := l.property.2.2
  rw [← hu₂] at hp
  change l.val.1 * conj u + conj l.val.1 * u = 0
  linear_combination (conj u) * hp - (conj l.val.1 * u) * hu

/-- One of the two endpoints of a Klein line, using the Borel direction. -/
def kleinEndPlus (l : KleinLine) : ℂ :=
  l.val.1 + (Real.sqrt (1 - ‖l.val.1‖ ^ 2) : ℂ) * circleDirection l.val.2

/-- The opposite endpoint of a Klein line. -/
def kleinEndMinus (l : KleinLine) : ℂ :=
  l.val.1 - (Real.sqrt (1 - ‖l.val.1‖ ^ 2) : ℂ) * circleDirection l.val.2

private theorem kleinEnd_norm (l : KleinLine) (r : ℝ) (hr : r ^ 2 = 1 - ‖l.val.1‖ ^ 2) :
    ‖l.val.1 + (r : ℂ) * circleDirection l.val.2‖ = 1 := by
  let u := circleDirection l.val.2
  have hu : u * conj u = 1 := by
    rw [mul_conj_eq_cast_sq_norm, show ‖u‖ = 1 from norm_circleDirection l.property.2.1]
    norm_num
  have hm := kleinFoot_perp l
  change l.val.1 * conj u + conj l.val.1 * u = 0 at hm
  have hs : (‖l.val.1 + (r : ℂ) * u‖ : ℂ) ^ 2 = 1 := by
    calc
      _ = (l.val.1 + (r : ℂ) * u) * (conj l.val.1 + (r : ℂ) * conj u) := by
        rw [norm_sq_cast_eq_mul_star, star_add, star_mul', Complex.star_def, Complex.conj_ofReal]
      _ = l.val.1 * conj l.val.1 + (r : ℂ) ^ 2 := by
        linear_combination (r : ℂ) * hm + (r : ℂ) ^ 2 * hu
      _ = _ := by rw [mul_conj_eq_cast_sq_norm]; exact_mod_cast (show ‖l.val.1‖ ^ 2 + r ^ 2 = 1 by linarith)
  have hs' : ‖l.val.1 + (r : ℂ) * u‖ ^ 2 = 1 := by exact_mod_cast hs
  nlinarith [norm_nonneg (l.val.1 + (r : ℂ) * u)]

private theorem klein_radius_pos (l : KleinLine) : 0 < 1 - ‖l.val.1‖ ^ 2 := by
  nlinarith [l.property.1, norm_nonneg l.val.1]

def kleinEnd0 (l : KleinLine) : Circle :=
  ⟨kleinEndPlus l, by
    rw [Metric.mem_sphere, dist_zero_right]
    exact kleinEnd_norm l _ (Real.sq_sqrt (klein_radius_pos l).le)⟩

def kleinEnd1 (l : KleinLine) : Circle :=
  ⟨kleinEndMinus l, by
    rw [Metric.mem_sphere, dist_zero_right]
    unfold kleinEndMinus
    rw [sub_eq_add_neg l.val.1, ← neg_mul, ← Complex.ofReal_neg]
    exact kleinEnd_norm l (-Real.sqrt (1 - ‖l.val.1‖ ^ 2))
      (by rw [neg_sq, Real.sq_sqrt (klein_radius_pos l).le])⟩

theorem kleinEnds_ne (l : KleinLine) : kleinEnd0 l ≠ kleinEnd1 l := by
  intro h
  have h' := congrArg Subtype.val h
  change kleinEndPlus l = kleinEndMinus l at h'
  unfold kleinEndPlus kleinEndMinus at h'
  have hz : ((Real.sqrt (1 - ‖l.val.1‖ ^ 2) : ℝ) : ℂ) * circleDirection l.val.2 = 0 := by
    linear_combination h' / 2
  apply mul_ne_zero _ _ hz
  · exact Complex.ofReal_ne_zero.mpr (Real.sqrt_pos.mpr (klein_radius_pos l)).ne'
  · apply norm_ne_zero_iff.mp
    rw [norm_circleDirection l.property.2.1]
    exact one_ne_zero

theorem klein_line_ends (l : KleinLine) :
    endpointLineHomeo (mkE (kleinEnd0 l) (kleinEnd1 l) (kleinEnds_ne l)) = l := by
  apply Subtype.ext
  apply Prod.ext
  · change ((kleinEndPlus l + kleinEndMinus l) / 2) = l.val.1
    unfold kleinEndPlus kleinEndMinus
    ring
  · change -(kleinEndPlus l * kleinEndMinus l) = l.val.2
    let r := Real.sqrt (1 - ‖l.val.1‖ ^ 2)
    let u := circleDirection l.val.2
    have hu : u ^ 2 = l.val.2 := circleDirection_sq l.property.2.1
    have hr : ((r : ℝ) : ℂ) ^ 2 = 1 - (‖l.val.1‖ : ℂ) ^ 2 := by
      exact_mod_cast Real.sq_sqrt (klein_radius_pos l).le
    have hm : l.val.1 ^ 2 = -l.val.2 * (‖l.val.1‖ : ℂ) ^ 2 := by
      rw [← mul_conj_eq_cast_sq_norm]
      have hp := l.property.2.2
      change l.val.2 * conj l.val.1 = -l.val.1 at hp
      linear_combination l.val.1 * hp
    change -((l.val.1 + (r : ℂ) * u) * (l.val.1 - (r : ℂ) * u)) = l.val.2
    linear_combination -hm + ((r : ℂ) ^ 2) * hu + l.val.2 * hr

theorem measurable_kleinEnd0 : Measurable kleinEnd0 := by
  apply Measurable.subtype_mk
  unfold kleinEndPlus
  fun_prop

theorem measurable_kleinEnd1 : Measurable kleinEnd1 := by
  apply Measurable.subtype_mk
  unfold kleinEndMinus
  fun_prop

theorem frameEnd_neg (g : Frame) (j : Fin 2) : frameEnd (-g) j = frameEnd g j := by
  apply Subtype.ext
  have he : frameColumn (-g) j = -frameColumn g j := by
    apply Complex.ext <;> simp [frameColumn]
  change conj (frameColumn (-g) j) / frameColumn (-g) j = _
  rw [he, map_neg, neg_div_neg_eq]
  rfl

theorem frameLine_neg (g : Frame) : frameLine (-g) = frameLine g := by
  simp [frameLine, frameEnd_neg]

private theorem frameColumn_flip_zero (g : Frame) :
    frameColumn (g * frameFlip) 0 = frameColumn g 1 := by
  have h (i : Fin 2) : (g * frameFlip).val i 0 = g.val i 1 := by
    change (g.val * (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ)) i 0 = _
    simp [Matrix.mul_apply, Fin.sum_univ_two]
  exact Complex.ext (h 0) (h 1)

private theorem frameColumn_flip_one (g : Frame) :
    frameColumn (g * frameFlip) 1 = -frameColumn g 0 := by
  have h (i : Fin 2) : (g * frameFlip).val i 1 = -(g.val i 0) := by
    change (g.val * (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ)) i 1 = _
    simp [Matrix.mul_apply, Fin.sum_univ_two]
  exact Complex.ext (h 0) (h 1)

theorem frameEnd_flip_zero (g : Frame) : frameEnd (g * frameFlip) 0 = frameEnd g 1 := by
  apply Subtype.ext
  change conj (frameColumn (g * frameFlip) 0) / frameColumn (g * frameFlip) 0 = _
  rw [frameColumn_flip_zero]
  rfl

theorem frameEnd_flip_one (g : Frame) : frameEnd (g * frameFlip) 1 = frameEnd g 0 := by
  apply Subtype.ext
  change conj (frameColumn (g * frameFlip) 1) / frameColumn (g * frameFlip) 1 = _
  rw [frameColumn_flip_one, map_neg, neg_div_neg_eq]
  rfl

theorem frameLine_flip (g : Frame) : frameLine (g * frameFlip) = frameLine g := by
  unfold frameLine
  apply congrArg endpointLineHomeo
  apply (mkE_eq_iff _ _).mpr
  exact Or.inr ⟨frameEnd_flip_zero g, frameEnd_flip_one g⟩

theorem frameTime_flip (g : Frame) : frameTime (g * frameFlip) = -frameTime g := by
  rw [frameTime, frameColumn_flip_zero, frameColumn_flip_one, norm_neg, ← inv_div, Real.log_inv, frameTime]

theorem measurable_frameSection {Y : Type*} [MeasurableSpace Y]
    {a b : Y → Circle} (ha : Measurable a) (hb : Measurable b) (hne : ∀ x, a x ≠ b x) :
    Measurable (fun x ↦ frameSection (a x) (b x) (hne x)) := by
  let val (g : Frame) (i j : Fin 2) := g.val i j
  have hval : IsClosedEmbedding val := Matrix.SpecialLinearGroup.isClosedEmbedding_val
  apply hval.measurableEmbedding.measurable_comp_iff.mp
  let p := frameEndSection ∘ a
  let q := frameEndSection ∘ b
  have hp : Measurable p := measurable_frameEndSection.comp ha
  have hq : Measurable q := measurable_frameEndSection.comp hb
  have hr : Measurable (fun x ↦ (p x).re * (q x).im - (p x).im * (q x).re) :=
    ((Complex.continuous_re.measurable.comp hp).mul (Complex.continuous_im.measurable.comp hq)).sub
      ((Complex.continuous_im.measurable.comp hp).mul (Complex.continuous_re.measurable.comp hq))
  have hs : Measurable (fun x ↦ if 0 < (p x).re * (q x).im - (p x).im * (q x).re then (1 : ℝ) else -1) :=
    Measurable.ite (measurableSet_lt measurable_const hr) measurable_const measurable_const
  let m (x : Y) (i j : Fin 2) := frameSectionMatrix (a x) (b x) i j
  have hM : Measurable m := by
    refine measurable_pi_iff.mpr fun i ↦ measurable_pi_iff.mpr ?_
    intro j
    fin_cases i <;> fin_cases j
    · exact Complex.continuous_re.measurable.comp hp
    · exact hs.mul (Complex.continuous_re.measurable.comp hq)
    · exact Complex.continuous_im.measurable.comp hp
    · exact hs.mul (Complex.continuous_im.measurable.comp hq)
  have hentry (i j : Fin 2) : Continuous (fun m : Fin 2 → Fin 2 → ℝ ↦ m i j) :=
    (continuous_apply j).comp (continuous_apply i)
  have hdet : Continuous (fun m : Fin 2 → Fin 2 → ℝ ↦ Matrix.det m) := by
    have hformula (m : Fin 2 → Fin 2 → ℝ) : Matrix.det m = m 0 0 * m 1 1 - m 0 1 * m 1 0 :=
      Matrix.det_fin_two (show Matrix (Fin 2) (Fin 2) ℝ from m)
    simp_rw [hformula]
    exact ((hentry 0 0).mul (hentry 1 1)).sub ((hentry 0 1).mul (hentry 1 0))
  let r (x : Y) := (Real.sqrt (frameSectionMatrix (a x) (b x)).det)⁻¹
  have hscale : Measurable r := (Real.continuous_sqrt.measurable.comp (hdet.measurable.comp hM)).inv
  change Measurable (fun x ↦ fun (i j : Fin 2) ↦ r x * frameSectionMatrix (a x) (b x) i j)
  exact measurable_pi_iff.mpr fun i ↦ measurable_pi_iff.mpr fun j ↦
    hscale.mul ((hentry i j).measurable.comp hM)

/-- Shift the time coordinate of a frame to zero. -/
def timeZeroFrame (g : Frame) : Frame := g * frameTranslation (-frameTime g)

theorem frameTime_timeZero (g : Frame) : frameTime (timeZeroFrame g) = 0 := by
  simp [timeZeroFrame, frameTime_translate]

theorem frameLine_timeZero (g : Frame) : frameLine (timeZeroFrame g) = frameLine g :=
  frameLine_translate _ _

theorem timeZero_translate (g : Frame) (t : ℝ) :
    timeZeroFrame (g * frameTranslation t) = timeZeroFrame g := by
  unfold timeZeroFrame
  rw [frameTime_translate, mul_assoc, ← frameTranslation_mul]
  congr 2
  ring

theorem timeZero_recover (g : Frame) : timeZeroFrame g * frameTranslation (frameTime g) = g := by
  rw [timeZeroFrame, mul_assoc, ← frameTranslation_mul, neg_add_cancel, frameTranslation_zero, mul_one]

theorem continuous_timeZeroFrame : Continuous timeZeroFrame :=
  continuous_id.mul (continuous_frameTranslation.comp continuous_frameTime.neg)

/-- The two orientations and the two determinant-one lifts of each oriented frame. -/
abbrev FrameBranch := Bool × Bool

def branchBase (l : KleinLine) (i : FrameBranch) : Frame :=
  let h := timeZeroFrame (frameSection (kleinEnd0 l) (kleinEnd1 l) (kleinEnds_ne l))
  let g := if i.1 then h * frameFlip else h
  if i.2 then -g else g

theorem measurable_branchBase (i : FrameBranch) : Measurable (fun l ↦ branchBase l i) := by
  have h := continuous_timeZeroFrame.measurable.comp
    (measurable_frameSection measurable_kleinEnd0 measurable_kleinEnd1 kleinEnds_ne)
  have hn : Continuous (fun g : Frame ↦ -g) := by
    have he : (fun g : Frame ↦ -g) = fun g ↦ (-1 : Frame) * g := by
      funext g
      rw [neg_mul, one_mul]
    rw [he]
    exact continuous_const.mul continuous_id
  rcases i with ⟨o,s⟩
  cases o <;> cases s
  · exact h
  · exact hn.measurable.comp h
  · exact h.mul_const _
  · exact hn.measurable.comp (h.mul_const frameFlip)

theorem frameLine_branchBase (l : KleinLine) (i : FrameBranch) :
    frameLine (branchBase l i) = l := by
  have h : frameLine (frameSection (kleinEnd0 l) (kleinEnd1 l) (kleinEnds_ne l)) = l := by
    obtain ⟨h₀,h₁⟩ := frameSection_endpoints _ _ (kleinEnds_ne l)
    simpa [frameLine, h₀, h₁] using klein_line_ends l
  rcases i with ⟨o,s⟩
  cases o <;> cases s <;> simp [branchBase, frameLine_flip, frameLine_neg, frameLine_timeZero, h]

theorem frameTime_branchBase (l : KleinLine) (i : FrameBranch) :
    frameTime (branchBase l i) = 0 := by
  rcases i with ⟨o,s⟩
  cases o <;> cases s <;> simp [branchBase, frameTime_flip, frameTime_neg, frameTime_timeZero]

theorem exists_branchBase_eq_of_line (g : Frame) (l : KleinLine)
    (hl : frameLine g = l) (ht : frameTime g = 0) : ∃ i, branchBase l i = g := by
  let h := timeZeroFrame (frameSection (kleinEnd0 l) (kleinEnd1 l) (kleinEnds_ne l))
  have htime : frameTime h = 0 := frameTime_timeZero _
  have hline : frameLine h = l := frameLine_branchBase l (false,false)
  have hends := (mkE_eq_iff (frameEnd_ne g) (frameEnd_ne h)).mp
    (endpointLineHomeo.injective (hl.trans hline.symm))
  have hsame (f : Frame) (hft : frameTime f = 0)
      (he0 : frameEnd g 0 = frameEnd f 0) (he1 : frameEnd g 1 = frameEnd f 1) :
      g = f ∨ g = -f := by
    obtain ⟨t, he | he⟩ := exists_frameTranslation_of_same_endpoints g f he0 he1
    · have ht' : t = 0 := by simpa [he, frameTime_translate, hft] using ht
      exact Or.inl (by simpa [ht', frameTranslation_zero] using he)
    · have ht' : t = 0 := by simpa [he, frameTime_neg, frameTime_translate, hft] using ht
      exact Or.inr (by simpa [ht', frameTranslation_zero] using he)
  rcases hends with ⟨h0,h1⟩ | ⟨h0,h1⟩
  · rcases hsame h htime h0 h1 with he | he
    · exact ⟨(false,false), he.symm⟩
    · exact ⟨(false,true), he.symm⟩
  · have he0 := h0.trans (frameEnd_flip_zero h).symm
    have he1 := h1.trans (frameEnd_flip_one h).symm
    rcases hsame (h * frameFlip) (by rw [frameTime_flip, htime, neg_zero]) he0 he1 with he | he
    · exact ⟨(true,false), he.symm⟩
    · exact ⟨(true,true), he.symm⟩

theorem branchBase_injective (l : KleinLine) : Function.Injective (branchBase l) := by
  let h := timeZeroFrame (frameSection (kleinEnd0 l) (kleinEnd1 l) (kleinEnds_ne l))
  have hneq (g : Frame) : g ≠ -g := by
    intro he
    have he' := congrArg (fun x : Frame ↦ x * g⁻¹) he
    rw [neg_mul, mul_inv_cancel] at he'
    have hval := congrArg (fun x : Frame ↦ x 0 0) he'
    change (1 : ℝ) = -1 at hval
    norm_num at hval
  rintro ⟨o, s⟩ ⟨o', s'⟩ he
  have hchoice (o s : Bool) :
      frameEnd (branchBase l (o, s)) 0 = if o then frameEnd h 1 else frameEnd h 0 := by
    cases o <;> cases s <;> simp [branchBase, h, frameEnd_neg, frameEnd_flip_zero]
  have he' := congrArg (fun g : Frame ↦ frameEnd g 0) he
  rw [hchoice, hchoice] at he'
  have ho : o = o' := by
    cases o <;> cases o' <;> try rfl
    · exact (frameEnd_ne h (by simpa using he')).elim
    · exact (frameEnd_ne h (by simpa using he'.symm)).elim
  subst o'
  let g := if o then h * frameFlip else h
  change (if s then -g else g) = (if s' then -g else g) at he
  have hs : s = s' := by
    cases s <;> cases s' <;> try rfl
    · exact (hneq g (by simpa using he)).elim
    · exact (hneq g (by simpa using he.symm)).elim
  exact congrArg (Prod.mk o) hs

/-- Time parametrization of the four branches above a line. -/
def frameChart (i : FrameBranch) (z : KleinLine × ℝ) : Frame :=
  branchBase z.1 i * frameTranslation z.2

theorem measurable_frameChart (i : FrameBranch) : Measurable (frameChart i) :=
  ((measurable_branchBase i).comp measurable_fst).mul
    (continuous_frameTranslation.measurable.comp measurable_snd)

theorem frameLine_frameChart (i : FrameBranch) (z : KleinLine × ℝ) :
    frameLine (frameChart i z) = z.1 := by simp [frameChart, frameLine_translate, frameLine_branchBase]

theorem frameTime_frameChart (i : FrameBranch) (z : KleinLine × ℝ) :
    frameTime (frameChart i z) = z.2 := by simp [frameChart, frameTime_translate, frameTime_branchBase]

end Grassmannian.Surfaces.Measures
