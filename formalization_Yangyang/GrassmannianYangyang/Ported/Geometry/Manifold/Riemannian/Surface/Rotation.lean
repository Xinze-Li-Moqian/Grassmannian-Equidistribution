-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Rotation.lean (last changed d40ad8a47, sha256 8ffb33872a4fc59ed3f42fe3dbb8cd678a07f7d6a7b0a266f510986bdefdbce4).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.VectorField
public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# Rotating two horizontal lifts in an angular coordinate

The formula for the bracket separates the bracket of the lifts from
the derivatives of the rotation. This is where the connection terms
will cancel.
-/

@[expose] public section

noncomputable section

open VectorField Real

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def rotateFrame (θ : E →L[ℝ] ℝ) (A B : E → E) (z : E) : E :=
  cos (θ z) • A z + sin (θ z) • B z

def rotateNormal (θ : E →L[ℝ] ℝ) (A B : E → E) (z : E) : E :=
  -sin (θ z) • A z + cos (θ z) • B z

variable (θ : E →L[ℝ] ℝ) {A B : E → E} {z : E}

theorem differentiableAt_rotateFrame (ha : DifferentiableAt ℝ A z)
    (hb : DifferentiableAt ℝ B z) : DifferentiableAt ℝ (rotateFrame θ A B) z :=
  ((θ.hasFDerivAt.cos.smul ha.hasFDerivAt).add
    (θ.hasFDerivAt.sin.smul hb.hasFDerivAt)).differentiableAt

theorem differentiableAt_rotateNormal (ha : DifferentiableAt ℝ A z)
    (hb : DifferentiableAt ℝ B z) : DifferentiableAt ℝ (rotateNormal θ A B) z :=
  ((θ.hasFDerivAt.sin.neg.smul ha.hasFDerivAt).add
    (θ.hasFDerivAt.cos.smul hb.hasFDerivAt)).differentiableAt

theorem fderiv_rotateFrame (ha : DifferentiableAt ℝ A z)
    (hb : DifferentiableAt ℝ B z) (w : E) :
    fderiv ℝ (rotateFrame θ A B) z w =
      cos (θ z) • fderiv ℝ A z w + sin (θ z) • fderiv ℝ B z w +
        θ w • rotateNormal θ A B z := by
  have he := ((θ.hasFDerivAt.cos.smul ha.hasFDerivAt).add
    (θ.hasFDerivAt.sin.smul hb.hasFDerivAt)).fderiv
  unfold rotateFrame rotateNormal
  change fderiv ℝ ((fun z ↦ cos (θ z)) • A + (fun z ↦ sin (θ z)) • B) z w = _
  rw [he]
  simp
  module

theorem fderiv_rotateNormal (ha : DifferentiableAt ℝ A z)
    (hb : DifferentiableAt ℝ B z) (w : E) :
    fderiv ℝ (rotateNormal θ A B) z w =
      -sin (θ z) • fderiv ℝ A z w + cos (θ z) • fderiv ℝ B z w -
        θ w • rotateFrame θ A B z := by
  have he := ((θ.hasFDerivAt.sin.neg.smul ha.hasFDerivAt).add
    (θ.hasFDerivAt.cos.smul hb.hasFDerivAt)).fderiv
  unfold rotateFrame rotateNormal
  change fderiv ℝ ((-(fun z ↦ sin (θ z))) • A + (fun z ↦ cos (θ z)) • B) z w = _
  rw [he]
  simp
  module

theorem lieBracket_rotateFrame_rotateNormal (ha : DifferentiableAt ℝ A z)
    (hb : DifferentiableAt ℝ B z) :
    lieBracket ℝ (rotateFrame θ A B) (rotateNormal θ A B) z =
      lieBracket ℝ A B z - θ (A z) • A z - θ (B z) • B z := by
  rw [lieBracket, fderiv_rotateFrame θ ha hb, fderiv_rotateNormal θ ha hb]
  conv_rhs =>
    rw [← one_smul ℝ (lieBracket ℝ A B z - θ (A z) • A z - θ (B z) • B z),
      ← cos_sq_add_sin_sq (θ z)]
  simp only [rotateFrame, rotateNormal, lieBracket, map_add, map_smul, smul_eq_mul]
  module

theorem mem_of_rotateFrame_rotateNormal {W : Submodule ℝ E}
    (hx : rotateFrame θ A B z ∈ W) (hh : rotateNormal θ A B z ∈ W) :
    A z ∈ W ∧ B z ∈ W := by
  have h₁ : cos (θ z) • rotateFrame θ A B z - sin (θ z) • rotateNormal θ A B z = A z := by
    conv_rhs => rw [← one_smul ℝ (A z), ← cos_sq_add_sin_sq (θ z)]
    unfold rotateFrame rotateNormal
    module
  have h₂ : sin (θ z) • rotateFrame θ A B z + cos (θ z) • rotateNormal θ A B z = B z := by
    conv_rhs => rw [← one_smul ℝ (B z), ← cos_sq_add_sin_sq (θ z)]
    unfold rotateFrame rotateNormal
    module
  exact ⟨h₁ ▸ W.sub_mem (W.smul_mem _ hx) (W.smul_mem _ hh),
    h₂ ▸ W.add_mem (W.smul_mem _ hx) (W.smul_mem _ hh)⟩

end GrassmannianEquidistribution.Microlocal
