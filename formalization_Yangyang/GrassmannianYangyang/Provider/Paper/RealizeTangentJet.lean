module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import TauCeti.Geometry.Manifold.Diffeomorph.Extend
import TauCeti.Geometry.Manifold.Diffeomorph.Perturbation
import TauCeti.Analysis.Calculus.IteratedFDeriv.Prod

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Metric Module Set TauCeti TopologicalSpace
open scoped ContDiff Manifold NNReal Topology

namespace GrassmannianYangyang.Provider

section Construction

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "IP" => 𝓘(ℝ, B × B)
local notation "TM" => TangentBundle IB M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M

omit [FiniteDimensional ℝ B] in
private theorem continuousAt_sliceDeriv {G : (B × B) × B → B} {q : (B × B) × B}
    (hG : ∀ᶠ u in 𝓝 q, ContDiffAt ℝ ∞ G u) (k : ℕ) :
    ContinuousAt (fun u ↦ iteratedFDeriv ℝ k (fun y ↦ G (u.1, y)) u.2) q := by
  let restrict := ContinuousMultilinearMap.compContinuousLinearMapL (F := B)
    (fun _ : Fin k ↦ ContinuousLinearMap.inr ℝ (B × B) B)
  have hjoint := hG.self_of_nhds.continuousAt_iteratedFDeriv (k := k) (by simp)
  apply (restrict.continuous.continuousAt.comp hjoint).congr
  filter_upwards [hG] with u hu
  exact (hu.iteratedFDeriv_prod_right k (by simp)).symm

omit [FiniteDimensional ℝ B] [T2Space M] in
private theorem chartSliceSmooth (Φ : B × B → Diff)
    (hΦ : ContMDiff ((IP).prod IB) IB ∞ (fun q : (B × B) × M ↦ Φ q.1 q.2))
    (x : M) (q : (B × B) × B) (hq : q.2 ∈ (chartAt B x).target)
    (himage : Φ q.1 ((chartAt B x).symm q.2) ∈ (chartAt B x).source) :
    ContDiffAt ℝ ∞
      (fun u : (B × B) × B ↦ (chartAt B x) (Φ u.1 ((chartAt B x).symm u.2))) q := by
  let e := chartAt B x
  have hs : ContMDiffAt IB IB ∞ e.symm q.2 :=
    (contMDiffOn_chart_symm (I := IB) (n := ∞) (x := x)).contMDiffAt (e.open_target.mem_nhds hq)
  have hin : ContMDiffAt ((IP).prod IB) ((IP).prod IB) ∞
      (fun u : (B × B) × B ↦ (u.1, e.symm u.2)) q :=
    contMDiffAt_fst.prodMk (hs.comp q contMDiffAt_snd)
  have hout : ContMDiffAt IB IB ∞ e (Φ q.1 (e.symm q.2)) :=
    (contMDiffOn_chart (I := IB) (n := ∞) (x := x)).contMDiffAt (e.open_source.mem_nhds himage)
  have h := hout.comp q (hΦ.contMDiffAt.comp q hin)
  rw [← modelWithCornersSelf_prod, chartedSpaceSelf_prod] at h
  exact h.contDiffAt

omit [FiniteDimensional ℝ B] [T2Space M] in
private theorem smoothChartLimit (Φ : B × B → Diff)
    (hΦ : ContMDiff ((IP).prod IB) IB ∞ (fun q : (B × B) × M ↦ Φ q.1 q.2))
    (hzero : ∀ x, Φ 0 x = x) {d : ℕ → B × B} (hd : Tendsto d atTop (𝓝 0))
    (x : M) (K : Set B) (hK : IsCompact K) (hKt : K ⊆ (chartAt B x).target) :
    (∀ᶠ n in atTop, MapsTo (Φ (d n)) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
    ∀ k : ℕ, TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ Φ (d n) ∘ (chartAt B x).symm))
      (iteratedFDeriv ℝ k (id : B → B)) atTop K := by
  let e := chartAt B x
  let G : (B × B) × B → B := fun u ↦ e (Φ u.1 (e.symm u.2))
  have hlocal (y : B) (hy : y ∈ K) : ∀ᶠ u : (B × B) × B in 𝓝 (0, y),
      u.2 ∈ e.target ∧ Φ u.1 (e.symm u.2) ∈ e.source := by
    have hs : ContinuousAt (fun u : (B × B) × B ↦ e.symm u.2) (0, y) :=
      (e.continuousOn_symm.continuousAt (e.open_target.mem_nhds (hKt hy))).comp'
        continuous_snd.continuousAt
    have hc : ContinuousAt (fun u : (B × B) × B ↦ Φ u.1 (e.symm u.2)) (0, y) :=
      hΦ.continuous.continuousAt.comp (continuous_fst.continuousAt.prodMk hs)
    have ht : ∀ᶠ u : (B × B) × B in 𝓝 (0, y), u.2 ∈ e.target :=
      continuous_snd.continuousAt.preimage_mem_nhds (e.open_target.mem_nhds (hKt hy))
    exact ht.and
      (hc.preimage_mem_nhds (e.open_source.mem_nhds (by rw [hzero]; exact e.map_target (hKt hy))))
  refine ⟨?_, fun k ↦ ?_⟩
  · filter_upwards [hd.eventually (hK.eventually_forall_of_forall_eventually
      (P := fun p y ↦ y ∈ e.target ∧ Φ p (e.symm y) ∈ e.source) hlocal)] with n hn
    rintro _ ⟨y, hy, rfl⟩
    exact (hn y hy).2
  · let D := fun u : (B × B) × B ↦ iteratedFDeriv ℝ k (fun y ↦ G (u.1, y)) u.2
    have hD (y : B) (hy : y ∈ K) : ContinuousAt D (0, y) :=
      continuousAt_sliceDeriv
        ((hlocal y hy).mono fun u hu ↦ chartSliceSmooth Φ hΦ x u hu.1 hu.2) k
    refine Metric.tendstoUniformlyOn_iff.mpr fun ε hε ↦ ?_
    have hnear (y : B) (hy : y ∈ K) : ∀ᶠ u : (B × B) × B in 𝓝 (0, y),
        dist (D (0, u.2)) (D u) < ε := by
      have hparam : Continuous (fun u : (B × B) × B ↦ ((0 : B × B), u.2)) :=
        continuous_const.prodMk continuous_snd
      have hc : ContinuousAt (fun u : (B × B) × B ↦ D (0, u.2)) (0, y) :=
        (hD y hy).tendsto.comp (hparam.tendsto ((0 : B × B), y))
      exact (hc.dist (hD y hy)).eventually (Iio_mem_nhds (by simpa using hε))
    filter_upwards [hd.eventually (hK.eventually_forall_of_forall_eventually
      (P := fun p y ↦ dist (D (0, y)) (D (p, y)) < ε) hnear)] with n hn y hy
    have heq : (fun t ↦ G (0, t)) =ᶠ[𝓝 y] id := by
      filter_upwards [e.open_target.mem_nhds (hKt hy)] with t ht
      exact (congrArg e (hzero (e.symm t))).trans (e.right_inv ht)
    have hD0 := (heq.iteratedFDeriv ℝ k).eq_of_nhds
    change dist (iteratedFDeriv ℝ k id y) (D (d n, y)) < ε
    rw [← hD0]
    exact hn y hy

section ModelMotion

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

local notation "IE" => 𝓘(ℝ, E)

private local instance jetOperatorNormedSpace : NormedSpace ℝ (E × E →L[ℝ] E) :=
  ContinuousLinearMap.toNormedSpace

private theorem smallModelMotion (A : E → (E × E →L[ℝ] E)) (hA : ContDiff ℝ ∞ A)
    (K : ℝ≥0) (hK : LipschitzWith K A) :
    ∃ τ : E × E → E ≃ₘ^∞⟮IE, IE⟯ E,
      ContDiff ℝ ∞ (fun p : (E × E) × E ↦ τ p.1 p.2) ∧
      (∀ d x, A x = 0 → τ d x = x) ∧
      (∀ x, τ 0 x = x) ∧
      ∀ᶠ d in 𝓝 (0 : E × E), ∀ x, τ d x = x + A x d := by
  let b : ℝ := 1 / (2 * (K + 1))
  have hb : 0 < b := by unfold b; positivity
  have hkb : (K : ℝ) * b < 1 := by
    rw [show b = _ from (rfl : b = 1 / (2 * (K + 1))), mul_one_div,
      div_lt_one (by positivity)]
    linarith [K.coe_nonneg]
  let χ : ContDiffBump (0 : E × E) := ⟨b / 2, b, by positivity, by linarith⟩
  let κ (d : E × E) := χ d • d
  have hκ (d : E × E) : ‖κ d‖ ≤ b := by
    by_cases hd : ‖d‖ < b
    · rw [show κ d = _ from (rfl : κ d = χ d • d), norm_smul, Real.norm_of_nonneg χ.nonneg]
      exact (mul_le_of_le_one_left (norm_nonneg _) χ.le_one).trans hd.le
    · simp [κ, χ.zero_of_le_dist (by simpa using hd), hb.le]
  have hlt (d : E × E) : K * ‖κ d‖₊ < 1 := by
    rw [← NNReal.coe_lt_coe, NNReal.coe_mul, coe_nnNorm, NNReal.coe_one]
    exact (mul_le_mul_of_nonneg_left (hκ d) K.coe_nonneg).trans_lt hkb
  have hlip (d : E × E) : LipschitzWith (K * ‖κ d‖₊) (fun x ↦ A x (κ d)) := by
    refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
    rw [dist_eq_norm, NNReal.coe_mul, coe_nnNorm,
      mul_right_comm]
    exact ((A x - A y).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (by rw [← dist_eq_norm]; exact hK.dist_le_mul x y)
        (norm_nonneg _))
  let τ (d : E × E) : E ≃ₘ^∞⟮𝓘(ℝ, E), 𝓘(ℝ, E)⟯ E :=
    (hlip d).idAddDiffeomorph (hlt d) (hA.clm_apply contDiff_const) (by simp)
  have hτ (d x) : τ d x = x + A x (κ d) := by
    simp only [τ, LipschitzWith.coe_idAddDiffeomorph]
  refine ⟨τ, ?_, ?_, ?_, ?_⟩
  · simp only [hτ]
    exact contDiff_snd.add ((hA.comp contDiff_snd).clm_apply
      ((χ.contDiff.smul contDiff_id).comp contDiff_fst))
  · intro d x hx
    simp [hτ, hx]
  · intro x
    simp [hτ, κ]
  · filter_upwards [closedBall_mem_nhds (0 : E × E) (show 0 < b / 2 by positivity)] with d hd
    intro x
    simp only [hτ, κ, χ.one_of_mem_closedBall hd, one_smul]

omit [FiniteDimensional ℝ E] in
private theorem affineJet {f : E → E} {c v : E} (l : E →L[ℝ] ℝ) (hl : l v = 1)
    (d : E × E) (he : f =ᶠ[𝓝 c] fun x ↦ x + (d.1 + l (x - c) • d.2)) :
    f c = c + d.1 ∧ fderiv ℝ f c v = v + d.2 := by
  refine ⟨by simpa using he.eq_of_nhds, ?_⟩
  have hf := (hasFDerivAt_id (𝕜 := ℝ) c).add ((hasFDerivAt_const (𝕜 := ℝ) d.1 c).add
    ((l.hasFDerivAt.comp c ((hasFDerivAt_id c).sub_const c)).smul_const d.2))
  change HasFDerivAt (fun x ↦ x + (d.1 + l (x - c) • d.2)) _ c at hf
  rw [he.fderiv_eq, hf.fderiv]
  simp [hl]

/-- Give the chart motion its common spatial support and prescribe the value and derivative. -/
private theorem supportedModelMotion (c v : E) (hv : v ≠ 0) {r : ℝ} (hr : 0 < r) :
    ∃ τ : E × E → E ≃ₘ^∞⟮𝓘(ℝ, E), 𝓘(ℝ, E)⟯ E,
      ContDiff ℝ ∞ (fun p : (E × E) × E ↦ τ p.1 p.2) ∧
      (∀ d x, x ∉ closedBall c r → τ d x = x) ∧
      (∀ x, τ 0 x = x) ∧
      ∀ᶠ d in 𝓝 (0 : E × E), τ d c = c + d.1 ∧ fderiv ℝ (τ d) c v = v + d.2 := by
  obtain ⟨u, _, hu⟩ := exists_dual_vector ℝ v (norm_ne_zero_iff.mpr hv)
  let l : E →L[ℝ] ℝ := ‖v‖⁻¹ • u
  have hl : l v = 1 := by
    change ‖v‖⁻¹ * u v = 1
    rw [hu]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)
  let ρ : ContDiffBump c := ⟨r / 2, r, by positivity, by linarith⟩
  let A : E → (E × E →L[ℝ] E) := fun x ↦
    ρ x • (ContinuousLinearMap.fst ℝ E E + l (x - c) • ContinuousLinearMap.snd ℝ E E)
  have hlin : ContDiff ℝ ∞ (fun x : E ↦ l (x - c)) :=
    l.contDiff.comp (contDiff_id.sub contDiff_const)
  have hA : ContDiff ℝ ∞ A :=
    ρ.contDiff.smul (contDiff_const.add (hlin.smul contDiff_const))
  have hAc : HasCompactSupport A :=
    ρ.hasCompactSupport.smul_right (f' := fun x ↦ ContinuousLinearMap.fst ℝ E E +
      l (x - c) • ContinuousLinearMap.snd ℝ E E)
  obtain ⟨K, hK⟩ := ContDiff.lipschitzWith_of_hasCompactSupport (𝕂 := ℝ) (f := A)
    hAc hA (by simp)
  obtain ⟨τ, hs, hτ, hτ0, hformula⟩ := smallModelMotion A hA K hK
  refine ⟨τ, hs, ?_, hτ0, ?_⟩
  · intro d x hx
    have hρ := ρ.zero_of_le_dist (le_of_not_ge (by simpa using hx : ¬ dist x c ≤ r))
    exact hτ d x (by simp [A, hρ])
  · filter_upwards [hformula] with d hd
    have he : (τ d : E → E) =ᶠ[𝓝 c] fun x ↦ x + (d.1 + l (x - c) • d.2) := by
      filter_upwards [closedBall_mem_nhds c (show 0 < r / 2 by positivity)] with x hx
      simp [hd, A, ρ.one_of_mem_closedBall hx]
    exact affineJet l hl d he

end ModelMotion

omit [FiniteDimensional ℝ B] in
private theorem tangentMap_supportedExtension {x y : M}
    (v : TangentSpace IB x) (w : TangentSpace IB y)
    {K : Set B} (hK : IsCompact K) (hKt : K ⊆ interior (extChartAt IB x).target)
    (τ : B ≃ₘ^∞⟮IB, IB⟯ B) (hτ : ∀ p ∉ K, τ p = p)
    (hy : y ∈ (extChartAt IB x).source)
    (hval : τ (extChartAt IB x x) = extChartAt IB x y)
    (hder : fderiv ℝ τ (extChartAt IB x x) (mfderiv IB IB (extChartAt IB x) x v) =
      mfderiv IB IB (extChartAt IB x) y w) :
    tangentMap IB IB (τ.chartExtend x hK hKt hτ) ⟨x, v⟩ = ⟨y, w⟩ := by
  let e := extChartAt IB x
  let Φ : M ≃ₘ^∞⟮IB, IB⟯ M := τ.chartExtend x hK hKt hτ
  have hxy : Φ x = y := by
    unfold Φ
    rw [Diffeomorph.coe_chartExtend]
    rw [chartExtend_of_mem (mem_extChartAt_source x), hval, e.left_inv hy]
  have ht : τ (e x) ∈ e.target := by rw [hval]; exact e.map_source hy
  have heq : e ∘ Φ =ᶠ[𝓝 x] τ ∘ e := by
    have hc : ContinuousAt (τ ∘ e) x :=
      τ.continuous.continuousAt.comp (continuousAt_extChartAt x)
    filter_upwards [extChartAt_source_mem_nhds (I := IB) x,
      hc.preimage_mem_nhds ((isOpen_extChartAt_target x).mem_nhds ht)] with t hs ht'
    simp only [Function.comp_apply, Φ, Diffeomorph.coe_chartExtend]
    rw [chartExtend_of_mem hs]
    exact e.right_inv ht'
  subst y
  change TotalSpace.mk' B (Φ x) (mfderiv IB IB Φ x v) = ⟨Φ x, w⟩
  apply TotalSpace.mk_inj.mpr
  apply (isInvertible_mfderiv_extChartAt hy).injective
  have he := heq.mfderiv_eq (I := IB) (I' := IB)
  rw [mfderiv_comp x (mdifferentiableAt_extChartAt (by simpa using hy))
        (Φ.mdifferentiable (by simp) x),
      mfderiv_comp x (τ.mdifferentiable (by simp) _)
        (mdifferentiableAt_extChartAt (ChartedSpace.mem_chart_source x)),
      mfderiv_eq_fderiv] at he
  exact (congrArg (fun A ↦ A v) he).trans hder

private theorem realizeTangentJetGeneral
    (z : TM) (hz : z.snd ≠ 0) (w : ℕ → TM) (hw : Tendsto w atTop (𝓝 z)) :
    ∃ (F : ℕ → Diff) (K : Set M), IsCompact K ∧ K ⊆ (chartAt B z.proj).source ∧
      (∀ n : ℕ, EqOn (F n) id Kᶜ) ∧ (∀ (x : M) (K : Set B), IsCompact K →
        K ⊆ (chartAt B x).target →
        (∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
        ∀ k : ℕ, TendstoUniformlyOn
          (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm))
          (iteratedFDeriv ℝ k (id : B → B)) atTop K) ∧
      ∀ᶠ n in atTop, tangentMap IB IB (F n) z = w n := by
  let e := extChartAt IB z.proj
  let C : TM → B × B := fun t ↦ tangentBundleModelSpaceHomeomorph IB (tangentMap IB IB e t)
  have hC : ContinuousAt C z :=
    (tangentBundleModelSpaceHomeomorph IB).continuous.continuousAt.comp
      ((contMDiffAt_extChartAt (I := IB) (x := z.proj) (n := ∞)).continuousAt_tangentMap
        (x₀ := z) (by simp))
  let d (n : ℕ) := C (w n) - C z
  have hd : Tendsto d atTop (𝓝 0) := by
    simpa only [d, Function.comp_apply, sub_self] using
      (hC.tendsto.comp hw).sub (tendsto_const_nhds (x := C z))
  have hb : (C z).2 ≠ 0 := by
    change mfderiv IB IB (extChartAt IB z.proj) z.proj z.snd ≠ 0
    rw [mfderiv_extChartAt_self]
    exact hz
  have hmem : e z.proj ∈ interior e.target := by
    rw [(isOpen_extChartAt_target z.proj).interior_eq]
    exact mem_extChartAt_target z.proj
  obtain ⟨r, hr, hL⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (isOpen_interior.mem_nhds hmem)
  let L := closedBall (e z.proj) r
  have hLc : IsCompact L := isCompact_closedBall _ _
  have hLt : L ⊆ e.target := hL.trans interior_subset
  obtain ⟨τ, hs, hsupport, hτ0, hτ⟩ :=
    supportedModelMotion (e z.proj) _ hb hr
  let Φ : B × B → Diff := fun p ↦ (τ p).chartExtend z.proj hLc hL (hsupport p)
  have hΦ : ContMDiff ((IP).prod IB) IB ∞ (fun q : (B × B) × M ↦ Φ q.1 q.2) := by
    have hs' := contMDiff_iff_contDiff.2 hs
    rw [modelWithCornersSelf_prod, ← chartedSpaceSelf_prod] at hs'
    exact Diffeomorph.contMDiff_chartExtend hs' hsupport
  have hΦ0 (x : M) : Φ 0 x = x := by
    simp [Φ, show ⇑(τ 0) = id from funext hτ0, chartExtend_id]
  refine ⟨fun n ↦ Φ (d n), e.symm '' L,
    hLc.image_of_continuousOn ((continuousOn_extChartAt_symm (I := IB) z.proj).mono hLt),
    ?_, fun n x hx ↦ Diffeomorph.chartExtend_eq_self hx,
    smoothChartLimit Φ hΦ hΦ0 hd, ?_⟩
  · simpa only [e, extChartAt_source] using (e.mapsTo_symm.mono_left hLt).image_subset
  · have hp : Continuous (fun u : TM ↦ u.proj) := FiberBundle.continuous_proj B (TangentSpace IB)
    filter_upwards [hd.eventually hτ, (hp.continuousAt.tendsto.comp hw).eventually
      (extChartAt_source_mem_nhds (I := IB) z.proj)] with n hn hy
    apply tangentMap_supportedExtension z.snd (w n).snd hLc hL _ (hsupport _) hy
    · exact hn.1.trans (add_sub_cancel (C z).1 (C (w n)).1)
    · exact hn.2.trans (add_sub_cancel (C z).2 (C (w n)).2)

end Construction

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M

-- The frozen interface includes the standing surface assumptions.
set_option linter.unusedSectionVars false in
/-- Realize nearby tangent marks by a single chart-supported family with smooth convergence. -/
theorem realizeTangentJet
    (z : TM) (hz : z.snd ≠ 0) (w : ℕ → TM) (hw : Tendsto w atTop (𝓝 z)) :
    ∃ (F : ℕ → Diff) (K : Set M), IsCompact K ∧ K ⊆ (chartAt B z.proj).source ∧
      (∀ n : ℕ, EqOn (F n) id Kᶜ) ∧ (∀ (x : M) (K : Set B), IsCompact K →
        K ⊆ (chartAt B x).target →
        (∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
        ∀ k : ℕ, TendstoUniformlyOn
          (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm))
          (iteratedFDeriv ℝ k (id : B → B)) atTop K) ∧
      ∀ᶠ n in atTop, tangentMap IB IB (F n) z = w n :=
  realizeTangentJetGeneral z hz w hw

end GrassmannianYangyang.Provider
