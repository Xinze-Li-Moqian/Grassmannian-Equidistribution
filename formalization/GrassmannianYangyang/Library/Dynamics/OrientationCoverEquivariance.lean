module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift
import GrassmannianEquidistribution.Geometry.Manifold.TangentLocalInverse
import GrassmannianEquidistribution.Topology.TwoSheeted

/-!
# Orientation-cover unit-sphere equivariance and local inverses

Native proofs of the seven covering, flow-equivariance, and local-diffeomorphism
facts for the unit tangent bundle of the orientation double cover
(`sphereProjection_deck`, `sphereTwoSheeted`, `sphereProjection_flow`,
`sphereDeck_flow`, `local_sphereProjection`, `tangent_projection`,
`ambient_inverse`), written directly against `Paper.Definitions.Geometry.OrientationLift`
with no `Paper/Section02` dependency.
-/

@[expose] public noncomputable section

open Bundle Filter Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang.Library.Dynamics

open GrassmannianEquidistribution
open GrassmannianEquidistribution.OrientationLift
open GrassmannianEquidistribution.UnitTangent

section OrientationCoverFacts

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

/-- The unit-sphere deck involution preserves the unit-sphere covering projection. -/
theorem sphereProjection_deck (g : SmoothMetric B M)
    (z : (metric g).Sphere) :
    sphereProjection g (sphereDeck g z) = sphereProjection g z := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(metric g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  apply Subtype.ext
  change tangentMap IB IB (projection B M) (tangentMap IB IB (deck B M) z.val) =
    tangentMap IB IB (projection B M) z.val
  have hcomp : projection B M ∘ deck B M = (projection B M : Mc → M) :=
    funext (twoSheeted B M).proj_deck
  rw [← tangentMap_comp_at z.val ((projection_isometry g).mdifferentiableAt _)
    ((deck_isometry g).mdifferentiableAt _), hcomp]

/-- The unit-sphere covering projection and deck involution form a two-sheeted
covering (`TwoSheeted`). -/
theorem sphereTwoSheeted (g : SmoothMetric B M) :
    TwoSheeted (sphereProjection g) (sphereDeck g) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(metric g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hproj_iso := projection_isometry g
  have hbase_two := twoSheeted B M
  have hfiber_inj : ∀ z w : (metric g).Sphere,
      (metric g).base z = (metric g).base w →
      sphereProjection g z = sphereProjection g w → z = w :=
    fun _ _ hb hp ↦ directionMap_inj_fiber hproj_iso hb hp
  refine ⟨directionMap_surjective hproj_iso hbase_two.surjective, ?_, ?_, ?_⟩
  · intro z
    exact hfiber_inj _ _ (hbase_two.involutive ((metric g).base z))
      ((sphereProjection_deck g _).trans (sphereProjection_deck g z))
  · intro z heq
    exact hbase_two.free ((metric g).base z) (congrArg (metric g).base heq)
  · intro z w
    constructor
    · intro hp
      rcases (hbase_two.fiber ((metric g).base z) ((metric g).base w)).mp
          (congrArg g.base hp) with hb | hb
      · exact Or.inl (hfiber_inj _ _ hb hp)
      · exact Or.inr (hfiber_inj _ _ hb (hp.trans (sphereProjection_deck g z).symm))
    · rintro (rfl | rfl)
      · rfl
      · exact sphereProjection_deck g _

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

/-- The unit-sphere covering projection intertwines the lifted and base geodesic flows. -/
theorem sphereProjection_flow (g : SmoothMetric B M) (t : ℝ) (z : (metric g).Sphere) :
    sphereProjection g ((metric g).flow t z) = g.flow t (sphereProjection g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(metric g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact directionMap_flow (projection_isometry g) t z

/-- The unit-sphere deck involution commutes with the lifted geodesic flow. -/
theorem sphereDeck_flow (g : SmoothMetric B M) (t : ℝ) (z : (metric g).Sphere) :
    sphereDeck g ((metric g).flow t z) = (metric g).flow t (sphereDeck g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(metric g).toRiemannianMetric⟩
  exact directionMap_flow (deck_isometry g) t z

end OrientationCoverFacts

end GrassmannianYangyang.Library.Dynamics
