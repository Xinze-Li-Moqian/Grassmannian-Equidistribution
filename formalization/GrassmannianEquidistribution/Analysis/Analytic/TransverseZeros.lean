module

public import TauCeti.Analysis.Analytic.IteratedDeriv
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.Constructions
public import Mathlib.Analysis.Complex.Basic

/-! # Analytic functions with accumulating off-axis zeros

Repeated Rolle arguments suffice. At every stage the identity theorem
along the axis supplies the endpoint equality needed for the next stage.
-/

@[expose] public noncomputable section

open Filter Set Metric
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

variable {s t : Set ℝ} {x : ℝ}

/-- Off-axis zeros approach the marked point on the horizontal axis. -/
def offAxisZeros {F : Type*} [Zero F] (f : ℝ × ℝ → F) (x : ℝ) : Prop :=
  (x,0) ∈ closure {p | p.2 ≠ 0 ∧ f p = 0}

theorem offAxisZeros.deriv {f : ℝ × ℝ → ℝ} (h : offAxisZeros f x)
    (hs : IsOpen s) (ht : IsOpen t) (hx : x ∈ s) (h0 : 0 ∈ t)
    (hc : ContinuousOn f (s ×ˢ t))
    (ha : ∀ y ∈ s, f (y,0) = 0) :
    offAxisZeros (fun p ↦ _root_.deriv (fun y ↦ f (p.1,y)) p.2) x := by
  obtain ⟨δ,hδ,hd⟩ := Metric.isOpen_iff.mp (hs.prod ht) (x,0) ⟨hx,h0⟩
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨⟨a,b⟩,⟨hb,hz⟩,hab⟩ := Metric.mem_closure_iff.mp h (min ε δ) (lt_min hε hδ)
  rw [dist_comm] at hab
  have hdab : dist a x < min ε δ ∧ |b| < min ε δ := by
    simpa only [Prod.dist_eq,Real.dist_eq,sub_zero,max_lt_iff] using hab
  have hs' : a ∈ s := (hd (show (a,b) ∈ ball (x,0) δ from
    hab.trans_le (min_le_right ..))).1
  have hm (z : ℝ) (hz : |z| ≤ |b|) : dist (a,z) (x,(0 : ℝ)) < min ε δ := by
    rw [Prod.dist_eq,max_lt_iff]
    exact ⟨hdab.1, by simpa only [Real.dist_eq,sub_zero] using hz.trans_lt hdab.2⟩
  have hcont : ContinuousOn (fun y ↦ f (a,y)) {y | |y| ≤ |b|} :=
    hc.comp (continuous_const.prodMk continuous_id).continuousOn fun y hy ↦
      hd ((hm y hy).trans_le (min_le_right ..))
  rcases lt_or_gt_of_ne (show b ≠ 0 from hb) with hneg | hpos
  · obtain ⟨z,hz',hd'⟩ := exists_deriv_eq_zero hneg
      (hcont.mono (fun y hy ↦ by
        change |y| ≤ |b|
        rw [abs_of_nonpos hy.2,abs_of_neg hneg]
        exact neg_le_neg hy.1)) (hz.trans (ha a hs').symm)
    have hle := show |z| ≤ |b| by
      rw [abs_of_neg hz'.2,abs_of_neg hneg]
      exact neg_le_neg hz'.1.le
    exact ⟨(a,z),⟨hz'.2.ne,hd'⟩,by rw [dist_comm]; exact (hm z hle).trans_le (min_le_left ..)⟩
  · obtain ⟨z,hz',hd'⟩ := exists_deriv_eq_zero hpos
      (hcont.mono (fun y hy ↦ by
        change |y| ≤ |b|
        rw [abs_of_nonneg hy.1,abs_of_pos hpos]
        exact hy.2)) ((ha a hs').trans hz.symm)
    have hle := show |z| ≤ |b| by
      rw [abs_of_pos hz'.1,abs_of_pos hpos]
      exact hz'.2.le
    exact ⟨(a,z),⟨hz'.1.ne',hd'⟩,by rw [dist_comm]; exact (hm z hle).trans_le (min_le_left ..)⟩

theorem offAxisZeros.zero {f : ℝ × ℝ → ℝ} (h : offAxisZeros f x)
    (hc : ContinuousAt f (x,0)) : f (x,0) = 0 := by
  by_contra hn
  have he := hc.eventually_ne hn
  exact (mem_closure_iff_frequently.mp h).and_eventually he |>.exists.elim
    fun _ h' ↦ h'.2 h'.1.2

/-- Real analytic identity on a rectangle from off-axis zeros accumulating
at a nonisolated family of points of the axis. -/
theorem analytic_rectangle_zero {f : ℝ × ℝ → ℝ} (hs : IsOpen s) (ht : IsOpen t)
    (hsc : IsPreconnected s) (htc : IsPreconnected t) (hx : x ∈ s) (h0 : 0 ∈ t)
    (hf : AnalyticOnNhd ℝ f (s ×ˢ t))
    (hz : ∃ᶠ a in 𝓝[≠] x, offAxisZeros f a) :
    EqOn f 0 (s ×ˢ t) := by
  let D (n : ℕ) (p : ℝ × ℝ) := iteratedDeriv n (fun y ↦ f (p.1,y)) p.2
  have hd (n) : AnalyticOnNhd ℝ (D n) (s ×ˢ t) :=
    fun p hp ↦ (hf p hp).iteratedDeriv_snd n
  have hmem : ∀ᶠ a in 𝓝[≠] x, a ∈ s := (hs.eventually_mem hx).filter_mono nhdsWithin_le_nhds
  have haxis (n : ℕ) (hn : ∃ᶠ a in 𝓝[≠] x, offAxisZeros (D n) a) :
      ∀ a ∈ s, D n (a,0) = 0 := by
    have ha : AnalyticOnNhd ℝ (fun a ↦ D n (a,0)) s :=
      fun a h ↦ (hd n (a,0) ⟨h,h0⟩).curry_left
    have hh := (hn.and_eventually hmem).mono fun a h ↦
      h.1.zero (hd n (a,0) ⟨h.2,h0⟩).continuousAt
    exact fun _ h ↦ ha.eqOn_zero_of_preconnected_of_frequently_eq_zero hsc hx hh h
  have hcl : ∀ n, ∃ᶠ a in 𝓝[≠] x, offAxisZeros (D n) a := by
    intro n
    induction n with
    | zero => simpa [D,iteratedDeriv_zero] using hz
    | succ n ih =>
      refine (ih.and_eventually hmem).mono fun a h ↦ ?_
      have h' := h.1.deriv hs ht h.2 h0 (hd n).continuousOn (haxis n ih)
      simpa only [D,iteratedDeriv_succ] using h'
  rintro ⟨a,b⟩ ⟨ha,hb⟩
  have hy : AnalyticOnNhd ℝ (fun y ↦ f (a,y)) t :=
    fun y h ↦ (hf (a,y) ⟨ha,h⟩).curry_right
  have hlo : analyticOrderAt (fun y ↦ f (a,y)) 0 = ⊤ :=
    ENat.eq_top_iff_forall_ge.mpr fun n ↦
      (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero (hy 0 h0)).mpr fun i _ ↦
        haxis i (hcl i) a ha
  exact hy.eqOn_zero_of_preconnected_of_eventuallyEq_zero htc h0 (analyticOrderAt_eq_top.mp hlo) hb

/-- A transverse family of level crossings forces the complex analytic germ
(real independent variables) to be constant. No algebraic preparation theorem
or holomorphicity in the two coordinates is needed. -/
theorem analytic_constant_at_crossings {f : ℝ × ℝ → ℂ} (c : ℂ)
    (hf : AnalyticAt ℝ f (0,0))
    (h : ∃ᶠ a in 𝓝[≠] (0 : ℝ), (a,0) ∈ closure {p : ℝ × ℝ | p.2 ≠ 0 ∧ f p = c}) :
    ∀ᶠ p in 𝓝 ((0,0) : ℝ × ℝ), f p = c := by
  obtain ⟨s,hs,t,ht,hst⟩ := mem_nhds_prod_iff.mp hf.eventually_analyticAt
  obtain ⟨r,hr,hsr⟩ := Metric.mem_nhds_iff.mp hs
  obtain ⟨d,hd,htd⟩ := Metric.mem_nhds_iff.mp ht
  have he (L : ℂ →L[ℝ] ℝ) :
      ∀ᶠ p in 𝓝 ((0,0) : ℝ × ℝ), L (f p - c) = 0 := by
    have hh : AnalyticOnNhd ℝ (fun p ↦ L (f p - c)) (ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d) := by
      intro p hp
      have hp' : AnalyticAt ℝ f p := hst ⟨hsr hp.1,htd hp.2⟩
      exact (L.analyticAt _).comp (hp'.sub analyticAt_const)
    have hz : ∃ᶠ a in 𝓝[≠] (0 : ℝ), offAxisZeros (fun p ↦ L (f p - c)) a :=
      h.mono fun a ha ↦ by
        unfold offAxisZeros
        refine closure_mono (s := {p : ℝ × ℝ | p.2 ≠ 0 ∧ f p = c}) ?_ ha
        exact fun p hp ↦ ⟨hp.1,by simp [hp.2]⟩
    have hz' := analytic_rectangle_zero isOpen_ball isOpen_ball
      (convex_ball _ _).isPreconnected (convex_ball _ _).isPreconnected
      (mem_ball_self hr) (mem_ball_self hd) hh hz
    exact ((isOpen_ball.prod isOpen_ball).eventually_mem
      (show ((0,0) : ℝ × ℝ) ∈ ball 0 r ×ˢ ball 0 d from
        ⟨mem_ball_self hr,mem_ball_self hd⟩)).mono fun _ hp ↦ hz' hp
  filter_upwards [he Complex.reCLM, he Complex.imCLM] with p hp hq
  exact sub_eq_zero.mp (Complex.ext hp hq)

end GrassmannianEquidistribution

