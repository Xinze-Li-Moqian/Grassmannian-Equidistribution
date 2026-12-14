-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Frame.lean (last changed d40ad8a472, sha256 f9e98b525346b90d3cdb5c3162effc0f91a38b2e89227d14c64c92dc4d89f4a2).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Normed.Module.ProductCoordinates
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Rotation

/-!
# The canonical frame in local surface coordinates

Write a,b for an oriented orthonormal frame and p = ω(a), q = ω(b)
for the connection coefficients, with ω(w) = ⟪∇_w a,b⟫. The hypotheses
on the base are zero torsion and dω(a,b) = −K. The three brackets in
the angular chart are conclusions.
-/

@[expose] public section

noncomputable section

open VectorField

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The horizontal lift of a with vertical velocity −p. -/
def liftField (e : (B × ℝ) ≃L[ℝ] E) (a : B → B) (p : B → ℝ) (z : E) : E :=
  e (a (baseCoord e z), -p (baseCoord e z))

variable (e : (B × ℝ) ≃L[ℝ] E) {a b : B → B} {p q : B → ℝ} {z : E}

theorem hasFDerivAt_liftField (ha : DifferentiableAt ℝ a (baseCoord e z))
    (hp : DifferentiableAt ℝ p (baseCoord e z)) :
    HasFDerivAt (liftField e a p)
      (e.toContinuousLinearMap.comp (((fderiv ℝ a (baseCoord e z)).prod
        (-fderiv ℝ p (baseCoord e z))).comp (baseCoord e))) z :=
  e.hasFDerivAt.comp z ((ha.hasFDerivAt.prodMk hp.hasFDerivAt.neg).comp z
    (baseCoord e).hasFDerivAt)

theorem fderiv_liftField (ha : DifferentiableAt ℝ a (baseCoord e z))
    (hp : DifferentiableAt ℝ p (baseCoord e z)) (v : E) :
    fderiv ℝ (liftField e a p) z v =
      e (fderiv ℝ a (baseCoord e z) (baseCoord e v),
        -fderiv ℝ p (baseCoord e z) (baseCoord e v)) := by
  rw [(hasFDerivAt_liftField e ha hp).fderiv]
  rfl

/-- The pointwise base data, written without coordinates on the angle fiber. -/
structure SurfaceFrameAt (x : B) (K : ℝ) (a b : B → B) (p q : B → ℝ) : Prop where
  da : DifferentiableAt ℝ a x
  db : DifferentiableAt ℝ b x
  dp : DifferentiableAt ℝ p x
  dq : DifferentiableAt ℝ q x
  span : ∀ w : B, ∃ r s : ℝ, w = r • a x + s • b x
  torsion : lieBracket ℝ a b x = (-p x) • a x + (-q x) • b x
  curvature : fderiv ℝ q x (a x) - fderiv ℝ p x (b x) + p x ^ 2 + q x ^ 2 = -K

/-- The velocity and its positive quarter turn, lifted horizontally. -/
def geodesicField (e : (B × ℝ) ≃L[ℝ] E) (a b : B → B) (p q : B → ℝ) :=
  rotateFrame (angleCoord e) (liftField e a p) (liftField e b q)

def normalField (e : (B × ℝ) ≃L[ℝ] E) (a b : B → B) (p q : B → ℝ) :=
  rotateNormal (angleCoord e) (liftField e a p) (liftField e b q)

namespace SurfaceFrameAt

variable {K : ℝ} (h : SurfaceFrameAt (baseCoord e z) K a b p q)

include h

theorem frame_span : Submodule.span ℝ ({geodesicField e a b p q z,
    normalField e a b p q z, e (0, 1)} : Set E) = ⊤ := by
  let W := Submodule.span ℝ ({geodesicField e a b p q z,
    normalField e a b p q z, e (0, 1)} : Set E)
  have hx : geodesicField e a b p q z ∈ W := Submodule.subset_span (by simp)
  have hh : normalField e a b p q z ∈ W := Submodule.subset_span (by simp)
  have hv : e (0, 1) ∈ W := Submodule.subset_span (by simp)
  obtain ⟨h₁, h₂⟩ := mem_of_rotateFrame_rotateNormal (angleCoord e) hx hh
  apply Submodule.eq_top_iff'.mpr
  intro v
  obtain ⟨⟨w, t⟩, rfl⟩ := e.surjective v
  obtain ⟨r, s, hw⟩ := h.span w
  let x := baseCoord e z
  have he : e (w, t) = r • liftField e a p z + s • liftField e b q z +
      (t + r * p x + s * q x) • e (0, 1) := by
    unfold liftField
    rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
    apply congrArg e
    ext
    · simpa using hw
    · simp [x]
      ring
  rw [he]
  exact W.add_mem (W.add_mem (W.smul_mem r h₁) (W.smul_mem s h₂)) (W.smul_mem _ hv)

theorem normal_differentiableAt : DifferentiableAt ℝ (normalField e a b p q) z :=
  differentiableAt_rotateNormal (angleCoord e)
    (hasFDerivAt_liftField e h.da h.dp).differentiableAt
    (hasFDerivAt_liftField e h.db h.dq).differentiableAt

theorem bracket_VX : lieBracket ℝ (fun _ ↦ e (0, 1)) (geodesicField e a b p q) z =
    normalField e a b p q z := by
  rw [lieBracket, geodesicField, fderiv_rotateFrame (angleCoord e)
    (hasFDerivAt_liftField e h.da h.dp).differentiableAt
    (hasFDerivAt_liftField e h.db h.dq).differentiableAt,
    fderiv_liftField e h.da h.dp, fderiv_liftField e h.db h.dq]
  simp [normalField, show e (0, 0) = 0 from map_zero e]

theorem bracket_HV : lieBracket ℝ (normalField e a b p q) (fun _ ↦ e (0, 1)) z =
    geodesicField e a b p q z := by
  rw [lieBracket, normalField, fderiv_rotateNormal (angleCoord e)
    (hasFDerivAt_liftField e h.da h.dp).differentiableAt
    (hasFDerivAt_liftField e h.db h.dq).differentiableAt,
    fderiv_liftField e h.da h.dp, fderiv_liftField e h.db h.dq]
  simp [geodesicField, show e (0, 0) = 0 from map_zero e]

theorem bracket_XH : lieBracket ℝ (geodesicField e a b p q) (normalField e a b p q) z =
    K • e (0, 1) := by
  rw [geodesicField, normalField, lieBracket_rotateFrame_rotateNormal (angleCoord e)
    (hasFDerivAt_liftField e h.da h.dp).differentiableAt
    (hasFDerivAt_liftField e h.db h.dq).differentiableAt, lieBracket,
    fderiv_liftField e h.da h.dp, fderiv_liftField e h.db h.dq]
  simp only [liftField, baseCoord_apply, angleCoord_apply]
  rw [← map_smul, ← map_smul, ← map_smul, ← map_sub, ← map_sub, ← map_sub]
  apply congrArg e
  ext
  · let x := baseCoord e z
    change lieBracket ℝ a b x - (-p x) • a x - (-q x) • b x = K • (0 : B)
    rw [h.torsion, add_sub_cancel_left, sub_self, smul_zero]
  · simp
    linarith [h.curvature]

end SurfaceFrameAt

end GrassmannianEquidistribution.Microlocal
