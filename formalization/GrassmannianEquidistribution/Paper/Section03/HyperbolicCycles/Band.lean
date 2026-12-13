module

public import GrassmannianEquidistribution.Paper.Section03.HyperbolicCycles.Resonance
public import GrassmannianEquidistribution.Paper.Section03.HyperbolicCycles.Graph
import Mathlib.Tactic.Linarith

/-! # Local lemma (`lem:hyperbolic-cycles`). Stability of the twist inequalities -/

@[expose] public noncomputable section

open Filter Set Metric Function Complex
open scoped Topology ContDiff ComplexConjugate

namespace GrassmannianEquidistribution.Elliptic

variable {w : ℂ} {b : ℝ}

theorem profile_near {c : ℝ} (hb : b ≠ 0) (hc : 0 < c)
    (he : w * unit (b*c^2) = 1) :
    ∃ η : ℝ, 0 < η ∧ ∀ r z e d, dist r c < η → dist z w < η →
      ‖e‖ < η → ‖d‖ < η →
      0 < (profile z b r + e).re ∧ 0 < b * (deriv (profile z b) r + d).im := by
  obtain ⟨hp,_,hd⟩ := profile_has_twist hb hc he
  have h : ∀ᶠ x : ℝ × ℂ × ℂ × ℂ in 𝓝 (c,w,0,0),
      0 < (profile x.2.1 b x.1 + x.2.2.1).re ∧
      0 < b * (deriv (profile x.2.1 b) x.1 + x.2.2.2).im := by
    have hu : Continuous unit := smooth_unit.continuous
    apply Filter.Eventually.and
    · have hs : Continuous (fun x : ℝ × ℂ × ℂ × ℂ ↦
          (profile x.2.1 b x.1 + x.2.2.1).re) := by unfold profile; fun_prop
      exact hs.continuousAt.eventually (lt_mem_nhds (by simpa [hp] using hc))
    · have hs : Continuous (fun x : ℝ × ℂ × ℂ × ℂ ↦
          b * (deriv (profile x.2.1 b) x.1 + x.2.2.2).im) := by
        simp_rw [(profile_deriv _ _ _).deriv]
        fun_prop
      exact hs.continuousAt.eventually (lt_mem_nhds (by simpa using hd))
  obtain ⟨η,hη,h⟩ := Metric.eventually_nhds_iff.mp h
  refine ⟨η,hη,fun r z e d hr hz ha hd ↦ h (y := (r,z,e,d)) ?_⟩
  simp only [Prod.dist_eq,dist_zero_right,max_lt_iff]
  exact ⟨hr,hz,ha,hd⟩

theorem profile_band (hw : ‖w‖ = 1) (hb : b ≠ 0) :
    ∃ l u ε : ℝ, 0 < l ∧ l < u ∧ 0 < ε ∧ ∀ z e d, dist z w < ε →
      ‖e‖ < ε → ‖d‖ < ε →
      b * (profile z b l + e).im < 0 ∧ 0 < b * (profile z b u + e).im ∧
      ∀ r ∈ Icc l u, 0 < (profile z b r + e).re ∧
        0 < b * (deriv (profile z b) r + d).im := by
  obtain ⟨c,hc,he⟩ := resonant_radius hw hb
  obtain ⟨η,hη,h⟩ := profile_near hb hc he
  obtain ⟨a,ha,ha'⟩ := exists_between (lt_min hc hη)
  let l := c-a
  let u := c+a
  obtain ⟨ha₁,ha₂⟩ := lt_min_iff.mp ha'
  have hl : l < c := sub_lt_self _ ha
  have hu : c < u := lt_add_of_pos_right _ ha
  have hrc (r : ℝ) (hr : r ∈ Icc l u) : dist r c < η := by
    rw [Real.dist_eq,abs_lt]
    dsimp [l,u] at hr
    constructor <;> linarith [hr.1,hr.2]
  let f := fun r ↦ b * (profile w b r).im
  have hd (r : ℝ) : HasDerivAt f (b * (deriv (profile w b) r).im) r := by
    rw [(profile_deriv _ _ _).deriv]
    exact (imCLM.hasFDerivAt.comp_hasDerivAt r (profile_deriv w b r)).const_mul b
  have hm : StrictMonoOn f (Icc l u) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _)
      (fun r _ ↦ (hd r).continuousAt.continuousWithinAt)
    intro r hr
    rw [(hd r).deriv]
    simpa using (h r w 0 0 (hrc r (interior_subset hr)) (by simpa)
      (by simpa) (by simpa)).2
  have hf : f c = 0 := by simp [f,(profile_has_twist hb hc he).2.1]
  have hcc : c ∈ Icc l u := ⟨hl.le,hu.le⟩
  have hs : ∀ᶠ x : ℂ × ℂ in 𝓝 (w,0), b * (profile x.1 b l + x.2).im < 0 ∧
      0 < b * (profile x.1 b u + x.2).im := by
    have hs (y : ℝ) : Continuous (fun x : ℂ × ℂ ↦ b * (profile x.1 b y + x.2).im) := by
      unfold profile
      fun_prop
    have h₁ := hm (left_mem_Icc.mpr (hl.trans hu).le) hcc hl
    have h₂ := hm hcc (right_mem_Icc.mpr (hl.trans hu).le) hu
    rw [hf] at h₁ h₂
    exact ((hs l).continuousAt.eventually (gt_mem_nhds (by simpa [f] using h₁))).and
      ((hs u).continuousAt.eventually (lt_mem_nhds (by simpa [f] using h₂)))
  obtain ⟨δ,hδ,hs⟩ := Metric.eventually_nhds_iff.mp hs
  refine ⟨l,u,min δ η,sub_pos.mpr ha₁,hl.trans hu,lt_min hδ hη,?_⟩
  intro z e d hz he hd
  have hh := hs (y := (z,e)) (by
    simp only [Prod.dist_eq,dist_zero_right,max_lt_iff]
    exact ⟨(lt_min_iff.mp hz).1,(lt_min_iff.mp he).1⟩)
  exact ⟨hh.1,hh.2,fun r hr ↦ h r z e d (hrc r hr) (lt_min_iff.mp hz).2
    (lt_min_iff.mp he).2 (lt_min_iff.mp hd).2⟩

theorem rotated_bounds {F : ℂ → ℂ} {t r ε : ℝ}
    (h : dist (tangentStep F (ray t r,unit t)) (tangentStep (twist w b) (ray t r,unit t)) < ε) :
    ‖rotated F t r - profile w b r‖ < ε ∧
    ‖conj (unit t) * fderiv ℝ F (ray t r) (unit t) - deriv (profile w b) r‖ < ε := by
  have he : profile w b = rotated (twist w b) t := funext fun r ↦ (rotated_twist w b t r).symm
  rw [he,(rotated_derivative ((contDiff_twist w b).differentiable (by simp) _)).deriv]
  rw [Prod.dist_eq,max_lt_iff] at h
  simp only [tangentStep,dist_eq_norm] at h
  simpa only [rotated,← mul_sub,norm_mul,norm_conj,norm_unit,one_mul] using h

/-- A uniform test on one compact annulus, valid for arbitrary sufficiently
close exact perturbations of the resonant model. -/
theorem fixed_point_close (hw : ‖w‖ = 1) (hb : b ≠ 0) :
    ∃ R ε : ℝ, 0 < R ∧ 0 < ε ∧ ∀ (z : ℂ) (F : ℂ → ℂ) (A : ℂ → ℝ),
      dist z w < ε →
      (∀ x, ‖x‖ ≤ R → ContDiffAt ℝ 1 F x ∧ HasFDerivAt A (areaDefect F x) x) →
      (∀ p : ℂ × ℂ, ‖p‖ ≤ R →
        dist (tangentStep F p) (tangentStep (twist z b) p) < ε) →
      ∃ x : ℂ, x ≠ 0 ∧ ‖x‖ ≤ R ∧ F x = x ∧
        LinearMap.det (1-(fderiv ℝ F x).toLinearMap) ≤ 0 := by
  obtain ⟨l,u,ε,hl,hu,hε,h⟩ := profile_band hw hb
  refine ⟨max u 1,ε,lt_max_of_lt_right one_pos,hε,?_⟩
  intro z F A hz hd hh
  have hbnd (t r : ℝ) (hr : r ∈ Icc l u) : ‖ray t r‖ ≤ max u 1 := by
    rw [norm_ray,abs_of_pos (hl.trans_le hr.1)]
    exact hr.2.trans (le_max_left _ _)
  have hpr (t r : ℝ) (hr : r ∈ Icc l u) := by
    have hcl := rotated_bounds (t := t) (r := r) (hh (ray t r,unit t) (by
      rw [Prod.norm_def,norm_unit]
      exact max_le (hbnd t r hr) (le_max_right _ _)))
    exact h z _ _ hz hcl.1 hcl.2
  have hs (t : ℝ) : b * (rotated F t l).im < 0 ∧ 0 < b * (rotated F t u).im := by
    constructor
    · simpa only [add_sub_cancel] using (hpr t l (left_mem_Icc.mpr hu.le)).1
    · simpa only [add_sub_cancel] using (hpr t u (right_mem_Icc.mpr hu.le)).2.1
  obtain ⟨t,r,hr,he,hd⟩ := fixed_point_in_band hb hl hu
    (fun t y hy ↦ (hd _ (hbnd t y hy)).1) (fun t y hy ↦ (hd _ (hbnd t y hy)).2)
    hs (fun t y hy ↦ by simpa only [add_sub_cancel] using (hpr t y hy).2.2 y hy)
  refine ⟨ray t r,?_,hbnd _ _ (Ioo_subset_Icc_self hr),he,hd⟩
  exact norm_pos_iff.mp (by rw [norm_ray]; exact abs_pos.mpr (hl.trans hr.1).ne')

end GrassmannianEquidistribution.Elliptic
