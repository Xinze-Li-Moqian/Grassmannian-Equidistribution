module

public import Grassmannian.Analysis.Fourier.Angles.CircleMeasure
public import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Analytic.IsolatedZeros
open Complex Metric Filter Set
open scoped Topology Interval
namespace Grassmannian.Surfaces
local notation "Θ" => AddCircle (2 * Real.pi)
local notation "𝔻" => ball (0 : ℂ) 1

/-- Exponentially damp a disk-algebra function away from a boundary cap. -/
public theorem disk_arc_unique {f : ℂ → ℂ} (hf : DiffContOnCl ℂ f 𝔻)
    (h0 : ∀ᶠ t : Θ in 𝓝 0, f (angularVector t) = 0) :
    EqOn f 0 (closedBall 0 1) := by
  by_cases hn : ∀ t : Θ, f (angularVector t) = 0
  · rw [← closure_ball _ one_ne_zero]
    refine Complex.eqOn_closure_of_eqOn_frontier isBounded_ball hf diffContOnCl_const ?_
    rw [frontier_ball _ one_ne_zero]
    intro z hz
    obtain ⟨t,rfl⟩ := angularVector_surjective (show ‖z‖ = 1 by simpa using hz)
    exact hn t
  obtain ⟨t,ht⟩ := not_forall.mp hn
  obtain ⟨U,hU,ho,hm⟩ := _root_.mem_nhds_iff.mp h0
  obtain ⟨p,hp,hmax⟩ := ho.isClosed_compl.isCompact.exists_isMaxOn
    ⟨t, fun h ↦ ht (hU h)⟩ (continuous_re.comp angularVector.continuous).continuousOn
  let a := (angularVector p).re
  have ha : a < 1 := by
    refine lt_of_le_of_ne ((re_le_norm _).trans_eq (angularVector_norm p)) ?_
    intro h
    have hi := Complex.sq_norm (angularVector p)
    rw [angularVector_norm, normSq_apply, show (angularVector p).re = 1 from h] at hi
    have he : angularVector p = 1 := Complex.ext h (by rw [one_im]; nlinarith)
    apply hp
    have h' : p = 0 := AddCircle.injective_toCircle (by positivity : 2 * Real.pi ≠ 0)
      (Circle.coe_injective (by simpa [angularVector] using he))
    exact h' ▸ hm
  obtain ⟨C,hC⟩ := (isCompact_closedBall (0 : ℂ) 1).exists_bound_of_continuousOn
    (show ContinuousOn f (closedBall 0 1) by rw [← closure_ball _ one_ne_zero]; exact hf.2)
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 0 (mem_closedBall_self zero_le_one))
  have vanish (z : ℂ) (hz : z ∈ 𝔻) (ha' : a < z.re) : f z = 0 := by
    have hb (n : ℕ) : ‖f z‖ ≤ C * Real.exp (a - z.re) ^ n := by
      let q := fun w : ℂ ↦ cexp (w - z) ^ n
      have hq : Differentiable ℂ q := by unfold q; fun_prop
      have hg : DiffContOnCl ℂ (fun w ↦ f w * q w) 𝔻 :=
        ⟨hf.1.mul hq.differentiableOn,hf.2.mul hq.continuous.continuousOn⟩
      have he : ‖f z * q z‖ = ‖f z‖ := by simp [q]
      rw [← he]
      refine Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball hg ?_ (subset_closure hz)
      rw [frontier_ball _ one_ne_zero]
      intro w hw
      rw [norm_mul]
      by_cases hw' : f w = 0
      · rw [hw',norm_zero,zero_mul]; positivity
      refine mul_le_mul (hC w (sphere_subset_closedBall hw)) ?_ (norm_nonneg _) hC0
      unfold q; rw [norm_pow, norm_exp,sub_re]
      refine pow_le_pow_left₀ (Real.exp_pos _).le (Real.exp_le_exp.mpr (sub_le_sub ?_ le_rfl)) n
      obtain ⟨s,rfl⟩ := angularVector_surjective (show ‖w‖ = 1 by simpa using hw)
      exact hmax (show s ∈ Uᶜ from fun h ↦ hw' (hU h))
    have hlim := (tendsto_pow_atTop_nhds_zero_of_lt_one (Real.exp_pos _).le
      (Real.exp_lt_one_iff.mpr (sub_neg.mpr ha'))).const_mul C
    rw [mul_zero] at hlim
    exact norm_le_zero_iff.mp (ge_of_tendsto hlim (Eventually.of_forall hb))
  obtain ⟨b,hb,hb'⟩ := exists_between (max_lt ha zero_lt_one)
  have hm' : (b : ℂ) ∈ 𝔻 := by simpa [mem_ball, abs_of_pos (max_lt_iff.mp hb).2] using hb'
  have he := (hf.1.analyticOnNhd isOpen_ball).eqOn_zero_of_preconnected_of_eventuallyEq_zero
    (convex_ball _ _).isPreconnected hm' (by
      filter_upwards [isOpen_ball.eventually_mem hm', (isOpen_lt (continuous_const (y := a)) continuous_re).eventually_mem
        (show a < (b:ℂ).re from (max_lt_iff.mp hb).1)] with z hz ha' using vanish z hz ha')
  rw [← closure_ball _ one_ne_zero]
  exact he.of_subset_closure hf.2 continuousOn_const subset_closure Subset.rfl

/-- An absolutely summable strictly one-sided series constant on an arc
vanishes on the whole circle. The negative sign reflects the bilinear test pairing. -/
public theorem arc_unique {F : Θ → ℂ} {a : ℕ → ℂ} (ha : Summable a)
    (hs : ∀ θ, F θ = ∑' n : ℕ, AddCircle.fourier (-((n : ℤ) + 1)) θ * a n)
    {c : ℂ} (h0 : ∀ᶠ θ in 𝓝 0, F θ = c) : ∀ θ, F θ = 0 := by
  let g (n : ℕ) (z : ℂ) := z ^ (n + 1) * a n
  let f (z : ℂ) := ∑' n, g n z
  have hb (n : ℕ) (z : ℂ) (hz : z ∈ closedBall 0 1) : ‖g n z‖ ≤ ‖a n‖ := by
    dsimp only [g]
    rw [norm_mul, norm_pow]
    exact mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (by simpa using hz))
  have hg (n : ℕ) : Differentiable ℂ (g n) :=
    by unfold g; fun_prop
  have hf : DiffContOnCl ℂ f 𝔻 := DiffContOnCl.mk_ball
    (Complex.differentiableOn_tsum_of_summable_norm (F := g) ha.norm
      (fun n ↦ (hg n).differentiableOn) isOpen_ball
      (fun n z hz ↦ hb n z (ball_subset_closedBall hz)))
    (continuousOn_tsum (f := g) (fun n ↦ (hg n).continuous.continuousOn) ha.norm hb)
  have he (t : Θ) : F t = f (angularVector (-t)) := by
    rw [hs]
    apply tsum_congr
    intro n
    simp only [g, angularVector, ContinuousMap.coe_mk, AddCircle.fourier_apply,
      neg_zsmul, ← Nat.cast_succ, natCast_zsmul, smul_neg, ← AddCircle.toCircle_nsmul,
      ← Circle.coe_pow]
  have hneg : Tendsto (fun t : Θ ↦ -t) (𝓝 0) (𝓝 0) := by
    simpa only [neg_zero, id_eq] using (tendsto_id (x := 𝓝 (0 : Θ))).neg
  have hv := disk_arc_unique (hf.sub_const c) (by
    filter_upwards [hneg.eventually h0] with t ht
    simpa only [he, neg_neg, sub_eq_zero] using ht)
  have hc : c = 0 := by
    have h := sub_eq_zero.mp (hv (mem_closedBall_self zero_le_one))
    simpa [f, g] using h.symm
  subst c
  intro t
  rw [he]
  exact sub_eq_zero.mp (hv (show angularVector (-t) ∈ closedBall 0 1 by
    simp only [mem_closedBall, dist_zero_right, angularVector_norm, le_refl]))

end Grassmannian.Surfaces
