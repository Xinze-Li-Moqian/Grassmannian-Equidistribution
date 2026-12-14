module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Provider.Paper.StrictPositive.Density
public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticTransport
public import GrassmannianEquidistribution.Dynamics.Flow.AnalyticMotion
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Overlap
import Mathlib.Analysis.Calculus.ContDiff.Bounds
import Mathlib.Analysis.Calculus.MeanValue
import TauCeti.Analysis.Distribution.Order
import TauCeti.Analysis.Distribution.ComplexPairing
import TauCeti.Analysis.Distribution.SmulLeft
import TauCeti.Analysis.Distribution.ChangeOfVariables
import TauCeti.Analysis.Distribution.TestFunction.FinalTopology
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity
import TauCeti.Analysis.Calculus.ContDiff.Cutoff

/-!
# Chart distributions, weak-to-scalar transport, global flow invariance, and time-map pullbacks

Implements Steps 1, 3, and 4a/4b of `GE-S3-positive`:
1. Constructs `chartDist o u hdist c : 𝓓'(c.domain L, ℂ)` with `lawOn c u (chartDist o u hdist c)`
   for every `c : AngularFrame o ω` from `IsDistribution o u`.
2. Defines `scalarDist o u hdist c = (frameDensity o c)⁻¹ • chartDist o u hdist c` and proves
   `SolvesAnalyticTransport (scalarDist o u hdist c) (c.X L)` from `WeakFirstIntegral o u` and
   `div_frameDensity_mul_X`.
3. Proves global flow invariance `u (fun z ↦ f (Φ t z)) = u f` from `IsDistribution o u` and
   `WeakFirstIntegral o u`.
4. Proves analyticity of `c.timeMap L d t` and its inverse at `(c.chart L z, d.chart L (Φ t z))`,
   the Jacobian identity `frameDensity o c x = frameDensity o d (e x) * |det De x|`, and the
   distributional pullback identity for `scalarDist` along `e`.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module Metric TestFunction Distribution LineDeriv
open scoped ContDiff Manifold Topology Distributions RealInnerProductSpace

namespace GrassmannianYangyang.Provider.StrictPositive

open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal

section GeneralCalculus

/-- Determinant of a composition of continuous linear endomorphisms. -/
private theorem clm_det_comp {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A B : E →L[ℝ] E) : (A.comp B).det = A.det * B.det :=
  LinearMap.det_comp A.toLinearMap B.toLinearMap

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
      simp [ec, iteratedFDeriv_succ_eq_comp_left, Gk]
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
        simp [ec, iteratedFDeriv_succ_eq_comp_left]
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

section ChartAndFlow

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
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

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
/-- `toSmoothFrame c` has the same source set as `c`. -/
@[simp] theorem toSmoothFrame_source (c : AngularFrame o ω) :
    (toSmoothFrame c).source = c.source := rfl

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
/-- `toSmoothFrame c` has the same chart map as `c`. -/
@[simp] theorem toSmoothFrame_chart (c : AngularFrame o ω) :
    (toSmoothFrame c).chart L = c.chart L := rfl

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
/-- Indicator extension of a chart test function `φ : 𝓓(c.domain L, ℂ)` is a `SmoothTest o`. -/
theorem smoothTest_indicator_chart (c : AngularFrame o ω) (φ : 𝓓(c.domain L, ℂ)) :
    SmoothTest o (c.source.indicator (φ ∘ c.chart L)) := by
  intro z
  by_cases hz : z ∈ c.source
  · apply SmoothAtDirection.of_chart (c := toSmoothFrame c) hz
    have hev : (c.source.indicator (φ ∘ c.chart L)) ∘ ((toSmoothFrame c).chart L).symm =ᶠ[
        𝓝 (c.chart L z)] φ := by
      filter_upwards [(c.open_target L).mem_nhds (c.read_mem L hz)] with w hw
      have hmem : (c.chart L).symm w ∈ c.source := (c.chart L).map_target hw
      simp only [Function.comp_apply, toSmoothFrame_chart, indicator_of_mem hmem,
        (c.chart L).right_inv hw]
    exact φ.contDiff.contDiffAt.congr_of_eventuallyEq hev
  · have hK_cpt : IsCompact ((c.chart L).symm '' tsupport φ) :=
      φ.hasCompactSupport.isCompact.image_of_continuousOn
        ((c.chart L).symm.continuousOn.mono φ.tsupport_subset)
    have hz_not : z ∉ (c.chart L).symm '' tsupport φ := by
      rintro ⟨w, hw, rfl⟩
      exact hz ((c.chart L).map_target (φ.tsupport_subset hw))
    have hev : c.source.indicator (φ ∘ c.chart L) =ᶠ[𝓝 z] fun _ ↦ (0 : ℂ) := by
      filter_upwards [hK_cpt.isClosed.isOpen_compl.mem_nhds hz_not] with y hy
      by_cases hyc : y ∈ c.source
      · rw [indicator_of_mem hyc, Function.comp_apply]
        apply image_eq_zero_of_notMem_tsupport
        intro hmem
        exact hy ⟨c.chart L y, hmem, (c.chart L).left_inv hyc⟩
      · exact indicator_of_notMem hyc _
    exact (smoothTest_const 0 z).congr hev

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
/-- Local chart-overlap uniform decay for a null sequence in `𝓓^{⊤}_{K}(E, ℝ)` pushed into
another chart `d`. -/
private theorem testNull_indicator_local_overlap (c : AngularFrame o ω)
    {K : Compacts E} (hK : (K : Set E) ⊆ c.domain L)
    {φ : ℕ → 𝓓^{⊤}_{K}(E, ℝ)}
    (hsem : ∀ j : ℕ, Tendsto (fun n ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n))
      atTop (𝓝 0))
    (d : AngularFrame o ∞) {y : E} (hy : y ∈ d.target L) (k : ℕ) {ε : ℝ} (hε : 0 < ε)
    (hy_mem : (d.chart L).symm y ∈ (c.chart L).symm '' (K : Set E)) :
    ∃ W : Set E, IsOpen W ∧ y ∈ W ∧ ∀ᶠ n in atTop, ∀ w ∈ W,
      ‖iteratedFDeriv ℝ k
        ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘ (d.chart L).symm) w‖ < ε := by
  have hnorm_le (j n : ℕ) (w : E) :
      ‖iteratedFDeriv ℝ j (φ n : E → ℝ) w‖ ≤ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n) :=
    ContDiffMapSupportedIn.norm_iteratedFDeriv_apply_le_seminorm ℝ (le_top : (j : ℕ∞) ≤ ⊤)
  rcases hy_mem with ⟨x, hxK, hxy⟩
  have hy_ov : y ∈ ((d.chart L).symm.trans (c.chart L)).source := by
    refine ⟨hy, ?_⟩
    change (d.chart L).symm y ∈ c.source
    rw [← hxy]
    exact (c.chart L).map_target (hK hxK)
  let τ := (d.chart L).symm.trans (c.chart L)
  have hτ_on : ContDiffOn ℝ ∞ τ τ.source :=
    fun w hw ↦ (d.change_regular L (toSmoothFrame c) hw).contDiffWithinAt
  obtain ⟨β, Wβ, hWβ_open, hyWβ, hβ1, hβ_supp⟩ :=
    TestFunction.exists_eqOn_one_tsupport_subset (Ω := (⊤ : Opens E)) (n := ⊤) (𝕜 := ℝ)
      (τ.open_source.mem_nhds hy_ov) (mem_univ y)
  let τg : E → E := fun w ↦ β w • τ w
  have hτg_cd : ContDiff ℝ ∞ τg :=
    contDiffOn_univ.mp <| TauCeti.contDiffOn_smul_of_tsupport_subset β.contDiff.contDiffOn
      (hτ_on.mono Set.inter_subset_right) τ.open_source hβ_supp
  obtain ⟨r4, hr4, hball4⟩ := Metric.mem_nhds_iff.mp
    (inter_mem (hWβ_open.mem_nhds hyWβ) (τ.open_source.mem_nhds hy_ov))
  let r5 := r4 / 2
  have hr5 : 0 < r5 := half_pos hr4
  have hcb5 : closedBall y r5 ⊆ Wβ ∩ τ.source :=
    (closedBall_subset_ball (half_lt_self hr4)).trans hball4
  have hD_ex : ∃ D : ℝ, 1 ≤ D ∧ ∀ j : ℕ, 1 ≤ j → j ≤ k → ∀ w ∈ closedBall y r5,
      ‖iteratedFDeriv ℝ j τg w‖ ≤ D ^ j := by
    have hbdd (j : ℕ) : ∃ M : ℝ, ∀ w ∈ closedBall y r5, ‖iteratedFDeriv ℝ j τg w‖ ≤ M :=
      (isCompact_closedBall y r5).exists_bound_of_continuousOn
        ((hτg_cd.continuous_iteratedFDeriv (hm := by simp)).continuousOn)
    choose M hM using hbdd
    let D := max 1 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ fun j ↦ max 0 (M j))
    refine ⟨D, le_max_left _ _, fun j hj1 hjk w hw ↦ ?_⟩
    have hMj : M j ≤ D :=
      ((le_max_right 0 (M j)).trans
        (Finset.le_sup' (f := fun j ↦ max 0 (M j)) (Finset.mem_range.mpr (by omega)))).trans
        (le_max_right _ _)
    exact (hM j w hw).trans (hMj.trans (le_self_pow₀ (le_max_left _ _) (by omega)))
  obtain ⟨D, hD1, hD⟩ := hD_ex
  refine ⟨ball y r5, isOpen_ball, mem_ball_self hr5, ?_⟩
  have hC_pos : 0 < (k.factorial : ℝ) * D ^ k := by positivity
  have hall : ∀ᶠ n in atTop, ∀ j ∈ Finset.range (k + 1),
      ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n) < ε / ((k.factorial : ℝ) * D ^ k) :=
    (Finset.eventually_all (Finset.range (k + 1))).mpr fun j _ ↦
      (hsem j).eventually (gt_mem_nhds (div_pos hε hC_pos))
  filter_upwards [hall] with n hn w hw
  have hw_cb : w ∈ closedBall y r5 := ball_subset_closedBall hw
  have hev_fn :
      ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘ (d.chart L).symm) =ᶠ[𝓝 w]
        ((fun u : E ↦ (φ n u : ℂ)) ∘ τg) := by
    filter_upwards [isOpen_ball.mem_nhds hw] with u hu
    have hu' : u ∈ Wβ ∩ τ.source := hcb5 (ball_subset_closedBall hu)
    have hβu : β u = 1 := hβ1 hu'.1
    have hmem_c : (d.chart L).symm u ∈ c.source := hu'.2.2
    simp only [Function.comp_apply, indicator_of_mem hmem_c, τg, hβu, one_smul]
    rfl
  rw [(hev_fn.iteratedFDeriv ℝ k).self_of_nhds]
  have hne : (Finset.range (k + 1)).Nonempty := ⟨0, Finset.mem_range.mpr (Nat.succ_pos k)⟩
  let C_n := (Finset.range (k + 1)).sup' hne
    fun j ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n)
  have hCn_lt : C_n < ε / ((k.factorial : ℝ) * D ^ k) :=
    (Finset.sup'_lt_iff hne).mpr fun j hj ↦ hn j hj
  have hcomp_bd := norm_iteratedFDeriv_comp_le
    (g := fun u : E ↦ (φ n u : ℂ)) (f := τg) (n := k) (N := ∞)
    (Complex.ofRealCLM.contDiff.comp (φ n).contDiff) hτg_cd (by simp) w (C := C_n) (D := D)
    (fun j hj ↦ by
      have heq_ofReal : iteratedFDeriv ℝ j (fun u : E ↦ (φ n u : ℂ)) (τg w) =
          Complex.ofRealCLM.compContinuousMultilinearMap
            (iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)) := by
        change iteratedFDeriv ℝ j (Complex.ofRealCLM ∘ (φ n : E → ℝ)) (τg w) = _
        exact Complex.ofRealCLM.iteratedFDeriv_comp_left ((φ n).contDiff.contDiffAt) (by simp)
      rw [heq_ofReal]
      refine (ContinuousLinearMap.norm_compContinuousMultilinearMap_le _ _).trans ?_
      have h1 : ‖Complex.ofRealCLM‖ ≤ 1 :=
        ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun r ↦ by simp
      calc ‖Complex.ofRealCLM‖ * ‖iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)‖
          ≤ 1 * ‖iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)‖ := by gcongr
        _ = ‖iteratedFDeriv ℝ j (φ n : E → ℝ) (τg w)‖ := one_mul _
        _ ≤ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n) := hnorm_le j n (τg w)
        _ ≤ C_n := Finset.le_sup'
              (f := fun j ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n))
              (Finset.mem_range.mpr (by omega)))
    (fun j hj1 hjk ↦ hD j hj1 hjk w hw_cb)
  calc ‖iteratedFDeriv ℝ k ((fun u : E ↦ (φ n u : ℂ)) ∘ τg) w‖
      ≤ (k.factorial : ℝ) * C_n * D ^ k := hcomp_bd
    _ = C_n * ((k.factorial : ℝ) * D ^ k) := by ring
    _ < (ε / ((k.factorial : ℝ) * D ^ k)) * ((k.factorial : ℝ) * D ^ k) :=
        mul_lt_mul_of_pos_right hCn_lt hC_pos
    _ = ε := div_mul_cancel₀ ε hC_pos.ne'

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
/-- For a sequence `φ_n → 0` in `𝓓^{⊤}_{K}(E, ℝ)` with `K ⊆ c.target L`, their indicator
extensions to `SM` satisfy `TestNull o`. -/
theorem testNull_indicator_of_tendsto (c : AngularFrame o ω)
    {K : Compacts E} (hK : (K : Set E) ⊆ c.domain L)
    {φ : ℕ → 𝓓^{⊤}_{K}(E, ℝ)} (hφ : Tendsto φ atTop (𝓝 0)) :
    TestNull o (fun n ↦ c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) := by
  have hsem (j : ℕ) : Tendsto (fun n ↦ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K j (φ n))
      atTop (𝓝 0) := by
    have hws := ContDiffMapSupportedIn.withSeminorms ℝ E ℝ ⊤ K
    have hcont := (hws.continuous_seminorm j).tendsto 0
    simpa only [Function.comp_def, map_zero] using hcont.comp hφ
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · dsimp only
    have heq : c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ)) =
        c.source.indicator ((TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM
          (TestFunction.ofSupportedIn hK (φ n))) ∘ c.chart L) := by
      ext z; by_cases hz : z ∈ c.source <;> simp [hz]
    rw [heq]
    exact smoothTest_indicator_chart o c _
  · rw [Metric.tendstoUniformly_iff]
    intro ε hε
    filter_upwards [(hsem 0).eventually (gt_mem_nhds hε)] with n hn z
    rw [Pi.zero_apply, dist_zero_left]
    by_cases hz : z ∈ c.source
    · rw [indicator_of_mem hz, Complex.norm_real]
      have h0 : ‖φ n (c.chart L z)‖ ≤ ContDiffMapSupportedIn.seminorm ℝ E ℝ ⊤ K 0 (φ n) := by
        simpa [norm_iteratedFDeriv_zero] using
          (ContDiffMapSupportedIn.norm_iteratedFDeriv_apply_le_seminorm ℝ (le_top : (0 : ℕ∞) ≤ ⊤)
            (f := φ n) (x := c.chart L z))
      exact h0.trans_lt hn
    · rw [indicator_of_notMem hz, norm_zero]; exact hε
  · intro d K' hK' hK'_sub k
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    let KS : Set SM := (c.chart L).symm '' (K : Set E)
    have hKS_cpt : IsCompact KS :=
      K.isCompact.image_of_continuousOn ((c.chart L).symm.continuousOn.mono hK)
    have hloc : ∀ y : K', ∃ W : Set E, IsOpen W ∧ (y : E) ∈ W ∧
        ∀ᶠ n in atTop, ∀ w ∈ W,
          ‖iteratedFDeriv ℝ k
            ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘ (d.chart L).symm) w‖ < ε := by
      rintro ⟨y, hy⟩
      by_cases hy_mem : (d.chart L).symm y ∈ KS
      · exact testNull_indicator_local_overlap o c hK hsem d (hK'_sub hy) k hε hy_mem
      · have hopen_pre : IsOpen ((d.chart L).target ∩ (d.chart L).symm ⁻¹' KSᶜ) :=
          (d.chart L).symm.continuousOn.isOpen_inter_preimage (d.open_target L)
            hKS_cpt.isClosed.isOpen_compl
        refine ⟨(d.chart L).target ∩ (d.chart L).symm ⁻¹' KSᶜ, hopen_pre, ⟨hK'_sub hy, hy_mem⟩,
          Eventually.of_forall fun n w hw ↦ ?_⟩
        have hev0 : ((c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) ∘
            (d.chart L).symm) =ᶠ[𝓝 w] 0 := by
          filter_upwards [hopen_pre.mem_nhds hw] with u hu
          change c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ)) ((d.chart L).symm u) = 0
          by_cases hmem : (d.chart L).symm u ∈ c.source
          · rw [indicator_of_mem hmem]
            have hnotK : c.chart L ((d.chart L).symm u) ∉ (K : Set E) := fun hmemK ↦
              hu.2 ⟨c.chart L ((d.chart L).symm u), hmemK, (c.chart L).left_inv hmem⟩
            have h0 : φ n (c.chart L ((d.chart L).symm u)) = 0 :=
              image_eq_zero_of_notMem_tsupport fun h ↦ hnotK ((φ n).tsupport_subset h)
            simp [h0]
          · exact indicator_of_notMem hmem _
        rw [(hev0.iteratedFDeriv ℝ k).self_of_nhds]
        simpa using hε
    choose W' hW'_open hyW' hW'_ev using hloc
    obtain ⟨s, hs_cov⟩ := hK'.elim_finite_subcover (fun y : K' ↦ W' y)
      (fun y ↦ hW'_open y) (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyW' ⟨y, hy⟩⟩)
    filter_upwards [(Finset.eventually_all s).mpr fun (y : K') (_ : y ∈ s) ↦ hW'_ev y]
      with n hn w hw
    obtain ⟨y, hy_s, hw_Wy⟩ := mem_iUnion₂.mp (hs_cov hw)
    simpa [Pi.zero_apply, dist_zero_left] using hn y hy_s w hw_Wy

/-- Chart distribution `v_c : 𝓓'(c.domain L, ℂ)` induced by `u` on `c : AngularFrame o ω`. -/
def chartDist (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ω) :
    𝓓'(c.domain L, ℂ) := by
  let lin : 𝓓(c.domain L, ℝ) →ₗ[ℝ] ℂ :=
    { toFun := fun φ ↦ u (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ)))
      map_add' := fun φ ψ ↦ by
        have h1 : SmoothTest o (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))) := by
          convert smoothTest_indicator_chart o c
            (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ) using 1
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        have h2 : SmoothTest o (c.source.indicator (fun z ↦ (ψ (c.chart L z) : ℂ))) := by
          convert smoothTest_indicator_chart o c
            (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM ψ) using 1
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        have hsum : c.source.indicator (fun z ↦ (((φ + ψ) (c.chart L z) : ℝ) : ℂ)) =
            fun z ↦ c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ)) z +
              c.source.indicator (fun z ↦ (ψ (c.chart L z) : ℂ)) z := by
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        rw [hsum, hdist.1 _ _ h1 h2]
      map_smul' := fun r φ ↦ by
        have h1 : SmoothTest o (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))) := by
          convert smoothTest_indicator_chart o c
            (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ) using 1
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        have hsmul : c.source.indicator (fun z ↦ (((r • φ) (c.chart L z) : ℝ) : ℂ)) =
            fun z ↦ (r : ℂ) * c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ)) z := by
          ext z; by_cases hz : z ∈ c.source <;> simp [hz]
        rw [hsmul, hdist.2.1 (r : ℂ) _ h1]
        rfl }
  have hcont : Continuous lin := by
    rw [TestFunction.continuous_iff_continuous_comp]
    intro K hK
    have : FirstCountableTopology 𝓓^{⊤}_{K}(E, ℝ) :=
      (ContDiffMapSupportedIn.withSeminorms ℝ E ℝ ⊤ K).firstCountableTopology
    let g : 𝓓^{⊤}_{K}(E, ℝ) →ₗ[ℝ] ℂ := lin.comp (TestFunction.ofSupportedInCLM ℝ hK).toLinearMap
    refine continuous_of_continuousAt_zero g ?_
    rw [ContinuousAt, map_zero, tendsto_iff_seq_tendsto]
    intro φ hφ
    have hnull := testNull_indicator_of_tendsto o c hK hφ
    have hfn : (g ∘ φ) = fun n ↦ u (c.source.indicator (fun z ↦ (φ n (c.chart L z) : ℂ))) := rfl
    exact hfn.symm ▸ hdist.2.2 _ hnull
  exact ⟨lin, hcont⟩

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
/-- Evaluation of `chartDist` on a real test function. -/
@[simp]
theorem chartDist_apply (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ω)
    (φ : 𝓓(c.domain L, ℝ)) :
    chartDist o u hdist c φ = u (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))) := rfl

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
/-- `chartDist` satisfies the `lawOn` pairing identity on complex test functions. -/
theorem chartDist_lawOn (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ω)
    (φ : 𝓓(c.domain L, ℂ)) :
    (chartDist o u hdist c).complexPairing φ = u (c.source.indicator (φ ∘ c.chart L)) := by
  rw [Distribution.complexPairing_apply, chartDist_apply, chartDist_apply]
  simp only [TestFunction.postcompCLM_apply, Function.comp_apply, Complex.reCLM_apply,
    Complex.imCLM_apply]
  have hre : SmoothTest o (c.source.indicator (fun z ↦ ((φ (c.chart L z)).re : ℂ))) := by
    convert smoothTest_indicator_chart o c (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM
      (TestFunction.postcompCLM (𝕜 := ℝ) Complex.reCLM φ)) using 1
    ext z; by_cases hz : z ∈ c.source <;> simp [hz]
  have him : SmoothTest o (c.source.indicator (fun z ↦ ((φ (c.chart L z)).im : ℂ))) := by
    convert smoothTest_indicator_chart o c (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM
      (TestFunction.postcompCLM (𝕜 := ℝ) Complex.imCLM φ)) using 1
    ext z; by_cases hz : z ∈ c.source <;> simp [hz]
  have him' : SmoothTest o
      (fun z ↦ Complex.I * c.source.indicator (fun z ↦ ((φ (c.chart L z)).im : ℂ)) z) :=
    (smoothTest_const Complex.I).mul him
  rw [← hdist.2.1 Complex.I _ him, ← hdist.1 _ _ hre him']
  congr 1
  ext z
  by_cases hz : z ∈ c.source
  · simp [hz, mul_comm Complex.I, Complex.re_add_im]
  · simp [hz]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
/-- Any distribution satisfying `lawOn` on `c` equals `chartDist o u hdist c`. -/
theorem chartDist_eq_of_lawOn (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ω)
    (v : 𝓓'(c.domain L, ℂ))
    (hlaw : ∀ φ : 𝓓(c.domain L, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))) :
    v = chartDist o u hdist c := by
  ext φ
  have h1 := hlaw (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ)
  have h2 := chartDist_lawOn o u hdist c (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ)
  rw [Distribution.complexPairing_postcompCLM_ofRealCLM] at h1 h2
  exact h1.trans h2.symm

/-- The scalar chart distribution `w_c = (frameDensity o c)⁻¹ • chartDist o u hdist c`. -/
def scalarDist (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u) (c : AngularFrame o ω) :
    𝓓'(c.domain L, ℂ) :=
  Distribution.smulLeftCLMOfContDiffOn
    (show ContDiffOn ℝ (⊤ : ℕ∞) (fun w ↦ (frameDensity o c w)⁻¹) (c.domain L) from
      (analyticOnNhd_inv_frameDensity o c).contDiffOn_of_completeSpace (n := ∞))
    (chartDist o u hdist c)

omit [CompactSpace M] in
/-- Pointwise divergence identity in chart `c` relating `ρ_c⁻¹ ∑ ∂_{v_i}(a_i φ)` to
`fderiv (ρ_c⁻¹ φ) (c.X L)`. -/
private theorem divergence_mul_inv_frameDensity (c : AngularFrame o ω) (φ : 𝓓(c.domain L, ℝ))
    {w : E} (hw : w ∈ c.target L)
    (ha : ∀ i : Fin 3, AnalyticOnNhd ℝ (fun x ↦ ⟪chartBasis B i, c.X L x⟫) (c.domain L))
    (hρ_cd : ContDiffOn ℝ (⊤ : ℕ∞) (fun y ↦ (frameDensity o c y)⁻¹) (c.domain L)) :
    (TestFunction.smulLeftCLMOfContDiffOn hρ_cd
      (∑ i : Fin 3, ∂_{chartBasis B i}
        (TestFunction.smulLeftCLMOfContDiffOn ((ha i).contDiffOn_of_completeSpace (n := ∞)) φ))) w =
    fderiv ℝ (TestFunction.smulLeftCLMOfContDiffOn hρ_cd φ : E → ℝ) w (c.X L w) := by
  let v : Fin 3 → E := fun i ↦ chartBasis B i
  let a : Fin 3 → E → ℝ := fun i x ↦ ⟪chartBasis B i, c.X L x⟫
  let g : 𝓓(c.domain L, ℝ) := TestFunction.smulLeftCLMOfContDiffOn hρ_cd φ
  have hdiv := div_frameDensity_mul_X o c hw
  have hρ_pos : 0 < frameDensity o c w := frameDensity_pos o c hw
  have hρ_da : DifferentiableAt ℝ (frameDensity o c) w :=
    (analyticOnNhd_frameDensity o c w hw).differentiableAt
  have hφ_da : DifferentiableAt ℝ (φ : E → ℝ) w := φ.contDiff.differentiable (by simp) w
  have ha_da (i : Fin 3) : DifferentiableAt ℝ (a i) w := (ha i w hw).differentiableAt
  have hLHS_val :
      (TestFunction.smulLeftCLMOfContDiffOn hρ_cd
        (∑ i : Fin 3, ∂_{v i}
          (TestFunction.smulLeftCLMOfContDiffOn
            ((ha i).contDiffOn_of_completeSpace (n := ∞)) φ))) w =
      (frameDensity o c w)⁻¹ *
        ∑ i : Fin 3, (fderiv ℝ (a i) w (v i) * φ w + a i w * fderiv ℝ (φ : E → ℝ) w (v i)) := by
    rw [TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul]
    congr 1
    change (∑ i : Fin 3, (∂_{v i} (TestFunction.smulLeftCLMOfContDiffOn
      ((ha i).contDiffOn_of_completeSpace (n := ∞)) φ) : 𝓓(c.domain L, ℝ)) w) = _
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [TestFunction.lineDerivOp_apply_eq_fderiv]
    have hev_ai : (TestFunction.smulLeftCLMOfContDiffOn
        ((ha i).contDiffOn_of_completeSpace (n := ∞)) φ : E → ℝ) =ᶠ[𝓝 w] fun y ↦ a i y * φ y :=
      Filter.Eventually.of_forall fun y ↦ by
        rw [TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul]
    rw [hev_ai.fderiv_eq]
    change fderiv ℝ (a i * (φ : E → ℝ)) w (v i) = _
    rw [((ha_da i).hasFDerivAt.mul hφ_da.hasFDerivAt).fderiv]
    change a i w * fderiv ℝ (φ : E → ℝ) w (v i) + φ w * fderiv ℝ (a i) w (v i) = _
    ring
  have hRHS_val :
      fderiv ℝ (g : E → ℝ) w (c.X L w) =
        -(frameDensity o c w ^ 2)⁻¹ * fderiv ℝ (frameDensity o c) w (c.X L w) * φ w +
        (frameDensity o c w)⁻¹ * fderiv ℝ (φ : E → ℝ) w (c.X L w) := by
    have hev_g : (g : E → ℝ) =ᶠ[𝓝 w] fun y ↦ (frameDensity o c y)⁻¹ * φ y :=
      Filter.Eventually.of_forall fun y ↦ by
        rw [TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul]
    rw [hev_g.fderiv_eq]
    have hinv_fd : HasFDerivAt (fun y ↦ (frameDensity o c y)⁻¹)
        ((-(frameDensity o c w ^ 2)⁻¹) • fderiv ℝ (frameDensity o c) w) w :=
      (hasDerivAt_inv hρ_pos.ne').comp_hasFDerivAt w hρ_da.hasFDerivAt
    change fderiv ℝ ((fun y ↦ (frameDensity o c y)⁻¹) * (φ : E → ℝ)) w (c.X L w) = _
    rw [(hinv_fd.mul hφ_da.hasFDerivAt).fderiv]
    change (frameDensity o c w)⁻¹ * fderiv ℝ (φ : E → ℝ) w (c.X L w) +
      φ w * (-(frameDensity o c w ^ 2)⁻¹ * fderiv ℝ (frameDensity o c) w (c.X L w)) = _
    ring
  have hsum_φ : ∑ i : Fin 3, a i w * fderiv ℝ (φ : E → ℝ) w (v i) =
      fderiv ℝ (φ : E → ℝ) w (c.X L w) := by
    conv_rhs => rw [← (chartBasis B).sum_repr' (c.X L w)]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [map_smul, smul_eq_mul]
  have hsum_ρ : ∑ i : Fin 3, (fderiv ℝ (frameDensity o c) w (v i) * a i w +
      frameDensity o c w * fderiv ℝ (a i) w (v i)) = 0 := by
    refine Eq.trans (Finset.sum_congr rfl fun i _ ↦ ?_) hdiv
    change _ = fderiv ℝ (frameDensity o c * a i) w (v i)
    rw [(hρ_da.hasFDerivAt.mul (ha_da i).hasFDerivAt).fderiv]
    change _ = frameDensity o c w * fderiv ℝ (a i) w (v i) +
      a i w * fderiv ℝ (frameDensity o c) w (v i)
    ring
  have hsum_ρX : ∑ i : Fin 3, fderiv ℝ (frameDensity o c) w (v i) * a i w =
      fderiv ℝ (frameDensity o c) w (c.X L w) := by
    conv_rhs => rw [← (chartBasis B).sum_repr' (c.X L w)]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [map_smul, smul_eq_mul, mul_comm]
  rw [Finset.sum_add_distrib, hsum_ρX, ← Finset.mul_sum] at hsum_ρ
  rw [hLHS_val, hRHS_val, Finset.sum_add_distrib, hsum_φ, ← Finset.sum_mul]
  field_simp [hρ_pos.ne']
  linear_combination φ w * hsum_ρ

/-- Step 3a: From `WeakFirstIntegral o u` and `div_frameDensity_mul_X`, `scalarDist` solves
the analytic transport equation along `c.X L`. -/
theorem solvesAnalyticTransport_scalarDist (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u)
    (hWFI : WeakFirstIntegral o u) (c : AngularFrame o ω) :
    SolvesAnalyticTransport (scalarDist o u hdist c) (c.X L) := by
  let v : Fin 3 → E := fun i ↦ chartBasis B i
  let a : Fin 3 → E → ℝ := fun i x ↦ ⟪chartBasis B i, c.X L x⟫
  have ha : ∀ i : Fin 3, AnalyticOnNhd ℝ (a i) (c.domain L) := fun i x hx ↦
    ((innerSL ℝ (chartBasis B i)).analyticAt _).comp (c.analytic_XH L hx).1
  refine ⟨3, v, a, ha, fun x _ ↦ ?_, ?_⟩
  · conv_lhs => rw [← (chartBasis B).sum_repr' (c.X L x)]
  · ext φ
    have hρ_cd : ContDiffOn ℝ (⊤ : ℕ∞) (fun w ↦ (frameDensity o c w)⁻¹) (c.domain L) :=
      (analyticOnNhd_inv_frameDensity o c).contDiffOn_of_completeSpace
    have hsum_eval :
        (∑ i : Fin 3, Distribution.smulLeftCLMOfContDiffOn
          ((ha i).contDiffOn_of_completeSpace (n := ∞)) (∂_{v i} (scalarDist o u hdist c))) φ =
        -(chartDist o u hdist c)
          (TestFunction.smulLeftCLMOfContDiffOn hρ_cd
            (∑ i : Fin 3, ∂_{v i} (TestFunction.smulLeftCLMOfContDiffOn
              ((ha i).contDiffOn_of_completeSpace (n := ∞)) φ))) := by
      have hsum_app : (∑ i : Fin 3, Distribution.smulLeftCLMOfContDiffOn
          ((ha i).contDiffOn_of_completeSpace (n := ∞)) (∂_{v i} (scalarDist o u hdist c))) φ =
          ∑ i : Fin 3, (Distribution.smulLeftCLMOfContDiffOn
            ((ha i).contDiffOn_of_completeSpace (n := ∞))
            (∂_{v i} (scalarDist o u hdist c))) φ := by
        simp [Fin.sum_univ_three]; ring
      rw [hsum_app]
      simp only [Distribution.smulLeftCLMOfContDiffOn_apply, Distribution.lineDerivOp_apply_apply,
        Finset.sum_neg_distrib, ← map_sum, scalarDist, map_neg]
    change (∑ i : Fin 3, Distribution.smulLeftCLMOfContDiffOn
      ((ha i).contDiffOn_of_completeSpace (n := ∞)) (∂_{v i} (scalarDist o u hdist c))) φ = 0
    rw [hsum_eval, neg_eq_zero]
    let g : 𝓓(c.domain L, ℝ) := TestFunction.smulLeftCLMOfContDiffOn hρ_cd φ
    let G : SM → ℂ := c.source.indicator (fun z ↦ (g (c.chart L z) : ℂ))
    have hG_sm : SmoothTest o G := by
      convert smoothTest_indicator_chart o c
        (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM g) using 1
      ext z; by_cases hz : z ∈ c.source <;> simp [hz, G]
    have hflow_eq :
        c.source.indicator (fun z ↦
          (((TestFunction.smulLeftCLMOfContDiffOn hρ_cd
            (∑ i : Fin 3, ∂_{v i} (TestFunction.smulLeftCLMOfContDiffOn
              ((ha i).contDiffOn_of_completeSpace (n := ∞)) φ)))
            (c.chart L z) : ℝ) : ℂ)) = flowDerivative G := by
      ext z
      by_cases hz : z ∈ c.source
      · rw [indicator_of_mem hz]
        have hfd_G : flowDerivative G z =
            ((fderiv ℝ (g : E → ℝ) (c.chart L z) (c.X L (c.chart L z)) : ℝ) : ℂ) := by
          have hz0 : Φ 0 z ∈ c.source := by rw [Flow.map_zero_apply]; exact hz
          have hval0 : c.chart L (Φ 0 z) = c.chart L z := by rw [Flow.map_zero_apply]
          have horb : HasDerivAt (fun t ↦ c.chart L (Φ t z)) (c.X L (c.chart L z)) 0 := by
            have h0 := c.hasDerivAt_orbit L (t := 0) (z := z) hz0
            rw [hval0] at h0; exact h0
          have hg_diff : HasFDerivAt (fun w ↦ (g w : ℂ))
              (Complex.ofRealCLM.comp (fderiv ℝ (g : E → ℝ) (c.chart L z)))
              (c.chart L (Φ 0 z)) := by
            rw [hval0]
            exact Complex.ofRealCLM.hasFDerivAt.comp (c.chart L z)
              (g.contDiff.differentiable (by simp) (c.chart L z)).hasFDerivAt
          have hev : (fun t ↦ G (Φ t z)) =ᶠ[𝓝 0] (fun t ↦ (g (c.chart L (Φ t z)) : ℂ)) := by
            have hcont : Continuous (fun t ↦ Φ t z) :=
              (Φ).continuous continuous_id continuous_const
            filter_upwards [hcont.continuousAt.preimage_mem_nhds (c.open_source.mem_nhds hz0)]
              with t ht
            exact indicator_of_mem (show Φ t z ∈ c.source from ht) _
          exact ((hg_diff.comp_hasDerivAt 0 horb).congr_of_eventuallyEq hev).deriv
        rw [hfd_G]
        exact congrArg Complex.ofReal
          (divergence_mul_inv_frameDensity o c φ (c.read_mem L hz) ha hρ_cd)
      · rw [indicator_of_notMem hz]
        have hK_cpt : IsCompact ((c.chart L).symm '' tsupport g) :=
          g.hasCompactSupport.isCompact.image_of_continuousOn
            ((c.chart L).symm.continuousOn.mono g.tsupport_subset)
        have hz_not : z ∉ (c.chart L).symm '' tsupport g := by
          rintro ⟨w, hw, rfl⟩; exact hz ((c.chart L).map_target (g.tsupport_subset hw))
        have hev0 : (fun t ↦ G (Φ t z)) =ᶠ[𝓝 0] 0 := by
          have hcont : Continuous (fun t ↦ Φ t z) := (Φ).continuous continuous_id continuous_const
          filter_upwards [hcont.continuousAt.preimage_mem_nhds
            (hK_cpt.isClosed.isOpen_compl.mem_nhds (by simpa using hz_not))] with t ht
          by_cases hmem : Φ t z ∈ c.source
          · simp only [G, indicator_of_mem hmem, Pi.zero_apply, Complex.ofReal_eq_zero]
            exact image_eq_zero_of_notMem_tsupport fun h ↦
              ht ⟨c.chart L (Φ t z), h, (c.chart L).left_inv hmem⟩
          · simp [G, indicator_of_notMem hmem]
        symm
        change deriv (fun t ↦ G (Φ t z)) 0 = 0
        rw [hev0.deriv_eq]; simp
    rw [chartDist_apply, hflow_eq]
    exact hWFI G hG_sm

omit [Fact (finrank ℝ B = 2)] in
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

omit [Fact (finrank ℝ B = 2)] in
/-- `flowDerivative` of a `SmoothTest o` is a `SmoothTest o`. -/
theorem smoothTest_flowDerivative {f : SM → ℂ} (hf : SmoothTest o f) :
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
  have horb : HasDerivAt (fun t ↦ c.chart L (Φ t ((c.chart L).symm w)))
      (c.X L w) 0 := by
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

omit [Fact (finrank ℝ B = 2)] in
/-- Flow difference quotients `(g (Φ (h n) z) - g z) / h n - flowDerivative g z` form a
`TestNull o` sequence as `h n → 0` with `h n ≠ 0`. -/
private theorem testNull_flow_diff_quotient {g : SM → ℂ} (hg : SmoothTest o g)
    {h : ℕ → ℝ} (hh0 : Tendsto h atTop (𝓝 0)) (hh_ne : ∀ᶠ n in atTop, h n ≠ 0) :
    TestNull o (fun n z ↦
      if h n = 0 then 0 else ((h n : ℂ)⁻¹ * (g (Φ (h n) z) - g z) - flowDerivative g z)) := by
  let ψ : ℕ → SM → ℂ := fun n z ↦
    if h n = 0 then 0 else ((h n : ℂ)⁻¹ * (g (Φ (h n) z) - g z) - flowDerivative g z)
  have hchart : ∀ (c : AngularFrame o ∞) (K : Set E), IsCompact K → K ⊆ c.target L → ∀ k : ℕ,
      TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ k (ψ n ∘ (c.chart L).symm)) 0 atTop K := by
    intro c K hK hK_sub k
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
        ⟨hy_t, by simpa [Flow.map_zero_apply] using hmem_s⟩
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
        simp only [Function.comp_apply, ψ, hn_ne, ↓reduceIte, G, Flow.map_zero_apply,
          flowDerivative]
      rw [(hev_ψ.iteratedFDeriv ℝ k).self_of_nhds]
      exact hn_lt w hw
    choose W hW_open hyW hW_ev using hloc
    obtain ⟨s_fin, hs_cov⟩ := hK.elim_finite_subcover (fun y : K ↦ W y)
      (fun y ↦ hW_open y) (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyW ⟨y, hy⟩⟩)
    filter_upwards [(Finset.eventually_all s_fin).mpr fun (y : K) (_ : y ∈ s_fin) ↦ hW_ev y]
      with n hn w hw
    obtain ⟨y, hy_s, hw_Wy⟩ := mem_iUnion₂.mp (hs_cov hw)
    simpa [Pi.zero_apply, dist_zero_left] using hn y hy_s w hw_Wy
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
    simpa [dist_zero_left, norm_iteratedFDeriv_zero] using hn z₀ hz₀ w hwK

omit [Fact (finrank ℝ B = 2)] in
/-- Step 3b: Global flow invariance `u (fun z ↦ f (Φ t z)) = u f` for every `SmoothTest o f`. -/
theorem global_flow_invariance (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u)
    (hWFI : WeakFirstIntegral o u) {f : SM → ℂ} (hf : SmoothTest o f) (t : ℝ) :
    u (fun z ↦ f (Φ t z)) = u f := by
  let F : ℝ → ℂ := fun s ↦ u (fun z ↦ f (Φ s z))
  suffices hder : ∀ s : ℝ, HasDerivAt F 0 s by
    have hconst := is_const_of_deriv_eq_zero (fun s ↦ (hder s).differentiableAt)
      (fun s ↦ (hder s).deriv) t 0
    simpa [F, Flow.map_zero_apply] using hconst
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
      ext z; simp [ψ, hn]; ring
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

/-- Analyticity and Liouville-Jacobian preservation along the orbit motion family `(C 0, C r)`. -/
private theorem orbit_motions_analytic_and_jacobian (z : SM) :
    let C : ℝ → AngularFrame o ω := fun r ↦ AngularFrame.atPoint o (Φ r z)
    let w : ℝ → E := fun r ↦ (C r).chart L (Φ r z)
    ∃ (I : ℝ → Opens ℝ) (U : ℝ → Opens E)
      (m : ∀ r, SmoothMotion (I r) (U r) ((C r).domain L) ((C r).X L)),
      (∀ r, r ∈ I r) ∧ (∀ r, w 0 ∈ U r) ∧
      (∀ r s, s ∈ I r → ∀ x ∈ U r, Φ s (((C 0).chart L).symm x) ∈ (C r).source ∧
        (m r).e s x = (C r).chart L (Φ s (((C 0).chart L).symm x))) ∧
      (∀ r, AnalyticAt ℝ ((m r).e r) (w 0)) ∧
      (∀ r, ∀ᶠ x in 𝓝 (w 0), frameDensity o (C 0) x =
        frameDensity o (C r) ((m r).e r x) * |(fderiv ℝ ((m r).e r) x).det|) := by
  intro C w
  have hm_at (r : ℝ) : Φ r z ∈ (C r).source := AngularFrame.mem_atPoint o _
  have hf_at (r : ℝ) : Φ r (Φ 0 z) ∈ (C r).source := by rw [Flow.map_zero_apply]; exact hm_at r
  choose I hi hc h_ex using fun r ↦ (C 0).exists_motion L (C r) (hm_at 0) (hf_at r)
    (fun h ↦ congrArg C h)
  choose U hu hU_sub h_ex' using h_ex
  choose m h₀ he using h_ex'
  have hk_ov : ∀ r, ∀ᶠ s in 𝓝 r,
      let k := ((C r).chart L).symm.trans ((C s).chart L)
      (m r).e s (w 0) ∈ k.source ∧ (m s).e s =ᶠ[𝓝 (w 0)] k ∘ (m r).e s ∧
      AnalyticAt ℝ (((m r).e s).symm.trans ((m s).e s)) ((m r).e s (w 0)) ∧
      AnalyticAt ℝ (((m s).e s).symm.trans ((m r).e s)) ((m s).e s (w 0)) := by
    intro r
    filter_upwards [(I r).isOpen.mem_nhds (hi r)] with s hsr
    have hov1 := (C r).overlap L (C s) (m r) (m s) (hu r) (hu s) (he r s hsr) (he s s (hi s))
    have hov2 := (C s).overlap L (C r) (m s) (m r) (hu s) (hu r) (he s s (hi s)) (he r s hsr)
    exact ⟨hov1.1, hov1.2.1, hov1.2.2, hov2.2.2⟩
  have hP_an : ∀ r : ℝ, AnalyticAt ℝ ((m r).e r) (w 0) := by
    let P (r : ℝ) : Prop := AnalyticAt ℝ ((m r).e r) (w 0)
    have hloc : ∀ r, ∀ᶠ s in 𝓝 r, P r ↔ P s := by
      intro r
      have hg := (m r).analyticAt_nearby (hi r) (hu r)
        ((C r).analytic_XH L ((m r).maps r (hu r))).1
      filter_upwards [hk_ov r, hg] with s hs_ov h_eq
      exact h_eq.trans ⟨analyticAt_of_transition ((m r).source s (hu r)) hs_ov.2.2.1,
        analyticAt_of_transition ((m s).source s (hu s)) hs_ov.2.2.2⟩
    have hP0 : P 0 := by
      change AnalyticAt ℝ ((m 0).e 0) (w 0); rw [h₀ 0 rfl]; exact analyticAt_id
    intro r
    exact (isPreconnected_univ.induction₂ (fun a b ↦ P a ↔ P b)
      (fun a _ ↦ (hloc a).filter_mono nhdsWithin_le_nhds)
      (fun _ _ _ _ _ _ ↦ Iff.trans) (fun _ _ _ _ ↦ Iff.symm)
      (mem_univ 0) (mem_univ r)).mp hP0
  have hP_jac : ∀ r : ℝ, ∀ᶠ x in 𝓝 (w 0),
      frameDensity o (C 0) x =
        frameDensity o (C r) ((m r).e r x) * |(fderiv ℝ ((m r).e r) x).det| := by
    let Q (r : ℝ) : Prop := ∀ᶠ x in 𝓝 (w 0),
      frameDensity o (C 0) x =
        frameDensity o (C r) ((m r).e r x) * |(fderiv ℝ ((m r).e r) x).det|
    have hloc : ∀ r, ∀ᶠ s in 𝓝 r, Q r ↔ Q s := by
      intro r
      filter_upwards [(I r).isOpen.mem_nhds (hi r), hk_ov r] with s hsr hks
      have hsame : ∀ᶠ x in 𝓝 (w 0),
          frameDensity o (C r) ((m r).e r x) * |(fderiv ℝ ((m r).e r) x).det| =
          frameDensity o (C s) ((m s).e s x) * |(fderiv ℝ ((m s).e s) x).det| := by
        let k := ((C r).chart L).symm.trans ((C s).chart L)
        have hcont : ContinuousAt ((m r).e s) (w 0) :=
          (((m r).smooth s _ ((m r).source s (hu r))).continuousWithinAt).continuousAt
            (((m r).e s).open_source.mem_nhds ((m r).source s (hu r)))
        obtain ⟨W₀, hW₀_eq, hW₀_open, hw₀_W₀⟩ := _root_.eventually_nhds_iff.mp hks.2.1
        filter_upwards [(U r).isOpen.mem_nhds (hu r), hW₀_open.mem_nhds hw₀_W₀,
          hcont.preimage_mem_nhds (k.open_source.mem_nhds hks.1)] with x hxU hxW hkx
        rw [frameDensity_smoothMotion_const o (C r) (hc r) (m r) hxU (hi r) hsr]
        have hch := frameDensity_change o (C r) (C s) hkx
        have hk_diff : DifferentiableAt ℝ k ((m r).e s x) :=
          ((C r).analytic_change L (C s) hkx).differentiableAt
        have hm_diff : DifferentiableAt ℝ ((m r).e s) x :=
          (((m r).smooth s x ((m r).source s hxU)).differentiableWithinAt
            (by simp)).differentiableAt (((m r).e s).open_source.mem_nhds ((m r).source s hxU))
        have hev_x : (m s).e s =ᶠ[𝓝 x] k ∘ (m r).e s :=
          Filter.eventually_of_mem (hW₀_open.mem_nhds hxW) hW₀_eq
        have hfd_comp : fderiv ℝ ((m s).e s) x =
            (fderiv ℝ k ((m r).e s x)).comp (fderiv ℝ ((m r).e s) x) := by
          rw [hev_x.fderiv_eq]
          exact (hk_diff.hasFDerivAt.comp x hm_diff.hasFDerivAt).fderiv
        have hval_x : (m s).e s x = k ((m r).e s x) := hW₀_eq x hxW
        rw [hval_x, hfd_comp, clm_det_comp, abs_mul, hch, mul_assoc]
      exact ⟨fun hQr ↦ by filter_upwards [hQr, hsame] with x h1 h2; exact h1.trans h2,
        fun hQs ↦ by filter_upwards [hQs, hsame] with x h1 h2; exact h1.trans h2.symm⟩
    have hQ0 : Q 0 := by
      filter_upwards with x
      rw [h₀ 0 rfl]
      change frameDensity o (C 0) x = frameDensity o (C 0) x * |(fderiv ℝ id x).det|
      simp [fderiv_id, ContinuousLinearMap.det]
    intro r
    exact (isPreconnected_univ.induction₂ (fun a b ↦ Q a ↔ Q b)
      (fun a _ ↦ (hloc a).filter_mono nhdsWithin_le_nhds)
      (fun _ _ _ _ _ _ ↦ Iff.trans) (fun _ _ _ _ ↦ Iff.symm)
      (mem_univ 0) (mem_univ r)).mp hQ0
  exact ⟨I, U, m, hi, hu, he, hP_an, hP_jac⟩

/-- Analyticity and Liouville-Jacobian preservation of the geodesic time map `c.timeMap L d t`
at `(c.chart L z)`. -/
theorem analytic_and_jacobian_timeMap (c d : AngularFrame o ω) {z : SM}
    (hz : z ∈ c.source) {t : ℝ} (ht : Φ t z ∈ d.source) :
    AnalyticAt ℝ (c.timeMap L d t) (c.chart L z) ∧
    ∀ᶠ x in 𝓝 (c.chart L z),
      frameDensity o c x =
        frameDensity o d (c.timeMap L d t x) * |(fderiv ℝ (c.timeMap L d t) x).det| := by
  let C : ℝ → AngularFrame o ω := fun r ↦ AngularFrame.atPoint o (Φ r z)
  let w : ℝ → E := fun r ↦ (C r).chart L (Φ r z)
  have hm_at (r : ℝ) : Φ r z ∈ (C r).source := AngularFrame.mem_atPoint o _
  obtain ⟨I, U, m, hi, hu, he, hP_an, hP_jac⟩ := orbit_motions_analytic_and_jacobian o z
  let τ₁ := (c.chart L).symm.trans ((C 0).chart L)
  let τ₂ := ((C t).chart L).symm.trans (d.chart L)
  have hτ₁_src : c.chart L z ∈ τ₁.source := by
    refine ⟨c.read_mem L hz, ?_⟩
    change (c.chart L).symm (c.chart L z) ∈ (C 0).source
    rw [(c.chart L).left_inv hz]
    simpa [Flow.map_zero_apply] using hm_at 0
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
  have hmt_an : AnalyticAt ℝ ((m t).e t) (w 0) := hP_an t
  have hcomp_an : AnalyticAt ℝ (fun x ↦ τ₂ ((m t).e t (τ₁ x))) (c.chart L z) :=
    (hτ₂_an.comp_of_eq hmt_an hmt_val).comp_of_eq hτ₁_an hτ₁_val
  have hev_tm : c.timeMap L d t =ᶠ[𝓝 (c.chart L z)] fun x ↦ τ₂ ((m t).e t (τ₁ x)) := by
    have hcont1 : ContinuousAt τ₁ (c.chart L z) := hτ₁_an.continuousAt
    have hcont2 : ContinuousAt (fun x ↦ (m t).e t (τ₁ x)) (c.chart L z) :=
      (hmt_an.comp_of_eq hτ₁_an hτ₁_val).continuousAt
    filter_upwards [τ₁.open_source.mem_nhds hτ₁_src,
      hcont1.preimage_mem_nhds ((U t).isOpen.mem_nhds (hτ₁_val ▸ hu t)),
      hcont2.preimage_mem_nhds
        (τ₂.open_source.mem_nhds (by rwa [hτ₁_val, hmt_val]))] with x hx1 hxU hx2
    have h_eq := (he t t (hi t) (τ₁ x) hxU).2
    have h_src := (he t t (hi t) (τ₁ x) hxU).1
    change d.chart L (Φ t ((c.chart L).symm x)) =
      d.chart L (((C t).chart L).symm ((m t).e t (τ₁ x)))
    rw [h_eq, ((C t).chart L).left_inv h_src]
    have hx_c0 : (c.chart L).symm x ∈ (C 0).source := hx1.2
    change d.chart L (Φ t ((c.chart L).symm x)) =
      d.chart L (Φ t (((C 0).chart L).symm ((C 0).chart L ((c.chart L).symm x))))
    rw [((C 0).chart L).left_inv hx_c0]
  refine ⟨hcomp_an.congr hev_tm.symm, ?_⟩
  obtain ⟨W₁, hW₁_eq, hW₁_open, hz_W₁⟩ := _root_.eventually_nhds_iff.mp hev_tm
  have hcont1 : ContinuousAt τ₁ (c.chart L z) := hτ₁_an.continuousAt
  have hcont2 : ContinuousAt (fun x ↦ (m t).e t (τ₁ x)) (c.chart L z) :=
    (hmt_an.comp_of_eq hτ₁_an hτ₁_val).continuousAt
  have hP_jac_t : ∀ᶠ x in 𝓝 (w 0), frameDensity o (C 0) x =
      frameDensity o (C t) ((m t).e t x) * |(fderiv ℝ ((m t).e t) x).det| := hP_jac t
  filter_upwards [hW₁_open.mem_nhds hz_W₁, τ₁.open_source.mem_nhds hτ₁_src,
    hcont1.preimage_mem_nhds ((U t).isOpen.mem_nhds (hτ₁_val ▸ hu t)),
    hcont1.preimage_mem_nhds (hτ₁_val ▸ hP_jac_t),
    hcont2.preimage_mem_nhds (τ₂.open_source.mem_nhds (by rwa [hτ₁_val, hmt_val]))]
    with x hxW hx1 hxU hxjac hx2
  have hch1 := frameDensity_change o c (C 0) hx1
  have hch2 := frameDensity_change o (C t) d hx2
  have hτ₁_d : DifferentiableAt ℝ τ₁ x := (c.analytic_change L (C 0) hx1).differentiableAt
  have hmt_d : DifferentiableAt ℝ ((m t).e t) (τ₁ x) :=
    (((m t).smooth t (τ₁ x) ((m t).source t hxU)).differentiableWithinAt
      (by simp)).differentiableAt (((m t).e t).open_source.mem_nhds ((m t).source t hxU))
  have hτ₂_d : DifferentiableAt ℝ τ₂ ((m t).e t (τ₁ x)) :=
    ((C t).analytic_change L d hx2).differentiableAt
  have hfd_eq : fderiv ℝ (c.timeMap L d t) x =
      ((fderiv ℝ τ₂ ((m t).e t (τ₁ x))).comp
        (fderiv ℝ ((m t).e t) (τ₁ x))).comp (fderiv ℝ τ₁ x) := by
    have hev_x : c.timeMap L d t =ᶠ[𝓝 x] τ₂ ∘ ((m t).e t ∘ τ₁) :=
      Filter.eventually_of_mem (hW₁_open.mem_nhds hxW) hW₁_eq
    rw [hev_x.fderiv_eq]
    exact ((hτ₂_d.hasFDerivAt.comp (τ₁ x) hmt_d.hasFDerivAt).comp x hτ₁_d.hasFDerivAt).fderiv
  rw [hch1, hxjac, hch2, hW₁_eq x hxW, hfd_eq, clm_det_comp, clm_det_comp, abs_mul, abs_mul]
  ring

/-- Pointwise identity relating the density-weighted pushforward of a test function along
`e = c.timeMap L d t` to the flow pullback by `Φ (-t)`. -/
private theorem indicator_pushforward_frameDensity_eq (c d : AngularFrame o ω) (t : ℝ)
    {U : Opens E} (hUΩ : U ≤ c.domain L) (hUs : (U : Set E) ⊆ (c.timeMap L d t).source)
    (hU_map : MapsTo (c.timeMap L d t) U (d.domain L))
    (hU_jac : ∀ x ∈ U, frameDensity o c x =
      frameDensity o d (c.timeMap L d t x) * |(fderiv ℝ (c.timeMap L d t) x).det|)
    (hρc : ContDiffOn ℝ (⊤ : ℕ∞) (fun w ↦ (frameDensity o c w)⁻¹) (c.domain L))
    (hρd : ContDiffOn ℝ (⊤ : ℕ∞) (fun w ↦ (frameDensity o d w)⁻¹) (d.domain L))
    (φ : 𝓓(U, ℝ)) :
    let e := c.timeMap L d t
    let φ_c : 𝓓(c.domain L, ℝ) := TestFunction.smulLeftCLMOfContDiffOn hρc (monoCLM ℝ φ)
    let φ_d : 𝓓(d.domain L, ℝ) := TestFunction.smulLeftCLMOfContDiffOn hρd
      (TestFunction.pushforwardCLM e (c.smooth_timeMap L d t) (c.smooth_inverse L d t) hUs hU_map φ)
    d.source.indicator (fun q ↦ (φ_d (d.chart L q) : ℂ)) =
      fun q ↦ c.source.indicator (fun p ↦ (φ_c (c.chart L p) : ℂ)) (Φ (-t) q) := by
  intro e φ_c φ_d
  ext q
  by_cases hq : q ∈ d.source
  · by_cases hy : d.chart L q ∈ e.target
    · have hq_neg : Φ (-t) q ∈ c.source := by
        have h1 := ((AngularFrame.timeMap_target c L d).mp hy)
        rw [AngularFrame.timeMap_source, (d.chart L).left_inv hq] at h1
        exact h1.2
      have hx_eq : e.symm (d.chart L q) = c.chart L (Φ (-t) q) := by
        change c.chart L (Φ (-t) ((d.chart L).symm (d.chart L q))) = _
        rw [(d.chart L).left_inv hq]
      simp only [indicator_of_mem hq, indicator_of_mem hq_neg]
      congr 1
      simp only [φ_d, φ_c, TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul,
        TestFunction.pushforwardCLM_apply_of_mem _ hy, TestFunction.monoCLM_apply, hUΩ, le_rfl,
        and_self, ↓reduceIte, hx_eq]
      by_cases hxU : c.chart L (Φ (-t) q) ∈ U
      · have hjac := hU_jac _ hxU
        have he_x : e (c.chart L (Φ (-t) q)) = d.chart L q := by rw [← hx_eq, e.right_inv hy]
        have hdet_inv :
            |(fderiv ℝ e.symm (d.chart L q)).det| *
              |(fderiv ℝ e (c.chart L (Φ (-t) q))).det| = 1 := by
          have he_d : DifferentiableAt ℝ e (c.chart L (Φ (-t) q)) :=
            ((c.smooth_timeMap L d t _ (hUs hxU)).differentiableWithinAt
              (by simp)).differentiableAt (e.open_source.mem_nhds (hUs hxU))
          have hi_d : DifferentiableAt ℝ e.symm (d.chart L q) :=
            ((c.smooth_inverse L d t _ hy).differentiableWithinAt (by simp)).differentiableAt
              (e.open_target.mem_nhds hy)
          have hi_d' : HasFDerivAt e.symm (fderiv ℝ e.symm (d.chart L q))
              (e (c.chart L (Φ (-t) q))) := by rw [he_x]; exact hi_d.hasFDerivAt
          have hev_id : id =ᶠ[𝓝 (c.chart L (Φ (-t) q))] e.symm ∘ e :=
            Filter.eventually_of_mem (e.open_source.mem_nhds (hUs hxU))
              fun _ h ↦ (e.left_inv h).symm
          have hchain := (hi_d'.comp _ he_d.hasFDerivAt).congr_of_eventuallyEq hev_id
          have hid : (fderiv ℝ e.symm (d.chart L q)).comp (fderiv ℝ e (c.chart L (Φ (-t) q))) =
              ContinuousLinearMap.id ℝ E := by rw [← hchain.fderiv, fderiv_id]
          have hdet1 := congrArg (fun T : E →L[ℝ] E ↦ |T.det|) hid
          rw [clm_det_comp, abs_mul] at hdet1
          simpa [ContinuousLinearMap.det] using hdet1
        rw [he_x] at hjac
        have hcoef : (frameDensity o d (d.chart L q))⁻¹ * |(fderiv ℝ e.symm (d.chart L q)).det| =
            (frameDensity o c (c.chart L (Φ (-t) q)))⁻¹ := by
          rw [hjac, mul_inv]
          exact congrArg _ (eq_inv_of_mul_eq_one_left hdet_inv)
        rw [← mul_assoc, hcoef]
      · have h0 : φ (c.chart L (Φ (-t) q)) = 0 :=
          image_eq_zero_of_notMem_tsupport fun h ↦ hxU (φ.tsupport_subset h)
        simp [h0]
    · simp only [indicator_of_mem hq, φ_d, TestFunction.smulLeftCLMOfContDiffOn_apply,
        TestFunction.pushforwardCLM_apply_of_notMem _ hy, smul_zero, Complex.ofReal_zero]
      symm
      by_cases hq_neg : Φ (-t) q ∈ c.source
      · rw [indicator_of_mem hq_neg]
        have hx_notU : c.chart L (Φ (-t) q) ∉ U := by
          intro hxU
          have he_val : e (c.chart L (Φ (-t) q)) = d.chart L q := by
            change d.chart L (Φ t ((c.chart L).symm (c.chart L (Φ (-t) q)))) = _
            rw [(c.chart L).left_inv hq_neg, ← (Φ).map_add, add_neg_cancel, Flow.map_zero_apply]
          exact hy (he_val ▸ e.map_source (hUs hxU))
        have h0 : φ (c.chart L (Φ (-t) q)) = 0 :=
          image_eq_zero_of_notMem_tsupport fun h ↦ hx_notU (φ.tsupport_subset h)
        simp [φ_c, TestFunction.smulLeftCLMOfContDiffOn_apply, TestFunction.monoCLM_apply,
          hUΩ, h0]
      · exact indicator_of_notMem hq_neg _
  · simp only [indicator_of_notMem hq]
    symm
    by_cases hq_neg : Φ (-t) q ∈ c.source
    · rw [indicator_of_mem hq_neg]
      have hx_notU : c.chart L (Φ (-t) q) ∉ U := by
        intro hxU
        have hmem_src := (AngularFrame.timeMap_source c L d).mp (hUs hxU)
        rw [(c.chart L).left_inv hq_neg, ← (Φ).map_add, add_neg_cancel,
          Flow.map_zero_apply] at hmem_src
        exact hq hmem_src.2
      have h0 : φ (c.chart L (Φ (-t) q)) = 0 :=
        image_eq_zero_of_notMem_tsupport fun h ↦ hx_notU (φ.tsupport_subset h)
      simp [φ_c, TestFunction.smulLeftCLMOfContDiffOn_apply, TestFunction.monoCLM_apply, hUΩ, h0]
    · exact indicator_of_notMem hq_neg _

/-- Step 4a/4b combined: For any `c d : AngularFrame o ω`, `z ∈ c.source`, `Φ t z ∈ d.source`,
`e := c.timeMap L d t` is analytic at `c.chart L z`, `e.symm` is analytic at `d.chart L (Φ t z)`,
and on a neighborhood `U` of `c.chart L z`,
`restrictCLM (scalarDist c) = compCLMOfOpenPartialHomeomorph e ... (scalarDist d)`. -/
theorem analytic_and_pullback_timeMap (u : (SM → ℂ) → ℂ) (hdist : IsDistribution o u)
    (hWFI : WeakFirstIntegral o u) (c d : AngularFrame o ω) {z : SM}
    (hz : z ∈ c.source) {t : ℝ} (ht : Φ t z ∈ d.source) :
    let e := c.timeMap L d t
    AnalyticAt ℝ e (c.chart L z) ∧
    AnalyticAt ℝ e.symm (d.chart L (Φ t z)) ∧
    ∃ (U : Opens E) (_ : c.chart L z ∈ U) (_ : U ≤ c.domain L)
      (hUs : (U : Set E) ⊆ e.source) (hU_map : MapsTo e U (d.domain L)),
      (restrictCLM (scalarDist o u hdist c) : 𝓓'(U, ℂ)) =
        compCLMOfOpenPartialHomeomorph e (c.smooth_timeMap L d t) (c.smooth_inverse L d t)
          hUs hU_map (scalarDist o u hdist d) := by
  intro e
  obtain ⟨han_fwd, hjac_ev⟩ := analytic_and_jacobian_timeMap o c d hz ht
  have ht_neg : Φ (-t) (Φ t z) ∈ c.source := by simpa [← (Φ).map_add] using hz
  have han_inv : AnalyticAt ℝ e.symm (d.chart L (Φ t z)) :=
    (analytic_and_jacobian_timeMap o d c ht ht_neg).1
  have he_src : c.chart L z ∈ e.source := by
    rw [AngularFrame.timeMap_source, (c.chart L).left_inv hz]
    exact ⟨c.read_mem L hz, ht⟩
  obtain ⟨U₀, hU₀_sub, hU₀_open, hz_U₀⟩ := _root_.mem_nhds_iff.mp
    (inter_mem (inter_mem ((c.open_target L).mem_nhds (c.read_mem L hz))
      (e.open_source.mem_nhds he_src)) hjac_ev)
  let U : Opens E := ⟨U₀, hU₀_open⟩
  have hUΩ : U ≤ c.domain L := fun _ hx ↦ (hU₀_sub hx).1.1
  have hUs : (U : Set E) ⊆ e.source := fun _ hx ↦ (hU₀_sub hx).1.2
  have hU_jac : ∀ x ∈ U, frameDensity o c x =
      frameDensity o d (e x) * |(fderiv ℝ e x).det| := fun _ hx ↦ (hU₀_sub hx).2
  have hU_map : MapsTo e U (d.domain L) := fun x hx ↦
    d.mem_domain L ((AngularFrame.timeMap_source c L d).mp (hUs hx)).2
  refine ⟨han_fwd, han_inv, U, hz_U₀, hUΩ, hUs, hU_map, ?_⟩
  ext φ
  rw [restrictCLM_apply, compCLMOfOpenPartialHomeomorph_apply]
  simp only [scalarDist, Distribution.smulLeftCLMOfContDiffOn_apply]
  have hρc : ContDiffOn ℝ (⊤ : ℕ∞) (fun w ↦ (frameDensity o c w)⁻¹) (c.domain L) :=
    (analyticOnNhd_inv_frameDensity o c).contDiffOn_of_completeSpace (n := ∞)
  have hρd : ContDiffOn ℝ (⊤ : ℕ∞) (fun w ↦ (frameDensity o d w)⁻¹) (d.domain L) :=
    (analyticOnNhd_inv_frameDensity o d).contDiffOn_of_completeSpace (n := ∞)
  let φ_c : 𝓓(c.domain L, ℝ) := TestFunction.smulLeftCLMOfContDiffOn hρc (monoCLM ℝ φ)
  let F_c : SM → ℂ := c.source.indicator (fun p ↦ (φ_c (c.chart L p) : ℂ))
  have hFc_sm : SmoothTest o F_c := by
    convert smoothTest_indicator_chart o c
      (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ_c) using 1
    ext p; by_cases hp : p ∈ c.source <;> simp [hp, F_c]
  have hFd_eq := indicator_pushforward_frameDensity_eq o c d t hUΩ hUs hU_map hU_jac hρc hρd φ
  rw [chartDist_apply, chartDist_apply]
  change u F_c = _
  rw [hFd_eq, global_flow_invariance o u hdist hWFI hFc_sm (-t)]

end ChartAndFlow

end GrassmannianYangyang.Provider.StrictPositive
