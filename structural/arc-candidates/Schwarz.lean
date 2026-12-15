import Lean
import Grassmannian.Analysis.Fourier.Angles.CircleMeasure
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Analytic.IsolatedZeros
open Complex Metric Filter Set
open scoped Topology Interval
namespace Grassmannian.Surfaces

/-- Gluing through a horizontal diameter by Morera's theorem. -/
theorem glue_real {f : ℂ → ℂ} (hc : Continuous f) {U : Set ℂ} (ho : IsOpen U)
    (hd : ∀ z ∈ U, z.im ≠ 0 → DifferentiableAt ℂ f z) : DifferentiableOn ℂ f U := by
  refine (isConservativeOn_and_continuousOn_iff_isDifferentiableOn ho).mp
    ⟨?_, hc.continuousOn⟩
  intro z w hr
  rw [← add_eq_zero_iff_eq_neg, wedgeIntegral_add_wedgeIntegral_eq]
  let V (a b x : ℝ) := ∫ y : ℝ in a..b, f (x + y * I)
  let H (a : ℝ) := ∫ x : ℝ in z.re..w.re, f (x + a * I)
  have part (a b : ℝ) (ha : a ∈ [[z.im,w.im]]) (hb : b ∈ [[z.im,w.im]])
      (hs : 0 ∉ Ioo (min a b) (max a b)) :
      H a - H b + I • V a b w.re - I • V a b z.re = 0 := by
    have hs' : Rectangle ⟨z.re,a⟩ ⟨w.re,b⟩ ⊆ U :=
      fun _ h ↦ hr ⟨h.1,uIcc_subset_uIcc ha hb h.2⟩
    apply integral_boundary_rect_eq_zero_of_continuousOn_of_differentiableOn
      f ⟨z.re,a⟩ ⟨w.re,b⟩ hc.continuousOn
    intro y hy
    exact (hd _ (hs' ⟨Ioo_subset_Icc_self hy.1,Ioo_subset_Icc_self hy.2⟩)
      (fun h ↦ hs (h ▸ (show y.im ∈ Ioo (min a b) (max a b) from hy.2)))).differentiableWithinAt
  by_cases h : 0 ∈ Ioo (min z.im w.im) (max z.im w.im)
  · have h' : (0 : ℝ) ∈ [[z.im,w.im]] := Ioo_subset_Icc_self h
    have h₁ := part _ _ left_mem_uIcc h' (by simp; grind)
    have h₂ := part _ _ h' right_mem_uIcc (by simp; grind)
    have split (x : ℝ) : V z.im w.im x = V z.im 0 x + V 0 w.im x := by
      have c : Continuous (fun y : ℝ ↦ f (x + y * I)) := by fun_prop
      exact (intervalIntegral.integral_add_adjacent_intervals
        (c.intervalIntegrable _ _) (c.intervalIntegrable _ _)).symm
    change H z.im - H w.im + I • V z.im w.im w.re - I • V z.im w.im z.re = 0
    rw [split, split z.re, smul_add, smul_add]
    linear_combination h₁ + h₂
  · exact part _ _ left_mem_uIcc right_mem_uIcc h

/-- Zero-boundary Schwarz reflection, in the angular coordinate. -/
theorem upper_reflect {F : ℂ → ℂ} (hc : Continuous F)
    (hd : ∀ z : ℂ, 0 < z.im → DifferentiableAt ℂ F z)
    (h : ∀ᶠ z : ℂ in 𝓝 0, z.im ≤ 0 → F z = 0) :
    ∀ t : ℝ, F t = 0 := by
  obtain ⟨r,hr,hs⟩ := Metric.mem_nhds_iff.mp h
  let U := ball (0 : ℂ) r ∪ {z : ℂ | 0 < z.im}
  have ho : IsOpen U := isOpen_ball.union (isOpen_lt continuous_const continuous_im)
  have hl : IsOpen (ball (0 : ℂ) r ∩ {z : ℂ | z.im < 0}) :=
    isOpen_ball.inter (isOpen_lt continuous_im continuous_const)
  have vanish {z : ℂ} (hz : z ∈ ball (0 : ℂ) r) (hi : z.im < 0) : F =ᶠ[𝓝 z] 0 := by
    filter_upwards [hl.eventually_mem ⟨hz,hi⟩] with x hx using hs hx.1 (le_of_lt hx.2)
  have hg : DifferentiableOn ℂ F U := by
    apply glue_real hc ho
    intro z hz hn
    rcases hn.lt_or_gt with hn | hn
    · have hz' := hz.resolve_right (not_lt.mpr hn.le)
      exact (differentiableAt_const (0 : ℂ)).congr_of_eventuallyEq (vanish hz' hn)
    exact hd z hn
  let p := ((r/2:ℝ):ℂ) * I
  have hp : p ∈ ball (0 : ℂ) r := by
    simp only [p,mem_ball,dist_zero_right,norm_mul,norm_I,mul_one,Complex.norm_of_nonneg (half_pos hr).le]
    exact half_lt_self hr
  have hp' : 0 < p.im := by simp [p, hr]
  have hneg : -p ∈ ball (0 : ℂ) r := by simpa using hp
  have hconn : IsPreconnected U := IsPreconnected.union p hp hp'
    (convex_ball _ _).isPreconnected (convex_halfSpace_im_gt _).isPreconnected
  have he := (hg.analyticOnNhd ho).eqOn_zero_of_preconnected_of_eventuallyEq_zero
    hconn (Or.inl hneg) (vanish hneg (by simpa))
  intro t
  apply he.closure hc continuous_const
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  refine ⟨t + ((ε/2:ℝ):ℂ) * I, Or.inr ?_, ?_⟩
  · simp [hε]
  rw [dist_comm, dist_eq_norm, add_sub_cancel_left, norm_mul, norm_I,
    mul_one, Complex.norm_of_nonneg (half_pos hε).le]
  exact half_lt_self hε

local notation "Θ" => AddCircle (2 * Real.pi)
local notation "𝔻" => ball (0 : ℂ) 1

/-- Reflection across a boundary arc, parametrized by the exponential map. -/
theorem disk_arc_unique {f : ℂ → ℂ} (hf : DiffContOnCl ℂ f 𝔻)
    (h0 : ∀ᶠ t : Θ in 𝓝 0, f (angularVector t) = 0) :
    ∀ t : Θ, f (angularVector t) = 0 := by
  let q (z : ℂ) := ((z.re : ℂ) + ((max z.im 0 : ℝ) : ℂ) * I) * I
  let F := fun z ↦ f (cexp (q z))
  have hc : Continuous F := by
    apply continuousOn_univ.mp
    apply hf.2.comp (f := fun z ↦ cexp (q z)) (by unfold q; fun_prop)
    intro z _
    rw [closure_ball _ one_ne_zero]
    simp [mem_closedBall,q, norm_exp]
  have hd (z : ℂ) (hz : 0 < z.im) : DifferentiableAt ℂ F z := by
    have hg : DifferentiableAt ℂ (fun w ↦ f (cexp (w * I))) z :=
      (hf.1.differentiableAt (isOpen_ball.mem_nhds
        (show cexp (z * I) ∈ 𝔻 by simp [mem_ball,norm_exp,hz]))).comp z
          ((differentiableAt_id.mul_const I).cexp)
    apply hg.congr_of_eventuallyEq
    filter_upwards [(isOpen_lt (continuous_const (y := (0:ℝ))) continuous_im).eventually_mem hz] with w hw
    simp [F,q,max_eq_left (le_of_lt hw)]
  have hv : ∀ᶠ z : ℂ in 𝓝 0, z.im ≤ 0 → F z = 0 := by
    have ht : Tendsto (fun z : ℂ ↦ (z.re : Θ)) (𝓝 0) (𝓝 0) := by
      simpa using (show Continuous (fun z : ℂ ↦ (z.re : Θ)) by fun_prop).tendsto 0
    filter_upwards [ht.eventually h0] with z hz hi
    simpa only [F,q,max_eq_right hi, ofReal_zero, zero_mul, add_zero, angularVector_coe] using hz
  intro t
  obtain ⟨s,rfl⟩ := QuotientAddGroup.mk_surjective t
  simpa [F,q,angularVector_coe] using upper_reflect hc hd hv s

/-- A one-sided summable series constant on an arc is constant everywhere. -/
theorem arc_unique {F : Θ → ℂ} {a : ℕ → ℂ} (ha : Summable a)
    (hs : ∀ θ, F θ = ∑' n : ℕ, AddCircle.fourier (-((n : ℤ) + 1)) θ * a n)
    {c : ℂ} (h0 : ∀ᶠ θ in 𝓝 0, F θ = c) : ∀ θ, F θ = c := by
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
  exact fun t ↦ (he t).trans (sub_eq_zero.mp (hv (-t)))
#print axioms arc_unique
end Grassmannian.Surfaces
open Lean
run_cmd do
  let env ← getEnv
  let mut count : Nat := 0
  let mut objects : Nat := 0
  for (n,ci) in env.constants.map₂.toList do
    unless ci.isTheorem do continue
    let some e := ci.value? (allowOpaque := true) | throwError "no body for {n}"
    let size ← e.numObjs
    count := count + 1
    objects := objects + size
    if size > 800 then logInfo m!"{n} {size}"
  logInfo m!"all {count} {objects}"
