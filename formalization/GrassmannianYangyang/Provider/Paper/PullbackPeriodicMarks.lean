module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import TauCeti.Analysis.Normed.Operator.Bilinear
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology

/-!
# Native provider for `GE-S1-pullback` (`pullbackPeriodicMarks`)

Proves smooth convergence of pullback metrics along a sequence of metrics `h n → g` and
diffeomorphisms `F n → id`, together with exact unit-norm preservation and geodesic return
transfer at the unchanged return time `T n`.
-/

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TauCeti.Manifold ContMDiffRiemannianMetric
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-! ### Uniform convergence of iterated Fréchet derivatives
under bilinear products and composition -/

section IteratedFDerivUniform

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

private lemma tendstoUniformlyOn_iteratedFDeriv_zero_iff
    {F : Type u} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {u : ℕ → E → F} {u₀ : E → F} {K : Set E} :
    TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ 0 (u n)) (iteratedFDeriv ℝ 0 u₀) atTop K ↔
      TendstoUniformlyOn u u₀ atTop K := by
  let e := continuousMultilinearCurryFin0 ℝ E F
  constructor
  · intro h
    have h' := e.isometry.uniformContinuous.comp_tendstoUniformlyOn h
    refine (h'.congr (Eventually.of_forall fun n y _ ↦ ?_)).congr_right fun y _ ↦ ?_
    · simp [e, iteratedFDeriv_zero_eq_comp]
    · simp [e, iteratedFDeriv_zero_eq_comp]
  · intro h
    have h' := e.symm.isometry.uniformContinuous.comp_tendstoUniformlyOn h
    refine (h'.congr (Eventually.of_forall fun n y _ ↦ ?_)).congr_right fun y _ ↦ ?_
    · simp [e, iteratedFDeriv_zero_eq_comp]
    · simp [e, iteratedFDeriv_zero_eq_comp]

private lemma tendstoUniformlyOn_iteratedFDeriv_succ_iff
    {F : Type u} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {u : ℕ → E → F} {u₀ : E → F} {K : Set E} {m : ℕ} :
    TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ (m + 1) (u n))
        (iteratedFDeriv ℝ (m + 1) u₀) atTop K ↔
      TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (fderiv ℝ (u n)))
        (iteratedFDeriv ℝ m (fderiv ℝ u₀)) atTop K := by
  let e := continuousMultilinearCurryRightEquiv' ℝ m E F
  constructor
  · intro h
    have h' := e.isometry.uniformContinuous.comp_tendstoUniformlyOn h
    refine (h'.congr (Eventually.of_forall fun n y _ ↦ ?_)).congr_right fun y _ ↦ ?_
    · simp [e, iteratedFDeriv_succ_eq_comp_right]
    · simp [e, iteratedFDeriv_succ_eq_comp_right]
  · intro h
    have h' := e.symm.isometry.uniformContinuous.comp_tendstoUniformlyOn h
    refine (h'.congr (Eventually.of_forall fun n y _ ↦ ?_)).congr_right fun y _ ↦ ?_
    · simp [e, iteratedFDeriv_succ_eq_comp_right]
    · simp [e, iteratedFDeriv_succ_eq_comp_right]

private lemma tendstoUniformlyOn_iteratedFDeriv_congr_open
    {F : Type u} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {W K : Set E} (hW : IsOpen W) (hKW : K ⊆ W) {m : ℕ}
    {u v : ℕ → E → F} {u₀ v₀ : E → F}
    (heq : ∀ᶠ n in atTop, EqOn (u n) (v n) W) (heq₀ : EqOn u₀ v₀ W)
    (h : TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (u n))
      (iteratedFDeriv ℝ m u₀) atTop K) :
    TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (v n)) (iteratedFDeriv ℝ m v₀) atTop K := by
  refine (h.congr ?_).congr_right fun y hy ↦ ?_
  · filter_upwards [heq] with n hn y hy
    exact ((hn.eventuallyEq_of_mem (hW.mem_nhds (hKW hy))).iteratedFDeriv ℝ m).self_of_nhds
  · exact ((heq₀.eventuallyEq_of_mem (hW.mem_nhds (hKW hy))).iteratedFDeriv ℝ m).self_of_nhds

private lemma tendstoUniformlyOn_iteratedFDeriv_add
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {W K : Set E} (hW : IsOpen W) (hKW : K ⊆ W) {m : ℕ}
    {u v : ℕ → E → F} {u₀ v₀ : E → F}
    (hu : ∀ᶠ n in atTop, ContDiffOn ℝ m (u n) W) (hv : ∀ᶠ n in atTop, ContDiffOn ℝ m (v n) W)
    (hu₀ : ContDiffOn ℝ m u₀ W) (hv₀ : ContDiffOn ℝ m v₀ W)
    (htu : TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (u n)) (iteratedFDeriv ℝ m u₀) atTop K)
    (htv : TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (v n)) (iteratedFDeriv ℝ m v₀) atTop K) :
    TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (fun y ↦ u n y + v n y))
      (iteratedFDeriv ℝ m (fun y ↦ u₀ y + v₀ y)) atTop K := by
  refine ((htu.add htv).congr ?_).congr_right fun y hy ↦ ?_
  · filter_upwards [hu, hv] with n hun hvn y hy
    exact (iteratedFDeriv_add_apply (hun.contDiffAt (hW.mem_nhds (hKW hy)))
      (hvn.contDiffAt (hW.mem_nhds (hKW hy)))).symm
  · exact (iteratedFDeriv_add_apply (hu₀.contDiffAt (hW.mem_nhds (hKW hy)))
      (hv₀.contDiffAt (hW.mem_nhds (hKW hy)))).symm

omit [NormedSpace ℝ E] in
private lemma tendstoUniformlyOn_bilinear_zero
    {F₁ F₂ F₃ : Type*} [NormedAddCommGroup F₁] [NormedSpace ℝ F₁]
    [NormedAddCommGroup F₂] [NormedSpace ℝ F₂] [NormedAddCommGroup F₃] [NormedSpace ℝ F₃]
    (P : F₁ →L[ℝ] F₂ →L[ℝ] F₃) {K : Set E} (hK : IsCompact K)
    {u : ℕ → E → F₁} {v : ℕ → E → F₂} {u₀ : E → F₁} {v₀ : E → F₂}
    (hu₀c : ContinuousOn u₀ K) (hv₀c : ContinuousOn v₀ K)
    (hu : TendstoUniformlyOn u u₀ atTop K) (hv : TendstoUniformlyOn v v₀ atTop K) :
    TendstoUniformlyOn (fun n y ↦ P (u n y) (v n y)) (fun y ↦ P (u₀ y) (v₀ y)) atTop K := by
  obtain ⟨Mu, hMu⟩ := hK.exists_bound_of_continuousOn hu₀c
  obtain ⟨Mv, hMv⟩ := hK.exists_bound_of_continuousOn hv₀c
  let C : ℝ := ‖P‖ + 1
  let M : ℝ := max Mu 0 + max Mv 0 + 1
  have hC : 0 < C := by positivity
  have hM : 0 < M := by positivity
  rw [Metric.tendstoUniformlyOn_iff] at hu hv ⊢
  intro ε hε
  let δ : ℝ := min 1 (ε / (2 * C * M))
  have hδ : 0 < δ := lt_min zero_lt_one (by positivity)
  filter_upwards [hu δ hδ, hv δ hδ] with n hun hvn y hy
  have h1 : ‖u n y - u₀ y‖ < δ := by
    simpa only [dist_comm, dist_eq_norm] using hun y hy
  have h2 : ‖v n y - v₀ y‖ < δ := by
    simpa only [dist_comm, dist_eq_norm] using hvn y hy
  have hvn_le : ‖v n y‖ ≤ M := by
    have htri : ‖v n y‖ ≤ ‖v n y - v₀ y‖ + ‖v₀ y‖ := by
      simpa using norm_add_le (v n y - v₀ y) (v₀ y)
    have h0 : ‖v₀ y‖ ≤ max Mv 0 := (hMv y hy).trans (le_max_left _ _)
    have h1' : ‖v n y - v₀ y‖ ≤ 1 := h2.le.trans (min_le_left _ _)
    have hMu0 : 0 ≤ max Mu 0 := le_max_right _ _
    linarith
  have hu₀_le : ‖u₀ y‖ ≤ M := by
    have h0 : ‖u₀ y‖ ≤ max Mu 0 := (hMu y hy).trans (le_max_left _ _)
    have hMv0 : 0 ≤ max Mv 0 := le_max_right _ _
    linarith
  have hsplit : P (u n y) (v n y) - P (u₀ y) (v₀ y) =
      P (u n y - u₀ y) (v n y) + P (u₀ y) (v n y - v₀ y) := by
    have h1' : P (u n y - u₀ y) (v n y) = P (u n y) (v n y) - P (u₀ y) (v n y) := by
      rw [map_sub]; rfl
    have h2' : P (u₀ y) (v n y - v₀ y) = P (u₀ y) (v n y) - P (u₀ y) (v₀ y) := map_sub _ _ _
    rw [h1', h2']
    abel
  rw [dist_comm, dist_eq_norm, hsplit]
  have hb1 : ‖P (u n y - u₀ y) (v n y)‖ ≤ ‖P‖ * ‖u n y - u₀ y‖ * ‖v n y‖ :=
    P.le_opNorm₂ (u n y - u₀ y) (v n y)
  have hb2 : ‖P (u₀ y) (v n y - v₀ y)‖ ≤ ‖P‖ * ‖u₀ y‖ * ‖v n y - v₀ y‖ :=
    P.le_opNorm₂ (u₀ y) (v n y - v₀ y)
  have hδ_le : δ ≤ ε / (2 * C * M) := min_le_right _ _
  have hP_le : ‖P‖ ≤ C := by linarith
  have hterm1 : ‖P (u n y - u₀ y) (v n y)‖ < ε / 2 := by
    calc ‖P (u n y - u₀ y) (v n y)‖
        ≤ ‖P‖ * ‖u n y - u₀ y‖ * ‖v n y‖ := hb1
      _ ≤ C * ‖u n y - u₀ y‖ * M := by gcongr
      _ < C * δ * M := by gcongr
      _ ≤ C * (ε / (2 * C * M)) * M := by gcongr
      _ = ε / 2 := by field_simp [hC.ne', hM.ne']
  have hterm2 : ‖P (u₀ y) (v n y - v₀ y)‖ < ε / 2 := by
    calc ‖P (u₀ y) (v n y - v₀ y)‖
        ≤ ‖P‖ * ‖u₀ y‖ * ‖v n y - v₀ y‖ := hb2
      _ ≤ C * M * ‖v n y - v₀ y‖ := by gcongr
      _ < C * M * δ := by gcongr
      _ ≤ C * M * (ε / (2 * C * M)) := by gcongr
      _ = ε / 2 := by field_simp [hC.ne', hM.ne']
  exact (norm_add_le _ _).trans_lt (by linarith)

private lemma fderiv_bilinear_apply
    {F₁ F₂ F₃ : Type*} [NormedAddCommGroup F₁] [NormedSpace ℝ F₁]
    [NormedAddCommGroup F₂] [NormedSpace ℝ F₂] [NormedAddCommGroup F₃] [NormedSpace ℝ F₃]
    (P : F₁ →L[ℝ] F₂ →L[ℝ] F₃) {u : E → F₁} {v : E → F₂} {y : E}
    (hu : DifferentiableAt ℝ u y) (hv : DifferentiableAt ℝ v y) :
    fderiv ℝ (fun z ↦ P (u z) (v z)) y =
      ((ContinuousLinearMap.compL ℝ E F₂ F₃).comp P) (u y) (fderiv ℝ v y) +
      ((ContinuousLinearMap.compL ℝ E F₁ F₃).comp P.flip) (v y) (fderiv ℝ u y) := by
  have h1 : HasFDerivAt (fun z ↦ P (u z)) (P.comp (fderiv ℝ u y)) y :=
    P.hasFDerivAt.comp y hu.hasFDerivAt
  have h2 := h1.clm_apply hv.hasFDerivAt
  rw [h2.fderiv]
  ext w
  simp

private lemma tendstoUniformlyOn_iteratedFDeriv_bilinear :
    ∀ (m : ℕ) {F₁ F₂ F₃ : Type u} [NormedAddCommGroup F₁] [NormedSpace ℝ F₁]
      [NormedAddCommGroup F₂] [NormedSpace ℝ F₂] [NormedAddCommGroup F₃] [NormedSpace ℝ F₃]
      (P : F₁ →L[ℝ] F₂ →L[ℝ] F₃) {W K : Set E} (_ : IsOpen W) (_ : IsCompact K) (_ : K ⊆ W)
      {u : ℕ → E → F₁} {v : ℕ → E → F₂} {u₀ : E → F₁} {v₀ : E → F₂},
      (∀ᶠ n in atTop, ContDiffOn ℝ m (u n) W) → (∀ᶠ n in atTop, ContDiffOn ℝ m (v n) W) →
      ContDiffOn ℝ m u₀ W → ContDiffOn ℝ m v₀ W →
      (∀ j ≤ m, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ j (u n))
        (iteratedFDeriv ℝ j u₀) atTop K) →
      (∀ j ≤ m, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ j (v n))
        (iteratedFDeriv ℝ j v₀) atTop K) →
      TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (fun y ↦ P (u n y) (v n y)))
        (iteratedFDeriv ℝ m (fun y ↦ P (u₀ y) (v₀ y))) atTop K
  | 0, _, _, _, _, _, _, _, _, _, P, _, _, _, hK, hKW, _, _, _, _, _, _, hu₀, hv₀, htu, htv =>
    tendstoUniformlyOn_iteratedFDeriv_zero_iff.mpr <|
      tendstoUniformlyOn_bilinear_zero P hK (hu₀.continuousOn.mono hKW) (hv₀.continuousOn.mono hKW)
        (tendstoUniformlyOn_iteratedFDeriv_zero_iff.mp (htu 0 le_rfl))
        (tendstoUniformlyOn_iteratedFDeriv_zero_iff.mp (htv 0 le_rfl))
  | m + 1, F₁, F₂, F₃, _, _, _, _, _, _, P, W, K, hW, hK, hKW, u, v, u₀, v₀,
      hu, hv, hu₀, hv₀, htu, htv => by
    let _ : NormedAddCommGroup (E →L[ℝ] F₁) := ContinuousLinearMap.toNormedAddCommGroup
    let _ : NormedSpace ℝ (E →L[ℝ] F₁) := ContinuousLinearMap.toNormedSpace
    let _ : NormedAddCommGroup (E →L[ℝ] F₂) := ContinuousLinearMap.toNormedAddCommGroup
    let _ : NormedSpace ℝ (E →L[ℝ] F₂) := ContinuousLinearMap.toNormedSpace
    let _ : NormedAddCommGroup (E →L[ℝ] F₃) := ContinuousLinearMap.toNormedAddCommGroup
    let _ : NormedSpace ℝ (E →L[ℝ] F₃) := ContinuousLinearMap.toNormedSpace
    let _ : NormedAddCommGroup ((E →L[ℝ] F₁) →L[ℝ] E →L[ℝ] F₃) :=
      ContinuousLinearMap.toNormedAddCommGroup
    let _ : NormedSpace ℝ ((E →L[ℝ] F₁) →L[ℝ] E →L[ℝ] F₃) := ContinuousLinearMap.toNormedSpace
    let _ : NormedAddCommGroup ((E →L[ℝ] F₂) →L[ℝ] E →L[ℝ] F₃) :=
      ContinuousLinearMap.toNormedAddCommGroup
    let _ : NormedSpace ℝ ((E →L[ℝ] F₂) →L[ℝ] E →L[ℝ] F₃) := ContinuousLinearMap.toNormedSpace
    let P₁ : F₁ →L[ℝ] (E →L[ℝ] F₂) →L[ℝ] (E →L[ℝ] F₃) :=
      (ContinuousLinearMap.compL ℝ E F₂ F₃).comp P
    let P₂ : F₂ →L[ℝ] (E →L[ℝ] F₁) →L[ℝ] (E →L[ℝ] F₃) :=
      (ContinuousLinearMap.compL ℝ E F₁ F₃).comp P.flip
    have hdu : ∀ᶠ n in atTop, ContDiffOn ℝ m (fderiv ℝ (u n)) W := by
      filter_upwards [hu] with n hn; exact hn.fderiv_of_isOpen hW (by simp)
    have hdv : ∀ᶠ n in atTop, ContDiffOn ℝ m (fderiv ℝ (v n)) W := by
      filter_upwards [hv] with n hn; exact hn.fderiv_of_isOpen hW (by simp)
    have hdu₀ : ContDiffOn ℝ m (fderiv ℝ u₀) W := hu₀.fderiv_of_isOpen hW (by simp)
    have hdv₀ : ContDiffOn ℝ m (fderiv ℝ v₀) W := hv₀.fderiv_of_isOpen hW (by simp)
    have h1 := tendstoUniformlyOn_iteratedFDeriv_bilinear m P₁ hW hK hKW
      (hu.mono fun _ h ↦ h.of_le (by exact_mod_cast Nat.le_succ m)) hdv
      (hu₀.of_le (by exact_mod_cast Nat.le_succ m)) hdv₀
      (fun j hj ↦ htu j (hj.trans (Nat.le_succ m)))
      (fun j hj ↦ tendstoUniformlyOn_iteratedFDeriv_succ_iff.mp (htv (j + 1) (Nat.succ_le_succ hj)))
    have h2 := tendstoUniformlyOn_iteratedFDeriv_bilinear m P₂ hW hK hKW
      (hv.mono fun _ h ↦ h.of_le (by exact_mod_cast Nat.le_succ m)) hdu
      (hv₀.of_le (by exact_mod_cast Nat.le_succ m)) hdu₀
      (fun j hj ↦ htv j (hj.trans (Nat.le_succ m)))
      (fun j hj ↦ tendstoUniformlyOn_iteratedFDeriv_succ_iff.mp (htu (j + 1) (Nat.succ_le_succ hj)))
    have hsum := tendstoUniformlyOn_iteratedFDeriv_add hW hKW
      (by filter_upwards [hu, hdv] with n hun hdvn
          exact (P₁.contDiff.comp_contDiffOn
            (hun.of_le (by exact_mod_cast Nat.le_succ m))).clm_apply hdvn)
      (by filter_upwards [hv, hdu] with n hvn hdun
          exact (P₂.contDiff.comp_contDiffOn
            (hvn.of_le (by exact_mod_cast Nat.le_succ m))).clm_apply hdun)
      ((P₁.contDiff.comp_contDiffOn (hu₀.of_le (by exact_mod_cast Nat.le_succ m))).clm_apply hdv₀)
      ((P₂.contDiff.comp_contDiffOn (hv₀.of_le (by exact_mod_cast Nat.le_succ m))).clm_apply hdu₀)
      h1 h2
    refine tendstoUniformlyOn_iteratedFDeriv_succ_iff.mpr ?_
    refine tendstoUniformlyOn_iteratedFDeriv_congr_open hW hKW ?_ ?_ hsum
    · filter_upwards [hu, hv] with n hun hvn y hy
      exact (fderiv_bilinear_apply P
        ((hun.contDiffAt (hW.mem_nhds hy)).differentiableAt (by simp))
        ((hvn.contDiffAt (hW.mem_nhds hy)).differentiableAt (by simp))).symm
    · intro y hy
      exact (fderiv_bilinear_apply P
        ((hu₀.contDiffAt (hW.mem_nhds hy)).differentiableAt (by simp))
        ((hv₀.contDiffAt (hW.mem_nhds hy)).differentiableAt (by simp))).symm

omit [NormedSpace ℝ E] in
private lemma tendstoUniformlyOn_comp_id_zero
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {L K : Set E} (hL : IsCompact L) (hKL : K ⊆ L)
    {H : ℕ → E → F} {G : E → F} {f : ℕ → E → E}
    (hGc : ContinuousOn G L)
    (hmaps : ∀ᶠ n in atTop, MapsTo (f n) K L)
    (hH : TendstoUniformlyOn H G atTop L) (hf : TendstoUniformlyOn f id atTop K) :
    TendstoUniformlyOn (fun n ↦ H n ∘ f n) G atTop K := by
  have hunif : UniformContinuousOn G L := hL.uniformContinuousOn_of_continuous hGc
  rw [Metric.uniformContinuousOn_iff] at hunif
  rw [Metric.tendstoUniformlyOn_iff] at hH hf ⊢
  intro ε hε
  obtain ⟨δ, hδ, hGδ⟩ := hunif (ε / 2) (half_pos hε)
  filter_upwards [hmaps, hH (ε / 2) (half_pos hε), hf δ hδ] with n hmn hHn hfn y hy
  have h1 : dist (G (f n y)) (H n (f n y)) < ε / 2 := hHn (f n y) (hmn hy)
  have h2 : dist (G y) (G (f n y)) < ε / 2 :=
    hGδ y (hKL hy) (f n y) (hmn hy) (by simpa only [id_eq] using hfn y hy)
  exact (dist_triangle (G y) (G (f n y)) (H n (f n y))).trans_lt (by linarith)

private lemma tendstoUniformlyOn_iteratedFDeriv_comp_id :
    ∀ (m : ℕ) {F : Type u} [NormedAddCommGroup F] [NormedSpace ℝ F]
      {V L W K : Set E} (_ : IsOpen V) (_ : IsCompact L) (_ : L ⊆ V)
      (_ : IsOpen W) (_ : W ⊆ V) (_ : IsCompact K) (_ : K ⊆ W) (_ : K ⊆ L)
      {H : ℕ → E → F} {G : E → F} {f : ℕ → E → E},
      (∀ᶠ n in atTop, ContDiffOn ℝ m (H n) V) → ContDiffOn ℝ m G V →
      (∀ᶠ n in atTop, ContDiffOn ℝ m (f n) W) →
      (∀ᶠ n in atTop, MapsTo (f n) W V ∧ MapsTo (f n) K L) →
      (∀ j ≤ m, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ j (H n))
        (iteratedFDeriv ℝ j G) atTop L) →
      (∀ j ≤ m, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ j (f n))
        (iteratedFDeriv ℝ j id) atTop K) →
      TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ m (H n ∘ f n))
        (iteratedFDeriv ℝ m G) atTop K
  | 0, _, _, _, _, _, _, _, _, hL, hLV, _, _, _, _, hKL, _, _, _, _, hG, _, hmaps, hH, hf =>
    tendstoUniformlyOn_iteratedFDeriv_zero_iff.mpr <|
      tendstoUniformlyOn_comp_id_zero hL hKL (hG.continuousOn.mono hLV)
        (hmaps.mono fun _ h ↦ h.2)
        (tendstoUniformlyOn_iteratedFDeriv_zero_iff.mp (hH 0 le_rfl))
        (tendstoUniformlyOn_iteratedFDeriv_zero_iff.mp (hf 0 le_rfl))
  | m + 1, F, _, _, V, L, W, K, hV, hL, hLV, hW, hWV, hK, hKW, hKL, H, G, f,
      hHcd, hGcd, hfcd, hmaps, hH, hf => by
    have hdHcd : ∀ᶠ n in atTop, ContDiffOn ℝ m (fderiv ℝ (H n)) V := by
      filter_upwards [hHcd] with n hn; exact hn.fderiv_of_isOpen hV (by simp)
    have hdGcd : ContDiffOn ℝ m (fderiv ℝ G) V := hGcd.fderiv_of_isOpen hV (by simp)
    have hdfcd : ∀ᶠ n in atTop, ContDiffOn ℝ m (fderiv ℝ (f n)) W := by
      filter_upwards [hfcd] with n hn; exact hn.fderiv_of_isOpen hW (by simp)
    have hdH_comp := fun j (hj : j ≤ m) ↦
      tendstoUniformlyOn_iteratedFDeriv_comp_id j hV hL hLV hW hWV hK hKW hKL
        (hdHcd.mono fun _ h ↦ h.of_le (by exact_mod_cast hj))
        (hdGcd.of_le (by exact_mod_cast hj))
        (hfcd.mono fun _ h ↦ h.of_le (by exact_mod_cast hj.trans (Nat.le_succ m)))
        hmaps
        (fun i hi ↦ tendstoUniformlyOn_iteratedFDeriv_succ_iff.mp
          (hH (i + 1) (Nat.succ_le_succ (hi.trans hj))))
        (fun i hi ↦ hf i ((hi.trans hj).trans (Nat.le_succ m)))
    have hcomp_cd : ∀ᶠ n in atTop, ContDiffOn ℝ m (fderiv ℝ (H n) ∘ f n) W := by
      filter_upwards [hdHcd, hfcd, hmaps] with n hn hfn hm
      exact hn.comp (hfn.of_le (by exact_mod_cast Nat.le_succ m)) hm.1
    have hdid : ContDiffOn ℝ m (fderiv ℝ (id : E → E)) W := by
      rw [show fderiv ℝ (id : E → E) = fun _ ↦ ContinuousLinearMap.id ℝ E from
        funext fun y ↦ (hasFDerivAt_id y).fderiv]
      exact contDiffOn_const
    have hbil := tendstoUniformlyOn_iteratedFDeriv_bilinear m
      (ContinuousLinearMap.compL ℝ E E F) hW hK hKW hcomp_cd hdfcd (hdGcd.mono hWV) hdid
      hdH_comp
      (fun j hj ↦ tendstoUniformlyOn_iteratedFDeriv_succ_iff.mp (hf (j + 1) (Nat.succ_le_succ hj)))
    refine tendstoUniformlyOn_iteratedFDeriv_succ_iff.mpr ?_
    refine tendstoUniformlyOn_iteratedFDeriv_congr_open hW hKW ?_ ?_ hbil
    · filter_upwards [hHcd, hfcd, hmaps] with n hHn hfn hm y hy
      exact (fderiv_comp y
        ((hHn.contDiffAt (hV.mem_nhds (hm.1 hy))).differentiableAt (by simp))
        ((hfn.contDiffAt (hW.mem_nhds hy)).differentiableAt (by simp))).symm
    · intro y _
      simp [(hasFDerivAt_id y).fderiv]

end IteratedFDerivUniform

/-! ### Smooth convergence and geodesic return transfer for pullback sequences -/

section PullbackSequence

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

private local instance : NormedAddCommGroup (B →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup (B →L[ℝ] B) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (B →L[ℝ] B) := ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup ((B →L[ℝ] B) →L[ℝ] B →L[ℝ] B →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ ((B →L[ℝ] B) →L[ℝ] B →L[ℝ] B →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup ((B →L[ℝ] B →L[ℝ] ℝ) →L[ℝ] B →L[ℝ] B →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ ((B →L[ℝ] B →L[ℝ] ℝ) →L[ℝ] B →L[ℝ] B →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

private lemma exists_compact_interior_subset {U A : Set B} (hU : IsOpen U) (hA : IsCompact A)
    (hAU : A ⊆ U) : ∃ K : Set B, IsCompact K ∧ A ⊆ interior K ∧ K ⊆ U := by
  choose N hNnhds hNU hNc using fun y : A ↦ local_compact_nhds (hU.mem_nhds (hAU y.property))
  have hcov : A ⊆ ⋃ y : A, interior (N y) := fun y hy ↦
    mem_iUnion.mpr ⟨⟨y, hy⟩, mem_interior_iff_mem_nhds.mpr (hNnhds ⟨y, hy⟩)⟩
  obtain ⟨s, hs⟩ := hA.elim_finite_subcover (fun y : A ↦ interior (N y))
    (fun _ ↦ isOpen_interior) hcov
  refine ⟨⋃ y ∈ s, N y, s.isCompact_biUnion fun y _ ↦ hNc y, ?_,
    iUnion₂_subset fun y _ ↦ hNU y⟩
  exact hs.trans (iUnion₂_subset fun y hy ↦ interior_mono (subset_biUnion_of_mem hy))

omit [FiniteDimensional ℝ B] in
private lemma tendstoUniformlyOn_chartMetric_pullback
    {V W L A : Set B} {m : ℕ}
    (hV : IsOpen V) (hLc : IsCompact L) (hLV : L ⊆ V)
    (hW : IsOpen W) (hWV : W ⊆ V) (hA : IsCompact A) (hAW : A ⊆ W) (hAL : A ⊆ L)
    {H : ℕ → B → B →L[ℝ] B →L[ℝ] ℝ} {G : B → B →L[ℝ] B →L[ℝ] ℝ}
    {f : ℕ → B → B}
    (hH_cd : ∀ n, ContDiffOn ℝ m (H n) V) (hG_cd : ContDiffOn ℝ m G V)
    (hf_cd : ∀ᶠ n in atTop, ContDiffOn ℝ (m + 1) (f n) W)
    (hmaps : ∀ᶠ n in atTop, MapsTo (f n) W V ∧ MapsTo (f n) A L)
    (hH_unif : ∀ i ≤ m, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ i (H n))
      (iteratedFDeriv ℝ i G) atTop L)
    (hf_unif : ∀ i ≤ m + 1, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ i (f n))
      (iteratedFDeriv ℝ i (id : B → B)) atTop A) :
    TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ m (fun y ↦
        ((ContinuousLinearMap.compL ℝ B (B →L[ℝ] ℝ) (B →L[ℝ] ℝ)).comp
          (ContinuousLinearMap.compL ℝ B B ℝ).flip)
          (fderiv ℝ (f n) y)
          (ContinuousLinearMap.compL ℝ B B (B →L[ℝ] ℝ) (H n (f n y)) (fderiv ℝ (f n) y))))
      (iteratedFDeriv ℝ m G) atTop A := by
  let Q₁ : (B →L[ℝ] B →L[ℝ] ℝ) →L[ℝ] (B →L[ℝ] B) →L[ℝ] (B →L[ℝ] B →L[ℝ] ℝ) :=
    ContinuousLinearMap.compL ℝ B B (B →L[ℝ] ℝ)
  let Q₂ : (B →L[ℝ] B) →L[ℝ] (B →L[ℝ] B →L[ℝ] ℝ) →L[ℝ] (B →L[ℝ] B →L[ℝ] ℝ) :=
    (ContinuousLinearMap.compL ℝ B (B →L[ℝ] ℝ) (B →L[ℝ] ℝ)).comp
      (ContinuousLinearMap.compL ℝ B B ℝ).flip
  have hH_comp := fun j (hj : j ≤ m) ↦
    tendstoUniformlyOn_iteratedFDeriv_comp_id j hV hLc hLV hW hWV hA hAW hAL
      (Eventually.of_forall fun n ↦ (hH_cd n).of_le (by exact_mod_cast hj))
      (hG_cd.of_le (by exact_mod_cast hj))
      (hf_cd.mono fun _ h ↦ h.of_le (by exact_mod_cast hj.trans (Nat.le_succ m)))
      hmaps (fun i hi ↦ hH_unif i (hi.trans hj))
      (fun i hi ↦ hf_unif i (hi.trans (hj.trans (Nat.le_succ m))))
  have hdf_cd : ∀ᶠ n in atTop, ContDiffOn ℝ m (fderiv ℝ (f n)) W := by
    filter_upwards [hf_cd] with n hn; exact hn.fderiv_of_isOpen hW (by simp)
  have hdf_unif : ∀ j ≤ m, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ j (fderiv ℝ (f n)))
      (iteratedFDeriv ℝ j (fderiv ℝ (id : B → B))) atTop A := fun j hj ↦
    tendstoUniformlyOn_iteratedFDeriv_succ_iff.mp (hf_unif (j + 1) (Nat.add_le_add_right hj 1))
  have hHcomp_cd : ∀ᶠ n in atTop, ContDiffOn ℝ m (H n ∘ f n) W := by
    filter_upwards [hf_cd, hmaps] with n hfn hm
    exact (hH_cd n).comp (hfn.of_le (by exact_mod_cast Nat.le_succ m)) hm.1
  have hdid : ContDiffOn ℝ m (fderiv ℝ (id : B → B)) W := by
    rw [show fderiv ℝ (id : B → B) = fun _ ↦ ContinuousLinearMap.id ℝ B from
      funext fun y ↦ (hasFDerivAt_id y).fderiv]
    exact contDiffOn_const
  have hstep1 := fun j (hj : j ≤ m) ↦
    tendstoUniformlyOn_iteratedFDeriv_bilinear j Q₁ hW hA hAW
      (hHcomp_cd.mono fun _ h ↦ h.of_le (by exact_mod_cast hj))
      (hdf_cd.mono fun _ h ↦ h.of_le (by exact_mod_cast hj))
      ((hG_cd.mono hWV).of_le (by exact_mod_cast hj))
      (hdid.of_le (by exact_mod_cast hj))
      (fun i hi ↦ hH_comp i (hi.trans hj))
      (fun i hi ↦ hdf_unif i (hi.trans hj))
  have hstep1_cd : ∀ᶠ n in atTop,
      ContDiffOn ℝ m (fun y ↦ Q₁ (H n (f n y)) (fderiv ℝ (f n) y)) W := by
    filter_upwards [hHcomp_cd, hdf_cd] with n h1 h2
    exact (Q₁.contDiff.comp_contDiffOn h1).clm_apply h2
  have hstep2 := tendstoUniformlyOn_iteratedFDeriv_bilinear m Q₂ hW hA hAW hdf_cd hstep1_cd
    hdid ((Q₁.contDiff.comp_contDiffOn (hG_cd.mono hWV)).clm_apply hdid) hdf_unif hstep1
  refine tendstoUniformlyOn_iteratedFDeriv_congr_open hW hAW
    (Eventually.of_forall fun _ _ _ ↦ rfl) ?_ hstep2
  intro y _
  ext u w
  simp [Q₁, Q₂, (hasFDerivAt_id y).fderiv]

private lemma tendsto_pullback_metrics
    (g : SmoothMetric B M) (h k : ℕ → SmoothMetric B M) (hh : Tendsto h atTop (𝓝 g))
    (F : ℕ → M ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ M)
    (hf : ∀ (x : M) (K : Set B), IsCompact K → K ⊆ (chartAt B x).target →
      (∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
      ∀ r : ℕ, TendstoUniformlyOn
        (fun n ↦ iteratedFDeriv ℝ r ((chartAt B x) ∘ F n ∘ (chartAt B x).symm))
        (iteratedFDeriv ℝ r (id : B → B)) atTop K)
    (hp : ∀ (n : ℕ) (x : M) (v w : TangentSpace 𝓘(ℝ, B) x), (k n).inner x v w =
      (h n).inner (F n x) (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (F n) x v)
        (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (F n) x w)) :
    Tendsto k atTop (𝓝 g) := by
  let IB := 𝓘(ℝ, B)
  have hpull_eq (n : ℕ) : k n = (h n).pullback (F n) ((F n).contMDiff.of_le (by simp))
      (fun y ↦ Function.LeftInverse.injective
        ((F n).mfderiv_symm_apply_mfderiv_apply (by simp) y)) :=
    ContMDiffRiemannianMetric.ext fun x v w ↦ by
      rw [ContMDiffRiemannianMetric.pullback_inner]
      exact hp n x v w
  have hh_unif := (ContMDiffRiemannianMetric.tendsto_chartCk_iff (I := IB) (M := M) ⊤).mp hh
  refine (ContMDiffRiemannianMetric.tendsto_chartCk_iff (I := IB) (M := M) ⊤).mpr ?_
  intro x m _ A hAt hA
  let V : Set B := (chartAt B x).target
  have hV : IsOpen V := (chartAt B x).open_target
  have hAt' : A ⊆ V := by
    simpa only [V, IB, extChartAt_target, modelWithCornersSelf_coe_symm, preimage_id_eq,
      ModelWithCorners.range_eq_univ, inter_univ, id_eq] using hAt
  obtain ⟨L, hLc, hAL, hLV⟩ := exists_compact_interior_subset hV hA hAt'
  obtain ⟨K₁, hK₁c, hAK₁, hK₁L⟩ := exists_compact_interior_subset isOpen_interior hA hAL
  let W : Set B := interior K₁
  have hW : IsOpen W := isOpen_interior
  have hWV : W ⊆ V := interior_subset.trans (hK₁L.trans (interior_subset.trans hLV))
  have hK₁V : K₁ ⊆ V := hK₁L.trans (interior_subset.trans hLV)
  have hAL' : A ⊆ L := hAL.trans interior_subset
  obtain ⟨hmaps_src, hf_unif⟩ := hf x K₁ hK₁c hK₁V
  let f (n : ℕ) : B → B := (chartAt B x) ∘ F n ∘ (chartAt B x).symm
  obtain ⟨δ, hδ, hthick⟩ := hK₁c.exists_thickening_subset_open isOpen_interior hK₁L
  have hf_zero : TendstoUniformlyOn f id atTop K₁ :=
    tendstoUniformlyOn_iteratedFDeriv_zero_iff.mp (hf_unif 0)
  have hmaps_f : ∀ᶠ n in atTop, MapsTo (f n) W V ∧ MapsTo (f n) A L := by
    filter_upwards [Metric.tendstoUniformlyOn_iff.mp hf_zero δ hδ] with n hn
    have hK₁L' : MapsTo (f n) K₁ L := fun y hy ↦ interior_subset <| hthick <| by
      rw [Metric.mem_thickening_iff]
      exact ⟨y, hy, by simpa only [dist_comm, id_eq] using hn y hy⟩
    exact ⟨fun y hy ↦ hLV (hK₁L' (interior_subset hy)),
      fun y hy ↦ hK₁L' (interior_subset (hAK₁ hy))⟩
  have hf_cd : ∀ᶠ n in atTop, ContDiffOn ℝ (m + 1) (f n) W := by
    filter_upwards [hmaps_src] with n hn
    have hsm := ((contMDiffOn_iff (s := univ)).mp ((F n).contMDiff.contMDiffOn)).2 x x
    rw [univ_inter] at hsm
    have hsub : W ⊆ (extChartAt IB x).target ∩
        (extChartAt IB x).symm ⁻¹' (F n ⁻¹' (extChartAt IB x).source) := fun y hy ↦
      ⟨by simpa [IB, extChartAt_target] using hWV hy,
        by simpa [IB, extChartAt_source] using hn ⟨y, interior_subset hy, rfl⟩⟩
    exact (contDiffOn_infty.mp (hsm.mono hsub) (m + 1))
  have hstep := tendstoUniformlyOn_chartMetric_pullback hV hLc hLV hW hWV hA hAK₁ hAL'
    (fun n ↦ by
      simpa [IB, extChartAt_target, V] using
        contDiffOn_infty.mp ((h n).toNondegenerateMetric.contDiffOn_chartMetric x) m)
    (by
      simpa [IB, extChartAt_target, V] using
        contDiffOn_infty.mp (g.toNondegenerateMetric.contDiffOn_chartMetric x) m)
    hf_cd hmaps_f
    (fun i _ ↦ hh_unif x i le_top L (by simpa [IB, extChartAt_target] using hLV) hLc)
    (fun i _ ↦ (hf_unif i).mono (hAK₁.trans interior_subset))
  refine tendstoUniformlyOn_iteratedFDeriv_congr_open hW hAK₁ ?_ (fun _ _ ↦ rfl) hstep
  filter_upwards [hmaps_src] with n hn y hy
  rw [hpull_eq n, chartMetric_pullback (h n) _ _
    (by simpa [IB, extChartAt_target] using hWV hy)
    (by simpa [IB, extChartAt_source] using hn ⟨y, interior_subset hy, rfl⟩)]
  rw [IB.range_eq_univ, fderivWithin_univ]
  ext u w
  rfl

private def metricGeodesic [T2Space M] (m : SmoothMetric B M)
    (u : TangentBundle 𝓘(ℝ, B) M) : ℝ → M :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨m.toRiemannianMetric⟩
  maximalGeodesic 𝓘(ℝ, B) M u.proj u.snd

private lemma maximalGeodesic_pullback [T2Space M]
    {N : Type v} [TopologicalSpace N] [ChartedSpace B N] [IsManifold 𝓘(ℝ, B) ∞ N] [T2Space N]
    (h : SmoothMetric B N) (Φ : M ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ N)
    (z : TangentBundle 𝓘(ℝ, B) M) (t : ℝ) :
    let hs : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) (∞ + 1) Φ := Φ.contMDiff.of_le (by simp)
    let hi : ∀ x, Function.Injective (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) Φ x) :=
      fun x ↦ Function.LeftInverse.injective (Φ.mfderiv_symm_apply_mfderiv_apply (by simp) x)
    metricGeodesic h (tangentMap 𝓘(ℝ, B) 𝓘(ℝ, B) Φ z) t =
      Φ (metricGeodesic (h.pullback Φ hs hi) z t) := by
  let hs : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) (∞ + 1) Φ := Φ.contMDiff.of_le (by simp)
  let hi : ∀ x, Function.Injective (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) Φ x) :=
    fun x ↦ Function.LeftInverse.injective (Φ.mfderiv_symm_apply_mfderiv_apply (by simp) x)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.pullback Φ hs hi).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : N ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨h.toRiemannianMetric⟩
  have H := (h.pullbackRiemannianIsometry Φ hs hi).maximalGeodesic_mfderiv z.proj z.snd t
  rw [ContMDiffRiemannianMetric.coe_pullbackRiemannianIsometry] at H
  exact H

private lemma return_transfer_at_index [CompactSpace M] [T2Space M]
    (h k : SmoothMetric B M) (Φ : M ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ M)
    (hp : ∀ (x : M) (v w : TangentSpace 𝓘(ℝ, B) x), k.inner x v w =
      h.inner (Φ x) (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) Φ x v) (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) Φ x w))
    (z : TangentBundle 𝓘(ℝ, B) M) (a : UnitSphere h)
    (he : tangentMap 𝓘(ℝ, B) 𝓘(ℝ, B) Φ z = a.val)
    {T : ℝ} (hret : geodesicFlow h T a = a) :
    k.inner z.proj z.snd z.snd = 1 ∧
      ∃ w : UnitSphere k, w.val = z ∧ geodesicFlow k T w = w := by
  let IB := 𝓘(ℝ, B)
  have hunit_eq (m : SmoothMetric B M) (u : TangentBundle IB M) :
      u ∈ {v : TangentBundle IB M |
        letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨m.toRiemannianMetric⟩
        ‖v.snd‖ = 1} ↔ m.inner u.proj u.snd u.snd = 1 := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨m.toRiemannianMetric⟩
    change ‖u.snd‖ = 1 ↔ _
    rw [← m.norm_sq]
    exact ⟨fun h0 ↦ by rw [h0, one_pow], fun h0 ↦ by nlinarith [norm_nonneg u.snd]⟩
  have hu : k.inner z.proj z.snd z.snd = 1 := by
    rw [hp z.proj z.snd z.snd]
    have ha : h.inner a.val.proj a.val.snd a.val.snd = 1 := (hunit_eq h a.val).mp a.property
    rw [← he] at ha
    exact ha
  let w : UnitSphere k := ⟨z, (hunit_eq k z).mpr hu⟩
  have hs : ContMDiff IB IB (∞ + 1) Φ := Φ.contMDiff.of_le (by simp)
  have hi (x : M) := Function.LeftInverse.injective (Φ.mfderiv_symm_apply_mfderiv_apply (by simp) x)
  have hk_eq : k = h.pullback Φ hs hi := ContMDiffRiemannianMetric.ext fun x v₁ v₂ ↦ by
    rw [ContMDiffRiemannianMetric.pullback_inner]; exact hp x v₁ v₂
  have hgeo (t : ℝ) : metricGeodesic h a.val t = Φ (metricGeodesic k z t) := by
    rw [← he, hk_eq]
    exact maximalGeodesic_pullback h Φ z t
  have hper_k : ∀ t : ℝ, metricGeodesic k z (t + T) = metricGeodesic k z t := fun t ↦ by
    apply EquivLike.injective Φ
    rw [← hgeo (t + T), ← hgeo t]
    let _ : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
    have h1 := congrArg TotalSpace.proj
      (GrassmannianEquidistribution.UnitTangent.velocity_lift (I := IB) a (t + T))
    have h2 := congrArg TotalSpace.proj
      (GrassmannianEquidistribution.UnitTangent.velocity_lift (I := IB) a t)
    have hfl : geodesicFlow h (t + T) a = geodesicFlow h t a := by
      rw [Flow.map_add, hret]
    exact h1.symm.trans ((congrArg (fun u : UnitSphere h ↦ u.val.proj) hfl).trans h2)
  refine ⟨hu, w, rfl, ?_⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨k.toRiemannianMetric⟩
  have hl (s : ℝ) : (geodesicFlow k s w).val =
      TotalSpace.mk' B (metricGeodesic k z s) (curveVelocity IB (metricGeodesic k z) s) :=
    GrassmannianEquidistribution.UnitTangent.velocity_lift (I := IB) w s
  suffices hret_k : (geodesicFlow k (0 + T) w).val = (geodesicFlow k 0 w).val by
    exact Subtype.ext (by simpa using hret_k)
  rw [hl, ← curveVelocity_comp_add_right]
  have heq : (fun s ↦ metricGeodesic k z (s + T)) = metricGeodesic k z := funext hper_k
  change TotalSpace.mk' B ((fun s ↦ metricGeodesic k z (s + T)) 0)
    (curveVelocity IB (fun s ↦ metricGeodesic k z (s + T)) 0) = _
  rw [heq, ← hl]

end PullbackSequence

section Export

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle 𝓘(ℝ,B) M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M

/-- Native provider for `GE-S1-pullback` (`GrassmannianYangyang.pullbackPeriodicMarks`). -/
theorem pullbackPeriodicMarks
    (z : UnitSphere g) (h k : ℕ → SmoothMetric B M) (hh : Tendsto h atTop (𝓝 g))
    (F : ℕ → Diff) (hf : (∀ (x : M) (K : Set B), IsCompact K → K ⊆ (chartAt B x).target →
    (∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
    ∀ k : ℕ, TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm))
      (iteratedFDeriv ℝ k (id : B → B)) atTop K))
    (hp : ∀ (n : ℕ) (x : M) (v w : TangentSpace IB x), (k n).inner x v w =
      (h n).inner (F n x) (mfderiv IB IB (F n) x v) (mfderiv IB IB (F n) x w))
    (a : ∀ n : ℕ, UnitSphere (h n)) (hw : Tendsto (fun n ↦ (a n).val) atTop (𝓝 z.val))
    (he : ∀ n : ℕ, tangentMap IB IB (F n) z.val = (a n).val)
    (T : ℕ → ℝ) (ht : ∀ n : ℕ, 0 < T n ∧ geodesicFlow (h n) (T n) (a n) = a n) :
    Tendsto k atTop (𝓝 g) ∧ ∀ n : ℕ, (k n).inner z.val.proj z.val.snd z.val.snd = 1 ∧
      ∃ w : UnitSphere (k n), w.val = z.val ∧ geodesicFlow (k n) (T n) w = w := by
  have _ := hw
  exact ⟨tendsto_pullback_metrics g h k hh F hf hp,
    fun n ↦ return_transfer_at_index (h n) (k n) (F n) (hp n) z.val (a n) (he n) (ht n).2⟩

end Export

end GrassmannianYangyang.Provider
