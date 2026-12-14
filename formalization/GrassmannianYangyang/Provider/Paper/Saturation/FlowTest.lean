module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianEquidistribution.Dynamics.Flow.AnalyticMotion
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Overlap
import Mathlib.Analysis.Calculus.ContDiff.Bounds
import Mathlib.Analysis.Calculus.MeanValue

/-!
# Flow invariance of weak first integrals and analyticity of geodesic time maps

Provides the reusable Step 1 & Step 2 building blocks for `GE-S3-saturate`:
1. `smoothTest_comp_flow`: precomposing a `SmoothTest o` with `Φ t` is a `SmoothTest o`.
2. `global_flow_invariance`: any distribution `u` satisfying `WeakFirstIntegral o u` satisfies
   `u (fun z ↦ f (Φ t z)) = u f` for every `SmoothTest o f` and `t : ℝ`.
3. `analytic_timeMap`: for any `c d : AngularFrame o ω`, `z ∈ c.source`, and `Φ t z ∈ d.source`,
   the chart time map `c.timeMap L d t` is real-analytic at `c.chart L z`.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module Metric
open scoped ContDiff Manifold Topology RealInnerProductSpace

namespace GrassmannianYangyang.Provider.Saturation

open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal

section GeneralCalculus

/-- Base case (`k = 1`, universe-polymorphic): for a smooth joint function `G : ℝ × E → F` on an
open set `U`, `p ↦ fderiv ℝ (fun y ↦ G (p.1, y)) p.2` is smooth on `U` and `deriv` in `t` commutes
with `fderiv` in `x`. -/
private theorem hasDerivAt_fderiv_slice
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    {U : Set (ℝ × E)} (hU : IsOpen U) {G : ℝ × E → F} (hG : ContDiffOn ℝ ∞ G U) :
    ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ fderiv ℝ (fun y ↦ G (p.1, y)) p.2) U ∧
    ∀ {s : ℝ} {x : E}, (s, x) ∈ U →
      HasDerivAt (fun t ↦ fderiv ℝ (fun y ↦ G (t, y)) x)
        (fderiv ℝ (fun y ↦ deriv (fun t ↦ G (t, y)) s) x) s := by
  let G1 : ℝ × E → (E →L[ℝ] F) := fun p ↦ fderiv ℝ (fun y ↦ G (p.1, y)) p.2
  have hG1_eq : ∀ p ∈ U, G1 p = (fderiv ℝ G p).comp (ContinuousLinearMap.inr ℝ ℝ E) := by
    intro p hp'
    have hGa := (hG.contDiffAt (hU.mem_nhds hp')).differentiableAt (by simp)
    have hcomp := hGa.hasFDerivAt.comp p.2 ((hasFDerivAt_const p.1 p.2).prodMk (hasFDerivAt_id p.2))
    have heq : (G ∘ fun y : E ↦ (p.1, id y)) = fun y ↦ G (p.1, y) := rfl
    rw [heq] at hcomp
    exact hcomp.fderiv
  have hG1_cd : ContDiffOn ℝ ∞ G1 U := by
    have hfG : ContDiffOn ℝ ∞ (fderiv ℝ G) U := fun p hp' ↦
      ((hG.contDiffAt (hU.mem_nhds hp')).fderiv_right (m := ∞) (by simp)).contDiffWithinAt
    have hcomp_clm : ContDiffOn ℝ ∞
        (fun p : ℝ × E ↦ (fderiv ℝ G p).comp (ContinuousLinearMap.inr ℝ ℝ E)) U :=
      ((ContinuousLinearMap.compL ℝ E (ℝ × E) F).flip
        (ContinuousLinearMap.inr ℝ ℝ E)).contDiff.comp_contDiffOn hfG
    exact hcomp_clm.congr hG1_eq
  refine ⟨hG1_cd, fun {s x} hp ↦ ?_⟩
  have hdiff_t : DifferentiableAt ℝ (fun t ↦ G1 (t, x)) s :=
    ((hG1_cd.contDiffAt (hU.mem_nhds hp)).differentiableAt (by simp)).comp s
      (differentiableAt_id.prodMk (differentiableAt_const x))
  have hsymm_eq :
      deriv (fun t ↦ G1 (t, x)) s = fderiv ℝ (fun y ↦ deriv (fun t ↦ G (t, y)) s) x := by
    let p : ℝ × E := (s, x)
    have hGa : ContDiffAt ℝ ∞ G p := hG.contDiffAt (hU.mem_nhds hp)
    have hsymm := (hGa.of_le (by simp : (2 : ℕ∞) ≤ ∞)).isSymmSndFDerivAt (by simp)
    have hdiff_fd : DifferentiableAt ℝ (fderiv ℝ G) p :=
      (hGa.fderiv_right (m := 1) (by simp)).differentiableAt (by simp)
    ext v
    have hL (u w : ℝ × E) : fderiv ℝ (fun q ↦ fderiv ℝ G q u) p w =
        fderiv ℝ (fderiv ℝ G) p w u := by
      have h1 := (ContinuousLinearMap.apply ℝ F u).hasFDerivAt.comp p hdiff_fd.hasFDerivAt
      exact congrArg (fun T : ℝ × E →L[ℝ] F ↦ T w) h1.fderiv
    have hmem_t : ∀ᶠ t in 𝓝 s, (t, x) ∈ U :=
      (continuousAt_id.prodMk continuousAt_const).preimage_mem_nhds (hU.mem_nhds hp)
    have hmem_y : ∀ᶠ y in 𝓝 x, (s, y) ∈ U :=
      (continuousAt_const.prodMk continuousAt_id).preimage_mem_nhds (hU.mem_nhds hp)
    have hLHS : (deriv (fun t ↦ G1 (t, x)) s) v =
        fderiv ℝ (fun q ↦ fderiv ℝ G q (0, v)) p (1, 0) := by
      have hG1v : ∀ᶠ t in 𝓝 s, G1 (t, x) v = fderiv ℝ G (t, x) (0, v) := by
        filter_upwards [hmem_t] with t ht
        rw [hG1_eq (t, x) ht]; rfl
      have h1 : HasDerivAt (fun t ↦ G1 (t, x) v) ((deriv (fun t ↦ G1 (t, x)) s) v) s :=
        (ContinuousLinearMap.apply ℝ F v).hasFDerivAt.comp_hasDerivAt s hdiff_t.hasDerivAt
      have hdiff_q : DifferentiableAt ℝ (fun q ↦ fderiv ℝ G q (0, v)) p := by
        change DifferentiableAt ℝ (⇑(ContinuousLinearMap.apply ℝ F (0, v)) ∘ fderiv ℝ G) p
        exact ((ContinuousLinearMap.apply ℝ F (0, v)).contDiff.contDiffAt.comp p
          (hGa.fderiv_right (m := 1) (by simp))).differentiableAt (by simp)
      have h2 := (hdiff_q.hasFDerivAt.comp s
        ((hasFDerivAt_id s).prodMk (hasFDerivAt_const x s))).hasDerivAt
      have h2' : HasDerivAt (fun t ↦ fderiv ℝ G (t, x) (0, v))
          (fderiv ℝ (fun q ↦ fderiv ℝ G q (0, v)) p (1, 0)) s := by
        have hfn : ((fun q ↦ fderiv ℝ G q (0, v)) ∘ fun t : ℝ ↦ (id t, x)) =
            fun t ↦ fderiv ℝ G (t, x) (0, v) := rfl
        rw [hfn] at h2
        simpa using h2
      exact (h1.congr_of_eventuallyEq (Filter.EventuallyEq.symm hG1v)).unique h2'
    have hRHS : fderiv ℝ (fun y ↦ deriv (fun t ↦ G (t, y)) s) x v =
        fderiv ℝ (fun q ↦ fderiv ℝ G q (1, 0)) p (0, v) := by
      have hGt : ∀ᶠ y in 𝓝 x, deriv (fun t ↦ G (t, y)) s = fderiv ℝ G (s, y) (1, 0) := by
        filter_upwards [hmem_y] with y hy
        have hGy := (hG.contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp)
        have h2 := (hGy.hasFDerivAt.comp s
          ((hasFDerivAt_id s).prodMk (hasFDerivAt_const y s))).hasDerivAt
        have h2' : HasDerivAt (fun t ↦ G (t, y)) (fderiv ℝ G (s, y) (1, 0)) s := by
          have hfn : (G ∘ fun t : ℝ ↦ (id t, y)) = fun t ↦ G (t, y) := rfl
          rw [hfn] at h2
          simpa using h2
        exact h2'.deriv
      have hdiff_q : DifferentiableAt ℝ (fun q ↦ fderiv ℝ G q (1, 0)) p := by
        change DifferentiableAt ℝ (⇑(ContinuousLinearMap.apply ℝ F (1, 0)) ∘ fderiv ℝ G) p
        exact ((ContinuousLinearMap.apply ℝ F (1, 0)).contDiff.contDiffAt.comp p
          (hGa.fderiv_right (m := 1) (by simp))).differentiableAt (by simp)
      have h2 := hdiff_q.hasFDerivAt.comp x ((hasFDerivAt_const s x).prodMk (hasFDerivAt_id x))
      have h2' := h2.congr_of_eventuallyEq hGt
      have := congrArg (fun T : E →L[ℝ] F ↦ T v) h2'.fderiv
      simpa using this
    rw [hLHS, hRHS, hL (0, v) (1, 0), hL (1, 0) (0, v)]
    exact hsymm (1, 0) (0, v)
  rw [← hsymm_eq]
  exact hdiff_t.hasDerivAt

/-- Commutation of `deriv` in a real parameter `s` and `iteratedFDeriv` in `x : E` for a smooth
joint function `G : ℝ × E → F` on an open product. -/
private theorem hasDerivAt_iteratedFDeriv_slice
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    {U : Set (ℝ × E)} (hU : IsOpen U) {G : ℝ × E → F} (hG : ContDiffOn ℝ ∞ G U) :
    ∀ (k : ℕ),
      ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ iteratedFDeriv ℝ k (fun y ↦ G (p.1, y)) p.2) U ∧
      ∀ {s : ℝ} {x : E}, (s, x) ∈ U →
        HasDerivAt (fun t ↦ iteratedFDeriv ℝ k (fun y ↦ G (t, y)) x)
          (iteratedFDeriv ℝ k (fun y ↦ deriv (fun t ↦ G (t, y)) s) x) s := by
  intro k
  induction k with
  | zero =>
    let e0 : F ≃L[ℝ] ContinuousMultilinearMap ℝ (fun _ : Fin 0 ↦ E) F :=
      (continuousMultilinearCurryFin0 ℝ E F).symm
    have h0 (t : ℝ) (y : E) : iteratedFDeriv ℝ 0 (fun w ↦ G (t, w)) y = e0 (G (t, y)) := by
      ext m; simp [e0, iteratedFDeriv_zero_apply]
    refine ⟨?_, fun {s x} hp ↦ ?_⟩
    · have hfn : (fun p : ℝ × E ↦ iteratedFDeriv ℝ 0 (fun y ↦ G (p.1, y)) p.2) = e0 ∘ G := by
        ext p m; exact congrArg (fun T ↦ T m) (h0 p.1 p.2)
      rw [hfn]
      exact e0.contDiff.comp_contDiffOn hG
    · have hGa : ContDiffAt ℝ ∞ G (s, x) := hG.contDiffAt (hU.mem_nhds hp)
      have hd : HasDerivAt (fun t ↦ G (t, x)) (deriv (fun t ↦ G (t, x)) s) s :=
        ((hGa.differentiableAt (by simp)).comp s
          (differentiableAt_id.prodMk (differentiableAt_const x))).hasDerivAt
      have h0' : iteratedFDeriv ℝ 0 (fun y ↦ deriv (fun t ↦ G (t, y)) s) x =
          e0 (deriv (fun t ↦ G (t, x)) s) := by
        ext m; simp [e0, iteratedFDeriv_zero_apply]
      simp_rw [h0, h0']
      exact e0.hasFDerivAt.comp_hasDerivAt s hd
  | succ k ih =>
    rcases ih with ⟨hGk_cd, hGk_d⟩
    let Gk : ℝ × E → ContinuousMultilinearMap ℝ (fun _ : Fin k ↦ E) F :=
      fun p ↦ iteratedFDeriv ℝ k (fun y ↦ G (p.1, y)) p.2
    obtain ⟨hfd_cd, hfd_d⟩ := hasDerivAt_fderiv_slice hU hGk_cd
    let ec := (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (k + 1) ↦ E) F).symm
    have hsucc (t : ℝ) (y : E) :
        iteratedFDeriv ℝ (k + 1) (fun w ↦ G (t, w)) y =
          ec (fderiv ℝ (fun w ↦ Gk (t, w)) y) := by
      ext m
      simp only [ec, iteratedFDeriv_succ_eq_comp_left, Gk,
        continuousMultilinearCurryLeftEquiv_symm_apply, Function.comp_apply]
    refine ⟨?_, fun {s x} hp ↦ ?_⟩
    · have hfn : (fun p : ℝ × E ↦ iteratedFDeriv ℝ (k + 1) (fun y ↦ G (p.1, y)) p.2) =
          ec ∘ (fun p : ℝ × E ↦ fderiv ℝ (fun y ↦ Gk (p.1, y)) p.2) := by
        ext p m; exact congrArg (fun T ↦ T m) (hsucc p.1 p.2)
      rw [hfn]
      exact ec.contDiff.comp_contDiffOn hfd_cd
    · have hev : (fun y ↦ deriv (fun t ↦ Gk (t, y)) s) =ᶠ[𝓝 x]
          (fun y ↦ iteratedFDeriv ℝ k (fun w ↦ deriv (fun t ↦ G (t, w)) s) y) := by
        have hmem_y : ∀ᶠ y in 𝓝 x, (s, y) ∈ U :=
          (continuousAt_const.prodMk continuousAt_id).preimage_mem_nhds (hU.mem_nhds hp)
        filter_upwards [hmem_y] with y hy
        exact (hGk_d hy).deriv
      have hsucc_deriv :
          iteratedFDeriv ℝ (k + 1) (fun y ↦ deriv (fun t ↦ G (t, y)) s) x =
            ec (fderiv ℝ (fun y ↦ deriv (fun t ↦ Gk (t, y)) s) x) := by
        rw [hev.fderiv_eq]
        ext m
        simp only [ec, iteratedFDeriv_succ_eq_comp_left,
          continuousMultilinearCurryLeftEquiv_symm_apply, Function.comp_apply]
      simp_rw [hsucc, hsucc_deriv]
      exact ec.hasFDerivAt.comp_hasDerivAt s (hfd_d hp)

/-- Time derivative of a jointly smooth function `G : ℝ × E → ℂ` on an open set `U` is smooth. -/
private theorem contDiffOn_deriv_slice {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {U : Set (ℝ × E)} (hU : IsOpen U) {G : ℝ × E → ℂ} (hG : ContDiffOn ℝ ∞ G U) :
    ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ deriv (fun r ↦ G (r, p.2)) p.1) U := by
  have hfG : ContDiffOn ℝ ∞ (fderiv ℝ G) U := fun p hp' ↦
    ((hG.contDiffAt (hU.mem_nhds hp')).fderiv_right (m := ∞) (by simp)).contDiffWithinAt
  have hcomp_clm : ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ fderiv ℝ G p ((1 : ℝ), (0 : E))) U := by
    let ev : ((ℝ × E) →L[ℝ] ℂ) →L[ℝ] ℂ := ContinuousLinearMap.apply ℝ ℂ ((1 : ℝ), (0 : E))
    exact ev.contDiff.comp_contDiffOn hfG
  refine hcomp_clm.congr fun p hp ↦ ?_
  have hGa := (hG.contDiffAt (hU.mem_nhds hp)).differentiableAt (by simp)
  have h2 := (hGa.hasFDerivAt.comp p.1
    ((hasFDerivAt_id p.1).prodMk (hasFDerivAt_const p.2 p.1))).hasDerivAt
  have h2' : HasDerivAt (fun r ↦ G (r, p.2)) (fderiv ℝ G p (1, 0)) p.1 := by
    have hfn : (G ∘ fun r : ℝ ↦ (id r, p.2)) = fun r ↦ G (r, p.2) := rfl
    rw [hfn] at h2
    simpa using h2
  exact h2'.deriv

/-- Mean-value convergence of the `k`-th spatial derivative of the difference quotient
`(G(h_n, w) - G(0, w)) / h_n - ∂_t G(0, w)` near `(0, y)` for a jointly smooth `G : ℝ × E → ℂ`. -/
private theorem eventually_norm_iteratedFDeriv_slope_lt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {δ : ℝ} (hδ : 0 < δ) {y : E} {G : ℝ × E → ℂ}
    (hG : ContDiffOn ℝ ∞ G (ball (0 : ℝ) δ ×ˢ ball y δ))
    {h : ℕ → ℝ} (hh0 : Tendsto h atTop (𝓝 0)) (hh_ne : ∀ᶠ n in atTop, h n ≠ 0)
    (k : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ r' > 0, r' ≤ δ ∧ ∀ᶠ n in atTop, ∀ w ∈ ball y r',
      ‖iteratedFDeriv ℝ k
          (fun u ↦ (h n : ℂ)⁻¹ * (G (h n, u) - G (0, u)) - deriv (fun r ↦ G (r, u)) 0) w‖ < ε := by
  let U : Set (ℝ × E) := ball (0 : ℝ) δ ×ˢ ball y δ
  have hU_open : IsOpen U := isOpen_ball.prod isOpen_ball
  let G_t : ℝ × E → ℂ := fun p ↦ deriv (fun r ↦ G (r, p.2)) p.1
  have hGt_cd : ContDiffOn ℝ ∞ G_t U := contDiffOn_deriv_slice hU_open hG
  let F_k : ℝ × E → ContinuousMultilinearMap ℝ (fun _ : Fin k ↦ E) ℂ :=
    fun p ↦ iteratedFDeriv ℝ k (fun u ↦ G_t (p.1, u)) p.2
  have hGt_cont : ContinuousAt F_k ((0 : ℝ), y) :=
    ((hasDerivAt_iteratedFDeriv_slice hU_open hGt_cd k).1.contDiffAt
      (hU_open.mem_nhds ⟨mem_ball_self hδ, mem_ball_self hδ⟩)).continuousAt
  obtain ⟨r, hr, hr_ball⟩ := Metric.mem_nhds_iff.mp
    (hGt_cont.preimage_mem_nhds (Metric.ball_mem_nhds _ (by positivity : 0 < ε / 4)))
  let r' := min r δ
  have hr' : 0 < r' := lt_min hr hδ
  refine ⟨r', hr', min_le_right _ _, ?_⟩
  filter_upwards [hh0.eventually (ball_mem_nhds 0 hr'), hh_ne] with n hn_r hn_ne w hw
  have hw_δ : w ∈ ball y δ := ball_subset_ball (min_le_right _ _) hw
  have hw_r : w ∈ ball y r := ball_subset_ball (min_le_left _ _) hw
  have hn_δ : h n ∈ ball (0 : ℝ) δ := ball_subset_ball (min_le_right _ _) hn_r
  have hlin_eq : iteratedFDeriv ℝ k
        (fun u ↦ (h n : ℂ)⁻¹ * (G (h n, u) - G (0, u)) - deriv (fun r ↦ G (r, u)) 0) w =
      (h n : ℂ)⁻¹ • (iteratedFDeriv ℝ k (fun u ↦ G (h n, u)) w -
        iteratedFDeriv ℝ k (fun u ↦ G (0, u)) w) -
      iteratedFDeriv ℝ k (fun u ↦ G_t (0, u)) w := by
    let f1 : E → ℂ := fun u ↦ G (h n, u)
    let f2 : E → ℂ := fun u ↦ G (0, u)
    let f3 : E → ℂ := fun u ↦ G_t (0, u)
    have h1 : ContDiffAt ℝ k f1 w :=
      ((hG.contDiffAt (hU_open.mem_nhds ⟨hn_δ, hw_δ⟩)).comp w
        (contDiffAt_const.prodMk contDiffAt_id)).of_le (by simp)
    have h2 : ContDiffAt ℝ k f2 w :=
      ((hG.contDiffAt (hU_open.mem_nhds ⟨mem_ball_self hδ, hw_δ⟩)).comp w
        (contDiffAt_const.prodMk contDiffAt_id)).of_le (by simp)
    have h3 : ContDiffAt ℝ k f3 w :=
      ((hGt_cd.contDiffAt (hU_open.mem_nhds ⟨mem_ball_self hδ, hw_δ⟩)).comp w
        (contDiffAt_const.prodMk contDiffAt_id)).of_le (by simp)
    have hsub1 : iteratedFDeriv ℝ k (fun u ↦ (h n : ℂ)⁻¹ • (f1 u - f2 u) - f3 u) w =
        iteratedFDeriv ℝ k (fun u ↦ (h n : ℂ)⁻¹ • (f1 u - f2 u)) w - iteratedFDeriv ℝ k f3 w :=
      iteratedFDeriv_sub_apply ((h1.sub h2).const_smul (h n : ℂ)⁻¹) h3
    have hsub2 : iteratedFDeriv ℝ k (fun u ↦ (h n : ℂ)⁻¹ • (f1 u - f2 u)) w =
        (h n : ℂ)⁻¹ • iteratedFDeriv ℝ k (fun u ↦ f1 u - f2 u) w :=
      iteratedFDeriv_const_smul_apply (a := (h n : ℂ)⁻¹) (h1.sub h2)
    have hsub3 : iteratedFDeriv ℝ k (fun u ↦ f1 u - f2 u) w =
        iteratedFDeriv ℝ k f1 w - iteratedFDeriv ℝ k f2 w :=
      iteratedFDeriv_sub_apply h1 h2
    exact hsub1.trans (by rw [hsub2, hsub3])
  rw [hlin_eq]
  let H_w : ℝ → ContinuousMultilinearMap ℝ (fun _ : Fin k ↦ E) ℂ :=
    fun t ↦ iteratedFDeriv ℝ k (fun u ↦ G (t, u)) w -
      (t : ℂ) • iteratedFDeriv ℝ k (fun u ↦ G_t (0, u)) w
  have huIcc_sub : ∀ s ∈ uIcc (0 : ℝ) (h n), s ∈ ball (0 : ℝ) r' :=
    fun s hs ↦ (convex_ball (0 : ℝ) r').ordConnected.uIcc_subset (mem_ball_self hr') hn_r hs
  have hH_deriv : ∀ s ∈ uIcc (0 : ℝ) (h n),
      HasDerivWithinAt H_w (F_k (s, w) - F_k ((0 : ℝ), w)) (uIcc 0 (h n)) s := by
    intro s hs
    have hs_δ : s ∈ ball (0 : ℝ) δ := ball_subset_ball (min_le_right _ _) (huIcc_sub s hs)
    have hd1 := (hasDerivAt_iteratedFDeriv_slice hU_open hG k).2 ⟨hs_δ, hw_δ⟩
    have hd2 : HasDerivAt (fun t : ℝ ↦ (t : ℂ) • F_k ((0 : ℝ), w))
        ((1 : ℂ) • F_k ((0 : ℝ), w)) s :=
      (Complex.ofRealCLM.hasDerivAt (x := s)).smul_const (F_k ((0 : ℝ), w))
    rw [one_smul] at hd2
    exact (hd1.sub hd2).hasDerivWithinAt
  have hH_bound : ∀ s ∈ uIcc (0 : ℝ) (h n), ‖F_k (s, w) - F_k ((0 : ℝ), w)‖ ≤ ε / 2 := by
    intro s hs
    have hs_r : s ∈ ball (0 : ℝ) r := ball_subset_ball (min_le_left _ _) (huIcc_sub s hs)
    have hmem_s : (s, w) ∈ ball ((0 : ℝ), y) r := by
      rw [mem_ball, Prod.dist_eq, max_lt_iff]; exact ⟨mem_ball.mp hs_r, mem_ball.mp hw_r⟩
    have hmem_0 : ((0 : ℝ), w) ∈ ball ((0 : ℝ), y) r := by
      rw [mem_ball, Prod.dist_eq, max_lt_iff]
      exact ⟨mem_ball.mp (mem_ball_self hr), mem_ball.mp hw_r⟩
    have hdist_s : dist (F_k (s, w)) (F_k ((0 : ℝ), y)) < ε / 4 := mem_ball.mp (hr_ball hmem_s)
    have hdist_0 : dist (F_k ((0 : ℝ), w)) (F_k ((0 : ℝ), y)) < ε / 4 :=
      mem_ball.mp (hr_ball hmem_0)
    have htri := dist_triangle_right (F_k (s, w)) (F_k ((0 : ℝ), w)) (F_k ((0 : ℝ), y))
    rw [← dist_eq_norm]; linarith
  have hmvt := (convex_uIcc (0 : ℝ) (h n)).norm_image_sub_le_of_norm_hasDerivWithin_le
    hH_deriv hH_bound left_mem_uIcc right_mem_uIcc
  have hdiff_eq : (h n : ℂ)⁻¹ • (iteratedFDeriv ℝ k (fun u ↦ G (h n, u)) w -
        iteratedFDeriv ℝ k (fun u ↦ G (0, u)) w) - iteratedFDeriv ℝ k (fun u ↦ G_t (0, u)) w =
      (h n : ℂ)⁻¹ • (H_w (h n) - H_w 0) := by
    simp only [H_w, Complex.ofReal_zero, zero_smul, sub_zero, smul_sub]
    rw [smul_smul, inv_mul_cancel₀ (Complex.ofReal_ne_zero.mpr hn_ne), one_smul, sub_right_comm]
  rw [hdiff_eq, norm_smul, norm_inv, Complex.norm_real]
  have hhn_pos : 0 < ‖h n‖ := norm_pos_iff.mpr hn_ne
  calc ‖h n‖⁻¹ * ‖H_w (h n) - H_w 0‖
      ≤ ‖h n‖⁻¹ * ((ε / 2) * ‖h n - 0‖) := by gcongr
    _ = ε / 2 := by rw [sub_zero]; field_simp [hhn_pos.ne']
    _ < ε := half_lt_self hε

end GeneralCalculus

section FlowAndAnalyticity

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "SM" => GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M
local notation "Φ" => GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M

variable [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

/-- Downgrade an analytic `AngularFrame o ω` to a smooth `AngularFrame o ∞`. -/
def toSmoothFrame {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
    (c : AngularFrame o ω) : AngularFrame o ∞ :=
  ⟨c.center, c.U, c.isOpen, c.mem, c.sub, c.s, c.smooth_frame, c.ortho, c.pos, c.δ⟩

omit [CompactSpace M] [T2Space M] in
/-- `toSmoothFrame c` has the same chart map as `c`. -/
@[simp] theorem toSmoothFrame_chart (c : AngularFrame o ω) :
    (toSmoothFrame c).chart L = c.chart L := rfl

/-- Precomposing a `SmoothTest o` with `Φ t` yields a `SmoothTest o`. -/
theorem smoothTest_comp_flow {f : SM → ℂ} (hf : SmoothTest o f) (t : ℝ) :
    SmoothTest o (fun z ↦ f (Φ t z)) := by
  intro z c hz
  obtain ⟨d, hd, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o (Φ t z)
  have hmem_t : Φ t ((c.chart L).symm (c.chart L z)) ∈ d.source := by
    rwa [(c.chart L).left_inv hz]
  have hj := c.joint_flow L d (n := ∞) (p := (t, c.chart L z)) le_rfl (c.read_mem L hz) hmem_t
  have hmap : ContDiffAt ℝ ∞ (fun w : E ↦ d.chart L (Φ t ((c.chart L).symm w))) (c.chart L z) :=
    hj.comp (c.chart L z) (contDiffAt_const.prodMk contDiffAt_id)
  have hf_at : ContDiffAt ℝ ∞ (f ∘ (d.chart L).symm)
      (d.chart L (Φ t ((c.chart L).symm (c.chart L z)))) := by
    rw [(c.chart L).left_inv hz]
    exact hf (Φ t z) d hd
  refine (hf_at.comp (c.chart L z) hmap).congr_of_eventuallyEq ?_
  have hcont : ContinuousAt (fun w : E ↦ Φ t ((c.chart L).symm w)) (c.chart L z) :=
    ((Φ).continuous_toFun t).continuousAt.comp ((c.chart L).symm.continuousAt (c.read_mem L hz))
  filter_upwards [hcont.preimage_mem_nhds (d.open_source.mem_nhds hmem_t)]
    with w hw
  simp only [Function.comp_apply, (d.chart L).left_inv hw]

/-- `flowDerivative` of a `SmoothTest o` is a `SmoothTest o`. -/
private theorem smoothTest_flowDerivative {f : SM → ℂ} (hf : SmoothTest o f) :
    SmoothTest o (flowDerivative f) := by
  intro z
  let c := AngularFrame.atPoint o z
  have hz : z ∈ c.source := AngularFrame.mem_atPoint o z
  apply SmoothAtDirection.of_chart (c := toSmoothFrame c) hz
  have hf_cd : ContDiffAt ℝ ∞ (f ∘ (c.chart L).symm) (c.chart L z) :=
    hf z (toSmoothFrame c) hz
  have hX_cd : ContDiffAt ℝ ∞ (c.X L) (c.chart L z) :=
    ((c.analytic_XH L (c.read_mem L hz)).1.contDiffAt).of_le le_top
  have hclm : ContDiffAt ℝ ∞
      (fun w : E ↦ fderiv ℝ (f ∘ (c.chart L).symm) w (c.X L w)) (c.chart L z) :=
    (hf_cd.fderiv_right (m := ∞) (by simp)).clm_apply hX_cd
  refine hclm.congr_of_eventuallyEq ?_
  filter_upwards [(c.open_target L).mem_nhds (c.read_mem L hz)] with w hw
  have hmem : (c.chart L).symm w ∈ c.source := (c.chart L).map_target hw
  have hmem0 : Φ 0 ((c.chart L).symm w) ∈ c.source := by rw [Flow.map_zero_apply]; exact hmem
  have hval0 : c.chart L (Φ 0 ((c.chart L).symm w)) = w := by
    rw [Flow.map_zero_apply, (c.chart L).right_inv hw]
  have horb : HasDerivAt (fun t ↦ c.chart L (Φ t ((c.chart L).symm w))) (c.X L w) 0 := by
    have h0 := c.hasDerivAt_orbit L (t := 0) (z := (c.chart L).symm w) hmem0
    rw [hval0] at h0
    exact h0
  have hf_w : DifferentiableAt ℝ (f ∘ (c.chart L).symm) w := by
    have h1 := hf ((c.chart L).symm w) (toSmoothFrame c) hmem
    rw [toSmoothFrame_chart, (c.chart L).right_inv hw] at h1
    exact h1.differentiableAt (by simp)
  have hchain : HasDerivAt (fun t ↦ (f ∘ (c.chart L).symm) (c.chart L (Φ t ((c.chart L).symm w))))
      (fderiv ℝ (f ∘ (c.chart L).symm) w (c.X L w)) 0 := by
    have hf_w' : HasFDerivAt (f ∘ (c.chart L).symm) (fderiv ℝ (f ∘ (c.chart L).symm) w)
        (c.chart L (Φ 0 ((c.chart L).symm w))) := by
      rw [hval0]; exact hf_w.hasFDerivAt
    exact hf_w'.comp_hasDerivAt 0 horb
  have hev : (fun t ↦ f (Φ t ((c.chart L).symm w))) =ᶠ[𝓝 0]
      (fun t ↦ (f ∘ (c.chart L).symm) (c.chart L (Φ t ((c.chart L).symm w)))) := by
    have hcont : Continuous (fun t ↦ Φ t ((c.chart L).symm w)) :=
      (Φ).continuous continuous_id continuous_const
    filter_upwards [hcont.continuousAt.preimage_mem_nhds (c.open_source.mem_nhds hmem0)] with t ht
    simp only [Function.comp_apply, (c.chart L).left_inv ht]
  exact (hchain.congr_of_eventuallyEq hev).deriv

/-- Local chart uniform decay of the `k`-th derivative of flow difference quotients on compact
subsets of a smooth angular chart `c`. -/
private theorem tendstoUniformlyOn_flow_diff_quotient {g : SM → ℂ} (hg : SmoothTest o g)
    {h : ℕ → ℝ} (hh0 : Tendsto h atTop (𝓝 0)) (hh_ne : ∀ᶠ n in atTop, h n ≠ 0)
    (c : AngularFrame o ∞) (K : Set E) (hK : IsCompact K) (hK_sub : K ⊆ c.target L) (k : ℕ) :
    TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ k
        ((fun z ↦ if h n = 0 then 0
          else ((h n : ℂ)⁻¹ * (g (Φ (h n) z) - g z) - flowDerivative g z)) ∘ (c.chart L).symm))
      0 atTop K := by
  let ψ : ℕ → SM → ℂ := fun n z ↦
    if h n = 0 then 0 else ((h n : ℂ)⁻¹ * (g (Φ (h n) z) - g z) - flowDerivative g z)
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  have hloc : ∀ y : K, ∃ W : Set E, IsOpen W ∧ (y : E) ∈ W ∧
      ∀ᶠ n in atTop, ∀ w ∈ W, ‖iteratedFDeriv ℝ k (ψ n ∘ (c.chart L).symm) w‖ < ε := by
    intro ⟨y, hy⟩
    have hy_t : y ∈ c.target L := hK_sub hy
    have hmem_s : (c.chart L).symm y ∈ c.source := (c.chart L).map_target hy_t
    have hopen_dom :
        IsOpen {p : ℝ × E | p.2 ∈ c.target L ∧ Φ p.1 ((c.chart L).symm p.2) ∈ c.source} := by
      refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
      have h1 : ContinuousAt (fun q : ℝ × E ↦ q.2) p := continuousAt_snd
      have h2 : ContinuousAt (fun q : ℝ × E ↦ Φ q.1 ((c.chart L).symm q.2)) p :=
        (Φ).cont'.continuousAt.comp
          (continuousAt_fst.prodMk_nhds (((c.chart L).symm.continuousAt hp.1).comp h1))
      exact inter_mem (h1.preimage_mem_nhds ((c.open_target L).mem_nhds hp.1))
        (h2.preimage_mem_nhds (c.open_source.mem_nhds hp.2))
    have h0y :
        ((0 : ℝ), y) ∈ {p : ℝ × E | p.2 ∈ c.target L ∧ Φ p.1 ((c.chart L).symm p.2) ∈ c.source} :=
      ⟨hy_t, by simpa only [Flow.map_zero_apply] using hmem_s⟩
    obtain ⟨δ, hδ, hball_prod⟩ := Metric.mem_nhds_iff.mp (hopen_dom.mem_nhds h0y)
    let U : Set (ℝ × E) := ball (0 : ℝ) δ ×ˢ ball y δ
    have hU_sub :
        U ⊆ {p : ℝ × E | p.2 ∈ c.target L ∧ Φ p.1 ((c.chart L).symm p.2) ∈ c.source} :=
      fun p hp ↦ hball_prod (by
        rw [mem_ball, Prod.dist_eq, max_lt_iff]
        exact ⟨mem_ball.mp hp.1, mem_ball.mp hp.2⟩)
    let G : ℝ × E → ℂ := fun p ↦ g (Φ p.1 ((c.chart L).symm p.2))
    have hG_cd : ContDiffOn ℝ ∞ G U := by
      intro p hp
      have hp_dom := hU_sub hp
      have hj := c.joint_flow L c (n := ∞) le_rfl hp_dom.1 hp_dom.2
      have hcomp := (hg (Φ p.1 ((c.chart L).symm p.2)) c hp_dom.2).comp p hj
      refine (hcomp.congr_of_eventuallyEq ?_).contDiffWithinAt
      filter_upwards [hopen_dom.mem_nhds hp_dom] with q hq
      simp only [Function.comp_apply, G, (c.chart L).left_inv hq.2]
    obtain ⟨r', hr', hr'_le, hmv⟩ :=
      eventually_norm_iteratedFDeriv_slope_lt hδ hG_cd hh0 hh_ne k hε
    refine ⟨ball y r', isOpen_ball, mem_ball_self hr', ?_⟩
    filter_upwards [hmv, hh_ne] with n hn_lt hn_ne w hw
    have hw_δ : w ∈ ball y δ := ball_subset_ball hr'_le hw
    have hev_ψ : (ψ n ∘ (c.chart L).symm) =ᶠ[𝓝 w]
        fun u ↦ (h n : ℂ)⁻¹ * (G (h n, u) - G (0, u)) - deriv (fun r ↦ G (r, u)) 0 := by
      filter_upwards [isOpen_ball.mem_nhds hw_δ] with u _
      simp only [Function.comp_apply, ψ, hn_ne, ↓reduceIte, G, Flow.map_zero_apply, flowDerivative]
    rw [(hev_ψ.iteratedFDeriv ℝ k).self_of_nhds]
    exact hn_lt w hw
  choose W hW_open hyW hW_ev using hloc
  obtain ⟨s_fin, hs_cov⟩ := hK.elim_finite_subcover (fun y : K ↦ W y)
    (fun y ↦ hW_open y) (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyW ⟨y, hy⟩⟩)
  filter_upwards [(Finset.eventually_all s_fin).mpr fun (y : K) (_ : y ∈ s_fin) ↦ hW_ev y]
    with n hn w hw
  obtain ⟨y, hy_s, hw_Wy⟩ := mem_iUnion₂.mp (hs_cov hw)
  simpa only [Pi.zero_apply, dist_zero_left] using hn y hy_s w hw_Wy

/-- Flow difference quotients `(g (Φ (h n) z) - g z) / h n - flowDerivative g z` form a
`TestNull o` sequence as `h n → 0` with `h n ≠ 0`. -/
private theorem testNull_flow_diff_quotient {g : SM → ℂ} (hg : SmoothTest o g)
    {h : ℕ → ℝ} (hh0 : Tendsto h atTop (𝓝 0)) (hh_ne : ∀ᶠ n in atTop, h n ≠ 0) :
    TestNull o (fun n z ↦
      if h n = 0 then 0 else ((h n : ℂ)⁻¹ * (g (Φ (h n) z) - g z) - flowDerivative g z)) := by
  have hchart := tendstoUniformlyOn_flow_diff_quotient o hg hh0 hh_ne
  refine ⟨fun n ↦ ?_, ?_, hchart⟩
  · by_cases h0 : h n = 0
    · simp only [h0, ↓reduceIte]; exact smoothTest_const 0
    · simp only [h0, ↓reduceIte]
      convert ((smoothTest_const (h n : ℂ)⁻¹).mul
        ((smoothTest_comp_flow o hg (h n)).add ((smoothTest_const (-1)).mul hg))).add
          ((smoothTest_const (-1)).mul (smoothTest_flowDerivative o hg)) using 1
      ext z; ring
  · rw [Metric.tendstoUniformly_iff]
    intro ε hε
    have : CompactSpace SM := GrassmannianEquidistribution.UnitTangent.compactSpace IB M
    have hcov : ∀ z : SM, ∃ (c : AngularFrame o ∞) (K : Set E),
        IsCompact K ∧ K ⊆ c.target L ∧ (c.chart L).symm '' K ∈ 𝓝 z := by
      intro z
      let c := toSmoothFrame (AngularFrame.atPoint o z)
      have hz : z ∈ c.source := AngularFrame.mem_atPoint o z
      obtain ⟨r, hr, hball⟩ :=
        Metric.mem_nhds_iff.mp ((c.open_target L).mem_nhds (c.read_mem L hz))
      refine ⟨c, closedBall (c.chart L z) (r / 2), isCompact_closedBall _ _,
        (closedBall_subset_ball (half_lt_self hr)).trans hball, ?_⟩
      filter_upwards [((c.chart L).continuousAt hz).preimage_mem_nhds
        (ball_mem_nhds _ (half_pos hr)), c.open_source.mem_nhds hz] with w hw1 hw2
      exact ⟨c.chart L w, ball_subset_closedBall hw1, (c.chart L).left_inv hw2⟩
    choose cf Kf hKf_cpt hKf_sub hKf_nhds using hcov
    obtain ⟨s_fin, hs_cov⟩ := isCompact_univ.elim_finite_subcover
      (fun z : SM ↦ interior (((cf z).chart L).symm '' Kf z)) (fun _ ↦ isOpen_interior)
      (fun z _ ↦ mem_iUnion.mpr ⟨z, mem_interior_iff_mem_nhds.mpr (hKf_nhds z)⟩)
    have hall := (Finset.eventually_all s_fin).mpr fun (z : SM) (_ : z ∈ s_fin) ↦
      (Metric.tendstoUniformlyOn_iff.mp (hchart (cf z) (Kf z) (hKf_cpt z) (hKf_sub z) 0)) ε hε
    filter_upwards [hall] with n hn z
    obtain ⟨z₀, hz₀, hz_mem⟩ := mem_iUnion₂.mp (hs_cov (mem_univ z))
    obtain ⟨w, hwK, rfl⟩ := interior_subset hz_mem
    simpa only [Pi.zero_apply, dist_zero_left, norm_iteratedFDeriv_zero, Function.comp_apply]
      using hn z₀ hz₀ w hwK

/-- Step 1: Global flow invariance `u (fun z ↦ f (Φ t z)) = u f` for every `SmoothTest o f`. -/
theorem global_flow_invariance (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u)
    (hWFI : WeakFirstIntegral o u) {f : SM → ℂ} (hf : SmoothTest o f) (t : ℝ) :
    u (fun z ↦ f (Φ t z)) = u f := by
  let F : ℝ → ℂ := fun s ↦ u (fun z ↦ f (Φ s z))
  suffices hder : ∀ s : ℝ, HasDerivAt F 0 s by
    have hconst := is_const_of_deriv_eq_zero (fun s ↦ (hder s).differentiableAt)
      (fun s ↦ (hder s).deriv) t 0
    simpa only [F, Flow.map_zero_apply] using hconst
  intro s
  let g : SM → ℂ := fun z ↦ f (Φ s z)
  have hg : SmoothTest o g := smoothTest_comp_flow o hf s
  have hF_shift (h : ℝ) : F (s + h) = u (fun z ↦ g (Φ h z)) := by
    simp only [F, g, ← (Φ).map_add, add_comm s h]
  have hFs : F s = u g := rfl
  rw [hasDerivAt_iff_tendsto_slope_zero, tendsto_iff_seq_tendsto]
  intro h hh
  have hh0 : Tendsto h atTop (𝓝 0) := hh.mono_right nhdsWithin_le_nhds
  have hh_ne : ∀ᶠ n in atTop, h n ≠ 0 := hh.eventually self_mem_nhdsWithin
  let ψ : ℕ → SM → ℂ := fun n z ↦
    if h n = 0 then 0 else ((h n : ℂ)⁻¹ * (g (Φ (h n) z) - g z) - flowDerivative g z)
  have hψ_null : TestNull o ψ := testNull_flow_diff_quotient o hg hh0 hh_ne
  have hval : ∀ᶠ n in atTop, (h n)⁻¹ • (F (s + h n) - F s) = u (ψ n) := by
    filter_upwards [hh_ne] with n hn
    have hψ_eq : ψ n = fun z ↦ (h n : ℂ)⁻¹ * (g (Φ (h n) z) + (-1 : ℂ) * g z) +
        (-1 : ℂ) * flowDerivative g z := by
      ext z
      simp only [ψ, hn, ↓reduceIte]
      ring
    rw [hψ_eq, hdist.1 _ _
      ((smoothTest_const _).mul
        ((smoothTest_comp_flow o hg (h n)).add ((smoothTest_const (-1)).mul hg)))
      ((smoothTest_const (-1)).mul (smoothTest_flowDerivative o hg)),
      hdist.2.1 _ _ ((smoothTest_comp_flow o hg (h n)).add ((smoothTest_const (-1)).mul hg)),
      hdist.1 _ _ (smoothTest_comp_flow o hg (h n)) ((smoothTest_const (-1)).mul hg),
      hdist.2.1 (-1) _ hg, hdist.2.1 (-1) _ (smoothTest_flowDerivative o hg),
      hWFI g hg, hF_shift (h n), hFs]
    simp only [Complex.real_smul, Complex.ofReal_inv]
    ring
  exact (hdist.2.2 ψ hψ_null).congr' (hval.mono fun _ h ↦ h.symm)

/-- Real analyticity of the geodesic time map `c.timeMap L d t` at `c.chart L z` for any
`c d : AngularFrame o ω`, `z ∈ c.source`, and `Φ t z ∈ d.source`. -/
theorem analytic_timeMap (c d : AngularFrame o ω) {z : SM}
    (hz : z ∈ c.source) {t : ℝ} (ht : Φ t z ∈ d.source) :
    AnalyticAt ℝ (c.timeMap L d t) (c.chart L z) := by
  let C : ℝ → AngularFrame o ω := fun r ↦ AngularFrame.atPoint o (Φ r z)
  let w : ℝ → E := fun r ↦ (C r).chart L (Φ r z)
  have hm_at (r : ℝ) : Φ r z ∈ (C r).source := AngularFrame.mem_atPoint o _
  have hf_at (r : ℝ) : Φ r (Φ 0 z) ∈ (C r).source := by rw [Flow.map_zero_apply]; exact hm_at r
  choose I hi _ h_ex using fun r ↦ (C 0).exists_motion L (C r) (hm_at 0) (hf_at r)
    (fun h ↦ congrArg C h)
  choose U hu _ h_ex' using h_ex
  choose m h₀ he using h_ex'
  have hP_an : ∀ r : ℝ, AnalyticAt ℝ ((m r).e r) (w 0) := by
    let P (r : ℝ) : Prop := AnalyticAt ℝ ((m r).e r) (w 0)
    have hloc : ∀ r, ∀ᶠ s in 𝓝 r, P r ↔ P s := by
      intro r
      have hg := (m r).analyticAt_nearby (hi r) (hu r)
        ((C r).analytic_XH L ((m r).maps r (hu r))).1
      filter_upwards [(I r).isOpen.mem_nhds (hi r), hg] with s hsr h_eq
      have hov1 := (C r).overlap L (C s) (m r) (m s) (hu r) (hu s) (he r s hsr) (he s s (hi s))
      have hov2 := (C s).overlap L (C r) (m s) (m r) (hu s) (hu r) (he s s (hi s)) (he r s hsr)
      exact h_eq.trans ⟨analyticAt_of_transition ((m r).source s (hu r)) hov1.2.2,
        analyticAt_of_transition ((m s).source s (hu s)) hov2.2.2⟩
    have hP0 : P 0 := by
      change AnalyticAt ℝ ((m 0).e 0) (w 0); rw [h₀ 0 rfl]; exact analyticAt_id
    intro r
    exact (isPreconnected_univ.induction₂ (fun a b ↦ P a ↔ P b)
      (fun a _ ↦ (hloc a).filter_mono nhdsWithin_le_nhds)
      (fun _ _ _ _ _ _ ↦ Iff.trans) (fun _ _ _ _ ↦ Iff.symm)
      (mem_univ 0) (mem_univ r)).mp hP0
  let τ₁ := (c.chart L).symm.trans ((C 0).chart L)
  let τ₂ := ((C t).chart L).symm.trans (d.chart L)
  have hτ₁_src : c.chart L z ∈ τ₁.source := by
    refine ⟨c.read_mem L hz, ?_⟩
    change (c.chart L).symm (c.chart L z) ∈ (C 0).source
    rw [(c.chart L).left_inv hz]
    simpa only [Flow.map_zero_apply] using hm_at 0
  have hτ₁_val : τ₁ (c.chart L z) = w 0 := by
    change (C 0).chart L ((c.chart L).symm (c.chart L z)) = (C 0).chart L (Φ 0 z)
    rw [(c.chart L).left_inv hz, Flow.map_zero_apply]
  have hmt_val : (m t).e t (w 0) = w t := by
    rw [(he t t (hi t) (w 0) (hu t)).2]
    change (C t).chart L (Φ t (((C 0).chart L).symm ((C 0).chart L (Φ 0 z)))) =
      (C t).chart L (Φ t z)
    rw [((C 0).chart L).left_inv (hm_at 0), Flow.map_zero_apply]
  have hτ₂_src : w t ∈ τ₂.source := by
    refine ⟨(C t).read_mem L (hm_at t), ?_⟩
    change ((C t).chart L).symm ((C t).chart L (Φ t z)) ∈ d.source
    rwa [((C t).chart L).left_inv (hm_at t)]
  have hτ₁_an : AnalyticAt ℝ τ₁ (c.chart L z) := c.analytic_change L (C 0) hτ₁_src
  have hτ₂_an : AnalyticAt ℝ τ₂ (w t) := (C t).analytic_change L d hτ₂_src
  have hcomp_an : AnalyticAt ℝ (fun x ↦ τ₂ ((m t).e t (τ₁ x))) (c.chart L z) :=
    (hτ₂_an.comp_of_eq (hP_an t) hmt_val).comp_of_eq hτ₁_an hτ₁_val
  refine hcomp_an.congr ?_
  have hcont1 : ContinuousAt τ₁ (c.chart L z) := hτ₁_an.continuousAt
  have hcont2 : ContinuousAt (fun x ↦ (m t).e t (τ₁ x)) (c.chart L z) :=
    ((hP_an t).comp_of_eq hτ₁_an hτ₁_val).continuousAt
  filter_upwards [τ₁.open_source.mem_nhds hτ₁_src,
    hcont1.preimage_mem_nhds ((U t).isOpen.mem_nhds (hτ₁_val ▸ hu t)),
    hcont2.preimage_mem_nhds
      (τ₂.open_source.mem_nhds (by rwa [hτ₁_val, hmt_val]))] with x hx1 hxU _
  have h_eq := (he t t (hi t) (τ₁ x) hxU).2
  have h_src := (he t t (hi t) (τ₁ x) hxU).1
  change d.chart L (((C t).chart L).symm ((m t).e t (τ₁ x))) = d.chart L (Φ t ((c.chart L).symm x))
  rw [h_eq, ((C t).chart L).left_inv h_src]
  have hx_c0 : (c.chart L).symm x ∈ (C 0).source := hx1.2
  change d.chart L (Φ t (((C 0).chart L).symm ((C 0).chart L ((c.chart L).symm x)))) =
    d.chart L (Φ t ((c.chart L).symm x))
  rw [((C 0).chart L).left_inv hx_c0]

end FlowAndAnalyticity

end GrassmannianYangyang.Provider.Saturation
