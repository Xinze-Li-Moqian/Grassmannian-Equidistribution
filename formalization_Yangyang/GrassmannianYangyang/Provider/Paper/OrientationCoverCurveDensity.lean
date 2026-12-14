module

public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.ExternalBonahon
import GrassmannianYangyang.Frozen.Paper.OrientationCoverAxisCounting
import GrassmannianYangyang.Library.Measures.KleinStabilizer
import GrassmannianYangyang.Library.Measures.KleinVagueExtract
import TauCeti.AlgebraicTopology.UniversalCover.Countable
import TauCeti.AlgebraicTopology.UniversalCover.Map
import TauCeti.Analysis.Complex.UpperHalfPlane.Riemannian.Distance
import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import TauCeti.Geometry.Manifold.Orientation.Pullback
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Smooth
import TauCeti.Topology.Homotopy.Covering

/-!
# Provider for `GE-S4-density`: Single-curve density downstairs

Proves `GrassmannianYangyang.Provider.orientationCoverCurveDensity` natively from
`GE-S4-Bonahon` (`GrassmannianYangyang.externalBonahon`) and `GE-S4-axes`
(`GrassmannianYangyang.orientationCoverAxisCounting`):
- **Step 1**: Identifies `UniversalCover x ≃ₘ UniversalCover o ≃ₘ ℍ` via Myers–Steenrod
  (`IsometryEquiv.toRiemannianIsometry`), pulls back `OrientationLift.canonical` to verify
  every upstairs deck map `deck (j γ)` is holomorphic Möbius (hence preserves Klein area and
  chord incidence), builds a compact fundamental set from `CompactSpace Cover` so `core = univ`,
  and applies `externalBonahon` on `KleinLine ≃ₜ EndpointPair`.
- **Step 2**: Applies `sequential_vague_extract` on `KleinLine` and `exists_primitive_stabilizer_gen`
  to obtain a sequence `(w n, γ n, up n)` with `w n > 0`, upstairs `closedCurveCurrent`, and
  vague convergence `ENNReal.ofReal (w n) • up n → α.val`.
- **Step 3**: Applies `orientationCoverAxisCounting` to obtain `down n = up n + (up n).map (action b)`
  and averages `up n` with its `action b`-pushforward to conclude
  `ENNReal.ofReal (w n / 2) • down n → α.val`.
-/

@[expose] public noncomputable section

open Bundle Complex Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open GrassmannianYangyang.Library.Measures
open scoped CompactlySupported ComplexConjugate ContDiff ENNReal Manifold NNReal Topology
  Uniformity UpperHalfPlane

namespace GrassmannianYangyang.Provider

universe u v

/-! ### Section 1: Smooth universal-cover lifts and Myers–Steenrod orientation bridge -/

private lemma det_complex_mul_pos {c : ℂ} (hc : c ≠ 0) :
    0 < LinearMap.det (ContinuousLinearMap.restrictScalars ℝ
      (ContinuousLinearMap.toSpanSingleton ℂ c)).toLinearMap := by
  set L : ℂ →ₗ[ℝ] ℂ := (ContinuousLinearMap.restrictScalars ℝ
    (ContinuousLinearMap.toSpanSingleton ℂ c)).toLinearMap
  have hdet : LinearMap.det L = ‖c‖ ^ 2 := by
    rw [← LinearMap.det_toMatrix Complex.basisOneI L, Matrix.det_fin_two]
    have hL0 : L (Complex.basisOneI 0) = c := by simp [L]
    have hL1 : L (Complex.basisOneI 1) = Complex.I * c := by simp [L]
    have hr0 : ∀ z : ℂ, Complex.basisOneI.repr z 0 = z.re := fun z ↦ by simp [Complex.basisOneI]
    have hr1 : ∀ z : ℂ, Complex.basisOneI.repr z 1 = z.im := fun z ↦ by simp [Complex.basisOneI]
    simp only [LinearMap.toMatrix_apply, hL0, hL1, hr0, hr1, mul_re, mul_im,
      Complex.I_re, Complex.I_im, Complex.sq_norm, Complex.normSq_apply]
    ring
  rw [hdet]
  exact sq_pos_of_pos (norm_pos_iff.mpr hc)

private lemma det_fderiv_cayley_antihol_neg (a : Disk) (u : Circle) :
    let w₀ : ℂ := cayleyFun a.val
    let g : ℂ → ℂ := fun w ↦ cayleyFun (u.val * conj (mobMove a (cayleyInvFun w)))
    (fderiv ℝ g w₀).det < 0 := by
  intro w₀ g
  have hw₀_im : 0 < w₀.im := cayleyFun_im_pos (norm_lt_one_of_mem_disk a)
  have hinv_a : cayleyInvFun w₀ = a.val := cayleyInvFun_cayleyFun (norm_lt_one_of_mem_disk a)
  have h1 : HasFDerivAt cayleyInvFun
      (ContinuousLinearMap.restrictScalars ℝ
        (ContinuousLinearMap.toSpanSingleton ℂ (2 * Complex.I / (w₀ + Complex.I) ^ 2))) w₀ :=
    (cayleyInvFun_hasDerivAt hw₀_im).hasFDerivAt.restrictScalars ℝ
  set f_anti : ℂ → ℂ := fun z ↦ u.val * conj (mobMove a z)
  have hf_diff : DifferentiableAt ℝ f_anti a.val := by
    have hden : 1 - conj a.val * a.val ≠ 0 := by
      simpa [star_def] using one_sub_star_mul_ne_zero a (norm_lt_one_of_mem_disk a).le
    have hmob : DifferentiableAt ℝ (mobMove a) a.val := by
      have h1' : DifferentiableAt ℂ (fun z : ℂ ↦ (z - a.val) / (1 - conj a.val * z)) a.val :=
        (differentiableAt_id.sub (differentiableAt_const _)).div
          ((differentiableAt_const _).sub ((differentiableAt_const _).mul differentiableAt_id)) hden
      exact h1'.restrictScalars ℝ
    exact (differentiableAt_const u.val).mul (Complex.conjCLE.differentiableAt.comp a.val hmob)
  have hf_a0 : f_anti a.val = 0 := by simp [f_anti, mobMove]
  have h3 : HasFDerivAt cayleyFun
      (ContinuousLinearMap.restrictScalars ℝ
        (ContinuousLinearMap.toSpanSingleton ℂ (2 * Complex.I / (1 - 0) ^ 2))) (f_anti a.val) := by
    rw [hf_a0]
    exact (cayleyFun_hasDerivAt (by simp)).hasFDerivAt.restrictScalars ℝ
  have h2 : HasFDerivAt (f_anti ∘ cayleyInvFun)
      ((fderiv ℝ f_anti a.val).comp
        (ContinuousLinearMap.restrictScalars ℝ
          (ContinuousLinearMap.toSpanSingleton ℂ (2 * Complex.I / (w₀ + Complex.I) ^ 2)))) w₀ :=
    (show HasFDerivAt f_anti (fderiv ℝ f_anti a.val) (cayleyInvFun w₀) by
      rw [hinv_a]; exact hf_diff.hasFDerivAt).comp w₀ h1
  have hcomp : HasFDerivAt g
      ((ContinuousLinearMap.restrictScalars ℝ
          (ContinuousLinearMap.toSpanSingleton ℂ (2 * Complex.I / (1 - 0) ^ 2))).comp
        ((fderiv ℝ f_anti a.val).comp
          (ContinuousLinearMap.restrictScalars ℝ
            (ContinuousLinearMap.toSpanSingleton ℂ (2 * Complex.I / (w₀ + Complex.I) ^ 2))))) w₀ :=
    (show HasFDerivAt cayleyFun _ ((f_anti ∘ cayleyInvFun) w₀) by
      simpa only [Function.comp_apply, hinv_a] using h3).comp w₀ h2
  rw [hcomp.fderiv]
  change LinearMap.det (_ ∘ₗ ((fderiv ℝ f_anti a.val).toLinearMap ∘ₗ _)) < 0
  rw [LinearMap.det_comp, LinearMap.det_comp]
  have hc1 : 2 * Complex.I / (1 - (0 : ℂ)) ^ 2 ≠ 0 := by norm_num [Complex.I_ne_zero]
  have hc2 : 2 * Complex.I / (w₀ + Complex.I) ^ 2 ≠ 0 := by
    have hden : w₀ + Complex.I ≠ 0 := by
      intro h; have := congrArg Complex.im h; simp at this; linarith
    exact div_ne_zero (mul_ne_zero (by norm_num) Complex.I_ne_zero) (pow_ne_zero 2 hden)
  have hd1 := det_complex_mul_pos hc1
  have hd2 := det_complex_mul_pos hc2
  have hd_mid := det_fderiv_antiholomorphic_mobius_neg a u
  exact mul_neg_of_pos_of_neg hd1 (mul_neg_of_neg_of_pos hd_mid hd2)

private lemma universalCover_cover_diffeo
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [ConnectedSpace M]
    [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    let projection := (orientationCover h).1
    let o := projection x
    let j := FundamentalGroup.map projection x
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
    ∃ Φ : UniversalCover x ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ UniversalCover o,
      (∀ (γ : FundamentalGroup Cover x) (z : UniversalCover x), Φ (γ • z) = j γ • Φ z) ∧
      (∀ z : UniversalCover x, UniversalCover.proj (Φ z) = projection (UniversalCover.proj z)) := by
  intro Cover projection o j
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  have hcov_proj : IsCoveringMap (projection : Cover → M) :=
    OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M
  let p_map : C(UniversalCover x, UniversalCover o) := UniversalCover.map projection rfl
  let base_o : UniversalCover o := UniversalCover.mk o (Path.Homotopic.Quotient.refl o)
  let base_x : UniversalCover x := UniversalCover.mk x (Path.Homotopic.Quotient.refl x)
  -- Lift `UniversalCover.proj o` along `projection` to `q_cov : C(UniversalCover o, Cover)`.
  have hpc_Uo : PathConnectedSpace (UniversalCover o) := inferInstance
  have hsc_Uo : SimplyConnectedSpace (UniversalCover o) := inferInstance
  have hsub_Uo : Subsingleton (FundamentalGroup (UniversalCover o) base_o) := inferInstance
  obtain ⟨q_cov, ⟨hq_base, hq_comp⟩, _⟩ :=
    hcov_proj.existsUnique_continuousMap_lifts_of_subsingleton_fundamentalGroup
      (f := ⟨UniversalCover.proj, UniversalCover.continuous_proj o⟩)
      (a₀ := base_o) (e₀ := x) rfl
  -- Lift `q_cov` along `UniversalCover.proj x` to `p_inv : C(UniversalCover o, UniversalCover x)`.
  obtain ⟨p_inv, ⟨hp_inv_base, hp_inv_comp⟩, _⟩ :=
    (UniversalCover.isCoveringMap x).existsUnique_continuousMap_lifts_of_subsingleton_fundamentalGroup
      (f := q_cov) (a₀ := base_o) (e₀ := base_x) hq_base.symm
  -- Uniqueness of lifts gives `p_map ∘ p_inv = id` and `p_inv ∘ p_map = id`.
  have hright : ∀ z : UniversalCover o, p_map (p_inv z) = z := by
    have h1 : ∀ z, UniversalCover.proj (p_map (p_inv z)) = UniversalCover.proj z := fun z ↦ by
      rw [UniversalCover.proj_map]
      have h2 := congrFun hp_inv_comp z
      have h3 := congrFun hq_comp z
      exact (congrArg projection h2).trans h3
    have hbase : p_map (p_inv base_o) = base_o := by
      rw [hp_inv_base]; exact UniversalCover.map_mk_refl projection rfl
    have heq : (p_map ∘ p_inv : UniversalCover o → UniversalCover o) = id :=
      (UniversalCover.isCoveringMap o).eq_of_comp_eq
        (p_map.continuous.comp p_inv.continuous) continuous_id (funext h1) base_o hbase
    exact fun z ↦ congrFun heq z
  have hleft : ∀ z : UniversalCover x, p_inv (p_map z) = z := by
    have hq_eq_fun : (q_cov ∘ p_map : UniversalCover x → Cover) = UniversalCover.proj :=
      hcov_proj.eq_of_comp_eq (q_cov.continuous.comp p_map.continuous)
        (UniversalCover.continuous_proj x) (funext fun w ↦ by
          have h3 := congrFun hq_comp (p_map w)
          change projection (q_cov (p_map w)) = projection (UniversalCover.proj w)
          exact h3.trans (UniversalCover.proj_map projection rfl w))
        base_x (by
          change q_cov (p_map base_x) = x
          rw [show p_map base_x = base_o from UniversalCover.map_mk_refl projection rfl, hq_base])
    have h1 : ∀ z, UniversalCover.proj (p_inv (p_map z)) = UniversalCover.proj z := fun z ↦
      (congrFun hp_inv_comp (p_map z)).trans (congrFun hq_eq_fun z)
    have hbase : p_inv (p_map base_x) = base_x := by
      rw [show p_map base_x = base_o from
        UniversalCover.map_mk_refl projection rfl, hp_inv_base]
    have heq : (p_inv ∘ p_map : UniversalCover x → UniversalCover x) = id :=
      (UniversalCover.isCoveringMap x).eq_of_comp_eq
        (p_inv.continuous.comp p_map.continuous) continuous_id (funext h1) base_x hbase
    exact fun z ↦ congrFun heq z
  have hp_smooth : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) ∞ p_map := by
    rw [UniversalCover.contMDiff_iff]
    refine ⟨p_map.continuous, ?_⟩
    have hcomp : UniversalCover.proj ∘ (p_map : UniversalCover x → UniversalCover o) =
        projection ∘ UniversalCover.proj := funext fun z ↦ UniversalCover.proj_map projection rfl z
    rw [hcomp]
    exact (OrientationCover.contMDiff_proj (I := 𝓘(ℝ, B)) (M := M)).comp
      (UniversalCover.contMDiff_proj x)
  have hpinv_smooth : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) ∞ p_inv := by
    rw [UniversalCover.contMDiff_iff]
    refine ⟨p_inv.continuous, ?_⟩
    have hcomp : UniversalCover.proj ∘ (p_inv : UniversalCover o → UniversalCover x) = q_cov :=
      hp_inv_comp
    rw [hcomp]
    apply (OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M).isLocalHomeomorph.contMDiff_chartedSpaceComap_iff.mpr
    exact ⟨q_cov.continuous, hq_comp.symm ▸ UniversalCover.contMDiff_proj o⟩
  let Φ : UniversalCover x ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ UniversalCover o :=
    { toFun := p_map
      invFun := p_inv
      left_inv := hleft
      right_inv := hright
      contMDiff_toFun := hp_smooth
      contMDiff_invFun := hpinv_smooth }
  refine ⟨Φ, fun γ z ↦ ?_, fun z ↦ UniversalCover.proj_map projection rfl z⟩
  change p_map (γ • z) = j γ • p_map z
  simpa only [p_map, j, FundamentalGroup.mapOfEq_rfl] using
    UniversalCover.map_smul projection rfl γ z

private lemma upperHalfPlane_coe_smooth : ContMDiff 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) 1 (↑· : ℍ → ℂ) := fun w ↦ by
  have hev : writtenInExtChartAt 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) w (↑· : ℍ → ℂ) =ᶠ[𝓝 (w : ℂ)] id := by
    refine (UpperHalfPlane.writtenInExtChartAt_eventuallyEq w 𝓘(ℝ, ℂ) (↑· : ℍ → ℂ)).trans ?_
    filter_upwards [UpperHalfPlane.isOpen_upperHalfPlaneSet.mem_nhds w.im_pos] with z hz
    simp [UpperHalfPlane.ofComplex_apply_of_im_pos hz]
  rw [contMDiffAt_iff]
  refine ⟨UpperHalfPlane.continuous_coe.continuousAt, ?_⟩
  simpa [modelWithCornersSelf_coe, range_id, contDiffWithinAt_univ] using
    (contDiffAt_id (𝕜 := ℝ) (x := (w : ℂ))).congr_of_eventuallyEq hev

private lemma upperHalfPlane_coe_inv (w : ℍ) :
    (mfderiv 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) (↑· : ℍ → ℂ) w).IsInvertible := by
  have hev : writtenInExtChartAt 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) w (↑· : ℍ → ℂ) =ᶠ[𝓝 (w : ℂ)] id := by
    refine (UpperHalfPlane.writtenInExtChartAt_eventuallyEq w 𝓘(ℝ, ℂ) (↑· : ℍ → ℂ)).trans ?_
    filter_upwards [UpperHalfPlane.isOpen_upperHalfPlaneSet.mem_nhds w.im_pos] with z hz
    simp [UpperHalfPlane.ofComplex_apply_of_im_pos hz]
  refine ⟨(tangentSpaceCastModel 𝓘(ℝ, ℂ) w).trans (tangentSpaceCastModel 𝓘(ℝ, ℂ) (w : ℂ)).symm, ?_⟩
  have hmd : MDifferentiableAt 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) (↑· : ℍ → ℂ) w :=
    (upperHalfPlane_coe_smooth w).mdifferentiableAt one_ne_zero
  simp only [mfderiv, hmd, ↓reduceIte]
  have hw_chart : extChartAt 𝓘(ℝ, ℂ) w w = (w : ℂ) := by simp
  rw [hw_chart, modelWithCornersSelf_coe, range_id, fderivWithin_univ, hev.fderiv_eq, fderiv_id]
  ext v; rfl

section CoverHelpers

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
  [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]

omit [CompactSpace M] [T2Space M] [ConnectedSpace M] in
private lemma orientation_contradiction_of_antiholomorphic
    (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    (γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x)
    (a : Disk) (u : Circle) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
    ∀ E_H : @UniversalCover Cover _ x ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, ℂ)⟯ ℍ,
      (∀ w : ℍ,
        ((E_H (γ • E_H.symm w) : ℍ) : ℂ) = cayleyFun (u.val * conj (mobMove a (cayleyInvFun (w : ℂ))))) →
      False := by
  intro Cover E_H hg_eq
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  have _ : PathConnectedSpace Cover :=
    pathConnectedSpace_iff_univ.mpr ((isOpen_univ.isConnected_iff_isPathConnected).mp isConnected_univ)
  let oCov : TauCeti.Manifold.Orientation 𝓘(ℝ, B) Cover (Fin 2) :=
    GrassmannianEquidistribution.OrientationLift.canonical B M
  have hdimB : Fintype.card (Fin 2) = finrank ℝ B := by
    rw [Fintype.card_fin, Fact.out (p := finrank ℝ B = 2)]
  have h1le : (1 : WithTop ℕ∞) ≤ (∞ : WithTop ℕ∞) := WithTop.coe_le_coe.mpr le_top
  have hinf0 : (∞ : WithTop ℕ∞) ≠ 0 := by simp
  let oUx := oCov.pullback ((UniversalCover.contMDiff_proj x).of_le h1le)
    (fun z ↦ UniversalCover.isInvertible_mfderiv_proj z) hdimB
  have hdimC : Fintype.card (Fin 2) = finrank ℝ ℂ := by
    rw [Fintype.card_fin, Complex.finrank_real_complex]
  let oC := TauCeti.Manifold.Orientation.model (I := 𝓘(ℝ, ℂ)) Complex.basisOneI.orientation hdimC
  let oH := oC.pullback upperHalfPlane_coe_smooth upperHalfPlane_coe_inv hdimC
  have hsmul_smooth : ContMDiffConstSMul 𝓘(ℝ, B) ∞ (FundamentalGroup Cover x) (UniversalCover x) :=
    (UniversalCover.isQuotientCoveringMap (x₀ := x)).contMDiffConstSMul
      (UniversalCover.isLocalDiffeomorph_proj (I := 𝓘(ℝ, B)) (n := ∞) (x₀ := x))
  let T_γ : UniversalCover x ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ UniversalCover x :=
    { toFun := (γ • ·), invFun := (γ⁻¹ • ·), left_inv := fun _ ↦ by simp,
      right_inv := fun _ ↦ by simp, contMDiff_toFun := contMDiff_const_smul γ,
      contMDiff_invFun := contMDiff_const_smul γ⁻¹ }
  have hT_pres : ∀ z : UniversalCover x,
      TauCeti.Manifold.Orientation.IsOrientationPreservingAt oUx oUx T_γ z := fun z ↦ by
    have h1 := TauCeti.Manifold.Orientation.isOrientationPreservingAt_pullback oCov
      ((UniversalCover.contMDiff_proj x).of_le h1le) (fun w ↦ UniversalCover.isInvertible_mfderiv_proj w) hdimB (T_γ z)
    have h2 := TauCeti.Manifold.Orientation.isOrientationPreservingAt_pullback oCov
      ((UniversalCover.contMDiff_proj x).of_le h1le) (fun w ↦ UniversalCover.isInvertible_mfderiv_proj w) hdimB z
    have hcomp : (UniversalCover.proj : UniversalCover x → Cover) ∘ (T_γ : UniversalCover x → UniversalCover x) =
        UniversalCover.proj := funext fun w ↦ UniversalCover.proj_smul γ w
    exact h1.of_comp (hcomp ▸ h2) ((T_γ.contMDiff.of_le h1le).mdifferentiableAt one_ne_zero)
  let w₀ : ℍ := cayleyHomeo a
  let z₀ : UniversalCover x := E_H.symm w₀
  have hG_pres : TauCeti.Manifold.Orientation.IsOrientationPreservingAt oH oH
      (E_H ∘ T_γ ∘ E_H.symm) w₀ := by
    rcases E_H.forall_isOrientationPreservingAt_or_forall_isOrientationReversingAt
        hinf0 oUx oH with hpres | hrev
    · exact (hpres ((T_γ ∘ E_H.symm) w₀)).comp
        ((hT_pres z₀).comp (f := E_H.symm) ((hpres z₀).diffeomorph_symm hinf0))
    · have hsymm_rev : TauCeti.Manifold.Orientation.IsOrientationReversingAt oH oUx E_H.symm w₀ := by
        rcases (E_H.symm.isLocalDiffeomorph w₀).isOrientationPreservingAt_or_isOrientationReversingAt
            hinf0 oH oUx with hp | hr
        · exfalso
          have hid := (hrev z₀).comp_preserving (f := E_H.symm) hp
          rw [show (E_H ∘ E_H.symm : ℍ → ℍ) = id from funext E_H.apply_symm_apply] at hid
          exact TauCeti.Manifold.Orientation.not_isOrientationPreservingAt_and_isOrientationReversingAt
            oH oH id w₀ ⟨TauCeti.Manifold.Orientation.isOrientationPreservingAt_id oH w₀, hid⟩
        · exact hr
      exact (hrev ((T_γ ∘ E_H.symm) w₀)).comp ((hT_pres z₀).comp_reversing (f := E_H.symm) hsymm_rev)
  let g_amb : ℂ → ℂ := fun w ↦ cayleyFun (u.val * conj (mobMove a (cayleyInvFun w)))
  have hcoe_pres : ∀ w : ℍ, TauCeti.Manifold.Orientation.IsOrientationPreservingAt oH oC (↑· : ℍ → ℂ) w :=
    fun w ↦ TauCeti.Manifold.Orientation.isOrientationPreservingAt_pullback oC
      upperHalfPlane_coe_smooth upperHalfPlane_coe_inv hdimC w
  have hcomp_pres : TauCeti.Manifold.Orientation.IsOrientationPreservingAt oH oC
      (g_amb ∘ (↑· : ℍ → ℂ)) w₀ := by
    rw [show (g_amb ∘ (↑· : ℍ → ℂ)) = (↑· : ℍ → ℂ) ∘ (E_H ∘ T_γ ∘ E_H.symm) from
      funext fun w ↦ (hg_eq w).symm]
    exact (hcoe_pres _).comp hG_pres
  have hpres_C : TauCeti.Manifold.Orientation.IsOrientationPreservingAt oC oC g_amb (w₀ : ℂ) := by
    have hg_diff : MDifferentiableAt 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) g_amb (w₀ : ℂ) := by
      have hdet : (fderiv ℝ g_amb (w₀ : ℂ)).det < 0 := det_fderiv_cayley_antihol_neg a u
      by_contra hnd
      have h0 : fderiv ℝ g_amb (w₀ : ℂ) = 0 := fderiv_zero_of_not_differentiableAt (by
        rwa [mdifferentiableAt_iff_differentiableAt] at hnd)
      rw [h0] at hdet; simp [ContinuousLinearMap.det] at hdet
    obtain ⟨D_c, hDc, hoDc⟩ :=
      (TauCeti.Manifold.Orientation.isOrientationPreservingAt_iff oH oC _ w₀).mp hcomp_pres
    obtain ⟨D_i, hDi, hoDi⟩ :=
      (TauCeti.Manifold.Orientation.isOrientationPreservingAt_iff oH oC _ w₀).mp (hcoe_pres w₀)
    refine (TauCeti.Manifold.Orientation.isOrientationPreservingAt_iff oC oC g_amb (w₀ : ℂ)).mpr
      ⟨D_i.symm.trans D_c, ?_, ?_⟩
    · have hcomp_mf := mfderiv_comp w₀ hg_diff ((upperHalfPlane_coe_smooth w₀).mdifferentiableAt one_ne_zero)
      ext v
      have hv := congrArg (fun L ↦ L (D_i.symm v)) (hDc.trans hcomp_mf)
      simp only [ContinuousLinearMap.comp_apply, Function.comp_apply] at hv
      rw [← hDi] at hv
      simpa only [ContinuousLinearEquiv.trans_apply, ContinuousLinearEquiv.coe_coe,
        D_i.apply_symm_apply] using hv
    · rw [ContinuousLinearEquiv.trans_toLinearEquiv, _root_.Orientation.map_trans, ← hoDi,
        ContinuousLinearEquiv.toLinearEquiv_symm, ← _root_.Orientation.map_symm,
        Equiv.symm_apply_apply]
      exact hoDc
  exact TauCeti.Manifold.Orientation.not_isOrientationPreservingAt_and_isOrientationReversingAt
    oC oC g_amb (w₀ : ℂ) ⟨hpres_C, TauCeti.Manifold.Orientation.isOrientationReversingAt_of_det_fderiv_neg oC
      (det_fderiv_cayley_antihol_neg a u)⟩

private lemma deck_holomorphic_of_cover
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    (e : @UniversalCover M _ ((orientationCover h).1 x) ≃ₜ Disk)
    (he_dist :
      letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover ((orientationCover h).1 x) ↦
          TangentSpace 𝓘(ℝ, B) z) :=
        ⟨(h.universalCover ((orientationCover h).1 x)).toRiemannianMetric⟩
      ∀ p q : UniversalCover ((orientationCover h).1 x),
        Manifold.riemannianEDist 𝓘(ℝ, B) p q = ENNReal.ofReal (diskDist (e p) (e q)))
    (deck : FundamentalGroup M ((orientationCover h).1 x) →* (ClosedDisk ≃ₜ ClosedDisk))
    (hdeck_e : ∀ (δ : FundamentalGroup M ((orientationCover h).1 x))
        (p : UniversalCover ((orientationCover h).1 x)),
      (deck δ ⟨(e p).val, Metric.ball_subset_closedBall (e p).property⟩).val = (e (δ • p)).val)
    (γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x) :
    ∃ (a : Disk) (u : Circle),
      ∀ z : ClosedDisk, (deck (FundamentalGroup.map (orientationCover h).1 x γ) z).val =
        u.val * mobMove a z.val := by
  let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
  let o := (orientationCover h).1 x
  let j := FundamentalGroup.map (orientationCover h).1 x
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  let _ : RiemannianBundle (fun p : M ↦ TangentSpace 𝓘(ℝ, B) p) := ⟨h.toRiemannianMetric⟩
  let _ : RiemannianBundle (fun p : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) p) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B
      (fun p : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) p) :=
    ⟨⟨(h.universalCover o).inner, (h.universalCover o).contMDiff, fun _ _ _ ↦ rfl⟩⟩
  have _ : PathConnectedSpace M :=
    pathConnectedSpace_iff_univ.mpr ((isOpen_univ.isConnected_iff_isPathConnected).mp isConnected_univ)
  have hp_qcm : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
    UniversalCover.isQuotientCoveringMap
  let fD : Disk ≃ Disk :=
    { toFun := fun z ↦ e (j γ • e.symm z), invFun := fun z ↦ e ((j γ)⁻¹ • e.symm z),
      left_inv := fun _ ↦ by simp, right_inv := fun _ ↦ by simp }
  have hfD_dist : ∀ z w : Disk, diskDist (fD z) (fD w) = diskDist z w := fun z w ↦ by
    have h1 : Manifold.riemannianEDist 𝓘(ℝ, B) (j γ • e.symm z) (j γ • e.symm w) =
        Manifold.riemannianEDist 𝓘(ℝ, B) (e.symm z) (e.symm w) := by
      simpa using (hp_qcm.deckIsometry (h.isLocalRiemannianIsometry_universalCoverProj o)
        (j γ)).riemannianEDist_eq (e.symm z) (e.symm w)
    rw [he_dist, he_dist, e.apply_symm_apply, e.apply_symm_apply] at h1
    exact (ENNReal.ofReal_eq_ofReal_iff (diskDist_nonneg _ _) (diskDist_nonneg _ _)).mp h1
  have hfD_deck : ∀ z : Disk,
      (deck (j γ) ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (fD z).val := fun z ↦ by
    simpa only [fD, Equiv.coe_fn_mk, e.apply_symm_apply] using hdeck_e (j γ) (e.symm z)
  rcases classify_poincare_isometry fD hfD_dist with ⟨a, u, hhol | hanti⟩
  · refine ⟨a, u, fun z ↦ ?_⟩
    have hcont1 : Continuous (fun w : ClosedDisk ↦ (deck (j γ) w).val) :=
      continuous_subtypeVal.comp (deck (j γ)).continuous
    have hcont2 : Continuous (fun w : ClosedDisk ↦ u.val * mobMove a w.val) :=
      continuous_const.mul ((continuous_subtypeVal.sub continuous_const).div
        (continuous_const.sub (continuous_const.mul continuous_subtypeVal)) fun w ↦
          one_sub_star_mul_ne_zero a (norm_le_one_of_mem_closedDisk w.property))
    have hsub : {w : ClosedDisk | ‖w.val‖ < 1} ⊆
        {w : ClosedDisk | (deck (j γ) w).val = u.val * mobMove a w.val} := fun w hw ↦ by
      let wD : Disk := ⟨w.val, by simpa [Disk, Metric.mem_ball, dist_zero_right] using hw⟩
      exact (hfD_deck wD).trans (hhol wD)
    have huniv := (isClosed_eq hcont1 hcont2).closure_subset_iff.mpr hsub
    rw [dense_open_in_closedDisk.closure_eq] at huniv; exact huniv (mem_univ z)
  · exfalso
    let eH_homeo : UniversalCover o ≃ₜ ℍ := e.trans cayleyHomeo
    let _ : EMetricSpace (UniversalCover o) :=
      { edist := fun p q ↦ edist (eH_homeo p) (eH_homeo q), edist_self := fun _ ↦ edist_self _,
        edist_comm := fun _ _ ↦ edist_comm _ _, edist_triangle := fun _ _ _ ↦ edist_triangle _ _ _,
        eq_of_edist_eq_zero := fun h ↦ eH_homeo.injective (eq_of_edist_eq_zero h),
        toUniformSpace := (UniformSpace.comap eH_homeo inferInstance).replaceTopology
          eH_homeo.isInducing.eq_induced,
        uniformity_edist := by
          change Filter.comap (Prod.map eH_homeo eH_homeo) (𝓤 ℍ) = _
          rw [uniformity_edist, Filter.comap_iInf]; simp only [Filter.comap_iInf, Filter.comap_principal]; rfl }
    have _ : IsRiemannianManifold 𝓘(ℝ, B) (UniversalCover o) :=
      ⟨fun p q ↦ by
        change edist (cayleyHomeo (e p)) (cayleyHomeo (e q)) = Manifold.riemannianEDist 𝓘(ℝ, B) p q
        rw [edist_dist, dist_cayleyHomeo, he_dist p q]⟩
    let eH_equiv : UniversalCover o ≃ᵢ ℍ := { toEquiv := eH_homeo.toEquiv, isometry_toFun := fun _ _ ↦ rfl }
    let eH_iso := eH_equiv.toRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, ℂ)
    obtain ⟨Φ, hΦ_smul, _⟩ := universalCover_cover_diffeo h x
    let E_H : UniversalCover x ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, ℂ)⟯ ℍ := Φ.trans eH_iso.toDiffeomorph
    have heH_app : ∀ p : UniversalCover o, eH_iso.toDiffeomorph p = cayleyHomeo (e p) := fun p ↦
      (congrFun eH_iso.coe_toDiffeomorph p).trans (eH_equiv.toRiemannianIsometry_apply p)
    refine orientation_contradiction_of_antiholomorphic x γ a u E_H fun w ↦ ?_
    have h1 : E_H (γ • E_H.symm w) = cayleyHomeo (fD (cayleyHomeo.symm w)) := by
      change eH_iso.toDiffeomorph (Φ (γ • Φ.symm (eH_iso.toDiffeomorph.symm w))) =
        cayleyHomeo (e (j γ • e.symm (cayleyHomeo.symm w)))
      rw [hΦ_smul, Φ.apply_symm_apply, heH_app]
      have hsymm : eH_iso.toDiffeomorph.symm w = e.symm (cayleyHomeo.symm w) := by
        apply eH_iso.toDiffeomorph.injective
        change eH_iso.toDiffeomorph (eH_iso.toDiffeomorph.symm w) =
          eH_iso.toDiffeomorph (e.symm (cayleyHomeo.symm w))
        rw [eH_iso.toDiffeomorph.apply_symm_apply, heH_app, e.apply_symm_apply,
          cayleyHomeo.apply_symm_apply]
      rw [hsymm]
    rw [h1]; change cayleyFun (fD (cayleyHomeo.symm w)).val = _; rw [hanti]; rfl

end CoverHelpers

/-! ### Section 2: Compact fundamental set and Step 3 symmetrization -/

private lemma exists_compact_fundamental_set
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
    [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    (e : @UniversalCover M _ ((orientationCover h).1 x) ≃ₜ Disk) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    let projection := (orientationCover h).1
    let j := FundamentalGroup.map projection x
    ∃ K : Set Disk, IsCompact K ∧
      ∀ z : Disk, ∃ γ : FundamentalGroup Cover x,
        e (j γ • e.symm z) ∈ K := by
  intro Cover projection j
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  obtain ⟨Φ, hΦ_smul, _⟩ := universalCover_cover_diffeo h x
  have hcov_x := UniversalCover.isCoveringMap x
  have _ : PathConnectedSpace Cover :=
    pathConnectedSpace_iff_univ.mpr
      ((isOpen_univ.isConnected_iff_isPathConnected).mp isConnected_univ)
  have hcomp_cov : CompactSpace Cover := by
    have hprop_p : IsProperMap (projection : Cover → M) :=
      (OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M).isProperMap fun y ↦ by
        obtain ⟨p, hp⟩ := (GrassmannianEquidistribution.OrientationLift.twoSheeted B M).surjective y
        have hsub : (projection : Cover → M) ⁻¹' {y} ⊆
            {p, GrassmannianEquidistribution.OrientationLift.deck B M p} := fun q hq ↦ by
          have hfib := (GrassmannianEquidistribution.OrientationLift.twoSheeted B M).fiber p q
          exact hfib.mp ((show projection q = y from hq).trans hp.symm)
        exact ((Set.finite_singleton _).union (Set.finite_singleton _) |>.subset hsub).to_subtype
    rw [← isCompact_univ_iff]
    simpa only [preimage_univ] using hprop_p.isCompact_preimage (isCompact_univ (X := M))
  -- Every point `y ∈ Cover` has a compact neighborhood `C_y` lifting continuously into `UniversalCover x`.
  have hloc : ∀ y : Cover, ∃ V : Set Cover, y ∈ interior V ∧
      ∃ K_y : Set (UniversalCover x), IsCompact K_y ∧ V ⊆ UniversalCover.proj '' K_y := by
    intro y
    obtain ⟨u₀, hu₀⟩ : ∃ u₀ : UniversalCover x, UniversalCover.proj u₀ = y :=
      UniversalCover.proj_surjective y
    have _ : Nonempty (UniversalCover.proj ⁻¹' {y} : Set (UniversalCover x)) := ⟨⟨u₀, hu₀⟩⟩
    let t := (hcov_x y).toTrivialization
    have hty : y ∈ t.baseSet := (hcov_x y).mem_toTrivialization_baseSet
    obtain ⟨C, hC_comp, hC_int, hC_sub⟩ := exists_compact_subset t.open_baseSet hty
    let sheet : t.baseSet → UniversalCover x := fun w ↦ t.invFun (w.val, (t.toFun u₀).2)
    have hsheet_cont : Continuous sheet :=
      t.continuousOn_invFun.comp_continuous
        (continuous_subtypeVal.prodMk continuous_const) fun w ↦ by
          rw [t.target_eq]; exact ⟨w.property, mem_univ _⟩
    let C_sub : Set t.baseSet := (Subtype.val : t.baseSet → Cover) ⁻¹' C
    have hC_sub_comp : IsCompact C_sub := by
      have hind : Topology.IsInducing (Subtype.val : t.baseSet → Cover) := ⟨rfl⟩
      exact (hind.isCompact_preimage_iff fun w hw ↦ ⟨⟨w, hC_sub hw⟩, rfl⟩).mpr hC_comp
    refine ⟨C, hC_int, sheet '' C_sub, hC_sub_comp.image hsheet_cont, fun w hw ↦ ?_⟩
    refine ⟨sheet ⟨w, hC_sub hw⟩, ⟨⟨w, hC_sub hw⟩, hw, rfl⟩, ?_⟩
    have hmem_t : (w, (t.toFun u₀).2) ∈ t.target := by
      rw [t.target_eq]; exact ⟨hC_sub hw, mem_univ _⟩
    have hmem_s : sheet ⟨w, hC_sub hw⟩ ∈ t.source := t.map_target hmem_t
    have hproj := t.proj_toFun (sheet ⟨w, hC_sub hw⟩) hmem_s
    have hrt := t.right_inv hmem_t
    exact hproj.symm.trans (congrArg Prod.fst hrt)
  choose V hV_int K_y hK_comp hV_sub using hloc
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun y : Cover ↦ interior (V y))
    (fun _ ↦ isOpen_interior) (fun y _ ↦ mem_iUnion.mpr ⟨y, hV_int y⟩)
  let K_Ux : Set (UniversalCover x) := ⋃ y ∈ F, K_y y
  have hK_Ux_comp : IsCompact K_Ux := F.isCompact_biUnion fun y _ ↦ hK_comp y
  refine ⟨(e ∘ Φ) '' K_Ux, hK_Ux_comp.image (e.continuous.comp Φ.continuous), fun z ↦ ?_⟩
  let u : UniversalCover x := Φ.symm (e.symm z)
  obtain ⟨y, hyF, hy_int⟩ := mem_iUnion₂.mp (hF (mem_univ (UniversalCover.proj u)))
  obtain ⟨u', hu'_K, hu'_proj⟩ := hV_sub y (interior_subset hy_int)
  obtain ⟨γ, hγ⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp hu'_proj
  refine ⟨γ, u', mem_biUnion hyF hu'_K, ?_⟩
  change e (Φ u') = e (j γ • e.symm z)
  have hγ' : γ • u = u' := hγ
  rw [← hγ', hΦ_smul]
  simp only [u, Φ.apply_symm_apply]
  rfl

private lemma finite_deck_inter_compact
    {M : Type v} [TopologicalSpace M] [T2Space M] [ConnectedSpace M]
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (o : M) (K : Set (@UniversalCover M _ o)) (hK : IsCompact K) :
    {δ : FundamentalGroup M o | ∃ u ∈ K, δ • u ∈ K}.Finite := by
  have _ : PathConnectedSpace M :=
    pathConnectedSpace_iff_univ.mpr ((isOpen_univ.isConnected_iff_isPathConnected).mp isConnected_univ)
  have hcov_o := UniversalCover.isCoveringMap o
  have hloc_pair : ∀ p : UniversalCover o × UniversalCover o,
      ∃ U V : Set (UniversalCover o), IsOpen U ∧ IsOpen V ∧ p.1 ∈ U ∧ p.2 ∈ V ∧
        {δ : FundamentalGroup M o | ∃ u ∈ U, δ • u ∈ V}.Subsingleton := by
    rintro ⟨u, v⟩
    by_cases hp : UniversalCover.proj u = UniversalCover.proj v
    · let y := UniversalCover.proj u
      have _ : Nonempty (UniversalCover.proj ⁻¹' {y} : Set (UniversalCover o)) := ⟨⟨u, rfl⟩⟩
      let t := (hcov_o y).toTrivialization
      have hy : y ∈ t.baseSet := (hcov_o y).mem_toTrivialization_baseSet
      let W : Set M := connectedComponentIn t.baseSet y
      have hW_open : IsOpen W := t.open_baseSet.connectedComponentIn
      have hyW : y ∈ W := mem_connectedComponentIn hy
      have hW_conn : IsConnected W := isConnected_connectedComponentIn_iff.mpr hy
      have hW_sub : W ⊆ t.baseSet := connectedComponentIn_subset t.baseSet y
      have hu_src : u ∈ t.source := by rw [t.source_eq]; exact hy
      have hv_src : v ∈ t.source := by rw [t.source_eq, mem_preimage, ← hp]; exact hy
      let U : Set (UniversalCover o) := t.source ∩ t ⁻¹' (W ×ˢ {(t u).2})
      let V : Set (UniversalCover o) := t.source ∩ t ⁻¹' (W ×ˢ {(t v).2})
      have hU_open : IsOpen U :=
        t.continuousOn_toFun.isOpen_inter_preimage t.open_source (hW_open.prod (isOpen_discrete _))
      have hV_open : IsOpen V :=
        t.continuousOn_toFun.isOpen_inter_preimage t.open_source (hW_open.prod (isOpen_discrete _))
      have hU_conn : IsConnected U := by
        have hEq : U = (fun b ↦ t.invFun (b, (t u).2)) '' W := by
          ext p
          refine ⟨fun ⟨hp_s, hpW, hp2⟩ ↦ ⟨(t p).1, hpW, by
            have hpair : ((t p).1, (t u).2) = t p := Prod.ext rfl hp2.symm
            dsimp only; rw [hpair]; exact t.left_inv hp_s⟩, ?_⟩
          rintro ⟨b, hbW, rfl⟩
          have hbt : (b, (t u).2) ∈ t.target := by rw [t.target_eq]; exact ⟨hW_sub hbW, trivial⟩
          refine ⟨t.map_target hbt, ?_⟩
          have hrt : t (t.invFun (b, (t u).2)) = (b, (t u).2) := t.right_inv hbt
          rw [mem_preimage, hrt]; exact ⟨hbW, rfl⟩
        rw [hEq]
        refine hW_conn.image _ (t.continuousOn_invFun.comp
          (continuous_id.prodMk continuous_const).continuousOn fun b hbW ↦ by
            rw [t.target_eq]; exact ⟨hW_sub hbW, trivial⟩)
      refine ⟨U, V, hU_open, hV_open,
        ⟨hu_src, by exact ⟨by simpa [t.coe_fst hu_src] using hyW, rfl⟩⟩,
        ⟨hv_src, by exact ⟨by simpa [(t.coe_fst hv_src).trans hp.symm] using hyW, rfl⟩⟩, ?_⟩
      rintro δ₁ ⟨p₁, hp₁U, hδ₁p₁⟩ δ₂ ⟨p₂, hp₂U, hδ₂p₂⟩
      have hmem_src : ∀ (δ : FundamentalGroup M o) {p : UniversalCover o},
          p ∈ U → δ • p ∈ t.source := fun δ p hpU ↦ by
        rw [t.source_eq, mem_preimage, UniversalCover.proj_smul, ← t.coe_fst hpU.1]
        exact hW_sub hpU.2.1
      have hcont : ContinuousOn (fun p ↦ (t (δ₁ • p)).2) U :=
        continuous_snd.comp_continuousOn <|
          t.continuousOn_toFun.comp (continuous_const_smul δ₁).continuousOn fun p hpU ↦
            hmem_src δ₁ hpU
      have hconst : (t (δ₁ • p₂)).2 = (t (δ₁ • p₁)).2 :=
        (hU_conn.isPreconnected.image (fun p ↦ (t (δ₁ • p)).2) hcont).subsingleton
          ⟨p₂, hp₂U, rfl⟩ ⟨p₁, hp₁U, rfl⟩
      have hδ₁p₂_eq : t (δ₁ • p₂) = t (δ₂ • p₂) := Prod.ext (by
        rw [t.coe_fst (hmem_src δ₁ hp₂U), t.coe_fst (hmem_src δ₂ hp₂U),
          UniversalCover.proj_smul, UniversalCover.proj_smul]) (by rw [hconst, hδ₁p₁.2.2, hδ₂p₂.2.2])
      exact IsCancelSMul.right_cancel δ₁ δ₂ p₂
        (t.injOn (hmem_src δ₁ hp₂U) (hmem_src δ₂ hp₂U) hδ₁p₂_eq)
    · obtain ⟨U₀, V₀, hU₀, hV₀, huU₀, hvV₀, hdisj⟩ := t2_separation hp
      refine ⟨UniversalCover.proj ⁻¹' U₀, UniversalCover.proj ⁻¹' V₀,
        hU₀.preimage hcov_o.continuous, hV₀.preimage hcov_o.continuous, huU₀, hvV₀, ?_⟩
      rintro δ₁ ⟨p₁, hp₁, hδ₁p₁⟩
      exact absurd (by simpa only [mem_preimage, UniversalCover.proj_smul] using hδ₁p₁)
        (Set.disjoint_left.mp hdisj hp₁)
  choose U V hU hV huU hvV hsub using hloc_pair
  obtain ⟨s, hs⟩ := (hK.prod hK).elim_finite_subcover (fun p ↦ U p ×ˢ V p)
    (fun p ↦ (hU p).prod (hV p)) (fun p _ ↦ mem_iUnion.mpr ⟨p, huU p, hvV p⟩)
  refine (s.finite_toSet.biUnion fun p _ ↦ (hsub p).finite).subset ?_
  rintro δ ⟨u, huK, hδuK⟩
  obtain ⟨p, hp, huU', hδuV'⟩ := by
    simpa only [mem_iUnion, exists_prop] using hs (show (u, δ • u) ∈ K ×ˢ K from ⟨huK, hδuK⟩)
  exact mem_biUnion hp ⟨u, huU', hδuV'⟩

section DensityHelpers

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
  [SecondCountableTopology (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
  [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]

omit [ConnectedSpace M] in
private lemma leaf_to_upstairs_curve_current
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    (e : @UniversalCover M _ ((orientationCover h).1 x) ≃ₜ Disk)
    (deck : FundamentalGroup M ((orientationCover h).1 x) →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : FundamentalGroup M ((orientationCover h).1 x) →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M ((orientationCover h).1 x) →* (EndpointPair ≃ₜ EndpointPair))
    (hdeck_e : ∀ (δ : FundamentalGroup M ((orientationCover h).1 x))
        (p : UniversalCover ((orientationCover h).1 x)),
      (deck δ ⟨(e p).val, Metric.ball_subset_closedBall (e p).property⟩).val = (e (δ • p)).val)
    (hdeck_bdy : ∀ (δ : FundamentalGroup M ((orientationCover h).1 x)) (z : Circle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (hact : ∀ (δ : FundamentalGroup M ((orientationCover h).1 x)) (a b : Circle) (q : EndpointPair),
      q.val = (a.val + b.val, a.val * b.val) →
      (action δ q).val = ((boundary δ a).val + (boundary δ b).val,
        (boundary δ a).val * (boundary δ b).val))
    (hhol_up : ∀ γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x,
      ∃ (a : Disk) (u : Circle),
        ∀ z : ClosedDisk, (deck (FundamentalGroup.map (orientationCover h).1 x γ) z).val =
          u.val * mobMove a z.val)
    (hfree_disk : ∀ (γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x) (z : Disk),
      e (FundamentalGroup.map (orientationCover h).1 x γ • e.symm z) = z → γ = 1)
    (hprop_disk : ∀ K : Set Disk, IsCompact K →
      {γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x |
        ((fun z ↦ e (FundamentalGroup.map (orientationCover h).1 x γ • e.symm z)) '' K ∩ K).Nonempty}.Finite)
    {μL : Measure KleinLine} {w : ℝ≥0} {l : KleinLine} (hw : 0 < w)
    (hcl : ∃ γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x,
      γ ≠ 1 ∧ endpointLineHomeo (action (FundamentalGroup.map (orientationCover h).1 x γ)
        (endpointLineHomeo.symm l)) = l)
    (hleaf_reg : ((Measure.count : Measure KleinLine).restrict
      (range fun δ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x ↦
        endpointLineHomeo (action (FundamentalGroup.map (orientationCover h).1 x δ)
          (endpointLineHomeo.symm l)))).Regular)
    (hμ_eq : μL = (w : ℝ≥0∞) • (Measure.count : Measure KleinLine).restrict
      (range fun δ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x ↦
        endpointLineHomeo (action (FundamentalGroup.map (orientationCover h).1 x δ)
          (endpointLineHomeo.symm l)))) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    letI : MeasurableSpace Cover := borel Cover
    letI : BorelSpace Cover := ⟨rfl⟩
    let j := FundamentalGroup.map (orientationCover h).1 x
    ∃ (wn : ℝ) (γn : FundamentalGroup Cover x) (upn : Measure EndpointPair),
      0 < wn ∧ (closedCurveCurrent (orientationCover h).2.2.1 x (boundary.comp j)).1 γn upn ∧
      IsFiniteMeasureOnCompacts upn ∧ ENNReal.ofReal wn • upn = μL.map endpointLineHomeo.symm := by
  intro Cover j
  let _ : MeasurableSpace Cover := borel Cover; have _ : BorelSpace Cover := ⟨rfl⟩
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  obtain ⟨γ₀, hγ₀, hfix_l⟩ := hcl
  let q : EndpointPair := endpointLineHomeo.symm l
  rcases q.property with ⟨a₁, b₁, ha₁, hb₁, hab₁, hq₁⟩
  let pa : Circle := ⟨a₁, by simpa [Circle, Metric.mem_sphere, dist_zero_right] using ha₁⟩
  let pb : Circle := ⟨b₁, by simpa [Circle, Metric.mem_sphere, dist_zero_right] using hb₁⟩
  have hpab : pa ≠ pb := fun h ↦ hab₁ (congrArg Subtype.val h)
  have hq_eq : q = mkE pa pb hpab := Subtype.ext hq₁.symm
  have hfix_q : action (j γ₀) (mkE pa pb hpab) = mkE pa pb hpab := by
    rw [← hq_eq]; simpa [q] using congrArg endpointLineHomeo.symm hfix_l
  have hprop_deck : ∀ K : Set Disk, IsCompact K →
      {γ : FundamentalGroup Cover x | ∃ z ∈ K, ∃ w' ∈ K,
        (deck (j γ) ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = w'.val}.Finite := fun K hK ↦
    (hprop_disk K hK).subset fun γ ⟨z, hzK, w', hwK, hzw⟩ ↦ ⟨w', ⟨z, hzK, Subtype.ext (by
      have h1 := hdeck_e (j γ) (e.symm z); rw [e.apply_symm_apply] at h1; exact h1.symm.trans hzw)⟩, hwK⟩
  obtain ⟨γp, ⟨hγp_ne, hγp_prim⟩, hfix_a, hfix_b⟩ :=
    exists_primitive_stabilizer_gen (deck.comp j) (boundary.comp j) (action.comp j)
      (fun γ z ↦ hdeck_bdy (j γ) z) (fun γ a' b' q' hq' ↦ hact (j γ) a' b' q' hq')
      hhol_up (fun γ z hz ↦ hfree_disk γ z (Subtype.ext (by
        have h1 := hdeck_e (j γ) (e.symm z); rw [e.apply_symm_apply] at h1; exact h1.symm.trans hz)))
      hprop_deck hγ₀ hpab hfix_q
  let leaf_l : Measure KleinLine := (Measure.count : Measure KleinLine).restrict
    (range fun δ : FundamentalGroup Cover x ↦ endpointLineHomeo (action (j δ) q))
  let upn : Measure EndpointPair := leaf_l.map endpointLineHomeo.symm
  refine ⟨(w : ℝ), γp, upn, NNReal.coe_pos.mpr hw, ?_, ?_, ?_⟩
  · refine ⟨γp, 1, pa, pb, hpab, ⟨hγp_ne, hγp_prim⟩, zero_lt_one, Or.inl (pow_one γp),
      hfix_a, hfix_b, ?_⟩
    dsimp only; rw [Nat.cast_one, one_smul]
    have hmap_count : upn = Measure.count.restrict
        (endpointLineHomeo.symm '' range fun δ : FundamentalGroup Cover x ↦
          endpointLineHomeo (action (j δ) q)) := by
      ext A hA
      rw [Measure.map_apply endpointLineHomeo.symm.continuous.measurable hA,
        Measure.restrict_apply (endpointLineHomeo.symm.continuous.measurable hA),
        Measure.restrict_apply hA, count_eq_encard, count_eq_encard,
        ← endpointLineHomeo.symm.injective.encard_image]
      congr 2; ext y
      exact ⟨by rintro ⟨z, ⟨hzA, hzr⟩, rfl⟩; exact ⟨hzA, z, hzr, rfl⟩,
        by rintro ⟨hyA, z, hzr, rfl⟩; exact ⟨z, ⟨hyA, hzr⟩, rfl⟩⟩
    rw [hmap_count]; congr 1; ext y; simp only [mem_image, mem_range, exists_exists_eq_and]
    exact ⟨by rintro ⟨δ, rfl⟩; exact ⟨δ, Subtype.ext (by rw [endpointLineHomeo.symm_apply_apply, hq_eq]; exact (hact (j δ) pa pb _ rfl).symm)⟩,
      by rintro ⟨δ, rfl⟩; exact ⟨δ, Subtype.ext (by rw [endpointLineHomeo.symm_apply_apply, hq_eq]; exact hact (j δ) pa pb _ rfl)⟩⟩
  · have : leaf_l.Regular := hleaf_reg
    exact ⟨fun K hK ↦ by
      rw [Measure.map_apply endpointLineHomeo.symm.continuous.measurable hK.isClosed.measurableSet,
        show endpointLineHomeo.symm ⁻¹' K = endpointLineHomeo '' K by
          ext l'; exact ⟨fun hl ↦ ⟨endpointLineHomeo.symm l', hl, endpointLineHomeo.apply_symm_apply l'⟩,
            by rintro ⟨q', hq', rfl⟩; simpa using hq'⟩]
      exact (hK.image endpointLineHomeo.continuous).measure_lt_top⟩
  · rw [hμ_eq, ENNReal.ofReal_coe_nnreal]
    exact (Measure.map_smul (w : ℝ≥0∞) endpointLineHomeo.symm.continuous.measurable.aemeasurable).symm

private lemma bonahon_of_holomorphic_cocompact {G : Type*} [Group G] [Countable G]
    (deck : G →* (ClosedDisk ≃ₜ ClosedDisk)) (boundary : G →* (Circle ≃ₜ Circle))
    (action : G →* (EndpointPair ≃ₜ EndpointPair)) (f_act : G →* (Disk ≃ₜ Disk))
    (hf_dist : ∀ (g : G) (z w : Disk), diskDist (f_act g z) (f_act g w) = diskDist z w)
    (hf_deck : ∀ (g : G) (z : Disk), (deck g ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val =
      (f_act g z).val)
    (hdeck_bdy : ∀ (g : G) (z : Circle), (deck g ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
      (boundary g z).val)
    (hact : ∀ (g : G) (a b : Circle) (q : EndpointPair), q.val = (a.val + b.val, a.val * b.val) →
      (action g q).val = ((boundary g a).val + (boundary g b).val, (boundary g a).val * (boundary g b).val))
    (hhol : ∀ g : G, ∃ (a : Disk) (u : Circle), ∀ z : ClosedDisk, (deck g z).val = u.val * mobMove a z.val)
    (hfree_disk : ∀ (g : G) (z : Disk), f_act g z = z → g = 1)
    (hprop_disk : ∀ K : Set Disk, IsCompact K → {g : G | (f_act g '' K ∩ K).Nonempty}.Finite)
    {K_f : Set Disk} (hKf_comp : IsCompact K_f) (hKf_cov : ∀ z : Disk, ∃ g : G, f_act g z ∈ K_f)
    {α : Measure EndpointPair} (hα_reg : α.Regular) (hα_inv : ∀ g : G, α.map (action g) = α) :
    let a_act : G →* (KleinLine ≃ₜ KleinLine) :=
      { toFun := fun g ↦ (endpointLineHomeo.symm.trans (action g)).trans endpointLineHomeo
        map_one' := by apply Homeomorph.ext; intro l; simp
        map_mul' := fun _ _ ↦ by apply Homeomorph.ext; intro l; simp }
    letI : TopologicalSpace (Measure KleinLine) :=
      TopologicalSpace.induced (fun μ : Measure KleinLine ↦ fun f : KleinLine →C_c ℝ ↦ ∫ l, f l ∂μ)
        inferInstance
    ∃ μL : ℕ → Measure KleinLine,
      (∀ n, ∃ (w : ℝ≥0) (l : KleinLine), 0 < w ∧ (∃ g : G, g ≠ 1 ∧ a_act g l = l) ∧
        ((Measure.count : Measure KleinLine).restrict (range fun δ : G ↦ a_act δ l)).Regular ∧
        μL n = (w : ℝ≥0∞) • (Measure.count : Measure KleinLine).restrict (range fun δ : G ↦ a_act δ l)) ∧
      Tendsto μL atTop (𝓝 (α.map endpointLineHomeo)) := by
  intro a_act
  let d_act : G →* (Disk ≃ₜ Disk) :=
    { toFun := fun g ↦ (kleinDiskHomeo.symm.trans (f_act g)).trans kleinDiskHomeo
      map_one' := by ext z; simp, map_mul' := fun _ _ ↦ by ext z; simp }
  have hcosh : ∀ (g : G) (z w : Disk), kleinCoshSq (d_act g z) (d_act g w) = kleinCoshSq z w := fun g z w ↦ by
    change kleinCoshSq (kleinDiskHomeo (f_act g (kleinDiskHomeo.symm z)))
        (kleinDiskHomeo (f_act g (kleinDiskHomeo.symm w))) = _
    rw [kleinCoshSq_kleinDiskHomeo, hf_dist, ← kleinCoshSq_kleinDiskHomeo,
      kleinDiskHomeo.apply_symm_apply, kleinDiskHomeo.apply_symm_apply]
  obtain ⟨hd_proj, harea⟩ := klein_proj_of_holomorphic_deck deck boundary f_act hf_deck hdeck_bdy hhol
  have hfree : ∀ (g : G) (z : Disk), d_act g z = z → g = 1 := fun g z hz ↦
    hfree_disk g (kleinDiskHomeo.symm z) (kleinDiskHomeo.injective (by simpa [d_act] using hz))
  have hprop : ∀ K : Set Disk, IsCompact K → {g : G | (d_act g '' K ∩ K).Nonempty}.Finite := fun K hK ↦
    (hprop_disk (kleinDiskHomeo.symm '' K) (hK.image kleinDiskHomeo.symm.continuous)).subset
      fun g ⟨w, ⟨z, hzK, hdz⟩, hwK⟩ ↦ ⟨kleinDiskHomeo.symm w, ⟨kleinDiskHomeo.symm z, ⟨z, hzK, rfl⟩,
        kleinDiskHomeo.injective (by simpa [d_act] using hdz)⟩, w, hwK, rfl⟩
  have honline := klein_onLine_equivariant boundary action d_act hact hd_proj
  let K_D : Set Disk := kleinDiskHomeo '' K_f
  have hKD_comp : IsCompact K_D := hKf_comp.image kleinDiskHomeo.continuous
  have hKD_cov : ∀ z : Disk, ∃ g : G, d_act g z ∈ K_D := fun z ↦ by
    obtain ⟨g, hg⟩ := hKf_cov (kleinDiskHomeo.symm z); exact ⟨g, f_act g (kleinDiskHomeo.symm z), hg, rfl⟩
  have hcore : {z : Disk | z.val ∈ closure (convexHull ℝ (Metric.sphere (0 : ℂ) 1 ∩
      closure (range (fun g : G ↦ (d_act g ⟨0, Metric.mem_ball_self zero_lt_one⟩).val))))} = Set.univ := by
    rw [limitSet_eq_sphere_of_cocompact f_act hf_dist d_act (fun _ _ ↦ rfl) hKD_comp hKD_cov]
    ext z; simp only [mem_ofPred_eq, mem_univ, iff_true]; exact subset_closure (disk_subset_convexHull_sphere z)
  have hbon := (GrassmannianYangyang.externalBonahon (Γ := G) d_act a_act hcosh harea hfree hprop honline
    (by rw [hcore, interior_univ]; exact ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩, mem_univ _⟩)
    ⟨K_D, hKD_comp, by rw [hcore]; exact subset_univ _, fun z _ ↦ hKD_cov z⟩).1
  let α_L : Measure KleinLine := α.map endpointLineHomeo
  have hα_L_inv : ∀ g : G, α_L.map (a_act g) = α_L := fun g ↦ by
    rw [Measure.map_map (a_act g).continuous.measurable endpointLineHomeo.continuous.measurable,
      show (a_act g : KleinLine → KleinLine) ∘ endpointLineHomeo = endpointLineHomeo ∘ action g from
        funext fun q ↦ by simp [a_act],
      ← Measure.map_map endpointLineHomeo.continuous.measurable (action g).continuous.measurable, hα_inv g]
  let S_leaves : Set (Measure KleinLine) :=
    {μ | ∃ (w : ℝ≥0) (l : KleinLine), 0 < w ∧ (∃ g : G, g ≠ 1 ∧ a_act g l = l) ∧
      ((Measure.count : Measure KleinLine).restrict (range fun δ : G ↦ a_act δ l)).Regular ∧
      μ = (w : ℝ≥0∞) • (Measure.count : Measure KleinLine).restrict (range fun δ : G ↦ a_act δ l)}
  exact sequential_vague_extract (S := S_leaves) (hα_reg.map endpointLineHomeo)
    (by rintro _ ⟨_, _, _, _, hreg, rfl⟩; exact hreg.smul ENNReal.coe_ne_top)
    (fun U hU ↦ by
      obtain ⟨w, l, hw, hcl, hleafC, hmemU⟩ := hbon α_L
        ⟨hα_reg.map endpointLineHomeo, hα_L_inv,
          Eventually.of_forall fun _ _ _ ↦ by rw [hcore]; exact mem_univ _⟩ U hU
      exact ⟨_, ⟨w, l, hw, hcl, hleafC.1, rfl⟩, hmemU⟩)

private lemma bonahon_dense_upstairs
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    (e : @UniversalCover M _ ((orientationCover h).1 x) ≃ₜ Disk)
    (he_dist :
      letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover ((orientationCover h).1 x) ↦
          TangentSpace 𝓘(ℝ, B) z) := ⟨(h.universalCover ((orientationCover h).1 x)).toRiemannianMetric⟩
      ∀ p q : UniversalCover ((orientationCover h).1 x),
        Manifold.riemannianEDist 𝓘(ℝ, B) p q = ENNReal.ofReal (diskDist (e p) (e q)))
    (deck : FundamentalGroup M ((orientationCover h).1 x) →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : FundamentalGroup M ((orientationCover h).1 x) →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M ((orientationCover h).1 x) →* (EndpointPair ≃ₜ EndpointPair))
    (hdeck_e : ∀ (δ : FundamentalGroup M ((orientationCover h).1 x))
        (p : UniversalCover ((orientationCover h).1 x)),
      (deck δ ⟨(e p).val, Metric.ball_subset_closedBall (e p).property⟩).val = (e (δ • p)).val)
    (hdeck_bdy : ∀ (δ : FundamentalGroup M ((orientationCover h).1 x)) (z : Circle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (hact : ∀ (δ : FundamentalGroup M ((orientationCover h).1 x)) (a b : Circle) (q : EndpointPair),
      q.val = (a.val + b.val, a.val * b.val) →
      (action δ q).val = ((boundary δ a).val + (boundary δ b).val,
        (boundary δ a).val * (boundary δ b).val))
    (hhol_up : ∀ γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x,
      ∃ (a : Disk) (u : Circle),
        ∀ z : ClosedDisk, (deck (FundamentalGroup.map (orientationCover h).1 x γ) z).val =
          u.val * mobMove a z.val)
    (hfree_disk : ∀ (γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x) (z : Disk),
      e (FundamentalGroup.map (orientationCover h).1 x γ • e.symm z) = z → γ = 1)
    (hprop_disk : ∀ K : Set Disk, IsCompact K →
      {γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x |
        ((fun z ↦ e (FundamentalGroup.map (orientationCover h).1 x γ • e.symm z)) '' K ∩ K).Nonempty}.Finite)
    (α : (geodesicCurrents action).1) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    let j := FundamentalGroup.map (orientationCover h).1 x
    let a_up : FundamentalGroup Cover x →* (KleinLine ≃ₜ KleinLine) :=
      { toFun := fun γ ↦ (endpointLineHomeo.symm.trans (action (j γ))).trans endpointLineHomeo
        map_one' := by apply Homeomorph.ext; intro l; simp
        map_mul' := fun _ _ ↦ by apply Homeomorph.ext; intro l; simp }
    letI : TopologicalSpace (Measure KleinLine) :=
      TopologicalSpace.induced (fun μ : Measure KleinLine ↦ fun f : KleinLine →C_c ℝ ↦ ∫ l, f l ∂μ)
        inferInstance
    ∃ μL : ℕ → Measure KleinLine,
      (∀ n, ∃ (w : ℝ≥0) (l : KleinLine), 0 < w ∧ (∃ γ : FundamentalGroup Cover x, γ ≠ 1 ∧ a_up γ l = l) ∧
        ((Measure.count : Measure KleinLine).restrict
          (range fun δ : FundamentalGroup Cover x ↦ a_up δ l)).Regular ∧
        μL n = (w : ℝ≥0∞) • (Measure.count : Measure KleinLine).restrict
          (range fun δ : FundamentalGroup Cover x ↦ a_up δ l)) ∧
      Tendsto μL atTop (𝓝 (α.val.map endpointLineHomeo)) := by
  intro Cover j _a_up
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  have _ : PathConnectedSpace M :=
    pathConnectedSpace_iff_univ.mpr ((isOpen_univ.isConnected_iff_isPathConnected).mp isConnected_univ)
  have _ : Countable (FundamentalGroup Cover x) := TauCeti.countable_fundamentalGroup x
  let o := (orientationCover h).1 x
  let f_up : FundamentalGroup Cover x →* (Disk ≃ₜ Disk) :=
    { toFun := fun γ ↦ (e.symm.trans (Homeomorph.smul (j γ))).trans e
      map_one' := by ext z; simp, map_mul' := fun _ _ ↦ by ext z; simp [mul_smul] }
  have hf_dist : ∀ (γ : FundamentalGroup Cover x) (z w : Disk),
      diskDist (f_up γ z) (f_up γ w) = diskDist z w := fun γ z w ↦ by
    let _ : RiemannianBundle (fun p : M ↦ TangentSpace 𝓘(ℝ, B) p) := ⟨h.toRiemannianMetric⟩
    let _ : RiemannianBundle (fun p : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) p) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    have hp_qcm : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
      UniversalCover.isQuotientCoveringMap
    have h1 : Manifold.riemannianEDist 𝓘(ℝ, B) (j γ • e.symm z) (j γ • e.symm w) =
        Manifold.riemannianEDist 𝓘(ℝ, B) (e.symm z) (e.symm w) := by
      simpa using (hp_qcm.deckIsometry (h.isLocalRiemannianIsometry_universalCoverProj o)
        (j γ)).riemannianEDist_eq (e.symm z) (e.symm w)
    rw [he_dist, he_dist, e.apply_symm_apply, e.apply_symm_apply] at h1
    exact (ENNReal.ofReal_eq_ofReal_iff (diskDist_nonneg _ _) (diskDist_nonneg _ _)).mp h1
  obtain ⟨K_f, hKf_comp, hKf_cov⟩ := exists_compact_fundamental_set h x e
  exact bonahon_of_holomorphic_cocompact (deck.comp j) (boundary.comp j) (action.comp j) f_up
    hf_dist (fun γ z ↦ by simpa [f_up] using hdeck_e (j γ) (e.symm z))
    (fun γ z ↦ hdeck_bdy (j γ) z) (fun γ a b q hq ↦ hact (j γ) a b q hq) hhol_up
    hfree_disk hprop_disk hKf_comp hKf_cov α.property.1 (fun γ ↦ α.property.2 (j γ))

end DensityHelpers

/-! ### Section 3: Main provider theorem for `GE-S4-density` -/

/-- Native proof of `GE-S4-density` (`GrassmannianYangyang.orientationCoverCurveDensity`). -/
theorem orientationCoverCurveDensity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [SecondCountableTopology (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    letI : MeasurableSpace Cover := borel Cover
    letI : BorelSpace Cover := ⟨rfl⟩
    let projection := (orientationCover h).1
    let o := projection x
    let j := FundamentalGroup.map projection x
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ e : UniversalCover o ≃ₜ disk,
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ b : FundamentalGroup M o, b ∉ range j →
          (∀ a : FundamentalGroup M o, a ∈ range j ∨ ∃ γ : FundamentalGroup Cover x, a = b * j γ) →
          let upstreamBoundary := boundary.comp j
          let hhat := (orientationCover h).2.2.1
          letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
          ∀ α : (geodesicCurrents action).1,
            ∃ (w : ℕ → ℝ) (γ : ℕ → FundamentalGroup Cover x)
              (up down : ℕ → Measure E),
              (∀ n : ℕ, 0 < w n) ∧
              (∀ n : ℕ, (closedCurveCurrent hhat x upstreamBoundary).1 (γ n) (up n)) ∧
              Tendsto (fun n ↦ ENNReal.ofReal (w n) • up n) atTop (𝓝 α.val) ∧
              (∀ n : ℕ, (closedCurveCurrent h o boundary).1 (j (γ n)) (down n)) ∧
              (∀ n : ℕ, down n = up n + (up n).map (action b)) ∧
              Tendsto (fun n ↦ ENNReal.ofReal (w n / 2) • down n) atTop (𝓝 α.val) := by
  intro Cover projection o j disk closedDisk circle E e he_dist
    deck boundary action hdeck_e hdeck_bdy hact b hb hcoset upstreamBoundary hhat α
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have hj_inj : Function.Injective j :=
    (OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M).map_injective x
  have hhol_up := fun γ ↦ deck_holomorphic_of_cover h x e he_dist deck hdeck_e γ
  have hfree_disk : ∀ (γ : FundamentalGroup Cover x) (z : Disk),
      e (j γ • e.symm z) = z → γ = 1 := fun γ z hz ↦ by
    have h1 : j γ • e.symm z = e.symm z := e.injective (hz.trans (e.apply_symm_apply z).symm)
    exact hj_inj ((IsCancelSMul.right_cancel (j γ) 1 (e.symm z) (h1.trans (one_smul _ _).symm)).trans
      (map_one j).symm)
  have hprop_disk : ∀ K : Set Disk, IsCompact K →
      {γ : FundamentalGroup Cover x | ((fun z ↦ e (j γ • e.symm z)) '' K ∩ K).Nonempty}.Finite := fun K hK ↦
    ((finite_deck_inter_compact o (e.symm '' K) (hK.image e.symm.continuous)).subset <| by
      rintro _ ⟨γ, ⟨w, ⟨z, hzK, hfz⟩, hwK⟩, rfl⟩
      exact ⟨e.symm z, ⟨z, hzK, rfl⟩,
        by rw [e.injective (hfz.trans (e.apply_symm_apply w).symm)]; exact ⟨w, hwK, rfl⟩⟩).of_finite_image hj_inj.injOn
  obtain ⟨μ_L, hμ_L_S, hμ_L_lim⟩ := bonahon_dense_upstairs h x e he_dist deck boundary action
    hdeck_e hdeck_bdy hact hhol_up hfree_disk hprop_disk α
  let _ : MeasurableSpace Cover := borel Cover; have _ : BorelSpace Cover := ⟨rfl⟩
  have hmk_up : ∀ n : ℕ, ∃ (wn : ℝ) (γn : FundamentalGroup Cover x) (upn : Measure E),
      0 < wn ∧ (closedCurveCurrent hhat x upstreamBoundary).1 γn upn ∧
      IsFiniteMeasureOnCompacts upn ∧
      ENNReal.ofReal wn • upn = (μ_L n).map endpointLineHomeo.symm := fun n ↦ by
    rcases hμ_L_S n with ⟨w, l, hw, hcl, hleaf_reg, hμ_eq⟩
    exact leaf_to_upstairs_curve_current h x e deck boundary action hdeck_e hdeck_bdy hact
      hhol_up hfree_disk hprop_disk hw hcl hleaf_reg hμ_eq
  choose w γ up hw hup_cc hup_fin hup_map using hmk_up
  have hup_lim :
      letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
      Tendsto (fun n ↦ ENNReal.ofReal (w n) • up n) atTop (𝓝 α.val) :=
    vague_pullback_endpointLineHomeo hup_map hμ_L_lim
  have hdown_ex : ∀ n : ℕ, ∃ d_n : Measure E,
      (closedCurveCurrent h o boundary).1 (j (γ n)) d_n ∧
      d_n = up n + (up n).map (action b) := fun n ↦ by
    obtain ⟨d_n, hd_cc, hd_eq, _⟩ := GrassmannianYangyang.orientationCoverAxisCounting h x
      e he_dist deck boundary action hdeck_e hdeck_bdy hact b hb hcoset (γ n) (up n) (hup_cc n)
    exact ⟨d_n, hd_cc, hd_eq⟩
  choose down hdown_cc hdown_eq using hdown_ex
  exact ⟨w, γ, up, down, hw, hup_cc, hup_lim, hdown_cc, hdown_eq,
    symmetrized_vague_limit action α.property.2 b w hup_fin hdown_eq hup_lim⟩

end GrassmannianYangyang.Provider
