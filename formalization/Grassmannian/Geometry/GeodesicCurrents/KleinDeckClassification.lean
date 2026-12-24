module

public import Grassmannian.Geometry.GeodesicCurrents.KleinIsometries
public import Mathlib.Tactic

@[expose] public section

open Complex Set
open scoped ComplexConjugate

namespace Grassmannian.Surfaces.Measures

noncomputable section

/-- The distance and triangle-orientation hypotheses in the Klein model
force the conjugated disk transformations to be holomorphic Möbius maps. -/
theorem klein_isometry_is_holomorphic (D : Disk ≃ₜ Disk)
    (hD : ∀ x y, kleinCoshSq (D x) (D y) = kleinCoshSq x y)
    (harea : ∀ x y z : Disk, 0 < kleinArea (y.val - x.val) (z.val - x.val) →
      0 < kleinArea ((D y).val - (D x).val) ((D z).val - (D x).val)) :
    ∃ (a : Disk) (u : Circle), ∀ z : Disk,
      (kleinDiskHomeo.symm (D (kleinDiskHomeo z))).val = u.val * mobMove a z.val := by
  let f := kleinDiskHomeo.trans (D.trans kleinDiskHomeo.symm)
  have hdist (z w : Disk) : diskDist (f z) (f w) = diskDist z w := by
    have h := hD (kleinDiskHomeo z) (kleinDiskHomeo w)
    have he (z : Disk) : kleinDiskHomeo (f z) = D (kleinDiskHomeo z) := by simp [f]
    rw [← he z, ← he w, kleinCoshSq_kleinDiskHomeo, kleinCoshSq_kleinDiskHomeo] at h
    have hco : Real.cosh (diskDist (f z) (f w)) = Real.cosh (diskDist z w) := by
      nlinarith only [h, Real.cosh_pos (diskDist (f z) (f w)), Real.cosh_pos (diskDist z w)]
    let ratio (x y : Disk) :=
      ‖x.val - y.val‖ / Real.sqrt ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))
    have hpos (x y : Disk) : 0 ≤ ratio x y := div_nonneg (norm_nonneg _) (Real.sqrt_nonneg _)
    change Real.cosh (2 * Real.arsinh (ratio (f z) (f w))) =
      Real.cosh (2 * Real.arsinh (ratio z w)) at hco
    rw [Real.cosh_two_mul, Real.cosh_two_mul, Real.cosh_sq', Real.cosh_sq',
      Real.sinh_arsinh, Real.sinh_arsinh] at hco
    have hr : ratio (f z) (f w) = ratio z w := by
      nlinarith [hpos (f z) (f w), hpos z w]
    change 2 * Real.arsinh (ratio (f z) (f w)) = 2 * Real.arsinh (ratio z w)
    rw [hr]
  obtain ⟨a, u, h | h⟩ := classify_poincare_isometry f.toEquiv hdist
  · exact ⟨a, u, h⟩
  exfalso
  let c (x : Disk) : Disk := ⟨conj x.val, by
    rw [Metric.mem_ball, dist_zero_right, Complex.norm_conj]
    exact norm_lt_one_of_mem_disk x⟩
  have hc (z : ℂ) : kleinFun (conj z) = conj (kleinFun z) := by
    unfold kleinFun
    rw [map_mul, Complex.norm_conj, Complex.conj_ofReal]
  have hm (z : ℂ) : conj (mobMove a z) = mobMove (c a) (conj z) := by
    simp [mobMove, c]
  have hform (x : Disk) : (D x).val = u.val * kleinProj (c a) (conj x.val) := by
    let p := kleinDiskHomeo.symm x
    have he : (kleinDiskHomeo.symm (D x)).val = u.val * conj (mobMove a p.val) := by
      simpa [f, p] using h p
    rw [hm] at he
    have hkp : kleinFun p.val = x.val := congrArg Subtype.val (kleinDiskHomeo.apply_symm_apply x)
    have heq : kleinFun (kleinDiskHomeo.symm (D x)).val = (D x).val :=
      congrArg Subtype.val (kleinDiskHomeo.apply_symm_apply (D x))
    have hrot (z : ℂ) : kleinFun (u.val * z) = u.val * kleinFun z := by
      simp [kleinFun, norm_eq_one_of_mem_circle u]
      ring
    rw [← heq, he, hrot, kleinFun_mobMove _, hc, hkp]
    simpa using (norm_lt_one_of_mem_disk p).le
  let x : Disk := ⟨0, by simp [Disk]⟩
  let y : Disk := ⟨(1 / 2 : ℝ), by norm_num [Metric.mem_ball, dist_zero_right, Complex.norm_real]⟩
  let z : Disk := ⟨(1 / 2 : ℝ) * Complex.I, by
    norm_num [Metric.mem_ball, dist_zero_right, Complex.norm_real]⟩
  have hpos : 0 < kleinArea (y.val - x.val) (z.val - x.val) := by
    norm_num [x, y, z, kleinArea, Complex.mul_re, Complex.mul_im]
  have hn : 0 < kleinArea (conj x.val - conj y.val) (conj z.val - conj y.val) := by
    norm_num [x, y, z, kleinArea, Complex.mul_re, Complex.mul_im]
  have hj := kleinArea_holomorphic_pos (c a) u
    (by simpa using (norm_lt_one_of_mem_disk y).le)
    (by simpa using (norm_lt_one_of_mem_disk x).le)
    (by simpa using (norm_lt_one_of_mem_disk z).le) hn
  rw [← hform, ← hform, ← hform] at hj
  rw [show kleinArea ((D x).val - (D y).val) ((D z).val - (D y).val) =
      -kleinArea ((D y).val - (D x).val) ((D z).val - (D x).val) by
      simp only [kleinArea, Complex.sub_re, Complex.sub_im]; ring] at hj
  linarith only [harea x y z hpos, hj]

/-- Two distinct incident points determine the Klein line. -/
theorem kleinLine_eq_of_two_points {l m : KleinLine} {x y : Disk} (hxy : x ≠ y)
    (hlx : onLine l x) (hly : onLine l y) (hmx : onLine m x) (hmy : onLine m y) :
    l = m := by
  have he (L : KleinLine) (z : Disk) (hL : onLine L z) :
      L.val.2 * conj z.val = z.val - 2 * L.val.1 := by
    have h := L.property.2.2
    unfold onLine at hL
    rw [map_sub, mul_sub, h] at hL
    linear_combination hL
  have hdir : (l.val.2 - m.val.2) * conj (y.val - x.val) = 0 := by
    rw [map_sub]
    linear_combination he l y hly - he l x hlx - he m y hmy + he m x hmx
  have hne : conj (y.val - x.val) ≠ 0 :=
    (map_ne_zero _).mpr (sub_ne_zero.mpr fun h ↦ hxy (Subtype.ext h.symm))
  have hs : l.val.2 = m.val.2 := sub_eq_zero.mp ((mul_eq_zero.mp hdir).resolve_right hne)
  apply Subtype.ext
  refine Prod.ext ?_ hs
  have hp := he l x hlx
  rw [hs] at hp
  linear_combination (hp - he m x hmx) / 2

end

end Grassmannian.Surfaces.Measures
