module

public import Grassmannian.Geometry.OrientationCover.LiftedDirections
import Grassmannian.Geometry.Manifold.TangentLocalInverse
import Grassmannian.Topology.TwoSheeted

/-!
# Local inverses for the orientation cover

The projection is a local homeomorphism on unit vectors. Its ambient
tangent map has smooth local inverses for differentiating lifted sections.
-/

@[expose] public noncomputable section

open Bundle Filter Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces.Dynamics

open Grassmannian
open Grassmannian.OrientationLift
open Grassmannian.UnitTangent

section OrientationCoverFacts

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

variable (B M) in
omit [FiniteDimensional ℝ B] in
/-- The tangent map of the orientation-cover projection is smooth and hence
manifold-differentiable everywhere on the ambient tangent bundle. -/
theorem tangent_projection :
    MDifferentiable (IB).tangent (IB).tangent
      (tangentMap IB IB (projection B M)) :=
  ((show ContMDiff IB IB ∞ (projection B M) from OrientationCover.contMDiff_proj
    ).contMDiff_tangentMap (m := ∞) (by simp)).mdifferentiable (by simp)

/-- Local ambient smooth inverse to the tangent map of the orientation-cover
projection around a unit tangent vector `p`. -/
theorem ambient_inverse (g : SmoothMetric B M) (p : (metric g).Sphere) :
    ∃ Q : TangentBundle IB M → TangentBundle IB Mc,
      MDifferentiableAt (IB).tangent (IB).tangent Q (sphereProjection g p).val ∧
      ∀ᶠ z in 𝓝 p, Q (tangentMap IB IB (projection B M) z.val) = z.val := by
  obtain ⟨Q, hQ, hinv⟩ := tangent_local_inverse
    (f := projection B M) OrientationCover.isLocalDiffeomorph_proj p.val
  exact ⟨Q, hQ, continuous_subtypeVal.continuousAt.tendsto.eventually hinv⟩

variable [CompactSpace M] [T2Space M]

/-- The unit-sphere covering projection is a local homeomorphism. -/
theorem local_sphereProjection (g : SmoothMetric B M) :
    IsLocalHomeomorph (sphereProjection g) := by
  have _ := (metric g).sphere_compact
  exact (sphereTwoSheeted g).isLocalHomeomorph

end OrientationCoverFacts

end Grassmannian.Surfaces.Dynamics
