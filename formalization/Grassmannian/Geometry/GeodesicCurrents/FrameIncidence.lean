module

public import Grassmannian.Geometry.GeodesicCurrents.FrameFlow
public import Grassmannian.Geometry.GeodesicCurrents.KleinDeckClassification

@[expose] public noncomputable section

open Complex Set
open scoped ComplexConjugate MatrixGroups UpperHalfPlane Topology

namespace Grassmannian.Surfaces.Measures

open ClosingMatrix

/-- Base point of a frame in Klein coordinates. -/
def frameBase (g : SL(2, ℝ)) : Disk :=
  kleinDiskHomeo (cayleyHomeo.symm (g • UpperHalfPlane.I))

theorem continuous_frameBase : Continuous frameBase :=
  kleinDiskHomeo.continuous.comp <| cayleyHomeo.symm.continuous.comp <|
    continuous_id.smul continuous_const

private def imagAxis (y : ℝ) (hy : 0 < y) : ℍ :=
  ⟨(y : ℂ) * I, by simpa using hy⟩

private theorem cayley_frame_imagAxis (g : SL(2, ℝ)) (y : ℝ) (hy : 0 < y) :
    (cayleyHomeo.symm (g • imagAxis y hy)).val =
      (conj (frameColumn g 0) * ((y : ℂ) * I) + conj (frameColumn g 1)) /
        (frameColumn g 0 * ((y : ℂ) * I) + frameColumn g 1) ∧
      frameColumn g 0 * ((y : ℂ) * I) + frameColumn g 1 ≠ 0 := by
  let z := imagAxis y hy
  let N : ℂ := (g 0 0 : ℂ) * (z : ℂ) + (g 0 1 : ℂ)
  let D : ℂ := (g 1 0 : ℂ) * (z : ℂ) + (g 1 1 : ℂ)
  have hD : D ≠ 0 := UpperHalfPlane.denom_ne_zero g z
  have hw : (↑(g • z) : ℂ) = N / D := by
    simpa [N, D] using UpperHalfPlane.coe_specialLinearGroup_apply g z
  have hden : N / D + I ≠ 0 := by
    intro he
    have hh := congrArg Complex.im he
    rw [← hw, Complex.add_im, Complex.I_im, Complex.zero_im] at hh
    have hp : 0 < (↑(g • z) : ℂ).im := (g • z).im_pos
    linarith
  have hN : N - I * D = conj (frameColumn g 0) * ((y : ℂ) * I) + conj (frameColumn g 1) := by
    dsimp [N, D, z, imagAxis]
    have hc (j : Fin 2) : conj (frameColumn g j) = (g 0 j : ℂ) - I * (g 1 j : ℂ) := by
      apply Complex.ext <;> simp [frameColumn, Complex.mul_re, Complex.mul_im]
    rw [hc, hc]
    ring
  have hB : N + I * D = frameColumn g 0 * ((y : ℂ) * I) + frameColumn g 1 := by
    dsimp [N, D, z, imagAxis]
    have hc (j : Fin 2) : frameColumn g j = (g 0 j : ℂ) + I * (g 1 j : ℂ) := by
      apply Complex.ext <;> simp [frameColumn, Complex.mul_re, Complex.mul_im]
    rw [hc, hc]
    ring
  refine ⟨?_, ?_⟩
  · change cayleyInvFun (↑(g • z) : ℂ) = _
    rw [cayleyInvFun, hw, ← hN, ← hB,
    show N / D - I = (N - I * D) / D by field_simp,
    show N / D + I = (N + I * D) / D by field_simp,
    div_div_div_cancel_right₀ hD]

  · rw [← hB]
    intro h
    apply hden
    field_simp
    linear_combination h

private theorem klein_frame_chord (g : SL(2, ℝ)) (y : ℝ) (hy : 0 < y) :
    let s := Complex.normSq (frameColumn g 1) /
      (Complex.normSq (frameColumn g 0) * y ^ 2 + Complex.normSq (frameColumn g 1))
    s ∈ Ioo (0 : ℝ) 1 ∧ (kleinDiskHomeo (cayleyHomeo.symm (g • imagAxis y hy))).val =
      ((1 - s : ℝ) : ℂ) * (frameEnd g 0).val + (s : ℂ) * (frameEnd g 1).val := by
  let p := frameColumn g 0
  let q := frameColumn g 1
  let A := conj p * ((y : ℂ) * I) + conj q
  let B := p * ((y : ℂ) * I) + q
  obtain ⟨hx, hn⟩ := cayley_frame_imagAxis g y hy
  change (cayleyHomeo.symm (g • imagAxis y hy)).val = A / B at hx
  have hp : p ≠ 0 := frameColumn_ne_zero g 0
  have hq : q ≠ 0 := frameColumn_ne_zero g 1
  have hB : B ≠ 0 := hn
  let D := Complex.normSq p * y ^ 2 + Complex.normSq q
  have hD : 0 < D := add_pos (mul_pos (Complex.normSq_pos.mpr hp) (sq_pos_of_pos hy))
    (Complex.normSq_pos.mpr hq)
  let s := Complex.normSq q / D
  have hs : s ∈ Ioo (0 : ℝ) 1 :=
    ⟨div_pos (Complex.normSq_pos.mpr hq) hD, (div_lt_one hD).mpr
      (lt_add_of_pos_left _ (mul_pos (Complex.normSq_pos.mpr hp) (sq_pos_of_pos hy)))⟩
  refine ⟨hs, ?_⟩
  have hnorm : Complex.normSq A + Complex.normSq B = 2 * D := by
    simp only [A, B, D, Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im]
    ring
  have hprod : A * conj B = conj p ^ 2 * ((y : ℂ) ^ 2) + conj q ^ 2 := by
    dsimp only [A, B]
    simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
    have hi : I ^ 2 + 1 = 0 := by rw [I_sq]; ring
    linear_combination -(conj p ^ 2 * ((y : ℂ) ^ 2)) * hi
  have hproj : kleinFun (A / B) =
      (conj p ^ 2 * ((y : ℂ) ^ 2) + conj q ^ 2) / (D : ℂ) := by
    rw [kleinFun, Complex.sq_norm, Complex.normSq_div]
    have hBn : Complex.normSq B ≠ 0 := (Complex.normSq_pos.mpr hB).ne'
    have hD' : (D : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hD.ne'
    rw [show 1 + Complex.normSq A / Complex.normSq B =
      (Complex.normSq A + Complex.normSq B) / Complex.normSq B by field_simp; ring, hnorm]
    push_cast
    rw [← hprod]
    have hBn' : (Complex.normSq B : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hBn
    rw [← Complex.mul_conj B] at hBn' ⊢
    field_simp [hB, hD', hBn']
  change kleinFun (cayleyHomeo.symm (g • imagAxis y hy)).val = _
  rw [hx, hproj]
  change _ = ((1 - s : ℝ) : ℂ) * (conj p / p) + (s : ℂ) * (conj q / q)
  have hpp : ((Complex.normSq p : ℝ) : ℂ) = p * conj p := (Complex.mul_conj p).symm
  have hqq : ((Complex.normSq q : ℝ) : ℂ) = q * conj q := (Complex.mul_conj q).symm
  have hco : (D : ℂ) = p * conj p * (y : ℂ) ^ 2 + q * conj q := by
    dsimp [D]
    push_cast
    rw [hpp, hqq]
  have hs' : (s : ℂ) = (q * conj q) / (D : ℂ) := by
    dsimp [s]
    push_cast
    rw [hqq]
  have hD' : (D : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hD.ne'
  push_cast
  rw [hs']
  field_simp [hD', hp, hq]
  rw [hco]
  ring

private theorem translation_I (t : ℝ) :
    frameTranslation t • UpperHalfPlane.I = imagAxis (Real.exp t) (Real.exp_pos t) := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  change ((algebraMap ℝ ℝ ((frameTranslation t).val 0 0) : ℂ) * I +
      (algebraMap ℝ ℝ ((frameTranslation t).val 0 1) : ℂ)) /
    ((algebraMap ℝ ℝ ((frameTranslation t).val 1 0) : ℂ) * I +
      (algebraMap ℝ ℝ ((frameTranslation t).val 1 1) : ℂ)) = (Real.exp t : ℂ) * I
  rw [frameTranslation_entries]
  change ((Real.exp (t / 2) : ℂ) * I + ((0 : ℝ) : ℂ)) /
    (((0 : ℝ) : ℂ) * I + (Real.exp (-t / 2) : ℂ)) = (Real.exp t : ℂ) * I
  simp only [Complex.ofReal_zero, add_zero, zero_mul, zero_add]
  rw [div_eq_iff (Complex.ofReal_ne_zero.mpr (Real.exp_ne_zero _))]
  rw [mul_right_comm, ← Complex.ofReal_mul, ← Real.exp_add,
    show t + (-t / 2) = t / 2 by ring]

theorem onLine_frameBase_translate (g : SL(2, ℝ)) (t : ℝ) :
    onLine (frameLine g) (frameBase (g * frameTranslation t)) := by
  unfold frameLine frameBase
  rw [mul_smul, translation_I, onLine_endpointLineHomeo_iff]
  have h := klein_frame_chord g (Real.exp t) (Real.exp_pos t)
  exact ⟨_, h.1, h.2⟩

theorem exists_frameBase_translate_of_onLine (g : SL(2, ℝ)) (x : Disk)
    (hx : onLine (frameLine g) x) : ∃ t : ℝ, frameBase (g * frameTranslation t) = x := by
  unfold frameLine at hx
  rw [onLine_endpointLineHomeo_iff] at hx
  obtain ⟨s, hs, hx⟩ := hx
  let p := Complex.normSq (frameColumn g 0)
  let q := Complex.normSq (frameColumn g 1)
  have hp : 0 < p := Complex.normSq_pos.mpr (frameColumn_ne_zero _ _)
  have hq : 0 < q := Complex.normSq_pos.mpr (frameColumn_ne_zero _ _)
  let y := Real.sqrt (q * (1 - s) / (s * p))
  have hy' : 0 < q * (1 - s) / (s * p) := div_pos (mul_pos hq (sub_pos.mpr hs.2)) (mul_pos hs.1 hp)
  have hy : 0 < y := Real.sqrt_pos.mpr hy'
  have hs' : q / (p * y ^ 2 + q) = s := by
    have h₁ : 0 < p * y ^ 2 + q := add_pos_of_nonneg_of_pos (mul_nonneg hp.le (sq_nonneg _)) hq
    rw [div_eq_iff h₁.ne', show y ^ 2 = q * (1 - s) / (s * p) from Real.sq_sqrt hy'.le]
    field_simp [hs.1.ne', hp.ne']
    ring
  refine ⟨Real.log y, Subtype.ext ?_⟩
  unfold frameBase
  rw [mul_smul, translation_I]
  have hreal := Real.exp_log hy
  change (kleinDiskHomeo (cayleyHomeo.symm (g • imagAxis (Real.exp (Real.log y)) _))).val = x.val
  simp only [hreal]
  have h := (klein_frame_chord g y hy).2
  change _ = ((1 - q / (p * y ^ 2 + q) : ℝ) : ℂ) * (frameEnd g 0).val +
    ((q / (p * y ^ 2 + q) : ℝ) : ℂ) * (frameEnd g 1).val at h
  rw [hs'] at h
  exact h.trans hx.symm

theorem frameBase_translate_injective (g : SL(2, ℝ)) :
    Function.Injective (fun t : ℝ ↦ frameBase (g * frameTranslation t)) := by
  intro t s h
  have hz := kleinDiskHomeo.injective h
  have he := cayleyHomeo.symm.injective hz
  rw [mul_smul, mul_smul, translation_I, translation_I] at he
  have he' : imagAxis (Real.exp t) (Real.exp_pos t) = imagAxis (Real.exp s) (Real.exp_pos s) := by
    simpa [smul_smul] using congrArg (g⁻¹ • ·) he
  have hExp := congrArg UpperHalfPlane.im he'
  apply Real.exp_injective
  change ((Real.exp t : ℂ) * I).im = ((Real.exp s : ℂ) * I).im at hExp
  simpa only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_im,
    Complex.I_re, mul_one, zero_mul, add_zero] using hExp

end Grassmannian.Surfaces.Measures
