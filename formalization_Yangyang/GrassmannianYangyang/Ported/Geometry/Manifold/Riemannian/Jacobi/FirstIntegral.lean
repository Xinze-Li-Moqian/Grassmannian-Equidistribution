-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/FirstIntegral.lean (last changed 7f9e95840c, sha256 3dc023576e98e1a2d6c6b5cc500add8a8f009e4164d0995591008c1a6246d122).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Frame
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.Analysis.Complex.Basic

/-!
# First integrals and the scalar normal Jacobi equation

The derivative identity is local in time. In particular the chart and
the representative of the first integral can change along the orbit.
-/

@[expose] public section

open Filter Set VectorField
open scoped Topology ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {X Y : E → E} {z : ℝ → E} {f : E → ℂ} {t : ℝ}

theorem derivative_along_first_integral
    (hz : HasDerivAt z (X (z t)) t)
    (hf : ContDiffAt ℝ 2 f (z t))
    (hX : DifferentiableAt ℝ X (z t)) (hY : DifferentiableAt ℝ Y (z t))
    (he : ∀ᶠ w in 𝓝 (z t), fderiv ℝ f w (X w) = 0) :
    HasDerivAt (fun s ↦ (fderiv ℝ f (z s) (Y (z s))).im)
      (fderiv ℝ f (z t) (lieBracket ℝ X Y (z t))).im t := by
  have h0 : fderiv ℝ (fun w ↦ fderiv ℝ f w (X w)) (z t) = 0 :=
    (Filter.EventuallyEq.fderiv_eq (𝕜 := ℝ)
      (show (fun w ↦ fderiv ℝ f w (X w)) =ᶠ[𝓝 (z t)] (fun _ ↦ (0 : ℂ)) from he)).trans
      (fderiv_const_apply _)
  have hp := ((hf.fderiv_right (by norm_num : (1 : ℕ∞ω) + 1 ≤ 2)).differentiableAt
    one_ne_zero).clm_apply hY
  rw [fderiv_apply_lieBracket hf (by simp) hX hY, h0, show (0 : E →L[ℝ] ℂ) (Y (z t)) = 0 from rfl, sub_zero]
  exact Complex.imCLM.hasFDerivAt.comp_hasDerivAt t
    (hp.hasFDerivAt.comp_hasDerivAt t hz)

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {e : (B × ℝ) ≃L[ℝ] E} {a b : B → B} {p q : B → ℝ}
  {K j : ℝ → ℝ}

theorem SurfaceFrameAt.geodesic_differentiableAt {w : E} {k : ℝ}
    (h : SurfaceFrameAt (baseCoord e w) k a b p q) :
    DifferentiableAt ℝ (geodesicField e a b p q) w :=
  differentiableAt_rotateFrame (angleCoord e)
    (hasFDerivAt_liftField e h.da h.dp).differentiableAt
    (hasFDerivAt_liftField e h.db h.dq).differentiableAt

/-- On an orbit segment in an angular chart a smooth first integral f gives
the Jacobi solution −V Im f. -/
theorem jacobi_first_integral_local
    (he : ∀ᶠ s in 𝓝 t,
      SurfaceFrameAt (baseCoord e (z s)) (K s) a b p q ∧
      HasDerivAt z (geodesicField e a b p q (z s)) s ∧
      ContDiffAt ℝ 2 f (z s) ∧
      (∀ᶠ w in 𝓝 (z s), fderiv ℝ f w (geodesicField e a b p q w) = 0) ∧
      j s = -(fderiv ℝ f (z s) (e (0, 1))).im) :
    DifferentiableAt ℝ j t ∧ HasDerivAt (deriv j) (-K t * j t) t := by
  let H := normalField e a b p q
  have h₁ : ∀ᶠ s in 𝓝 t,
      HasDerivAt j (fderiv ℝ f (z s) (H (z s))).im s := by
    filter_upwards [eventually_eventually_nhds.mpr he] with s hs
    obtain ⟨hf, hz, hd, h0, _⟩ := hs.self_of_nhds
    have ha := derivative_along_first_integral hz hd hf.geodesic_differentiableAt
      (differentiableAt_const (e (0, 1))) h0
    rw [lieBracket_swap, hf.bracket_VX, map_neg, Complex.neg_im] at ha
    have hn := ha.neg
    rw [neg_neg] at hn
    exact hn.congr_of_eventuallyEq (hs.mono fun _ h ↦ h.2.2.2.2)
  obtain ⟨hf, hz, hd, h0, hj⟩ := he.self_of_nhds
  refine ⟨h₁.self_of_nhds.differentiableAt, ?_⟩
  have ha := derivative_along_first_integral hz hd hf.geodesic_differentiableAt
    hf.normal_differentiableAt h0
  rw [hf.bracket_XH, map_smul, Complex.smul_im, smul_eq_mul] at ha
  rw [hj, neg_mul_neg]
  exact ha.congr_of_eventuallyEq (h₁.mono fun _ h ↦ h.deriv)

theorem contDiff_jacobi_of_pointwise (hK : Continuous K)
    (hj : ∀ t, DifferentiableAt ℝ j t ∧ HasDerivAt (deriv j) (-K t * j t) t) :
    ContDiff ℝ 2 j ∧ ∀ t, deriv (deriv j) t = -K t * j t := by
  have d : Differentiable ℝ j := fun t ↦ (hj t).1
  have eq : deriv (deriv j) = fun t ↦ -K t * j t := funext fun t ↦ (hj t).2.deriv
  refine ⟨(contDiff_succ_iff_deriv (n := 1)).mpr ⟨d, by simp, contDiff_one_iff_deriv.mpr
    ⟨fun t ↦ (hj t).2.differentiableAt, ?_⟩⟩, congrFun eq⟩
  rw [eq]
  exact hK.neg.mul d.continuous

end GrassmannianEquidistribution.Microlocal
