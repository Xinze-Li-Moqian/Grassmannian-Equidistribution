module

public import Mathlib.Analysis.Analytic.Basic
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import TauCeti.Analysis.Analytic.IteratedDeriv

/-! # Vanishing at accumulating crossings by repeated Rolle's theorem -/

open Filter Set Metric
open scoped Topology

namespace Grassmannian.Surfaces

local notation "Plane" => ℝ × ℝ

/-- Each vertical segment joining an off-axis zero to the zero axis
contains an off-axis zero of the vertical derivative. -/
private theorem rolle_crossing {f : Plane → ℝ} {x : ℝ} {U : Set Plane}
    (hU : U ∈ 𝓝 (x, (0 : ℝ))) (hf : ContinuousOn f U)
    (hz : ∀ u, (u, (0 : ℝ)) ∈ U → f (u, 0) = 0)
    (hx : (x, (0 : ℝ)) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    (x, (0 : ℝ)) ∈ closure {p : Plane | p.2 ≠ 0 ∧ deriv (fun y ↦ f (p.1, y)) p.2 = 0} := by
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp (inter_mem hU (ball_mem_nhds _ hε))
  obtain ⟨⟨u,v⟩, ⟨hv, hzero⟩, hdist⟩ := Metric.mem_closure_iff.mp hx δ hδ
  have hseg (t : ℝ) (ht : t ∈ uIcc 0 v) : (u,t) ∈ U ∩ ball (x, 0) ε := by
    apply hball
    rw [mem_ball, dist_comm, Prod.dist_eq]
    rw [Prod.dist_eq] at hdist
    exact lt_of_le_of_lt (max_le_max le_rfl (Real.dist_le_of_mem_uIcc left_mem_uIcc ht)) hdist
  have hcont : ContinuousOn (fun t ↦ f (u, t)) (uIcc 0 v) :=
    hf.comp (continuous_const.prodMk continuous_id).continuousOn fun _ ht ↦ (hseg _ ht).1
  have hEq : f (u, 0) = f (u, v) := (hz u (hseg 0 left_mem_uIcc).1).trans hzero.symm
  change v ≠ 0 at hv
  rcases hv.lt_or_gt with h | h
  · rw [uIcc_of_ge h.le] at hcont
    obtain ⟨t, ht, hder⟩ := exists_deriv_eq_zero h hcont hEq.symm
    exact ⟨(u,t), ⟨ht.2.ne, hder⟩, (dist_comm _ _).trans_lt
      (hseg t (by rw [uIcc_of_ge h.le]; exact Ioo_subset_Icc_self ht)).2⟩
  · rw [uIcc_of_le h.le] at hcont
    obtain ⟨t, ht, hder⟩ := exists_deriv_eq_zero h hcont hEq
    exact ⟨(u,t), ⟨ht.1.ne', hder⟩, (dist_comm _ _).trans_lt
      (hseg t (Icc_subset_uIcc (Ioo_subset_Icc_self ht))).2⟩

/-- Off-axis zeros accumulating at nonzero axis points arbitrarily close to
the origin force every vertical derivative to vanish on the same interval. -/
private theorem real_zero_germ (f : Plane → ℝ) (ha : AnalyticAt ℝ f 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0 : ℝ), (x, 0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ᶠ p in 𝓝 (0 : Plane), f p = 0 := by
  obtain ⟨s, hs, t, ht, hst⟩ := mem_nhds_prod_iff.mp ha.eventually_analyticAt
  obtain ⟨r, hr, hsr⟩ := Metric.mem_nhds_iff.mp hs
  obtain ⟨d, hd, htd⟩ := Metric.mem_nhds_iff.mp ht
  let U := ball (0 : ℝ) r ×ˢ ball (0 : ℝ) d
  have hU : IsOpen U := isOpen_ball.prod isOpen_ball
  have hf : AnalyticOnNhd ℝ f U := fun _ hp ↦ hst ⟨hsr hp.1, htd hp.2⟩
  let D (k : ℕ) (p : Plane) := iteratedDeriv k (fun y ↦ f (p.1, y)) p.2
  have hD (k : ℕ) : AnalyticOnNhd ℝ (D k) U := fun p hp ↦ (hf p hp).iteratedDeriv_snd k
  let Cross (k : ℕ) := ∃ᶠ x in 𝓝[≠] (0 : ℝ),
    (x, 0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ D k p = 0}
  have near : ∀ᶠ x in 𝓝[≠] (0 : ℝ), x ∈ ball (0 : ℝ) r :=
    (isOpen_ball.eventually_mem (mem_ball_self hr)).filter_mono nhdsWithin_le_nhds
  have axis (k) (hk : Cross k) : ∀ x ∈ ball (0 : ℝ) r, D k (x, 0) = 0 := by
    have hline : AnalyticOnNhd ℝ (fun x ↦ D k (x,0)) (ball (0 : ℝ) r) :=
      fun x h ↦ (hD k (x,0) ⟨h, mem_ball_self hd⟩).curry_left
    apply hline.eqOn_zero_of_preconnected_of_frequently_eq_zero
      (convex_ball _ _).isPreconnected (mem_ball_self hr)
    apply (hk.and_eventually near).mono
    rintro x ⟨hcl, hxr⟩
    by_contra hn
    have hc := (hD k (x,0) ⟨hxr, mem_ball_self hd⟩).continuousAt.eventually_ne hn
    obtain ⟨p, hp, hne⟩ := ((mem_closure_iff_frequently.mp hcl).and_eventually hc).exists
    exact hne hp.2
  have all (k) : Cross k := by
    induction k with
    | zero => simpa only [Cross, D, iteratedDeriv_zero] using hx
    | succ k ih =>
      apply (ih.and_eventually near).mono
      rintro x ⟨hcl, hxr⟩
      have h := rolle_crossing (hU.mem_nhds (show (x,0) ∈ U from ⟨hxr, mem_ball_self hd⟩))
        (hD k).continuousOn (fun u hu ↦ axis k ih u hu.1) hcl
      simpa only [D, iteratedDeriv_succ] using h
  filter_upwards [hU.mem_nhds (show (0 : Plane) ∈ U from ⟨mem_ball_self hr, mem_ball_self hd⟩)]
    with p hp
  have hy : AnalyticOnNhd ℝ (fun y ↦ f (p.1, y)) (ball (0 : ℝ) d) :=
    fun y h ↦ (hf (p.1,y) ⟨hp.1, h⟩).curry_right
  have hord : analyticOrderAt (fun y ↦ f (p.1, y)) 0 = ⊤ :=
    ENat.eq_top_iff_forall_ge.mpr fun n ↦
      (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero (hy 0 (mem_ball_self hd))).mpr
        fun k _ ↦ axis k (all k) p.1 hp.1
  exact hy.eqOn_zero_of_preconnected_of_eventuallyEq_zero (convex_ball _ _).isPreconnected
    (mem_ball_self hd) (analyticOrderAt_eq_top.mp hord) hp.2

/-- The crossing condition alone suffices, since continuity and one-dimensional
analyticity recover vanishing on the axis. Apply real Rolle to the squared modulus. -/
public theorem zeroGerm_of_crossings
    (f : Plane → ℂ) (ha : AnalyticAt ℝ f 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0 : ℝ), (x,0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ᶠ p in 𝓝 (0 : Plane), f p = 0 := by
  have hr := (Complex.reCLM.analyticAt _).comp ha
  have hi := (Complex.imCLM.analyticAt _).comp ha
  have h : AnalyticAt ℝ (fun p ↦ Complex.normSq (f p)) 0 := (hr.mul hr).add (hi.mul hi)
  simpa only [Complex.normSq_eq_zero] using real_zero_germ _ h (by
    simpa only [Complex.normSq_eq_zero] using hx)

/-- Original formulation with explicit vanishing along the axis. -/
public theorem zeroGerm
    (f : Plane → ℂ) (ha : AnalyticAt ℝ f 0) (hz : ∀ᶠ x in 𝓝 (0:ℝ), f (x,0) = 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0:ℝ), (x,0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ᶠ p in 𝓝 (0:Plane), f p = 0 := by
  clear hz
  exact zeroGerm_of_crossings f ha hx

end Grassmannian.Surfaces
