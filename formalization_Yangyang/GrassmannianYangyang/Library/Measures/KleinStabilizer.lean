module

public import GrassmannianYangyang.Library.Measures.KleinIsometries
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Primitive stabilizer generators for closed holomorphic hyperbolic axes

Proves `exists_primitive_stabilizer_gen`: for a free, properly discontinuous action of a group `Γ`
by holomorphic Möbius maps on the open unit disk, every closed axis stabilized by a nontrivial
element has a primitive generator in `Γ` fixing both ideal endpoints individually.
-/

@[expose] public noncomputable section

open Complex Filter MeasureTheory Set Topology
open scoped ComplexConjugate ENNReal Topology

namespace GrassmannianYangyang.Library.Measures

/-! ### Section 2: Primitive stabilizer generator for a closed holomorphic axis -/

private lemma kleinArea_conj (z w : ℂ) : kleinArea (conj z) (conj w) = -kleinArea z w := by
  simp only [kleinArea, conj_re, conj_im]; ring

private lemma kleinArea_hol_disk (g : Disk → Disk) (b : Disk) (q : Circle)
    (hg : ∀ z : Disk, (g z).val = q.val * mobMove b z.val) (x y z : Disk)
    (hpos : 0 < kleinArea (kleinFun y.val - kleinFun x.val) (kleinFun z.val - kleinFun x.val)) :
    0 < kleinArea (kleinFun (g y).val - kleinFun (g x).val)
      (kleinFun (g z).val - kleinFun (g x).val) := by
  have hkf : ∀ t : Disk, kleinFun (g t).val = q.val * kleinProj b (kleinFun t.val) := fun t ↦ by
    rw [hg t, kleinFun, norm_mul, norm_eq_one_of_mem_circle q, one_mul,
      ← mul_left_comm, ← kleinFun, kleinFun_mobMove b (norm_lt_one_of_mem_disk t).le]
  rw [hkf x, hkf y, hkf z]
  exact kleinArea_holomorphic_pos b q
    (norm_le_one_of_mem_closedDisk (kleinFun_mem_closedDisk (Metric.ball_subset_closedBall x.property)))
    (norm_le_one_of_mem_closedDisk (kleinFun_mem_closedDisk (Metric.ball_subset_closedBall y.property)))
    (norm_le_one_of_mem_closedDisk (kleinFun_mem_closedDisk (Metric.ball_subset_closedBall z.property)))
    hpos

private def conjMobiusDisk (c : Disk) (v : Circle) : Disk ≃ Disk where
  toFun := fun z ↦ ⟨conj v.val * mobMove c z.val, by
    rw [Metric.mem_ball, dist_zero_right, norm_mul, Complex.norm_conj,
      norm_eq_one_of_mem_circle v, one_mul]
    exact norm_lt_one_of_mem_disk ⟨mobMove c z.val, mobMove_mem_disk c z⟩⟩
  invFun := fun w ↦ ⟨mobBack c (v.val * w.val), mobBack_mem_disk c ⟨v.val * w.val, by
    rw [Metric.mem_ball, dist_zero_right, norm_mul, norm_eq_one_of_mem_circle v, one_mul]
    exact norm_lt_one_of_mem_disk w⟩⟩
  left_inv := fun z ↦ Subtype.ext (by
    have hv : v.val * conj v.val = 1 := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_eq_one_of_mem_circle v]; norm_num
    change mobBack c (v.val * (conj v.val * mobMove c z.val)) = z.val
    rw [← mul_assoc, hv, one_mul]
    exact mobBack_mobMove c (norm_lt_one_of_mem_disk z).le)
  right_inv := fun w ↦ Subtype.ext (by
    have hv : conj v.val * v.val = 1 := by
      rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq,
        norm_eq_one_of_mem_circle v]; norm_num
    have hvw : ‖v.val * w.val‖ ≤ 1 := by
      rw [norm_mul, norm_eq_one_of_mem_circle v, one_mul]
      exact (norm_lt_one_of_mem_disk w).le
    change conj v.val * mobMove c (mobBack c (v.val * w.val)) = w.val
    rw [mobMove_mobBack c hvw, ← mul_assoc, hv, one_mul])

private lemma conjMobiusDisk_symm_hol (c : Disk) (v : Circle) (z : Disk) :
    ((conjMobiusDisk c v).symm z).val = v.val * mobMove ⟨-(conj v.val * c.val), by
      rw [Metric.mem_ball, dist_zero_right, norm_neg, norm_mul, Complex.norm_conj,
        norm_eq_one_of_mem_circle v, one_mul]; exact norm_lt_one_of_mem_disk c⟩ z.val := by
  change mobBack c (v.val * z.val) = _
  simp only [mobBack, mobMove, star_def, map_neg, map_mul, Complex.conj_conj, sub_neg_eq_add]
  have hv : v.val * conj v.val = 1 := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_eq_one_of_mem_circle v]; norm_num
  have hden : 1 + conj c.val * (v.val * z.val) ≠ 0 := by
    have hlt : ‖v.val * z.val‖ ≤ 1 := by
      rw [norm_mul, norm_eq_one_of_mem_circle v, one_mul]
      exact (norm_lt_one_of_mem_disk z).le
    simpa [star_def] using one_add_star_mul_ne_zero c hlt
  have hden2 : 1 + v.val * conj c.val * z.val ≠ 0 := by
    simpa [mul_comm (conj c.val), mul_assoc] using hden
  rw [← mul_div_assoc, neg_mul, sub_neg_eq_add]
  apply (div_eq_div_iff hden hden2).mpr
  calc (v.val * z.val + c.val) * (1 + v.val * conj c.val * z.val)
      = (v.val * z.val + (v.val * conj v.val) * c.val) * (1 + conj c.val * (v.val * z.val)) := by
        rw [hv, one_mul]; ring
    _ = v.val * (z.val + conj v.val * c.val) * (1 + conj c.val * (v.val * z.val)) := by ring

private lemma holomorphic_conj_of_holomorphic (f : Disk ≃ Disk)
    (a : Disk) (u : Circle) (hf : ∀ z : Disk, (f z).val = u.val * mobMove a z.val)
    (c : Disk) (v : Circle) :
    ∃ (p : Disk) (w : Circle),
      ∀ z : Disk, (conjMobiusDisk c v (f ((conjMobiusDisk c v).symm z))).val =
        w.val * mobMove p z.val := by
  let ψ := conjMobiusDisk c v
  have hψ_dist : ∀ z w : Disk, diskDist (ψ z) (ψ w) = diskDist z w := fun z w ↦ by
    have hnorm : ∀ x : Disk, ‖(ψ x).val‖ = ‖mobMove c x.val‖ := fun x ↦ by
      simp [ψ, conjMobiusDisk, norm_eq_one_of_mem_circle v]
    have hsub : ‖(ψ z).val - (ψ w).val‖ = ‖mobMove c z.val - mobMove c w.val‖ := by
      change ‖conj v.val * mobMove c z.val - conj v.val * mobMove c w.val‖ = _
      rw [← mul_sub, norm_mul, Complex.norm_conj, norm_eq_one_of_mem_circle v, one_mul]
    calc diskDist (ψ z) (ψ w)
        = diskDist ⟨mobMove c z.val, mobMove_mem_disk c z⟩
            ⟨mobMove c w.val, mobMove_mem_disk c w⟩ := by simp only [diskDist, hnorm, hsub]
      _ = diskDist z w := diskDist_mobMove c z w
  have hf_dist : ∀ z w : Disk, diskDist (f z) (f w) = diskDist z w := fun z w ↦ by
    have hnorm : ∀ x : Disk, ‖(f x).val‖ = ‖mobMove a x.val‖ := fun x ↦ by
      rw [hf x, norm_mul, norm_eq_one_of_mem_circle u, one_mul]
    have hsub : ‖(f z).val - (f w).val‖ = ‖mobMove a z.val - mobMove a w.val‖ := by
      rw [hf z, hf w, ← mul_sub, norm_mul, norm_eq_one_of_mem_circle u, one_mul]
    calc diskDist (f z) (f w)
        = diskDist ⟨mobMove a z.val, mobMove_mem_disk a z⟩
            ⟨mobMove a w.val, mobMove_mem_disk a w⟩ := by simp only [diskDist, hnorm, hsub]
      _ = diskDist z w := diskDist_mobMove a z w
  let T : Disk ≃ Disk := (ψ.symm.trans f).trans ψ
  have hT_dist : ∀ z w : Disk, diskDist (T z) (T w) = diskDist z w := fun z w ↦ by
    simp only [T, Equiv.trans_apply]
    rw [hψ_dist, hf_dist]
    have h1 := hψ_dist (ψ.symm z) (ψ.symm w)
    simpa only [Equiv.apply_symm_apply] using h1.symm
  rcases classify_poincare_isometry T hT_dist with ⟨p, w, hhol | hanti⟩
  · exact ⟨p, w, hhol⟩
  · exfalso
    let z0 : Disk := ⟨0, Metric.mem_ball_self zero_lt_one⟩
    let z1 : Disk := ⟨(1 / 2 : ℂ), by simp [Metric.mem_ball]; norm_num⟩
    let z2 : Disk := ⟨(Complex.I / 2 : ℂ), by simp [Metric.mem_ball]; norm_num⟩
    have hpos0 : 0 < kleinArea (kleinFun z1.val - kleinFun z0.val)
        (kleinFun z2.val - kleinFun z0.val) := by
      simp only [z0, z1, z2, kleinFun, kleinArea]; norm_num
    let vc : Circle := ⟨conj v.val, by
      show conj v.val ∈ Metric.sphere (0 : ℂ) 1
      rw [Metric.mem_sphere, dist_zero_right, Complex.norm_conj, norm_eq_one_of_mem_circle v]⟩
    have hpos3 := kleinArea_hol_disk ψ c vc (fun _ ↦ rfl) _ _ _
      (kleinArea_hol_disk f a u hf _ _ _
        (kleinArea_hol_disk ψ.symm _ v (conjMobiusDisk_symm_hol c v) z0 z1 z2 hpos0))
    have hanti_k : ∀ t : Disk, kleinFun (T t).val = w.val * conj (kleinProj p (kleinFun t.val)) := by
      intro t
      rw [hanti t, kleinFun, norm_mul, norm_eq_one_of_mem_circle w, one_mul, Complex.norm_conj,
        ← mul_left_comm, ← Complex.conj_ofReal, ← map_mul, ← kleinFun,
        kleinFun_mobMove p (norm_lt_one_of_mem_disk t).le]
    have hneg : kleinArea (kleinFun (T z1).val - kleinFun (T z0).val)
        (kleinFun (T z2).val - kleinFun (T z0).val) < 0 := by
      rw [hanti_k z0, hanti_k z1, hanti_k z2, ← mul_sub, ← mul_sub, kleinArea_mul_unit,
        ← map_sub, ← map_sub, kleinArea_conj]
      have hpos_p := kleinArea_holomorphic_pos p ⟨1, by simp [Circle]⟩
        (norm_le_one_of_mem_closedDisk (kleinFun_mem_closedDisk (Metric.ball_subset_closedBall z0.property)))
        (norm_le_one_of_mem_closedDisk (kleinFun_mem_closedDisk (Metric.ball_subset_closedBall z1.property)))
        (norm_le_one_of_mem_closedDisk (kleinFun_mem_closedDisk (Metric.ball_subset_closedBall z2.property)))
        hpos0
      simp only [one_mul] at hpos_p
      linarith
    have hpos3' : 0 < kleinArea (kleinFun (T z1).val - kleinFun (T z0).val)
        (kleinFun (T z2).val - kleinFun (T z0).val) := hpos3
    linarith

private lemma real_mobius_of_fixes_pm_one (p : Disk) (w : Circle)
    (h1 : w.val * mobMove p 1 = 1) (hm1 : w.val * mobMove p (-1) = -1) :
    w.val = 1 ∧ p.val = (p.val.re : ℂ) := by
  have hd1 : 1 - conj p.val ≠ 0 := by
    simpa [star_def] using one_sub_star_mul_ne_zero p (by norm_num : ‖(1 : ℂ)‖ ≤ 1)
  have hdm1 : 1 + conj p.val ≠ 0 := by
    simpa [star_def, sub_neg_eq_add] using
      one_sub_star_mul_ne_zero p (by norm_num : ‖(-1 : ℂ)‖ ≤ 1)
  have h1' : w.val * (1 - p.val) / (1 - conj p.val) = 1 := by
    rw [mul_div_assoc]; simpa [mobMove, star_def] using h1
  have hm1' : w.val * (-1 - p.val) / (1 + conj p.val) = -1 := by
    rw [mul_div_assoc]; simpa [mobMove, star_def, sub_neg_eq_add] using hm1
  have e1 : w.val * (1 - p.val) = 1 - conj p.val := by
    have := (div_eq_iff hd1).mp h1'; simpa using this
  have e2 : w.val * (1 + p.val) = 1 + conj p.val := by
    have := (div_eq_iff hdm1).mp hm1'; linear_combination -this
  have hw1 : w.val = 1 := by
    have h2 : (2 : ℂ) * w.val = 2 := by linear_combination e1 + e2
    exact mul_left_cancel₀ (by norm_num : (2 : ℂ) ≠ 0) (by simpa using h2)
  have hp_conj : conj p.val = p.val := by
    rw [hw1, one_mul] at e2; linear_combination -e2
  refine ⟨hw1, Complex.ext rfl ?_⟩
  have := congrArg Complex.im hp_conj
  simp only [conj_im, Complex.ofReal_im] at this ⊢
  linarith

private lemma mobMove_real_fixed_points {r : ℝ} (hr : |r| < 1) (hr0 : r ≠ 0)
    {z : ℂ} (hz : ‖z‖ ≤ 1)
    (hfix : (z + (r : ℂ)) / (1 + (r : ℂ) * z) = z) : z = 1 ∨ z = -1 := by
  have hden : 1 + (r : ℂ) * z ≠ 0 := by
    have hlt : ‖(r : ℂ) * z‖ < 1 := by
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
      calc |r| * ‖z‖ ≤ |r| * 1 := mul_le_mul_of_nonneg_left hz (abs_nonneg r)
        _ = |r| := mul_one _
        _ < 1 := hr
    intro h
    have : (r : ℂ) * z = -1 := by linear_combination h
    rw [this, norm_neg, norm_one] at hlt
    exact lt_irrefl 1 hlt
  have h1 : z + (r : ℂ) = z * (1 + (r : ℂ) * z) := (div_eq_iff hden).mp hfix
  have h2 : (r : ℂ) * ((z - 1) * (z + 1)) = 0 := by linear_combination -h1
  have hr' : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr0
  rcases mul_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left hr') with h | h
  · exact Or.inl (sub_eq_zero.mp h)
  · exact Or.inr (eq_neg_of_add_eq_zero_left h)

private lemma no_endpoint_swap_of_holomorphic (p : Disk) (w : Circle)
    (hswap1 : w.val * mobMove p 1 = -1) (hswapm1 : w.val * mobMove p (-1) = 1) :
    ∃ z : Disk, w.val * mobMove p z.val = z.val := by
  have hd1 : 1 - conj p.val ≠ 0 := by
    simpa [star_def] using one_sub_star_mul_ne_zero p (by norm_num : ‖(1 : ℂ)‖ ≤ 1)
  have hdm1 : 1 + conj p.val ≠ 0 := by
    simpa [star_def, sub_neg_eq_add] using
      one_sub_star_mul_ne_zero p (by norm_num : ‖(-1 : ℂ)‖ ≤ 1)
  have h1' : w.val * (1 - p.val) / (1 - conj p.val) = -1 := by
    rw [mul_div_assoc]; simpa [mobMove, star_def] using hswap1
  have hm1' : w.val * (-1 - p.val) / (1 + conj p.val) = 1 := by
    rw [mul_div_assoc]; simpa [mobMove, star_def, sub_neg_eq_add] using hswapm1
  have e1 : w.val * (1 - p.val) = -(1 - conj p.val) := by
    have := (div_eq_iff hd1).mp h1'; linear_combination this
  have e2 : w.val * (1 + p.val) = -(1 + conj p.val) := by
    have := (div_eq_iff hdm1).mp hm1'; linear_combination -this
  have hw : w.val = -1 := by
    have h2 : (2 : ℂ) * w.val = -2 := by linear_combination e1 + e2
    exact mul_left_cancel₀ (by norm_num : (2 : ℂ) ≠ 0) (by linear_combination h2)
  have hp_conj : conj p.val = p.val := by
    rw [hw] at e2; linear_combination e2
  set r : ℝ := p.val.re
  have hp_real : p.val = (r : ℂ) := by
    refine Complex.ext rfl ?_
    have := congrArg Complex.im hp_conj
    simp only [conj_im, Complex.ofReal_im] at this ⊢
    linarith
  have hr_abs : |r| < 1 := by
    have := norm_lt_one_of_mem_disk p
    rwa [hp_real, Complex.norm_real, Real.norm_eq_abs] at this
  let g : ℝ → ℝ := fun t ↦ -(t - r) / (1 - r * t) - t
  have hg_cont : ContinuousOn g (Icc (-1 : ℝ) 1) := by
    refine (((continuous_id.sub continuous_const).neg).continuousOn.div
      (continuous_const.sub (continuous_const.mul continuous_id)).continuousOn ?_).sub
      continuous_id.continuousOn
    intro t ht
    have ht1 : |t| ≤ 1 := abs_le.mpr ht
    have hlt : |r * t| < 1 := by
      rw [abs_mul]; calc |r| * |t| ≤ |r| * 1 := mul_le_mul_of_nonneg_left ht1 (abs_nonneg r)
        _ = |r| := mul_one _
        _ < 1 := hr_abs
    show 1 - r * t ≠ 0
    linarith [(abs_lt.mp hlt).2]
  have hgm1 : 0 < g (-1) := by
    simp only [g]
    have hpos : 0 < 1 + r := by linarith [(abs_lt.mp hr_abs).1]
    have hval : -(-1 - r) / (1 - r * -1) - -1 = 2 := by field_simp [hpos.ne']; ring
    linarith
  have hg1 : g 1 < 0 := by
    simp only [g]
    have hpos : 0 < 1 - r := by linarith [(abs_lt.mp hr_abs).2]
    have hval : -(1 - r) / (1 - r * 1) - 1 = -2 := by
      rw [mul_one]; field_simp [hpos.ne']; ring
    linarith
  obtain ⟨t, ht, hgt⟩ := intermediate_value_Icc' (by norm_num : (-1 : ℝ) ≤ 1) hg_cont ⟨hg1.le, hgm1.le⟩
  have ht_lt : |t| < 1 := by
    rw [abs_lt]
    refine ⟨lt_of_le_of_ne ht.1 fun h ↦ by subst h; linarith,
      lt_of_le_of_ne ht.2 fun h ↦ by subst h; linarith⟩
  refine ⟨⟨(t : ℂ), by
    rw [Metric.mem_ball, dist_zero_right, Complex.norm_real, Real.norm_eq_abs]; exact ht_lt⟩, ?_⟩
  rw [hw, mobMove, show (star p.val : ℂ) = conj p.val from rfl, hp_conj, hp_real]
  have hgt' : -(t - r) / (1 - r * t) = t := sub_eq_zero.mp hgt
  have hcast : -1 * (((t : ℂ) - (r : ℂ)) / (1 - (r : ℂ) * (t : ℂ))) =
      (((-(t - r) / (1 - r * t) : ℝ) : ℂ)) := by push_cast; ring
  rw [hcast, hgt']

private lemma log_mobius_add {r₁ r₂ : ℝ} (hr₁ : |r₁| < 1) (hr₂ : |r₂| < 1) :
    Real.log ((1 + (r₂ + r₁) / (1 + r₁ * r₂)) / (1 - (r₂ + r₁) / (1 + r₁ * r₂))) =
      Real.log ((1 + r₁) / (1 - r₁)) + Real.log ((1 + r₂) / (1 - r₂)) := by
  have h1p : 0 < 1 + r₁ := by linarith [(abs_lt.mp hr₁).1]
  have h1m : 0 < 1 - r₁ := by linarith [(abs_lt.mp hr₁).2]
  have h2p : 0 < 1 + r₂ := by linarith [(abs_lt.mp hr₂).1]
  have h2m : 0 < 1 - r₂ := by linarith [(abs_lt.mp hr₂).2]
  have hprod : 0 < 1 + r₁ * r₂ := by
    have : |r₁ * r₂| < 1 := by
      rw [abs_mul]
      calc |r₁| * |r₂| ≤ |r₁| * 1 := mul_le_mul_of_nonneg_left hr₂.le (abs_nonneg r₁)
        _ = |r₁| := mul_one _
        _ < 1 := hr₁
    linarith [(abs_lt.mp this).1]
  have hadd : 1 + (r₂ + r₁) / (1 + r₁ * r₂) = (1 + r₁) * (1 + r₂) / (1 + r₁ * r₂) := by
    rw [one_add_div hprod.ne']; ring
  have hsub : 1 - (r₂ + r₁) / (1 + r₁ * r₂) = (1 - r₁) * (1 - r₂) / (1 + r₁ * r₂) := by
    rw [one_sub_div hprod.ne']; ring
  have heq : (1 + (r₂ + r₁) / (1 + r₁ * r₂)) / (1 - (r₂ + r₁) / (1 + r₁ * r₂)) =
      ((1 + r₁) / (1 - r₁)) * ((1 + r₂) / (1 - r₂)) := by
    rw [hadd, hsub, div_div_div_cancel_right₀ hprod.ne', mul_div_mul_comm]
  rw [heq, Real.log_mul (div_pos h1p h1m).ne' (div_pos h2p h2m).ne']

private lemma abs_le_of_abs_log_le {r B : ℝ} (hr : |r| < 1) (_hB : 0 ≤ B)
    (hlog : |Real.log ((1 + r) / (1 - r))| ≤ B) :
    |r| ≤ (Real.exp B - 1) / (Real.exp B + 1) := by
  have h1p : 0 < 1 + r := by linarith [(abs_lt.mp hr).1]
  have h1m : 0 < 1 - r := by linarith [(abs_lt.mp hr).2]
  have hpos : 0 < (1 + r) / (1 - r) := div_pos h1p h1m
  have hle1 : (1 + r) / (1 - r) ≤ Real.exp B := by
    rw [← Real.exp_log hpos]; exact Real.exp_le_exp.mpr (abs_le.mp hlog).2
  have hle2 : Real.exp (-B) ≤ (1 + r) / (1 - r) := by
    rw [← Real.exp_log hpos]; exact Real.exp_le_exp.mpr (abs_le.mp hlog).1
  have heB_pos : 0 < Real.exp B := Real.exp_pos B
  have hden : 0 < Real.exp B + 1 := by positivity
  rw [abs_le]
  constructor
  · have h1 : Real.exp (-B) * (1 - r) ≤ 1 + r := (le_div_iff₀ h1m).mp hle2
    have h2 : 1 - r ≤ Real.exp B * (1 + r) := by
      have := mul_le_mul_of_nonneg_left h1 heB_pos.le
      rwa [← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul] at this
    rw [← neg_div, div_le_iff₀ hden]; linarith
  · have h1 : 1 + r ≤ Real.exp B * (1 - r) := (div_le_iff₀ h1m).mp hle1
    rw [le_div_iff₀ hden]; linarith

private lemma exists_cyclic_gen_of_discrete_log {G : Type*} [Group G]
    (τ : G → ℝ) (hτ_add : ∀ g₁ g₂ : G, τ (g₁ * g₂) = τ g₁ + τ g₂)
    (hτ_zero : ∀ g : G, τ g = 0 ↔ g = 1)
    (hfin : ∀ B : ℝ, 0 ≤ B → {g : G | |τ g| ≤ B}.Finite)
    {g₀ : G} (hg₀ : g₀ ≠ 1) :
    ∃ gp : G, 0 < τ gp ∧ ∀ g : G, ∃ k : ℤ, g = gp ^ k := by
  have hτ_inv : ∀ g : G, τ g⁻¹ = -τ g := fun g ↦ by
    have h := hτ_add g g⁻¹
    rw [mul_inv_cancel, (hτ_zero 1).mpr rfl] at h; linarith
  have hτ_zpow : ∀ (g : G) (k : ℤ), τ (g ^ k) = (k : ℝ) * τ g := by
    intro g k
    induction k using Int.induction_on with
    | zero => simp [(hτ_zero 1).mpr rfl]
    | succ n ih => rw [zpow_add_one, hτ_add, ih]; push_cast; ring
    | pred n ih => rw [zpow_sub_one, hτ_add, hτ_inv, ih]; push_cast; ring
  have hτ0_ne : τ g₀ ≠ 0 := fun h ↦ hg₀ ((hτ_zero g₀).mp h)
  set B₀ : ℝ := |τ g₀|
  have hB₀_pos : 0 < B₀ := abs_pos.mpr hτ0_ne
  let S_pos : Set G := {g : G | 0 < τ g ∧ τ g ≤ B₀}
  have hS_fin : S_pos.Finite := (hfin B₀ hB₀_pos.le).subset fun g hg ↦ by
    show |τ g| ≤ B₀; rw [abs_of_pos hg.1]; exact hg.2
  have hS_ne : S_pos.Nonempty := by
    rcases lt_or_gt_of_ne hτ0_ne with hneg | hpos
    · refine ⟨g₀⁻¹, ?_, ?_⟩
      · rw [hτ_inv]; linarith
      · rw [hτ_inv]; simp [B₀, abs_of_neg hneg]
    · exact ⟨g₀, hpos, by simp [B₀, abs_of_pos hpos]⟩
  obtain ⟨gp, hgp_mem, hgp_min⟩ :=
    hS_fin.toFinset.exists_min_image τ (hS_fin.toFinset_nonempty.mpr hS_ne)
  rw [Set.Finite.mem_toFinset] at hgp_mem
  refine ⟨gp, hgp_mem.1, fun g ↦ ?_⟩
  set k : ℤ := ⌊τ g / τ gp⌋
  refine ⟨k, ?_⟩
  set q : G := g * gp ^ (-k)
  have hτq : τ q = τ g - (k : ℝ) * τ gp := by
    simp only [q, hτ_add, hτ_zpow, Int.cast_neg]; ring
  have hq_nn : 0 ≤ τ q := by
    have := (le_div_iff₀ hgp_mem.1).mp (Int.floor_le (τ g / τ gp)); linarith
  have hq_lt : τ q < τ gp := by
    have := (div_lt_iff₀ hgp_mem.1).mp (Int.lt_floor_add_one (τ g / τ gp)); linarith
  have hq1 : q = 1 := by
    by_contra hq_ne
    have hq_pos : 0 < τ q := lt_of_le_of_ne hq_nn (Ne.symm fun h ↦ hq_ne ((hτ_zero q).mp h))
    have hq_in : q ∈ hS_fin.toFinset :=
      hS_fin.mem_toFinset.mpr ⟨hq_pos, hq_lt.le.trans hgp_mem.2⟩
    linarith [hgp_min q hq_in]
  have hq1' : g * gp ^ (-k) = 1 := hq1
  calc g = g * gp ^ (-k) * gp ^ k := by rw [mul_assoc, ← zpow_add, neg_add_cancel, zpow_zero, mul_one]
    _ = gp ^ k := by rw [hq1', one_mul]

/-- Auxiliary closed-disk Möbius conjugation sending `a₀ ↦ -1`, `b₀ ↦ 1`. -/
private def conjMobiusClosed (c : Disk) (u : Circle) : ClosedDisk ≃ ClosedDisk where
  toFun z := ⟨conj u.val * mobMove c z.val, by
    rw [Metric.mem_closedBall, dist_zero_right, norm_mul, Complex.norm_conj,
      norm_eq_one_of_mem_circle u, one_mul]
    have hz := norm_le_one_of_mem_closedDisk z.property
    have h1 := one_sub_norm_sq_mobMove c hz
    have hnn : 0 ≤ (1 - ‖c.val‖ ^ 2) * (1 - ‖z.val‖ ^ 2) / ‖1 - star c.val * z.val‖ ^ 2 :=
      div_nonneg (mul_nonneg (by nlinarith [norm_lt_one_of_mem_disk c, norm_nonneg c.val])
        (by nlinarith [norm_nonneg z.val])) (sq_nonneg _)
    nlinarith [norm_nonneg (mobMove c z.val)]⟩
  invFun w := ⟨mobBack c (u.val * w.val), by
    have hw : ‖u.val * w.val‖ ≤ 1 := by
      rw [norm_mul, norm_eq_one_of_mem_circle u, one_mul]
      exact norm_le_one_of_mem_closedDisk w.property
    let negc : Disk := ⟨-c.val, by simpa [Metric.mem_ball] using norm_lt_one_of_mem_disk c⟩
    have h1 : mobBack c (u.val * w.val) = mobMove negc (u.val * w.val) := by
      simp [mobBack, mobMove, negc, sub_neg_eq_add]
    rw [Metric.mem_closedBall, dist_zero_right, h1]
    have h2 := one_sub_norm_sq_mobMove negc hw
    have hnn : 0 ≤ (1 - ‖negc.val‖ ^ 2) * (1 - ‖u.val * w.val‖ ^ 2) /
        ‖1 - star negc.val * (u.val * w.val)‖ ^ 2 :=
      div_nonneg (mul_nonneg (by nlinarith [norm_lt_one_of_mem_disk negc, norm_nonneg negc.val])
        (by nlinarith [norm_nonneg (u.val * w.val)])) (sq_nonneg _)
    nlinarith [norm_nonneg (mobMove negc (u.val * w.val))]⟩
  left_inv z := Subtype.ext (by
    have hu : u.val * conj u.val = 1 := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_eq_one_of_mem_circle u]; norm_num
    change mobBack c (u.val * (conj u.val * mobMove c z.val)) = z.val
    rw [← mul_assoc, hu, one_mul]
    exact mobBack_mobMove c (norm_le_one_of_mem_closedDisk z.property))
  right_inv w := Subtype.ext (by
    have hu : conj u.val * u.val = 1 := by
      rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_eq_one_of_mem_circle u]; norm_num
    have hw : ‖u.val * w.val‖ ≤ 1 := by
      rw [norm_mul, norm_eq_one_of_mem_circle u, one_mul]
      exact norm_le_one_of_mem_closedDisk w.property
    change conj u.val * mobMove c (mobBack c (u.val * w.val)) = w.val
    rw [mobMove_mobBack c hw, ← mul_assoc, hu, one_mul])

private lemma conjMobiusClosed_hol {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (hhol : ∀ γ : Γ, ∃ (a : Disk) (u : Circle),
      ∀ z : ClosedDisk, (deck γ z).val = u.val * mobMove a z.val)
    (c : Disk) (u : Circle) (γ : Γ) :
    let ψC := conjMobiusClosed c u
    ∃ (p : Disk) (w : Circle),
      ∀ z : ClosedDisk, (ψC (deck γ (ψC.symm z))).val = w.val * mobMove p z.val := by
  intro ψC
  obtain ⟨a, v, hav⟩ := hhol γ
  let fD : Disk ≃ Disk :=
    { toFun := fun z ↦ ⟨(deck γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val, by
        rw [hav, Metric.mem_ball, dist_zero_right, norm_mul, norm_eq_one_of_mem_circle v, one_mul]
        exact norm_lt_one_of_mem_disk ⟨mobMove a z.val, mobMove_mem_disk a z⟩⟩
      invFun := fun z ↦ ⟨(deck γ⁻¹ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val, by
        obtain ⟨a', v', hav'⟩ := hhol γ⁻¹
        rw [hav', Metric.mem_ball, dist_zero_right, norm_mul, norm_eq_one_of_mem_circle v', one_mul]
        exact norm_lt_one_of_mem_disk ⟨mobMove a' z.val, mobMove_mem_disk a' z⟩⟩
      left_inv := fun z ↦ Subtype.ext (by
        have h1 : (deck γ⁻¹) (deck γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩) =
            ⟨z.val, Metric.ball_subset_closedBall z.property⟩ := by
          change (deck γ⁻¹ * deck γ) _ = _
          rw [← map_mul, inv_mul_cancel, map_one]; rfl
        exact congrArg (Subtype.val : ClosedDisk → ℂ) h1)
      right_inv := fun z ↦ Subtype.ext (by
        have h1 : (deck γ) (deck γ⁻¹ ⟨z.val, Metric.ball_subset_closedBall z.property⟩) =
            ⟨z.val, Metric.ball_subset_closedBall z.property⟩ := by
          change (deck γ * deck γ⁻¹) _ = _
          rw [← map_mul, mul_inv_cancel, map_one]; rfl
        exact congrArg (Subtype.val : ClosedDisk → ℂ) h1) }
  obtain ⟨p, w, hpw⟩ := holomorphic_conj_of_holomorphic fD a v (fun z ↦ hav _) c u
  refine ⟨p, w, fun z ↦ ?_⟩
  have hcont1 : Continuous (fun x : ClosedDisk ↦ (ψC (deck γ (ψC.symm x))).val) := by
    refine (continuous_const.mul ((continuous_subtypeVal.sub continuous_const).div
      (continuous_const.sub (continuous_const.mul continuous_subtypeVal)) fun x ↦
        one_sub_star_mul_ne_zero c (norm_le_one_of_mem_closedDisk x.property))).comp
      ((deck γ).continuous.comp (Continuous.subtype_mk ?_ _))
    exact ((continuous_const.mul continuous_subtypeVal).add continuous_const).div
      (continuous_const.add (continuous_const.mul (continuous_const.mul continuous_subtypeVal)))
      fun x ↦ one_add_star_mul_ne_zero c (by
        rw [norm_mul, norm_eq_one_of_mem_circle u, one_mul]
        exact norm_le_one_of_mem_closedDisk x.property)
  have hcont2 : Continuous (fun x : ClosedDisk ↦ w.val * mobMove p x.val) :=
    continuous_const.mul ((continuous_subtypeVal.sub continuous_const).div
      (continuous_const.sub (continuous_const.mul continuous_subtypeVal)) fun x ↦
        one_sub_star_mul_ne_zero p (norm_le_one_of_mem_closedDisk x.property))
  have hcl : IsClosed {x : ClosedDisk | (ψC (deck γ (ψC.symm x))).val = w.val * mobMove p x.val} :=
    isClosed_eq hcont1 hcont2
  have hsub : {x : ClosedDisk | ‖x.val‖ < 1} ⊆
      {x : ClosedDisk | (ψC (deck γ (ψC.symm x))).val = w.val * mobMove p x.val} :=
    fun x hx ↦ hpw ⟨x.val, by simpa [Disk, Metric.mem_ball, dist_zero_right] using hx⟩
  have huniv : closure {x : ClosedDisk | ‖x.val‖ < 1} ⊆
      {x : ClosedDisk | (ψC (deck γ (ψC.symm x))).val = w.val * mobMove p x.val} :=
    hcl.closure_subset_iff.mpr hsub
  rw [dense_open_in_closedDisk.closure_eq] at huniv
  exact huniv (mem_univ z)

private lemma stabilizer_real_translation {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (bdy : Γ →* (Circle ≃ₜ Circle))
    (act : Γ →* (EndpointPair ≃ₜ EndpointPair))
    (hdeck_bdy : ∀ (γ : Γ) (z : Circle),
      (deck γ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (bdy γ z).val)
    (hact : ∀ (γ : Γ) (a b : Circle) (q : EndpointPair),
      q.val = (a.val + b.val, a.val * b.val) →
      (act γ q).val = ((bdy γ a).val + (bdy γ b).val, (bdy γ a).val * (bdy γ b).val))
    (c : Disk) (u : Circle)
    (hT_hol : ∀ γ : Γ, ∃ (p : Disk) (w : Circle),
      ∀ z : ClosedDisk, (conjMobiusClosed c u (deck γ ((conjMobiusClosed c u).symm z))).val =
        w.val * mobMove p z.val)
    (hT_free : ∀ (γ : Γ) (z : Disk),
      (conjMobiusClosed c u (deck γ ((conjMobiusClosed c u).symm
        ⟨z.val, Metric.ball_subset_closedBall z.property⟩))).val = z.val → γ = 1)
    {a₀ b₀ : Circle} (hab : a₀ ≠ b₀)
    (hψ_a : conjMobiusClosed c u ⟨a₀.val, Metric.sphere_subset_closedBall a₀.property⟩ =
      ⟨-1, by simp [ClosedDisk]⟩)
    (hψ_b : conjMobiusClosed c u ⟨b₀.val, Metric.sphere_subset_closedBall b₀.property⟩ =
      ⟨1, by simp [ClosedDisk]⟩)
    {γ : Γ} (hfix : act γ (mkE a₀ b₀ hab) = mkE a₀ b₀ hab) :
    bdy γ a₀ = a₀ ∧ bdy γ b₀ = b₀ ∧
      ∃ r : ℝ, |r| < 1 ∧ ∀ z : ClosedDisk,
        (conjMobiusClosed c u (deck γ ((conjMobiusClosed c u).symm z))).val =
          (z.val + (r : ℂ)) / (1 + (r : ℂ) * z.val) := by
  let ψC := conjMobiusClosed c u
  have hact_eq : act γ (mkE a₀ b₀ hab) =
      mkE (bdy γ a₀) (bdy γ b₀) (fun h ↦ hab ((bdy γ).injective h)) :=
    Subtype.ext (hact γ a₀ b₀ (mkE a₀ b₀ hab) rfl)
  rw [hact_eq, mkE_eq_iff] at hfix
  obtain ⟨p, w, hpw⟩ := hT_hol γ
  rcases hfix with ⟨ha_eq, hb_eq⟩ | ⟨hab_eq, hba_eq⟩
  · have hT1 : w.val * mobMove p 1 = 1 := by
      have h1 := hpw ⟨1, by simp [ClosedDisk]⟩
      have h2 : ψC (deck γ (ψC.symm ⟨1, by simp [ClosedDisk]⟩)) = ⟨1, by simp [ClosedDisk]⟩ := by
        rw [← hψ_b, ψC.symm_apply_apply]; congr 1; apply Subtype.ext; rw [hdeck_bdy, hb_eq]
      change (ψC (deck γ (ψC.symm ⟨1, by simp [ClosedDisk]⟩))).val = _ at h1
      rw [h2] at h1; exact h1.symm
    have hTm1 : w.val * mobMove p (-1) = -1 := by
      have h1 := hpw ⟨-1, by simp [ClosedDisk]⟩
      have h2 : ψC (deck γ (ψC.symm ⟨-1, by simp [ClosedDisk]⟩)) = ⟨-1, by simp [ClosedDisk]⟩ := by
        rw [← hψ_a, ψC.symm_apply_apply]; congr 1; apply Subtype.ext; rw [hdeck_bdy, ha_eq]
      change (ψC (deck γ (ψC.symm ⟨-1, by simp [ClosedDisk]⟩))).val = _ at h1
      rw [h2] at h1; exact h1.symm
    obtain ⟨hw1, hp_real⟩ := real_mobius_of_fixes_pm_one p w hT1 hTm1
    refine ⟨ha_eq, hb_eq, -p.val.re, ?_, fun z ↦ ?_⟩
    · have hlt := norm_lt_one_of_mem_disk p
      rw [hp_real, Complex.norm_real, Real.norm_eq_abs] at hlt; rwa [abs_neg]
    · rw [hpw z, hw1, one_mul, mobMove, show (star p.val : ℂ) = conj p.val from rfl,
        hp_real, Complex.conj_ofReal]
      simp only [Complex.ofReal_re]; push_cast; ring
  · exfalso
    have hT1 : w.val * mobMove p 1 = -1 := by
      have h1 := hpw ⟨1, by simp [ClosedDisk]⟩
      have h0 : ψC (deck γ (ψC.symm ⟨1, by simp [ClosedDisk]⟩)) = ⟨-1, by simp [ClosedDisk]⟩ := by
        rw [← hψ_b, ← hψ_a, ψC.symm_apply_apply]; congr 1; apply Subtype.ext; rw [hdeck_bdy, hba_eq]
      change (ψC (deck γ (ψC.symm ⟨1, by simp [ClosedDisk]⟩))).val = _ at h1
      rw [h0] at h1; exact h1.symm
    have hTm1 : w.val * mobMove p (-1) = 1 := by
      have h1 := hpw ⟨-1, by simp [ClosedDisk]⟩
      have h0 : ψC (deck γ (ψC.symm ⟨-1, by simp [ClosedDisk]⟩)) = ⟨1, by simp [ClosedDisk]⟩ := by
        rw [← hψ_a, ← hψ_b, ψC.symm_apply_apply]; congr 1; apply Subtype.ext; rw [hdeck_bdy, hab_eq]
      change (ψC (deck γ (ψC.symm ⟨-1, by simp [ClosedDisk]⟩))).val = _ at h1
      rw [h0] at h1; exact h1.symm
    obtain ⟨z, hz⟩ := no_endpoint_swap_of_holomorphic p w hT1 hTm1
    have hγ1 : γ = 1 := hT_free γ z (by rw [hpw]; exact hz)
    subst hγ1
    simp only [map_one, Homeomorph.one_apply] at hab_eq
    exact hab hab_eq

private lemma stabilizer_finite_log_bound {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (hprop : ∀ K : Set Disk, IsCompact K →
      {γ : Γ | ∃ z ∈ K, ∃ w ∈ K,
        (deck γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = w.val}.Finite)
    (c : Disk) (u : Circle) (Stab : Subgroup Γ)
    (hT_stab_zero : ∀ g : Stab,
      ∃ r : ℝ, |r| < 1 ∧
        (conjMobiusClosed c u (deck g.val ((conjMobiusClosed c u).symm
          ⟨0, by simp [ClosedDisk]⟩))).val = (r : ℂ))
    {B : ℝ} (hB : 0 ≤ B) :
    {g : Stab | |Real.log ((1 + (conjMobiusClosed c u (deck g.val ((conjMobiusClosed c u).symm
      ⟨0, by simp [ClosedDisk]⟩))).val.re) /
      (1 - (conjMobiusClosed c u (deck g.val ((conjMobiusClosed c u).symm
      ⟨0, by simp [ClosedDisk]⟩))).val.re))| ≤ B}.Finite := by
  let ψC := conjMobiusClosed c u
  set R0 : ℝ := (Real.exp B - 1) / (Real.exp B + 1)
  have hR0_lt : R0 < 1 := by rw [div_lt_one (by positivity)]; linarith
  have hR0_nn : 0 ≤ R0 := div_nonneg (by linarith [Real.one_le_exp hB]) (by positivity)
  let K0 : Set Disk := {z : Disk | ‖z.val‖ ≤ R0}
  have hK0_comp : IsCompact K0 := by
    have himg : K0 = (Subtype.val : Disk → ℂ) ⁻¹' Metric.closedBall 0 R0 := by
      ext z; simp [K0, Metric.mem_closedBall, dist_zero_right]
    have hsub_disk : Metric.closedBall (0 : ℂ) R0 ⊆ Disk := fun z hz ↦ by
      rw [Metric.mem_ball, dist_zero_right]
      exact (by simpa [Metric.mem_closedBall, dist_zero_right] using hz : ‖z‖ ≤ R0).trans_lt hR0_lt
    rw [himg]
    exact (Topology.IsInducing.subtypeVal.isCompact_preimage_iff (by
      rw [Subtype.range_coe]; exact hsub_disk)).mpr (isCompact_closedBall 0 R0)
  let ψDinv : Disk → Disk := fun w ↦ ⟨mobBack c (u.val * w.val), mobBack_mem_disk c ⟨u.val * w.val, by
    rw [Metric.mem_ball, dist_zero_right, norm_mul, norm_eq_one_of_mem_circle u, one_mul]
    exact norm_lt_one_of_mem_disk w⟩⟩
  have hψDinv_cont : Continuous ψDinv := by
    refine Continuous.subtype_mk ?_ _
    exact ((continuous_const.mul continuous_subtypeVal).add continuous_const).div
      (continuous_const.add (continuous_const.mul (continuous_const.mul continuous_subtypeVal)))
      fun w ↦ one_add_star_mul_ne_zero c (by
        rw [norm_mul, norm_eq_one_of_mem_circle u, one_mul]
        exact (norm_lt_one_of_mem_disk w).le)
  have hfin_deck := hprop (ψDinv '' K0) (hK0_comp.image hψDinv_cont)
  have hsub_fin : Subtype.val '' {g : Stab | |Real.log ((1 + (ψC (deck g.val (ψC.symm
      ⟨0, by simp [ClosedDisk]⟩))).val.re) /
      (1 - (ψC (deck g.val (ψC.symm ⟨0, by simp [ClosedDisk]⟩))).val.re))| ≤ B} ⊆
      {γ : Γ | ∃ z ∈ ψDinv '' K0, ∃ w ∈ ψDinv '' K0,
        (deck γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = w.val} := by
    rintro _ ⟨g, hg, rfl⟩
    obtain ⟨r, hr, hz⟩ := hT_stab_zero g
    have hlog : |Real.log ((1 + r) / (1 - r))| ≤ B := by
      have hg' : |Real.log _| ≤ B := hg
      dsimp only [ψC] at hg'
      simpa only [hz, Complex.ofReal_re] using hg'
    have hr_le : |r| ≤ R0 := abs_le_of_abs_log_le hr hB hlog
    let wr : Disk := ⟨(r : ℂ), by
      rw [Metric.mem_ball, dist_zero_right, Complex.norm_real, Real.norm_eq_abs]; exact hr⟩
    have h0_mem : (⟨0, Metric.mem_ball_self zero_lt_one⟩ : Disk) ∈ K0 := by
      show ‖(0 : ℂ)‖ ≤ R0; simpa using hR0_nn
    have hwr_mem : wr ∈ K0 := by
      show ‖wr.val‖ ≤ R0; simp only [wr, Complex.norm_real, Real.norm_eq_abs]; exact hr_le
    refine ⟨ψDinv ⟨0, Metric.mem_ball_self zero_lt_one⟩, ⟨_, h0_mem, rfl⟩,
      ψDinv wr, ⟨wr, hwr_mem, rfl⟩, ?_⟩
    have h1 : ψC (deck g.val (ψC.symm ⟨0, by simp [ClosedDisk]⟩)) =
        ⟨(r : ℂ), Metric.ball_subset_closedBall wr.property⟩ := Subtype.ext hz
    have h2 := congrArg ψC.symm h1
    rw [ψC.symm_apply_apply] at h2
    exact congrArg Subtype.val h2
  exact (hfin_deck.subset hsub_fin).of_finite_image (Subtype.val_injective.injOn)

private lemma commuting_stabilizes_axis {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (bdy : Γ →* (Circle ≃ₜ Circle))
    (act : Γ →* (EndpointPair ≃ₜ EndpointPair))
    (hdeck_bdy : ∀ (γ : Γ) (z : Circle),
      (deck γ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (bdy γ z).val)
    (hact : ∀ (γ : Γ) (a b : Circle) (q : EndpointPair),
      q.val = (a.val + b.val, a.val * b.val) →
      (act γ q).val = ((bdy γ a).val + (bdy γ b).val, (bdy γ a).val * (bdy γ b).val))
    (c : Disk) (u : Circle) {a₀ b₀ : Circle} (hab : a₀ ≠ b₀)
    (hψ_a : conjMobiusClosed c u ⟨a₀.val, Metric.sphere_subset_closedBall a₀.property⟩ =
      ⟨-1, by simp [ClosedDisk]⟩)
    (hψ_b : conjMobiusClosed c u ⟨b₀.val, Metric.sphere_subset_closedBall b₀.property⟩ =
      ⟨1, by simp [ClosedDisk]⟩)
    {gp c_el : Γ} {rp : ℝ} (hrp : |rp| < 1) (hrp_ne : rp ≠ 0)
    (hTp : ∀ z : ClosedDisk,
      (conjMobiusClosed c u (deck gp ((conjMobiusClosed c u).symm z))).val =
        (z.val + (rp : ℂ)) / (1 + (rp : ℂ) * z.val))
    (hcomm : c_el * gp = gp * c_el) :
    act c_el (mkE a₀ b₀ hab) = mkE a₀ b₀ hab := by
  let ψC := conjMobiusClosed c u
  let T : Γ → ClosedDisk → ClosedDisk := fun g w ↦ ψC (deck g (ψC.symm w))
  have hT_mul : ∀ (γ₁ γ₂ : Γ) (w : ClosedDisk), T (γ₁ * γ₂) w = T γ₁ (T γ₂ w) := fun γ₁ γ₂ w ↦ by
    simp only [T, map_mul, Homeomorph.mul_apply, ψC.symm_apply_apply]
  have hT_one : ∀ w : ClosedDisk, T 1 w = w := fun w ↦ by
    simp only [T, map_one, Homeomorph.one_apply, ψC.apply_symm_apply]
  have hfix_img : ∀ z : ClosedDisk, z.val = 1 ∨ z.val = -1 →
      (T c_el z).val = 1 ∨ (T c_el z).val = -1 := by
    intro z hz
    have hTz : T gp z = z := by
      apply Subtype.ext; rw [hTp z]
      have hden1 : 1 + (rp : ℂ) ≠ 0 := by
        intro h; have := congrArg Complex.re h; simp at this; linarith [(abs_lt.mp hrp).1]
      have hden2 : 1 - (rp : ℂ) ≠ 0 := by
        intro h; have := congrArg Complex.re h; simp at this; linarith [(abs_lt.mp hrp).2]
      rcases hz with h | h <;> rw [h]
      · field_simp [hden1]
      · have hden2' : 1 + -(rp : ℂ) ≠ 0 := by simpa [sub_eq_add_neg] using hden2
        field_simp [hden2']; ring
    have hfix' : (T gp (T c_el z)).val = (T c_el z).val := by
      rw [← hT_mul, ← hcomm, hT_mul, hTz]
    rw [hTp (T c_el z)] at hfix'
    exact mobMove_real_fixed_points hrp hrp_ne (norm_le_one_of_mem_closedDisk (T c_el z).property) hfix'
  have h1 := hfix_img ⟨1, by simp [ClosedDisk]⟩ (Or.inl rfl)
  have hm1 := hfix_img ⟨-1, by simp [ClosedDisk]⟩ (Or.inr rfl)
  have hne_img : (T c_el ⟨1, by simp [ClosedDisk]⟩).val ≠ (T c_el ⟨-1, by simp [ClosedDisk]⟩).val := by
    intro heq
    have h2' := congrArg (T c_el⁻¹) (Subtype.ext heq : T c_el ⟨1, by simp [ClosedDisk]⟩ =
      T c_el ⟨-1, by simp [ClosedDisk]⟩)
    rw [← hT_mul, ← hT_mul, inv_mul_cancel, hT_one, hT_one] at h2'
    have := congrArg Subtype.val h2'; norm_num at this
  have to_bdy : ∀ (x : Circle) (w : ClosedDisk),
      ψC ⟨x.val, Metric.sphere_subset_closedBall x.property⟩ = w →
      ((T c_el w).val = 1 → bdy c_el x = b₀) ∧ ((T c_el w).val = -1 → bdy c_el x = a₀) := by
    intro x w hw
    have hTc : T c_el w = ψC ⟨(bdy c_el x).val, Metric.sphere_subset_closedBall (bdy c_el x).property⟩ := by
      rw [← hw]; simp only [T, ψC.symm_apply_apply]
      congr 1; apply Subtype.ext; exact hdeck_bdy c_el x
    constructor <;> intro hval
    · have hEq : ψC ⟨(bdy c_el x).val, Metric.sphere_subset_closedBall (bdy c_el x).property⟩ =
          ψC ⟨b₀.val, Metric.sphere_subset_closedBall b₀.property⟩ := by
        rw [← hTc, hψ_b]; exact Subtype.ext hval
      exact Subtype.ext (congrArg (Subtype.val : ClosedDisk → ℂ) (ψC.injective hEq))
    · have hEq : ψC ⟨(bdy c_el x).val, Metric.sphere_subset_closedBall (bdy c_el x).property⟩ =
          ψC ⟨a₀.val, Metric.sphere_subset_closedBall a₀.property⟩ := by
        rw [← hTc, hψ_a]; exact Subtype.ext hval
      exact Subtype.ext (congrArg (Subtype.val : ClosedDisk → ℂ) (ψC.injective hEq))
  have hb_case : (bdy c_el b₀ = b₀ ∧ bdy c_el a₀ = a₀) ∨ (bdy c_el b₀ = a₀ ∧ bdy c_el a₀ = b₀) := by
    rcases h1 with h1 | h1 <;> rcases hm1 with hm1 | hm1
    · exact absurd (h1.trans hm1.symm) hne_img
    · exact Or.inl ⟨(to_bdy b₀ _ hψ_b).1 h1, (to_bdy a₀ _ hψ_a).2 hm1⟩
    · exact Or.inr ⟨(to_bdy b₀ _ hψ_b).2 h1, (to_bdy a₀ _ hψ_a).1 hm1⟩
    · exact absurd (h1.trans hm1.symm) hne_img
  have hact_eq : act c_el (mkE a₀ b₀ hab) =
      mkE (bdy c_el a₀) (bdy c_el b₀) (fun h ↦ hab ((bdy c_el).injective h)) :=
    Subtype.ext (hact c_el a₀ b₀ (mkE a₀ b₀ hab) rfl)
  rw [hact_eq, mkE_eq_iff]
  rcases hb_case with ⟨hb, ha⟩ | ⟨hb, ha⟩
  · exact Or.inl ⟨ha, hb⟩
  · exact Or.inr ⟨ha, hb⟩

private lemma nat_eq_one_of_zpow_log {G : Type*} [Group G] (τ : G → ℝ)
    (hadd : ∀ a b : G, τ (a * b) = τ a + τ b) (hzero : ∀ a : G, τ a = 0 ↔ a = 1)
    {gp c : G} (hgp_pos : 0 < τ gp) {k : ℤ} {n : ℕ} (hk : gp ^ k = c) (hcn : c ^ n = gp) :
    n = 1 := by
  have hτ_inv : ∀ x : G, τ x⁻¹ = -τ x := fun x ↦ by
    have h := hadd x x⁻¹; rw [mul_inv_cancel, (hzero 1).mpr rfl] at h; linarith
  have hτ_zpow : ∀ (g : G) (m : ℤ), τ (g ^ m) = (m : ℝ) * τ g := fun g m ↦ by
    induction m using Int.induction_on with
    | zero => simp [(hzero 1).mpr rfl]
    | succ j ih => rw [zpow_add_one, hadd, ih]; push_cast; ring
    | pred j ih => rw [zpow_sub_one, hadd, hτ_inv, ih]; push_cast; ring
  have hpow_eq : gp ^ (k * (n : ℤ)) = gp := by
    rw [zpow_mul, hk]; simpa [zpow_natCast] using hcn
  have hτ_eq := congrArg τ hpow_eq
  rw [hτ_zpow] at hτ_eq
  have hkn : k * (n : ℤ) = 1 := by
    have h1 : (((k * (n : ℤ) : ℤ) : ℝ) - 1) * τ gp = 0 := by linarith
    exact_mod_cast sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_right hgp_pos.ne')
  have hn_eq : (n : ℤ) = 1 ∨ (n : ℤ) = -1 := Int.isUnit_iff.mp (isUnit_of_dvd_one ⟨k, by linarith⟩)
  omega

/-- For a free, properly discontinuous action of `Γ` by holomorphic Möbius maps on `Disk`,
every closed axis has a primitive generator in `Γ` fixing both ideal endpoints individually. -/
theorem exists_primitive_stabilizer_gen {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (bdy : Γ →* (Circle ≃ₜ Circle))
    (act : Γ →* (EndpointPair ≃ₜ EndpointPair))
    (hdeck_bdy : ∀ (γ : Γ) (z : Circle),
      (deck γ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (bdy γ z).val)
    (hact : ∀ (γ : Γ) (a b : Circle) (q : EndpointPair),
      q.val = (a.val + b.val, a.val * b.val) →
      (act γ q).val = ((bdy γ a).val + (bdy γ b).val, (bdy γ a).val * (bdy γ b).val))
    (hhol : ∀ γ : Γ, ∃ (a : Disk) (u : Circle),
      ∀ z : ClosedDisk, (deck γ z).val = u.val * mobMove a z.val)
    (hfree : ∀ (γ : Γ) (z : Disk),
      (deck γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = z.val → γ = 1)
    (hprop : ∀ K : Set Disk, IsCompact K →
      {γ : Γ | ∃ z ∈ K, ∃ w ∈ K,
        (deck γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = w.val}.Finite)
    {γ₀ : Γ} (hγ₀ : γ₀ ≠ 1) {a₀ b₀ : Circle} (hab : a₀ ≠ b₀)
    (hfix₀ : act γ₀ (mkE a₀ b₀ hab) = mkE a₀ b₀ hab) :
    ∃ γ : Γ, (γ ≠ 1 ∧ ∀ (c : Γ) (n : ℕ), c ^ n = γ → n = 1) ∧
      bdy γ a₀ = a₀ ∧ bdy γ b₀ = b₀ := by
  obtain ⟨c, u, hcu_b, hcu_a⟩ := exists_center_antipodal hab
  have hu_conj : conj u.val * u.val = 1 := by
    rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_eq_one_of_mem_circle u]; norm_num
  let ψC := conjMobiusClosed c u
  let T : Γ → ClosedDisk → ClosedDisk := fun γ w ↦ ψC (deck γ (ψC.symm w))
  have hT_mul : ∀ (γ₁ γ₂ : Γ) (w : ClosedDisk), T (γ₁ * γ₂) w = T γ₁ (T γ₂ w) := fun _ _ _ ↦ by
    simp only [T, map_mul, Homeomorph.mul_apply, ψC.symm_apply_apply]
  have hT_one : ∀ w : ClosedDisk, T 1 w = w := fun _ ↦ by simp only [T, map_one, Homeomorph.one_apply, ψC.apply_symm_apply]
  have hT_hol := conjMobiusClosed_hol deck hhol c u
  have hψ_a : ψC ⟨a₀.val, Metric.sphere_subset_closedBall a₀.property⟩ = ⟨-1, by simp [ClosedDisk]⟩ :=
    Subtype.ext (by change conj u.val * mobMove c a₀.val = -1; rw [hcu_a, mul_neg, hu_conj])
  have hψ_b : ψC ⟨b₀.val, Metric.sphere_subset_closedBall b₀.property⟩ = ⟨1, by simp [ClosedDisk]⟩ :=
    Subtype.ext (by change conj u.val * mobMove c b₀.val = 1; rw [hcu_b, hu_conj])
  have hT_free : ∀ (γ : Γ) (z : Disk),
      (T γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = z.val → γ = 1 := fun γ z hz ↦ by
    have h2 : deck γ (ψC.symm ⟨z.val, Metric.ball_subset_closedBall z.property⟩) =
        ψC.symm ⟨z.val, Metric.ball_subset_closedBall z.property⟩ := by
      have h1 : T γ ⟨z.val, Metric.ball_subset_closedBall z.property⟩ =
          ⟨z.val, Metric.ball_subset_closedBall z.property⟩ := Subtype.ext hz
      have := congrArg ψC.symm h1; rwa [ψC.symm_apply_apply] at this
    have hz_disk : (ψC.symm ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val ∈ Disk :=
      mobBack_mem_disk c ⟨u.val * z.val, by
        rw [Metric.mem_ball, dist_zero_right, norm_mul, norm_eq_one_of_mem_circle u, one_mul]
        exact norm_lt_one_of_mem_disk z⟩
    exact hfree γ ⟨_, hz_disk⟩ (congrArg Subtype.val h2)
  let Stab : Subgroup Γ :=
    { carrier := {γ : Γ | act γ (mkE a₀ b₀ hab) = mkE a₀ b₀ hab}
      mul_mem' := fun h₁ h₂ ↦ by change act _ _ = _; rw [map_mul, Homeomorph.mul_apply, h₂, h₁]
      one_mem' := by change act 1 _ = _; simp
      inv_mem' := fun {g} hg ↦ by
        change act g⁻¹ _ = _; simpa [← Homeomorph.mul_apply, ← map_mul] using (congrArg (act g⁻¹) hg).symm }
  let τ : Stab → ℝ := fun g ↦
    let r := (T g.val ⟨0, by simp [ClosedDisk]⟩).val.re; Real.log ((1 + r) / (1 - r))
  have hT_stab_zero : ∀ g : Stab,
      ∃ r : ℝ, |r| < 1 ∧ (T g.val ⟨0, by simp [ClosedDisk]⟩).val = (r : ℂ) ∧
        ∀ z : ClosedDisk, (T g.val z).val = (z.val + (r : ℂ)) / (1 + (r : ℂ) * z.val) := fun g ↦ by
    obtain ⟨_, _, r, hr, hform⟩ :=
      stabilizer_real_translation deck bdy act hdeck_bdy hact c u hT_hol hT_free hab hψ_a hψ_b g.property
    exact ⟨r, hr, by simpa using hform ⟨0, by simp [ClosedDisk]⟩, hform⟩
  have hτ_add : ∀ g₁ g₂ : Stab, τ (g₁ * g₂) = τ g₁ + τ g₂ := fun g₁ g₂ ↦ by
    obtain ⟨r₁, hr₁, hz₁, hf₁⟩ := hT_stab_zero g₁
    obtain ⟨r₂, hr₂, hz₂, _⟩ := hT_stab_zero g₂
    have hsum_val : (T (g₁ * g₂).val ⟨0, by simp [ClosedDisk]⟩).val =
        (((r₂ + r₁) / (1 + r₁ * r₂) : ℝ) : ℂ) := by
      change (T (g₁.val * g₂.val) ⟨0, _⟩).val = _; rw [hT_mul, hf₁, hz₂]; push_cast; ring
    show Real.log _ = Real.log _ + Real.log _
    rw [hsum_val, hz₁, hz₂, Complex.ofReal_re, Complex.ofReal_re, Complex.ofReal_re]
    exact log_mobius_add hr₁ hr₂
  have hτ_zero : ∀ g : Stab, τ g = 0 ↔ g = 1 := fun g ↦
    ⟨fun h0 ↦ by
      obtain ⟨r, hr, hz, _⟩ := hT_stab_zero g
      have h1p : 0 < 1 + r := by linarith [(abs_lt.mp hr).1]
      have h1m : 0 < 1 - r := by linarith [(abs_lt.mp hr).2]
      have hdiv : (1 + r) / (1 - r) = 1 := by
        have := congrArg Real.exp (by simpa only [τ, hz, Complex.ofReal_re] using h0 :
          Real.log ((1 + r) / (1 - r)) = 0)
        rwa [Real.exp_log (div_pos h1p h1m), Real.exp_zero] at this
      have hr0 : r = 0 := by have := (div_eq_one_iff_eq h1m.ne').mp hdiv; linarith
      exact Subtype.ext (hT_free g.val ⟨0, Metric.mem_ball_self zero_lt_one⟩ (by simpa [hr0] using hz)),
     fun h ↦ by subst h; simp [τ, hT_one]⟩
  obtain ⟨gp, hgp_pos, hgp_gen⟩ :=
    exists_cyclic_gen_of_discrete_log τ hτ_add hτ_zero
      (fun B hB ↦ stabilizer_finite_log_bound deck hprop c u Stab
        (fun g ↦ let ⟨r, hr, hz, _⟩ := hT_stab_zero g; ⟨r, hr, hz⟩) hB)
      (g₀ := ⟨γ₀, hfix₀⟩) (fun h ↦ hγ₀ (congrArg Subtype.val h))
  obtain ⟨ha_fix, hb_fix, rp, hrp, hTp⟩ :=
    stabilizer_real_translation deck bdy act hdeck_bdy hact c u hT_hol hT_free hab hψ_a hψ_b gp.property
  have hgp_ne : gp.val ≠ 1 := fun h ↦ hgp_pos.ne' ((hτ_zero gp).mpr (Subtype.ext h))
  have hrp_ne : rp ≠ 0 := fun hr0 ↦
    hgp_ne (hT_free gp.val ⟨0, Metric.mem_ball_self zero_lt_one⟩ (by
      simpa [hr0] using hTp ⟨0, by simp [ClosedDisk]⟩))
  refine ⟨gp.val, ⟨hgp_ne, fun c_el n hcn ↦ ?_⟩, ha_fix, hb_fix⟩
  have hcomm : c_el * gp.val = gp.val * c_el := by rw [← hcn, ← pow_succ', ← pow_succ]
  have hc_stab : c_el ∈ Stab :=
    commuting_stabilizes_axis deck bdy act hdeck_bdy hact c u hab hψ_a hψ_b hrp hrp_ne hTp hcomm
  obtain ⟨k, hk⟩ := hgp_gen ⟨c_el, hc_stab⟩
  exact nat_eq_one_of_zpow_log τ hτ_add hτ_zero hgp_pos hk.symm
    (Subtype.ext hcn : (⟨c_el, hc_stab⟩ : Stab) ^ n = gp)

end GrassmannianYangyang.Library.Measures
