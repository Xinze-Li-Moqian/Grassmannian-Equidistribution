module

public import TauCeti.Geometry.Manifold.MFDeriv.Curve
public import Mathlib.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.VectorField.Regularity

/-!
# Reading velocities and Lie brackets in one manifold chart

Only the curve in the chart needs a derivative. Eventual membership in
the source lets us prove differentiability on the manifold as well.
-/

@[expose] public section

open Filter VectorField TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {N : Type*} [TopologicalSpace N] [ChartedSpace E N]
  {c : OpenPartialHomeomorph N E} {x : N}

local notation "I" => 𝓘(ℝ, E)

theorem chart_velocity [IsManifold 𝓘(ℝ, E) 1 N] (hc : c ∈ atlas E N)
    {γ : ℝ → N} {t : ℝ} {v : E} (h₀ : γ t = x) (hm : ∀ᶠ s in 𝓝 t, γ s ∈ c.source)
    (hv : HasDerivAt (c ∘ γ) v t) :
    mfderiv I I c x (tangentSpaceCast I (γ t) x (curveVelocity I γ t)) = v := by
  subst x
  have hx := hm.self_of_nhds
  have hγ : MDifferentiableAt 𝓘(ℝ) I γ t := by
    have hi : MDifferentiableAt I I c.symm (c (γ t)) :=
      mdifferentiableAt_atlas_symm hc (c.map_source hx)
    exact (hi.comp t hv.differentiableAt.mdifferentiableAt).congr_of_eventuallyEq
      (hm.mono fun _ hu ↦ (c.left_inv hu).symm)
  change mfderiv I I c (γ t) (curveVelocity I γ t) = v
  rw [← curveVelocity_map (mdifferentiableAt_atlas hc hx) hγ,
    curveVelocity_eq_deriv, hv.deriv]

variable [IsManifold 𝓘(ℝ, E) ω N]
  {V W : Π x : N, TangentSpace 𝓘(ℝ, E) x} {A B : E → E}

theorem chart_pullback_eq (hc : c ∈ atlas E N) (hx : x ∈ c.source)
    (h : ∀ y ∈ c.source, mfderiv I I c y (V y) = A (c y)) :
    mpullback I I c A =ᶠ[𝓝 x] V := by
  filter_upwards [c.open_source.mem_nhds hx] with y hy
  erw [mpullback_apply]
  exact (TauCeti.isInvertible_mfderiv_chart (IsManifold.subset_maximalAtlas hc) hy).inverse_apply_eq.mpr
    (h y hy).symm

/-- A coordinate formula for the intrinsic bracket. The regularity checks
are made on its two coordinate representatives. -/
theorem chart_bracket [CompleteSpace E] (hc : c ∈ atlas E N) (hx : x ∈ c.source)
    (hV : ∀ y ∈ c.source, mfderiv I I c y (V y) = A (c y))
    (hW : ∀ y ∈ c.source, mfderiv I I c y (W y) = B (c y))
    (hA : DifferentiableAt ℝ A (c x)) (hB : DifferentiableAt ℝ B (c x)) :
    mfderiv I I c x (mlieBracket I V W x) = lieBracket ℝ A B (c x) := by
  have hci : ContMDiffAt I I ω c x :=
    contMDiffAt_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hc) hx
  have h := mpullback_mlieBracket (f := c) (V := A) (W := B)
    (TauCeti.mdifferentiableAt_vectorSpace_iff_differentiableAt.mpr hA)
    (TauCeti.mdifferentiableAt_vectorSpace_iff_differentiableAt.mpr hB) hci le_top
  have he := (chart_pullback_eq hc hx hV).mlieBracket_vectorField_eq (chart_pullback_eq hc hx hW)
  have hi := TauCeti.isInvertible_mfderiv_chart (𝕜 := ℝ) (IsManifold.subset_maximalAtlas hc) hx
  have h' := h.trans he
  erw [mpullback_apply, mlieBracket_eq_lieBracket] at h'
  exact (hi.inverse_apply_eq.mp h').symm

end GrassmannianEquidistribution
