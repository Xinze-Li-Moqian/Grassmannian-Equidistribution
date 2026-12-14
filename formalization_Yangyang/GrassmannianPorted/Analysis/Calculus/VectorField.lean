-- Ported from formalization/GrassmannianEquidistribution/Analysis/Calculus/VectorField.lean (last changed 7f9e95840, sha256 b62f3a04f23af09052c8dc0ca5e5d5b2935df8b3fbe72d0024b439159a1fd629).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.VectorField
import TauCeti.Geometry.Manifold.VectorField.Related
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.VectorField.Regularity

/-!
# Related vector fields in linear coordinates

Specialize the manifold naturality theorem without requiring an
invertible derivative or giving a formula for an inverse map.
-/

@[expose] public section

open Filter VectorField
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

theorem fderiv_lieBracket_of_eventually_related {f : E → F} {V W : E → E} {V' W' : F → F}
    {x : E} (hf : ContDiffAt ℝ 2 f x)
    (hV : DifferentiableAt ℝ V x) (hW : DifferentiableAt ℝ W x)
    (hV' : DifferentiableAt ℝ V' (f x)) (hW' : DifferentiableAt ℝ W' (f x))
    (hv : ∀ᶠ y in 𝓝 x, fderiv ℝ f y (V y) = V' (f y))
    (hw : ∀ᶠ y in 𝓝 x, fderiv ℝ f y (W y) = W' (f y)) :
    fderiv ℝ f x (lieBracket ℝ V W x) = lieBracket ℝ V' W' (f x) := by
  have h := TauCeti.mfderiv_mlieBracket_of_eventually_related (f := f) (y := x)
    (V := V) (W := W) (V' := V') (W' := W') hf.contMDiffAt (by simp)
    (TauCeti.mdifferentiableAt_vectorSpace_iff_differentiableAt.mpr hV)
    (TauCeti.mdifferentiableAt_vectorSpace_iff_differentiableAt.mpr hW)
    (TauCeti.mdifferentiableAt_vectorSpace_iff_differentiableAt.mpr hV')
    (TauCeti.mdifferentiableAt_vectorSpace_iff_differentiableAt.mpr hW')
    (hv.mono fun y hy ↦ by rw [mfderiv_eq_fderiv]; exact hy)
    (hw.mono fun y hy ↦ by rw [mfderiv_eq_fderiv]; exact hy)
  erw [mfderiv_eq_fderiv, mlieBracket_eq_lieBracket, mlieBracket_eq_lieBracket] at h
  exact h

end GrassmannianEquidistribution
