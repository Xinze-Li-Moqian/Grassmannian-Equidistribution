-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Intrinsic.lean (last changed 7f9e95840, sha256 34bdfd397ee31ebccf55e5ff26cd1d048c5fc59dfddd9ff4f944f28b5349c6d9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Direction
public import TauCeti.Geometry.Manifold.Riemannian.Orientation.Rotation

/-!
# Signs in an oriented surface frame

The intrinsic positive quarter turn determines both the vertical generator
and the horizontal normal. The curvature seen in a frame is independent of
the plane basis used to evaluate sectional curvature.
-/

@[expose] public noncomputable section

open Bundle CovariantDerivative Real
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.Surface

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  (o : TauCeti.Manifold.Orientation I M (Fin 2))

section
variable [IsManifold I 1 M]

/-- Positive rotation by π/2 for the prescribed metric and orientation. -/
def quarterTurn (x : M) : TangentSpace I x ≃ₗᵢ[ℝ] TangentSpace I x :=
  letI := o.fact_finrank_tangentSpace x
  (o.orientationAt x).rightAngleRotation

theorem quarterTurn_quarterTurn (x : M) (v : TangentSpace I x) :
    quarterTurn o x (quarterTurn o x v) = -v := by
  let := o.fact_finrank_tangentSpace x
  exact (o.orientationAt x).rightAngleRotation_rightAngleRotation v

variable {s : Fin 2 → Π x : M, TangentSpace I x} {x : M}

/-- This fixes the sign of the angle in every positive frame. -/
theorem normal_eq_quarterTurn (ho : Orthonormal ℝ (fun i ↦ s i x))
    (hp : TauCeti.riemannianVolumeForm o x (fun i ↦ s i x) = 1) (θ : ℝ) :
    normal s x θ = quarterTurn o x (direction s x θ) := by
  have h : s 1 x = quarterTurn o x (s 0 x) := by
    refine (o.eq_rightAngleRotation_iff_riemannianVolumeForm_eq_one
      (ho.norm_eq_one 0) (ho.norm_eq_one 1)).mpr ?_
    convert hp using 2
    funext i
    fin_cases i <;> rfl
  have h' : quarterTurn o x (s 1 x) = -s 0 x := by
    rw [h, quarterTurn_quarterTurn]
  rw [normal, direction, map_add, map_smul, map_smul, h', ← h,
    smul_neg, neg_smul, add_comm]

end

variable [T2Space M] [IsManifold I ∞ M]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]

/-- Gaussian curvature in the convention of the normal Jacobi equation. -/
def gaussianCurvature (I : ModelWithCorners ℝ B H)
    [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)] (x : M) : ℝ :=
  (leviCivitaConnection I M).scalarCurvature x / 2

include o in
theorem sectionalCurvature_eq_gaussian {x : M} {v w : TangentSpace I x}
    (h : LinearIndependent ℝ ![v, w]) :
    (leviCivitaConnection I M).sectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) x v w = gaussianCurvature I x :=
  ((leviCivitaConnection I M).hasSectionalCurvatureAt_scalarCurvature_div_two
    (isMetricCompatible_leviCivitaConnection I)
    (o.fact_finrank_tangentSpace x).out).sectionalCurvature_eq v w h

end GrassmannianEquidistribution.Surface
