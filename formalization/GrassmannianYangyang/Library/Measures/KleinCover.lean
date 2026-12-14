module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
public import TauCeti.Geometry.Manifold.Orientation.Preserving
public import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Distance
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.AlgebraicTopology.UniversalCover.Countable
import TauCeti.AlgebraicTopology.UniversalCover.Map
import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import TauCeti.Geometry.Manifold.Orientation.Pullback
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Smooth

/-!
# Orientation cover lifting and Myers–Steenrod orientation preservation

Shared library lemmas for orientation-cover topology, universal-cover projection lifting,
Cayley transport to the upper half-space, and Myers–Steenrod orientation preservation of
deck transformations.
-/

public noncomputable section

open Bundle Filter Function Manifold Module Set TauCeti TauCeti.Manifold
open TauCeti.Manifold.Orientation
open scoped ComplexConjugate ContDiff ENNReal Manifold NNReal Topology

namespace GrassmannianYangyang.Library.KleinCover

universe u v

/-- The open unit disk in `ℂ`. -/
abbrev Disk : Type := Metric.ball (0 : ℂ) 1

/-- The model space `WithLp 2 (ℝ × ℝ)` of the 2D upper half-space. -/
abbrev HalfModel : Type := WithLp 2 (ℝ × ℝ)

/-- Complex numbers identified with `WithLp 2 (ℝ × ℝ)` via real and imaginary parts. -/
def complexToHalfModel : ℂ ≃L[ℝ] HalfModel :=
  Complex.equivRealProdCLM.trans (WithLp.linearEquiv 2 ℝ (ℝ × ℝ)).symm.toContinuousLinearEquiv

/-- First coordinate of `complexToHalfModel z` is `z.re`. -/
@[simp] theorem complexToHalfModel_fst (z : ℂ) : (complexToHalfModel z).fst = z.re := by
  simp [complexToHalfModel]

/-- Second coordinate of `complexToHalfModel z` is `z.im`. -/
@[simp] theorem complexToHalfModel_snd (z : ℂ) : (complexToHalfModel z).snd = z.im := by
  simp [complexToHalfModel]

/-- Real part of `complexToHalfModel.symm p` is `p.fst`. -/
@[simp] theorem complexToHalfModel_symm_re (p : HalfModel) :
    (complexToHalfModel.symm p).re = p.fst := by
  simp [complexToHalfModel]

/-- Imaginary part of `complexToHalfModel.symm p` is `p.snd`. -/
@[simp] theorem complexToHalfModel_symm_im (p : HalfModel) :
    (complexToHalfModel.symm p).im = p.snd := by
  simp [complexToHalfModel]

/-- `complexToHalfModel` preserves distances between `ℂ` and `WithLp 2 (ℝ × ℝ)`. -/
theorem dist_complexToHalfModel (z w : ℂ) :
    dist (complexToHalfModel z) (complexToHalfModel w) = dist z w := by
  rw [WithLp.prod_dist_eq_of_L2, Complex.dist_eq_re_im]
  simp [Real.dist_eq]

/-- The holomorphic Cayley map `z ↦ i * (1 + z) / (1 - z)` from `ℂ` to `ℂ`. -/
def cayleyFun (z : ℂ) : ℂ := Complex.I * (1 + z) / (1 - z)

/-- Explicit formula for `cayleyFun`. -/
theorem cayleyFun_def (z : ℂ) : cayleyFun z = Complex.I * (1 + z) / (1 - z) := by rfl

/-- The inverse Cayley map `w ↦ (w - i) / (w + i)` from `ℂ` to `ℂ`. -/
def invCayleyFun (w : ℂ) : ℂ := (w - Complex.I) / (w + Complex.I)

/-- Explicit formula for `invCayleyFun`. -/
theorem invCayleyFun_def (w : ℂ) : invCayleyFun w = (w - Complex.I) / (w + Complex.I) := by rfl

/-- On the open unit disk, `1 - z ≠ 0`. -/
theorem one_sub_ne_zero_of_norm_lt_one {z : ℂ} (hz : ‖z‖ < 1) : 1 - z ≠ 0 := by
  intro h
  have h1 : z = 1 := (sub_eq_zero.mp h).symm
  rw [h1, norm_one] at hz
  exact lt_irrefl 1 hz

/-- The imaginary part of `cayleyFun z` is `(1 - ‖z‖²) / ‖1 - z‖²`. -/
theorem cayleyFun_im {z : ℂ} (hz : ‖z‖ < 1) :
    (cayleyFun z).im = (1 - ‖z‖ ^ 2) / ‖1 - z‖ ^ 2 := by
  have hne : 1 - z ≠ 0 := one_sub_ne_zero_of_norm_lt_one hz
  have hns : Complex.normSq (1 - z) = ‖1 - z‖ ^ 2 := Complex.normSq_eq_norm_sq _
  have hnsz : Complex.normSq z = ‖z‖ ^ 2 := Complex.normSq_eq_norm_sq _
  unfold cayleyFun
  rw [Complex.div_im, ← hnsz, ← hns]
  have hpos : Complex.normSq (1 - z) ≠ 0 := (Complex.normSq_pos.mpr hne).ne'
  simp only [Complex.normSq_apply, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
    Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.one_re,
    Complex.one_im] at hpos ⊢
  field_simp [hpos]
  ring

/-- `cayleyFun` maps the open unit disk into the upper half-plane. -/
theorem cayleyFun_im_pos {z : ℂ} (hz : ‖z‖ < 1) : 0 < (cayleyFun z).im := by
  rw [cayleyFun_im hz]
  have h1 : 0 < 1 - ‖z‖ ^ 2 := by nlinarith [norm_nonneg z]
  have h2 : 0 < ‖1 - z‖ ^ 2 := sq_pos_of_pos (norm_pos_iff.mpr (one_sub_ne_zero_of_norm_lt_one hz))
  exact div_pos h1 h2

/-- In the upper half-plane, `w + i ≠ 0` and `‖invCayleyFun w‖ < 1`. -/
theorem invCayleyFun_mem_disk {w : ℂ} (hw : 0 < w.im) : ‖invCayleyFun w‖ < 1 := by
  have hdiff : Complex.normSq (w + Complex.I) - Complex.normSq (w - Complex.I) = 4 * w.im := by
    simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
      Complex.sub_im, Complex.I_re, Complex.I_im]
    ring
  have hlt : Complex.normSq (w - Complex.I) < Complex.normSq (w + Complex.I) := by linarith
  have hpos : 0 < Complex.normSq (w + Complex.I) :=
    lt_of_le_of_lt (Complex.normSq_nonneg _) hlt
  have hsq : ‖invCayleyFun w‖ ^ 2 < 1 := by
    rw [← Complex.normSq_eq_norm_sq, invCayleyFun, map_div₀]
    exact (div_lt_one hpos).mpr hlt
  nlinarith [norm_nonneg (invCayleyFun w)]

/-- `invCayleyFun` is a left inverse to `cayleyFun` on the open unit disk. -/
theorem invCayleyFun_cayleyFun {z : ℂ} (hz : ‖z‖ < 1) : invCayleyFun (cayleyFun z) = z := by
  have hne : 1 - z ≠ 0 := one_sub_ne_zero_of_norm_lt_one hz
  have h2i : (2 : ℂ) * Complex.I ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
  unfold invCayleyFun cayleyFun
  have hden : Complex.I * (1 + z) / (1 - z) + Complex.I ≠ 0 := by
    rw [div_add' _ _ _ hne]
    refine div_ne_zero ?_ hne
    have : Complex.I * (1 + z) + Complex.I * (1 - z) = 2 * Complex.I := by ring
    rw [this]
    exact h2i
  field_simp [hne, hden]
  ring

/-- `cayleyFun` is a left inverse to `invCayleyFun` on the upper half-plane. -/
theorem cayleyFun_invCayleyFun {w : ℂ} (hw : 0 < w.im) : cayleyFun (invCayleyFun w) = w := by
  have hwi : w + Complex.I ≠ 0 := by
    intro h
    have hi := congrArg Complex.im h
    simp only [Complex.add_im, Complex.I_im, Complex.zero_im] at hi
    linarith
  have h2i : (2 : ℂ) * Complex.I ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
  have hden : 1 - (w - Complex.I) / (w + Complex.I) ≠ 0 := by
    rw [one_sub_div hwi]
    refine div_ne_zero ?_ hwi
    have : w + Complex.I - (w - Complex.I) = 2 * Complex.I := by ring
    rw [this]
    exact h2i
  unfold cayleyFun invCayleyFun
  field_simp [hwi, hden]
  ring

/-- The Cayley homeomorphism between the open unit disk and `UpperHalfSpace ℝ`. -/
def cayleyHomeo : Disk ≃ₜ UpperHalfSpace ℝ where
  toFun z := UpperHalfSpace.mk (complexToHalfModel (cayleyFun z.val)) (by
    rw [complexToHalfModel_snd]
    exact cayleyFun_im_pos (by rw [← dist_zero_right]; exact Metric.mem_ball.mp z.property))
  invFun p := ⟨invCayleyFun (complexToHalfModel.symm (p : HalfModel)), by
    rw [Metric.mem_ball, dist_zero_right]
    apply invCayleyFun_mem_disk
    rw [complexToHalfModel_symm_im, UpperHalfSpace.snd_coe]
    exact UpperHalfSpace.height_pos p⟩
  left_inv z := by
    apply Subtype.ext
    change invCayleyFun (complexToHalfModel.symm (UpperHalfSpace.coe _)) = z.val
    rw [UpperHalfSpace.coe_mk, ContinuousLinearEquiv.symm_apply_apply]
    exact invCayleyFun_cayleyFun (by rw [← dist_zero_right]; exact Metric.mem_ball.mp z.property)
  right_inv p := by
    apply UpperHalfSpace.coe_injective
    change UpperHalfSpace.coe (UpperHalfSpace.mk _ _) = (p : HalfModel)
    rw [UpperHalfSpace.coe_mk, cayleyFun_invCayleyFun (by
      rw [complexToHalfModel_symm_im, UpperHalfSpace.snd_coe]
      exact UpperHalfSpace.height_pos p), ContinuousLinearEquiv.apply_symm_apply]
  continuous_toFun := by
    apply UpperHalfSpace.isOpenEmbedding_coe.continuous_iff.mpr
    have hcomp : UpperHalfSpace.coe ∘ (fun z : Disk ↦
        UpperHalfSpace.mk (complexToHalfModel (cayleyFun z.val)) (by
          rw [complexToHalfModel_snd]
          exact cayleyFun_im_pos
            (by rw [← dist_zero_right]; exact Metric.mem_ball.mp z.property))) =
        fun z : Disk ↦ complexToHalfModel (cayleyFun z.val) := by
      funext z; exact UpperHalfSpace.coe_mk _ _
    rw [hcomp]
    refine complexToHalfModel.continuous.comp ?_
    have hne : ∀ z : Disk, 1 - z.val ≠ 0 := fun z ↦
      one_sub_ne_zero_of_norm_lt_one
        (by rw [← dist_zero_right]; exact Metric.mem_ball.mp z.property)
    exact (continuous_const.mul (continuous_const.add continuous_subtypeVal)).div
      (continuous_const.sub continuous_subtypeVal) hne
  continuous_invFun := by
    apply Continuous.subtype_mk
    have hcoe : Continuous (fun p : UpperHalfSpace ℝ ↦ complexToHalfModel.symm (p : HalfModel)) :=
      complexToHalfModel.symm.continuous.comp UpperHalfSpace.isOpenEmbedding_coe.continuous
    have hne : ∀ p : UpperHalfSpace ℝ,
        complexToHalfModel.symm (p : HalfModel) + Complex.I ≠ 0 := fun p hp ↦ by
      have hi := congrArg Complex.im hp
      simp only [Complex.add_im, Complex.I_im, Complex.zero_im, complexToHalfModel_symm_im,
        UpperHalfSpace.snd_coe] at hi
      have hpos : 0 < p.height := UpperHalfSpace.height_pos p
      linarith
    exact (hcoe.sub continuous_const).div (hcoe.add continuous_const) hne

/-- The ambient coordinates of `cayleyHomeo z`. -/
theorem cayleyHomeo_coe (z : Disk) :
    (cayleyHomeo z : HalfModel) = complexToHalfModel (cayleyFun z.val) :=
  UpperHalfSpace.coe_mk _ _

/-- The disk coordinate of `cayleyHomeo.symm p`. -/
theorem cayleyHomeo_symm_val (p : UpperHalfSpace ℝ) :
    (cayleyHomeo.symm p).val = invCayleyFun (complexToHalfModel.symm (p : HalfModel)) := by rfl

/-- The hyperbolic distance on `UpperHalfSpace ℝ` pulled back along `cayleyHomeo` is the
Poincaré disk formula. -/
theorem dist_cayleyHomeo (z w : Disk) :
    dist (cayleyHomeo z) (cayleyHomeo w) =
      2 * Real.arsinh (‖z.val - w.val‖ /
        Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))) := by
  have hz : ‖z.val‖ < 1 := by rw [← dist_zero_right]; exact Metric.mem_ball.mp z.property
  have hw : ‖w.val‖ < 1 := by rw [← dist_zero_right]; exact Metric.mem_ball.mp w.property
  have hnz : 1 - z.val ≠ 0 := one_sub_ne_zero_of_norm_lt_one hz
  have hnw : 1 - w.val ≠ 0 := one_sub_ne_zero_of_norm_lt_one hw
  rw [UpperHalfSpace.dist_eq]
  congr 2
  have hcz : (cayleyHomeo z : HalfModel) = complexToHalfModel (cayleyFun z.val) :=
    UpperHalfSpace.coe_mk _ _
  have hcw : (cayleyHomeo w : HalfModel) = complexToHalfModel (cayleyFun w.val) :=
    UpperHalfSpace.coe_mk _ _
  have hd : dist ((cayleyHomeo z : UpperHalfSpace ℝ) : HalfModel)
      ((cayleyHomeo w : UpperHalfSpace ℝ) : HalfModel) = ‖cayleyFun z.val - cayleyFun w.val‖ := by
    rw [hcz, hcw, dist_complexToHalfModel, dist_eq_norm]
  have hsub : cayleyFun z.val - cayleyFun w.val =
      2 * Complex.I * (z.val - w.val) / ((1 - z.val) * (1 - w.val)) := by
    unfold cayleyFun
    field_simp [hnz, hnw]
    ring
  have hnorm : ‖cayleyFun z.val - cayleyFun w.val‖ =
      2 * ‖z.val - w.val‖ / (‖1 - z.val‖ * ‖1 - w.val‖) := by
    rw [hsub, norm_div, norm_mul, norm_mul, norm_mul, Complex.norm_ofNat, Complex.norm_I, mul_one]
  have hh₁ : UpperHalfSpace.height (cayleyHomeo z) = (1 - ‖z.val‖ ^ 2) / ‖1 - z.val‖ ^ 2 := by
    rw [← UpperHalfSpace.snd_coe, hcz, complexToHalfModel_snd, cayleyFun_im hz]
  have hh₂ : UpperHalfSpace.height (cayleyHomeo w) = (1 - ‖w.val‖ ^ 2) / ‖1 - w.val‖ ^ 2 := by
    rw [← UpperHalfSpace.snd_coe, hcw, complexToHalfModel_snd, cayleyFun_im hw]
  have h1z : 0 ≤ 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_nonneg z.val]
  have h1w : 0 ≤ 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_nonneg w.val]
  have hpz : 0 < ‖1 - z.val‖ := norm_pos_iff.mpr hnz
  have hpw : 0 < ‖1 - w.val‖ := norm_pos_iff.mpr hnw
  have hsq : Real.sqrt (UpperHalfSpace.height (cayleyHomeo z) *
      UpperHalfSpace.height (cayleyHomeo w)) =
      Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) / (‖1 - z.val‖ * ‖1 - w.val‖) := by
    rw [hh₁, hh₂, div_mul_div_comm, ← mul_pow,
      Real.sqrt_div (mul_nonneg h1z h1w), Real.sqrt_sq (mul_pos hpz hpw).le]
  rw [hd, hnorm, hsq]
  field_simp [hpz.ne', hpw.ne']

/-- The real dimension of `HalfModel` is `2`. -/
theorem finrank_halfModel : finrank ℝ HalfModel = 2 :=
  (LinearEquiv.finrank_eq complexToHalfModel.toLinearEquiv).symm.trans Complex.finrank_real_complex

/-- The constant orientation on `HalfModel` transported from the standard orientation of `ℂ`. -/
def halfModelOrient : TauCeti.Manifold.Orientation 𝓘(ℝ, HalfModel) HalfModel (Fin 2) :=
  Orientation.model
    (_root_.Orientation.map (Fin 2) complexToHalfModel.toLinearEquiv
      Complex.basisOneI.orientation)
    (by rw [Fintype.card_fin, finrank_halfModel])

/-- The standard orientation on `UpperHalfSpace ℝ`, pulled back along `UpperHalfSpace.coe`. -/
def halfSpaceOrient : TauCeti.Manifold.Orientation 𝓘(ℝ, HalfModel) (UpperHalfSpace ℝ) (Fin 2) :=
  halfModelOrient.pullback
    (UpperHalfSpace.contMDiff_coe.of_le (by simp))
    (fun p ↦ ⟨(tangentSpaceCastModel 𝓘(ℝ, HalfModel) p).trans
      (NormedSpace.fromTangentSpace (p : HalfModel)).symm, (UpperHalfSpace.mfderiv_coe p).symm⟩)
    (by rw [Fintype.card_fin, finrank_halfModel])

/-- If a differentiable self-map `f : UpperHalfSpace ℝ → UpperHalfSpace ℝ` agrees on
`UpperHalfSpace ℝ` with a map `F : ℂ → ℂ` having negative real derivative determinant at `z₀`,
then `f` reverses `halfSpaceOrient` at the corresponding point. -/
theorem halfSpace_reversing_of_det_neg
    {f : UpperHalfSpace ℝ → UpperHalfSpace ℝ} {F : ℂ → ℂ} {p₀ : UpperHalfSpace ℝ}
    (hfm : MDifferentiableAt 𝓘(ℝ, HalfModel) 𝓘(ℝ, HalfModel) f p₀)
    (hf : ∀ p : UpperHalfSpace ℝ,
      (f p : HalfModel) = complexToHalfModel (F (complexToHalfModel.symm (p : HalfModel))))
    {L : ℂ →L[ℝ] ℂ}
    (hF : HasFDerivAt F L (complexToHalfModel.symm (p₀ : HalfModel)))
    (hdet : L.det < 0) :
    IsOrientationReversingAt halfSpaceOrient halfSpaceOrient f p₀ := by
  let G : HalfModel → HalfModel := fun q ↦ complexToHalfModel (F (complexToHalfModel.symm q))
  have hG : HasFDerivAt G
      ((complexToHalfModel : ℂ →L[ℝ] HalfModel).comp
        (L.comp (complexToHalfModel.symm : HalfModel →L[ℝ] ℂ)))
      (p₀ : HalfModel) :=
    (complexToHalfModel.hasFDerivAt.comp _ hF).comp _ complexToHalfModel.symm.hasFDerivAt
  have hdetG : (fderiv ℝ G (p₀ : HalfModel)).det < 0 := by
    rw [hG.fderiv]
    have hconj : ((complexToHalfModel : ℂ →L[ℝ] HalfModel).comp
        (L.comp (complexToHalfModel.symm : HalfModel →L[ℝ] ℂ))).det = L.det := by
      simp [ContinuousLinearMap.det]
    rwa [hconj]
  have hrevG : IsOrientationReversingAt halfModelOrient halfModelOrient G (p₀ : HalfModel) :=
    isOrientationReversingAt_of_det_fderiv_neg halfModelOrient hdetG
  have hcoe_f : UpperHalfSpace.coe ∘ f = G ∘ UpperHalfSpace.coe := funext hf
  have hpres_p : IsOrientationPreservingAt halfSpaceOrient halfModelOrient
      (UpperHalfSpace.coe : UpperHalfSpace ℝ → HalfModel) p₀ :=
    Orientation.isOrientationPreservingAt_pullback _ _ _ _ p₀
  have hpres_fp : IsOrientationPreservingAt halfSpaceOrient halfModelOrient
      (UpperHalfSpace.coe : UpperHalfSpace ℝ → HalfModel) (f p₀) :=
    Orientation.isOrientationPreservingAt_pullback _ _ _ _ (f p₀)
  have hrev_comp : IsOrientationReversingAt halfSpaceOrient halfModelOrient
      (UpperHalfSpace.coe ∘ f) p₀ := by
    rw [hcoe_f]
    exact hrevG.comp_preserving hpres_p
  obtain ⟨D₁, hD₁, ho₁⟩ := (isOrientationPreservingAt_iff _ _ _ _).mp hpres_fp
  obtain ⟨D₂, hD₂, ho₂⟩ := (isOrientationReversingAt_iff _ _ _ _).mp hrev_comp
  have hchain : (D₁ : TangentSpace 𝓘(ℝ, HalfModel) (f p₀) →L[ℝ]
      TangentSpace 𝓘(ℝ, HalfModel) ((f p₀ : UpperHalfSpace ℝ) : HalfModel)).comp
      (mfderiv 𝓘(ℝ, HalfModel) 𝓘(ℝ, HalfModel) f p₀) =
      D₂.toContinuousLinearMap := by
    rw [hD₁, hD₂]
    exact (mfderiv_comp p₀ (UpperHalfSpace.contMDiff_coe.mdifferentiable (by simp) (f p₀)) hfm).symm
  refine (isOrientationReversingAt_iff _ _ _ _).mpr ⟨D₂.trans D₁.symm, ?_, ?_⟩
  · ext v
    apply D₁.injective
    have hv := congrArg (fun (T : TangentSpace 𝓘(ℝ, HalfModel) p₀ →L[ℝ]
        TangentSpace 𝓘(ℝ, HalfModel) ((f p₀ : UpperHalfSpace ℝ) : HalfModel)) ↦ T v) hchain
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_coe,
      ContinuousLinearEquiv.trans_apply, ContinuousLinearEquiv.apply_symm_apply] at hv ⊢
    exact hv.symm
  · apply (_root_.Orientation.map (Fin 2) D₁.toLinearEquiv).injective
    rw [← _root_.Orientation.map_trans, ContinuousLinearEquiv.trans_toLinearEquiv,
      ContinuousLinearEquiv.toLinearEquiv_symm, LinearEquiv.trans_assoc,
      LinearEquiv.symm_trans_self, LinearEquiv.trans_refl, ho₂, _root_.Orientation.map_neg, ho₁]
    rfl

section CoverTopology

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M]

local notation "Cover" => OrientationCover 𝓘(ℝ, B) M

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] in
/-- Existence of a loop outside the image of the orientation-cover projection makes the
orientation cover connected. -/
theorem connectedSpace_cover (h : SmoothMetric B M) (x : Cover)
    (b : FundamentalGroup M ((orientationCover h).1 x))
    (hb : b ∉ range (FundamentalGroup.map (orientationCover h).1 x)) :
    ConnectedSpace Cover := by
  classical
  by_contra hnc
  have hori : Orientable 𝓘(ℝ, B) M :=
    (OrientationCover.orientable_iff_not_connectedSpace (I := 𝓘(ℝ, B)) (M := M)).mpr hnc
  obtain ⟨s, hs_cont, hs_proj⟩ :=
    (OrientationCover.orientable_iff_exists_section (I := 𝓘(ℝ, B)) (M := M)).mp hori
  let proj : C(Cover, M) := (orientationCover h).1
  have hfib : s (proj x) = x ∨ s (proj x) = VectorBundleOrientationCover.deck x :=
    VectorBundleOrientationCover.eq_or_eq_deck (Fintype.card_fin _) (hs_proj (proj x))
  let s' : C(M, Cover) :=
    if s (proj x) = x then ⟨s, hs_cont⟩
    else ⟨VectorBundleOrientationCover.deck ∘ s,
      VectorBundleOrientationCover.deck.continuous.comp hs_cont⟩
  have hs'_x : s' (proj x) = x := by
    dsimp only [s']
    split_ifs with heq
    · exact heq
    · rcases hfib with h1 | h2
      · exact (heq h1).elim
      · change VectorBundleOrientationCover.deck (s (proj x)) = x
        rw [h2, VectorBundleOrientationCover.deck_deck]
  have hs'_comp : proj.comp s' = ContinuousMap.id M := by
    ext y
    change proj (s' y) = y
    dsimp only [s']
    split_ifs
    · exact hs_proj y
    · exact (VectorBundleOrientationCover.proj_deck (s y)).trans (hs_proj y)
  have hmap : FundamentalGroup.map proj x (FundamentalGroup.mapOfEq s' hs'_x b) = b := by
    rw [← FundamentalGroup.mapOfEq_rfl proj, FundamentalGroup.mapOfEq_comp]
    have hcongr := FundamentalGroup.mapOfEq_congr (f₁ := proj.comp s') (f₂ := ContinuousMap.id M)
      hs'_comp (by rw [ContinuousMap.comp_apply, hs'_x]) (by rfl) b
    rw [hcongr]
    exact FundamentalGroup.mapOfEq_id rfl b
  exact hb ⟨FundamentalGroup.mapOfEq s' hs'_x b, hmap⟩

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
/-- The orientation double cover of a compact manifold is second countable. -/
theorem secondCountable_cover : SecondCountableTopology Cover :=
  ChartedSpace.secondCountable_of_sigmaCompact B Cover

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
private lemma universalCoverMap_bijective (h : SmoothMetric B M) (x : Cover) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
    Bijective (UniversalCover.map (orientationCover h).1 (x₀ := x) rfl) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  let proj : C(Cover, M) := (orientationCover h).1
  have hcov : IsCoveringMap (proj : Cover → M) := OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M
  constructor
  · rintro ⟨z₁, q₁⟩ ⟨z₂, q₂⟩ heq
    induction q₁ using Path.Homotopic.Quotient.ind with | mk p₁
    induction q₂ using Path.Homotopic.Quotient.ind with | mk p₂
    simp only [UniversalCover.map_mk, Path.Homotopic.Quotient.cast_rfl_rfl,
      ← Path.Homotopic.Quotient.mk_map] at heq
    have hproj_z : proj z₁ = proj z₂ := congrArg UniversalCover.proj heq
    have hheq : HEq (Path.Homotopic.Quotient.mk (p₁.map proj.continuous))
        (Path.Homotopic.Quotient.mk (p₂.map proj.continuous)) :=
      (UniversalCover.mk.injEq _ _ _ _).mp heq |>.2
    have hq_eq : Path.Homotopic.Quotient.mk (p₁.map proj.continuous) =
        (Path.Homotopic.Quotient.mk (p₂.map proj.continuous)).cast rfl hproj_z :=
      eq_of_heq (hheq.trans (Path.Homotopic.Quotient.cast_heq rfl hproj_z).symm)
    have hz : z₁ = z₂ := by
      have hlift (z : Cover) (p : Path x z) :
          hcov.liftPath (p.map proj.continuous).toContinuousMap x (by simp) =
            p.toContinuousMap :=
        ((hcov.eq_liftPath_iff' (γ := (p.map proj.continuous).toContinuousMap)
          (e := x) (γ_0 := by simp) (Γ := p.toContinuousMap)).2
          ⟨by ext t; rfl, p.source⟩).symm
      have hm1 : (hcov.monodromy (Path.Homotopic.Quotient.mk (p₁.map proj.continuous))
          ⟨x, rfl⟩ : Cover) = z₁ := by
        rw [IsCoveringMap.coe_monodromy_mk, hlift z₁ p₁]; exact p₁.target
      have hm2 : (hcov.monodromy ((Path.Homotopic.Quotient.mk (p₂.map proj.continuous)).cast
          rfl hproj_z) ⟨x, rfl⟩ : Cover) = z₂ := by
        rw [← Path.Homotopic.Quotient.mk_cast, IsCoveringMap.coe_monodromy_mk]
        have heq' : ((p₂.map proj.continuous).cast rfl hproj_z).toContinuousMap =
            (p₂.map proj.continuous).toContinuousMap := by ext t; rfl
        simp [heq', hlift z₂ p₂]
      rw [← hm1, ← hm2, hq_eq]
    subst hz
    have hq' : (Path.Homotopic.Quotient.mk p₁).map proj =
        (Path.Homotopic.Quotient.mk p₂).map proj := by
      simpa [← Path.Homotopic.Quotient.mk_map] using hq_eq
    exact congrArg (UniversalCover.mk z₁) (hcov.injective_path_homotopic_map x z₁ hq')
  · rintro ⟨y, q⟩
    induction q using Path.Homotopic.Quotient.ind with | mk p
    let γ : C(unitInterval, Cover) := hcov.liftPath p.toContinuousMap x p.source
    have hγ_proj : proj ∘ γ = p := hcov.liftPath_lifts p.toContinuousMap x p.source
    have hγ_0 : γ 0 = x := hcov.liftPath_zero p.toContinuousMap x p.source
    let p' : Path x (γ 1) := ⟨γ, hγ_0, rfl⟩
    have hpy : proj (γ 1) = y := by
      have := congrFun hγ_proj 1
      simpa [p.target] using this
    refine ⟨UniversalCover.mk (γ 1) (Path.Homotopic.Quotient.mk p'), ?_⟩
    simp only [UniversalCover.map_mk, Path.Homotopic.Quotient.cast_rfl_rfl,
      ← Path.Homotopic.Quotient.mk_map]
    refine UniversalCover.ext hpy ?_
    have hcast : Path.Homotopic.Quotient.mk (p'.map proj.continuous) =
        (Path.Homotopic.Quotient.mk p).cast rfl hpy := by
      rw [← Path.Homotopic.Quotient.mk_cast]
      exact congrArg Path.Homotopic.Quotient.mk (by ext t; exact congrFun hγ_proj t)
    simpa only [hcast] using Path.Homotopic.Quotient.cast_heq rfl hpy

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- The orientation-cover projection induces a homeomorphism between universal covers. -/
def universalCoverEquiv (h : SmoothMetric B M) (x : Cover) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
    UniversalCover x ≃ₜ UniversalCover ((orientationCover h).1 x) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  let proj : C(Cover, M) := (orientationCover h).1
  let o : M := proj x
  have hcov : IsCoveringMap (proj : Cover → M) := OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M
  let f : C(UniversalCover x, UniversalCover o) := UniversalCover.map proj rfl
  have hbij : Bijective f := universalCoverMap_bijective h x
  have hopen : IsOpenMap f := by
    intro U hU
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨u, huU, rfl⟩
    obtain ⟨V, hVo, huV, _⟩ :=
      (UniversalCover.isCoveringMap x).isLocalHomeomorph.isLocallyInjective u
    obtain ⟨W, hWo, hfuW, hWinj⟩ :=
      (UniversalCover.isCoveringMap o).isLocalHomeomorph.isLocallyInjective (f u)
    let A := U ∩ V ∩ f ⁻¹' W
    have hAo : IsOpen A := (hU.inter hVo).inter (hWo.preimage f.continuous)
    have huA : u ∈ A := ⟨⟨huU, huV⟩, hfuW⟩
    have hA_proj_open : IsOpen (proj '' (UniversalCover.proj '' A)) :=
      hcov.isLocalHomeomorph.isOpenMap _ ((UniversalCover.isCoveringMap x).isOpenMap _ hAo)
    have hfA_eq : f '' A = W ∩ UniversalCover.proj ⁻¹' (proj '' (UniversalCover.proj '' A)) := by
      ext v
      constructor
      · rintro ⟨a, haA, rfl⟩
        exact ⟨haA.2, ⟨a.proj, ⟨a, haA, rfl⟩, (UniversalCover.proj_map proj rfl a).symm⟩⟩
      · rintro ⟨hvW, ⟨z, ⟨a, haA, rfl⟩, hza⟩⟩
        have hproj_eq : v.proj = (f a).proj :=
          hza.symm.trans (UniversalCover.proj_map proj rfl a).symm
        have hva : v = f a := hWinj hvW haA.2 hproj_eq
        exact hva ▸ ⟨a, haA, rfl⟩
    refine ⟨f '' A, image_mono (inter_subset_left.trans inter_subset_left), ?_, ⟨u, huA, rfl⟩⟩
    rw [hfA_eq]
    exact hWo.inter (hA_proj_open.preimage (UniversalCover.continuous_proj o))
  let eqv := Equiv.ofBijective f hbij
  exact
    { toEquiv := eqv
      continuous_toFun := f.continuous
      continuous_invFun := continuous_def.mpr fun U hU ↦ by
        have hpre : eqv.symm ⁻¹' U = f '' U := by
          ext v
          constructor
          · intro hv; exact ⟨eqv.symm v, hv, eqv.apply_symm_apply v⟩
          · rintro ⟨u, hu, rfl⟩; simpa [eqv] using hu
        change IsOpen (eqv.symm ⁻¹' U)
        rw [hpre]
        exact hopen U hU }

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- `universalCoverEquiv` intertwines the deck action via `FundamentalGroup.map projection x`. -/
theorem universalCoverEquiv_smul (h : SmoothMetric B M) (x : Cover)
    (γ : FundamentalGroup Cover x) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
    ∀ u : UniversalCover x,
      universalCoverEquiv h x (γ • u) =
        FundamentalGroup.map (orientationCover h).1 x γ • universalCoverEquiv h x u := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  intro u
  change UniversalCover.map (orientationCover h).1 rfl (γ • u) =
    FundamentalGroup.map (orientationCover h).1 x γ •
      UniversalCover.map (orientationCover h).1 rfl u
  rw [UniversalCover.map_smul, FundamentalGroup.mapOfEq_rfl]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- `FundamentalGroup.map projection x` is injective. -/
theorem fundamentalGroup_map_injective (h : SmoothMetric B M) (x : Cover) :
    Injective (FundamentalGroup.map (orientationCover h).1 x) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  intro γ₁ γ₂ heq
  apply FaithfulSMul.eq_of_smul_eq_smul (α := UniversalCover x)
  intro u
  apply (universalCoverEquiv h x).injective
  rw [universalCoverEquiv_smul, universalCoverEquiv_smul, heq]

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
/-- The fundamental group of the orientation double cover is countable. -/
theorem countable_fundamentalGroup_cover (x : Cover) :
    Countable (FundamentalGroup Cover x) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  let _ : SecondCountableTopology Cover := secondCountable_cover
  exact TauCeti.countable_fundamentalGroup x

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- The intermediate covering projection `UniversalCover o → Cover` obtained by transporting
`UniversalCover.proj : UniversalCover x → Cover` along `universalCoverEquiv`. -/
def coverProj (h : SmoothMetric B M) (x : Cover) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    UniversalCover ((orientationCover h).1 x) → Cover :=
  letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  UniversalCover.proj ∘ (universalCoverEquiv h x).symm

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- `coverProj` factors the universal projection through the orientation double cover. -/
theorem projection_comp_coverProj (h : SmoothMetric B M) (x : Cover) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ u : UniversalCover ((orientationCover h).1 x),
      (orientationCover h).1 (coverProj h x u) = u.proj := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  intro u
  have h1 : ((universalCoverEquiv h x) ((universalCoverEquiv h x).symm u)).proj = u.proj :=
    congrArg UniversalCover.proj ((universalCoverEquiv h x).apply_symm_apply u)
  have h2 : ((universalCoverEquiv h x) ((universalCoverEquiv h x).symm u)).proj =
      (orientationCover h).1 (coverProj h x u) :=
    UniversalCover.proj_map (orientationCover h).1 rfl ((universalCoverEquiv h x).symm u)
  exact h2.symm.trans h1

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- `coverProj` is invariant under the upstairs fundamental group action via `j`. -/
theorem coverProj_smul (h : SmoothMetric B M) (x : Cover) (γ : FundamentalGroup Cover x) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ u : UniversalCover ((orientationCover h).1 x),
      coverProj h x (FundamentalGroup.map (orientationCover h).1 x γ • u) = coverProj h x u := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  intro u
  have hsymm : (universalCoverEquiv h x).symm
      (FundamentalGroup.map (orientationCover h).1 x γ • u) =
      γ • (universalCoverEquiv h x).symm u := by
    apply (universalCoverEquiv h x).injective
    rw [Homeomorph.apply_symm_apply, universalCoverEquiv_smul, Homeomorph.apply_symm_apply]
  change ((universalCoverEquiv h x).symm _).proj = _
  rw [hsymm, UniversalCover.proj_smul]
  rfl

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- Two points of `UniversalCover o` have the same `coverProj` iff they lie in the same
upstairs fundamental-group orbit. -/
theorem coverProj_eq_iff (h : SmoothMetric B M) (x : Cover) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ u₁ u₂ : UniversalCover ((orientationCover h).1 x),
      coverProj h x u₁ = coverProj h x u₂ ↔
        ∃ γ : FundamentalGroup Cover x,
          FundamentalGroup.map (orientationCover h).1 x γ • u₂ = u₁ := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  intro u₁ u₂
  change ((universalCoverEquiv h x).symm u₁).proj = ((universalCoverEquiv h x).symm u₂).proj ↔ _
  rw [UniversalCover.proj_eq_iff_mem_orbit]
  constructor
  · rintro ⟨γ, hγ⟩
    refine ⟨γ, ?_⟩
    have h1 := congrArg (universalCoverEquiv h x) hγ
    rw [universalCoverEquiv_smul, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at h1
    exact h1
  · rintro ⟨γ, rfl⟩
    refine ⟨γ, ?_⟩
    apply (universalCoverEquiv h x).injective
    rw [universalCoverEquiv_smul, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- `coverProj` is a local homeomorphism. -/
theorem isLocalHomeomorph_coverProj (h : SmoothMetric B M) (x : Cover) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    IsLocalHomeomorph (coverProj h x) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  exact (UniversalCover.isCoveringMap x).isLocalHomeomorph.comp
    (universalCoverEquiv h x).symm.isLocalHomeomorph

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- `coverProj` is surjective whenever `Cover` is connected. -/
theorem surjective_coverProj (h : SmoothMetric B M) (x : Cover) [ConnectedSpace Cover] :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    Surjective (coverProj h x) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace Cover
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace Cover
  exact (UniversalCover.proj_surjective_of_preconnectedSpace x).comp
    (universalCoverEquiv h x).symm.surjective

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
/-- `coverProj` is smooth (`C^∞`) with everywhere invertible differential. -/
theorem contMDiff_and_invertible_coverProj (h : SmoothMetric B M) (x : Cover) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) ∞ (coverProj h x) ∧
      ∀ u : UniversalCover ((orientationCover h).1 x),
        (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (coverProj h x) u).IsInvertible := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have hcomp : (VectorBundleOrientationCover.proj : Cover → M) ∘ coverProj h x =
      UniversalCover.proj := funext (projection_comp_coverProj h x)
  have hsm : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) ∞ (coverProj h x) := by
    apply (OrientationCover.isCoveringMap_proj 𝓘(ℝ, B)
      M).isLocalHomeomorph.contMDiff_chartedSpaceComap_iff.mpr
    refine ⟨(isLocalHomeomorph_coverProj h x).continuous, ?_⟩
    rw [hcomp]
    exact UniversalCover.contMDiff_proj _
  refine ⟨hsm, fun u ↦ ?_⟩
  have hchain : (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (VectorBundleOrientationCover.proj : Cover → M)
      (coverProj h x u)).comp (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (coverProj h x) u) =
      mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B)
        ((VectorBundleOrientationCover.proj : Cover → M) ∘ coverProj h x) u :=
    (mfderiv_comp u (OrientationCover.contMDiff_proj (n := ∞).mdifferentiable (by simp) _)
      (hsm.mdifferentiable (by simp) u)).symm
  have hinv_comp : (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B)
      ((VectorBundleOrientationCover.proj : Cover → M) ∘ coverProj h x) u).IsInvertible := by
    rw [hcomp]
    exact UniversalCover.isInvertible_mfderiv_proj (I := 𝓘(ℝ, B)) u
  obtain ⟨A, hA⟩ := (OrientationCover.isLocalDiffeomorph_proj (I := 𝓘(ℝ, B)) (M := M) (n := ∞)
    ).isInvertible_mfderiv (by simp) (coverProj h x u)
  obtain ⟨C, hC⟩ := hinv_comp
  refine ⟨C.trans A.symm, ?_⟩
  ext v
  apply A.injective
  have hv := congrArg (fun (T : TangentSpace 𝓘(ℝ, B) u →L[ℝ]
      TangentSpace 𝓘(ℝ, B) ((coverProj h x u).proj)) ↦ T v) hchain
  simp only [ContinuousLinearMap.comp_apply] at hv
  rw [← hA, ← hC] at hv
  simpa using hv.symm

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [ConnectedSpace M] in
private lemma conjugate_preserves_halfSpaceOrient
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    {o : M} (oU : TauCeti.Manifold.Orientation 𝓘(ℝ, B) (UniversalCover o) (Fin 2))
    (Φ : UniversalCover o ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, HalfModel)⟯ UpperHalfSpace ℝ)
    (Dg : UniversalCover o ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ UniversalCover o)
    (hDg_pres : ∀ u : UniversalCover o, IsOrientationPreservingAt oU oU Dg u) :
    ∀ p : UpperHalfSpace ℝ,
      IsOrientationPreservingAt halfSpaceOrient halfSpaceOrient ((Φ.symm.trans Dg).trans Φ) p := by
  intro p
  rcases Φ.forall_isOrientationPreservingAt_or_forall_isOrientationReversingAt
      (by simp) oU halfSpaceOrient with hΦ | hΦ
  · have h1 := (hΦ (Φ.symm p)).diffeomorph_symm (by simp)
    have h2 := (hDg_pres (Φ.symm p)).comp h1
    have h3 := (hΦ ((Dg ∘ Φ.symm) p)).comp h2
    simpa [Function.comp_def] using h3
  · have hΦ' : ∀ u, IsOrientationPreservingAt oU (-halfSpaceOrient) Φ u := fun u ↦
      (isOrientationPreservingAt_neg_right oU halfSpaceOrient Φ u).mpr (hΦ u)
    have h1 := (hΦ' (Φ.symm p)).diffeomorph_symm (by simp)
    have h2 := (hDg_pres (Φ.symm p)).comp h1
    have h3 := (hΦ' ((Dg ∘ Φ.symm) p)).comp h2
    have h4 : IsOrientationPreservingAt (-halfSpaceOrient) (-halfSpaceOrient)
        ((Φ.symm.trans Dg).trans Φ) p := by
      simpa [Function.comp_def] using h3
    rw [isOrientationPreservingAt_neg_left, ← isOrientationPreservingAt_neg_right, neg_neg] at h4
    exact h4

omit [CompactSpace M] [SecondCountableTopology M] [ConnectedSpace M] in
/-- Every upstairs deck transformation `j γ • ·` transported along `cayleyHomeo ∘ e` is a smooth
diffeomorphism of `UpperHalfSpace ℝ` preserving `halfSpaceOrient`. -/
theorem halfSpaceDeck_preserves_orientation (h : SmoothMetric B M) (x : Cover)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover ((orientationCover h).1 x) ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle
          (fun u : UniversalCover ((orientationCover h).1 x) ↦ TangentSpace 𝓘(ℝ, B) u) :=
        ⟨(h.universalCover ((orientationCover h).1 x)).toRiemannianMetric⟩
      ∀ u v : UniversalCover ((orientationCover h).1 x),
        Manifold.riemannianEDist 𝓘(ℝ, B) u v =
          ENNReal.ofReal (2 * Real.arsinh (‖(e u).val - (e v).val‖ /
            Real.sqrt ((1 - ‖(e u).val‖ ^ 2) * (1 - ‖(e v).val‖ ^ 2)))))
    (γ : FundamentalGroup Cover x) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let F : UpperHalfSpace ℝ → UpperHalfSpace ℝ :=
      fun p ↦ cayleyHomeo (e (FundamentalGroup.map (orientationCover h).1 x γ •
        e.symm (cayleyHomeo.symm p)))
    MDifferentiable 𝓘(ℝ, HalfModel) 𝓘(ℝ, HalfModel) F ∧
      ∀ p : UpperHalfSpace ℝ, IsOrientationPreservingAt halfSpaceOrient halfSpaceOrient F p := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let o : M := (orientationCover h).1 x
  let _ : RiemannianBundle (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B
      (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
    ⟨(h.universalCover o).inner, (h.universalCover o).contMDiff, fun _ _ _ ↦ rfl⟩
  have _ : LocallyCompactSpace (UniversalCover o) :=
    Manifold.locallyCompact_of_finiteDimensional 𝓘(ℝ, B)
  have _ : IsContinuousRiemannianBundle B (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
      (F := B) (V := fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u)
  let _ : MetricSpace (UniversalCover o) :=
    MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) (UniversalCover o)
  let iso : UniversalCover o ≃ᵢ UpperHalfSpace ℝ :=
    { toEquiv := (e.trans cayleyHomeo).toEquiv
      isometry_toFun := fun u v ↦ by
        change edist (cayleyHomeo (e u)) (cayleyHomeo (e v)) = edist u v
        rw [edist_dist, dist_cayleyHomeo, IsRiemannianManifold.out (I := 𝓘(ℝ, B)), hdist u v] }
  let Φ : UniversalCover o ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, HalfModel)⟯ UpperHalfSpace ℝ :=
    (iso.toRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, HalfModel)).toDiffeomorph
  have hdim : finrank ℝ B = 2 := Fact.out
  let oCover : TauCeti.Manifold.Orientation 𝓘(ℝ, B) Cover (Fin 2) := by
    rw [← hdim]
    exact OrientationCover.canonicalOrientation
  obtain ⟨hq_sm, hq_inv⟩ := contMDiff_and_invertible_coverProj h x
  let oU : TauCeti.Manifold.Orientation 𝓘(ℝ, B) (UniversalCover o) (Fin 2) :=
    oCover.pullback (hq_sm.of_le (by simp)) hq_inv (by rw [Fintype.card_fin, hdim])
  let g := FundamentalGroup.map (orientationCover h).1 x γ
  have hsmul_sm : ∀ a : FundamentalGroup M o,
      ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) ∞ (fun u : UniversalCover o ↦ a • u) := fun a ↦ by
    rw [UniversalCover.contMDiff_iff]
    refine ⟨continuous_const_smul a, ?_⟩
    have hcomp : (UniversalCover.proj : UniversalCover o → M) ∘ (fun u ↦ a • u) =
        UniversalCover.proj := funext fun u ↦ UniversalCover.proj_smul a u
    rw [hcomp]
    exact UniversalCover.contMDiff_proj o
  let Dg : UniversalCover o ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ UniversalCover o :=
    { toFun := fun u ↦ g • u
      invFun := fun u ↦ g⁻¹ • u
      left_inv := fun u ↦ by simp
      right_inv := fun u ↦ by simp
      contMDiff_toFun := hsmul_sm g
      contMDiff_invFun := hsmul_sm g⁻¹ }
  have hDg_pres : ∀ u : UniversalCover o, IsOrientationPreservingAt oU oU Dg u := by
    have hpull : oU.pullback (Dg.contMDiff.of_le (by simp))
        (fun u ↦ Dg.isInvertible_mfderiv (by simp)) (by rw [Fintype.card_fin, hdim]) = oU := by
      dsimp only [oU]
      rw [Orientation.pullback_comp]
      have hcomp : coverProj h x ∘ Dg = coverProj h x := funext (coverProj_smul h x γ)
      symm
      rw [Orientation.eq_pullback_iff]
      intro u
      rw [hcomp]
      exact Orientation.isOrientationPreservingAt_pullback oCover (hq_sm.of_le (by simp))
        hq_inv (by rw [Fintype.card_fin, hdim]) u
    intro u
    simpa [hpull] using Orientation.isOrientationPreservingAt_pullback oU
      (Dg.contMDiff.of_le (by simp)) (fun u ↦ Dg.isInvertible_mfderiv (by simp))
      (by rw [Fintype.card_fin, hdim]) u
  let H : UpperHalfSpace ℝ ≃ₘ^∞⟮𝓘(ℝ, HalfModel), 𝓘(ℝ, HalfModel)⟯ UpperHalfSpace ℝ :=
    (Φ.symm.trans Dg).trans Φ
  have hH_eq : (H : UpperHalfSpace ℝ → UpperHalfSpace ℝ) =
      fun p ↦ cayleyHomeo (e (g • e.symm (cayleyHomeo.symm p))) := by
    funext p
    have hΦ_apply : ∀ u, Φ u = cayleyHomeo (e u) := fun u ↦
      iso.toRiemannianIsometry_apply (I := 𝓘(ℝ, B)) (J := 𝓘(ℝ, HalfModel)) u
    have hΦ_symm : Φ.symm p = e.symm (cayleyHomeo.symm p) := by
      apply EquivLike.injective Φ
      rw [Φ.apply_symm_apply, hΦ_apply, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
    change Φ (g • Φ.symm p) = _
    rw [hΦ_apply, hΦ_symm]
  rw [← hH_eq]
  exact ⟨H.contMDiff.mdifferentiable (by simp),
    conjugate_preserves_halfSpaceOrient oU Φ Dg hDg_pres⟩

omit [CompactSpace M] [SecondCountableTopology M] [ConnectedSpace M] in
/-- For an oriented surface `M`, every deck transformation `g • ·` transported along
`cayleyHomeo ∘ e` is a smooth diffeomorphism of `UpperHalfSpace ℝ` preserving `halfSpaceOrient`. -/
theorem halfSpaceDeck_preserves_orientation_of_orientation (h : SmoothMetric B M) (o : M)
    (oM : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ u v : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) u v =
          ENNReal.ofReal (2 * Real.arsinh (‖(e u).val - (e v).val‖ /
            Real.sqrt ((1 - ‖(e u).val‖ ^ 2) * (1 - ‖(e v).val‖ ^ 2)))))
    (g : FundamentalGroup M o) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let F : UpperHalfSpace ℝ → UpperHalfSpace ℝ :=
      fun p ↦ cayleyHomeo (e (g • e.symm (cayleyHomeo.symm p)))
    MDifferentiable 𝓘(ℝ, HalfModel) 𝓘(ℝ, HalfModel) F ∧
      ∀ p : UpperHalfSpace ℝ, IsOrientationPreservingAt halfSpaceOrient halfSpaceOrient F p := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B
      (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
    ⟨(h.universalCover o).inner, (h.universalCover o).contMDiff, fun _ _ _ ↦ rfl⟩
  have _ : LocallyCompactSpace (UniversalCover o) :=
    Manifold.locallyCompact_of_finiteDimensional 𝓘(ℝ, B)
  have _ : IsContinuousRiemannianBundle B (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
      (F := B) (V := fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u)
  let _ : MetricSpace (UniversalCover o) :=
    MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) (UniversalCover o)
  let iso : UniversalCover o ≃ᵢ UpperHalfSpace ℝ :=
    { toEquiv := (e.trans cayleyHomeo).toEquiv
      isometry_toFun := fun u v ↦ by
        change edist (cayleyHomeo (e u)) (cayleyHomeo (e v)) = edist u v
        rw [edist_dist, dist_cayleyHomeo, IsRiemannianManifold.out (I := 𝓘(ℝ, B)), hdist u v] }
  let Φ : UniversalCover o ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, HalfModel)⟯ UpperHalfSpace ℝ :=
    (iso.toRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, HalfModel)).toDiffeomorph
  have hdim : finrank ℝ B = 2 := Fact.out
  have hp_sm : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) ∞ (UniversalCover.proj : UniversalCover o → M) :=
    UniversalCover.contMDiff_proj o
  have hp_inv : ∀ u : UniversalCover o,
      (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (UniversalCover.proj : UniversalCover o → M) u).IsInvertible :=
    fun u ↦ UniversalCover.isInvertible_mfderiv_proj (I := 𝓘(ℝ, B)) u
  let oU : TauCeti.Manifold.Orientation 𝓘(ℝ, B) (UniversalCover o) (Fin 2) :=
    oM.pullback (hp_sm.of_le (by simp)) hp_inv (by rw [Fintype.card_fin, hdim])
  have hsmul_sm : ∀ a : FundamentalGroup M o,
      ContMDiff 𝓘(ℝ, B) 𝓘(ℝ, B) ∞ (fun u : UniversalCover o ↦ a • u) := fun a ↦ by
    rw [UniversalCover.contMDiff_iff]
    refine ⟨continuous_const_smul a, ?_⟩
    have hcomp : (UniversalCover.proj : UniversalCover o → M) ∘ (fun u ↦ a • u) =
        UniversalCover.proj := funext fun u ↦ UniversalCover.proj_smul a u
    rw [hcomp]
    exact hp_sm
  let Dg : UniversalCover o ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ UniversalCover o :=
    { toFun := fun u ↦ g • u
      invFun := fun u ↦ g⁻¹ • u
      left_inv := fun u ↦ by simp
      right_inv := fun u ↦ by simp
      contMDiff_toFun := hsmul_sm g
      contMDiff_invFun := hsmul_sm g⁻¹ }
  have hDg_pres : ∀ u : UniversalCover o, IsOrientationPreservingAt oU oU Dg u := by
    have hpull : oU.pullback (Dg.contMDiff.of_le (by simp))
        (fun u ↦ Dg.isInvertible_mfderiv (by simp)) (by rw [Fintype.card_fin, hdim]) = oU := by
      dsimp only [oU]
      rw [Orientation.pullback_comp]
    intro u
    simpa [hpull] using Orientation.isOrientationPreservingAt_pullback oU
      (Dg.contMDiff.of_le (by simp)) (fun u ↦ Dg.isInvertible_mfderiv (by simp))
      (by rw [Fintype.card_fin, hdim]) u
  let H : UpperHalfSpace ℝ ≃ₘ^∞⟮𝓘(ℝ, HalfModel), 𝓘(ℝ, HalfModel)⟯ UpperHalfSpace ℝ :=
    (Φ.symm.trans Dg).trans Φ
  have hH_eq : (H : UpperHalfSpace ℝ → UpperHalfSpace ℝ) =
      fun p ↦ cayleyHomeo (e (g • e.symm (cayleyHomeo.symm p))) := by
    funext p
    have hΦ_apply : ∀ u, Φ u = cayleyHomeo (e u) := fun u ↦
      iso.toRiemannianIsometry_apply (I := 𝓘(ℝ, B)) (J := 𝓘(ℝ, HalfModel)) u
    have hΦ_symm : Φ.symm p = e.symm (cayleyHomeo.symm p) := by
      apply EquivLike.injective Φ
      rw [Φ.apply_symm_apply, hΦ_apply, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
    change Φ (g • Φ.symm p) = _
    rw [hΦ_apply, hΦ_symm]
  rw [← hH_eq]
  exact ⟨H.contMDiff.mdifferentiable (by simp),
    conjugate_preserves_halfSpaceOrient oU Φ Dg hDg_pres⟩

end CoverTopology

end GrassmannianYangyang.Library.KleinCover
