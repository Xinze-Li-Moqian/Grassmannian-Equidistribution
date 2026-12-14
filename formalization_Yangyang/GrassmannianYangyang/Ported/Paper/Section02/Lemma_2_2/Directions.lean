-- Ported from formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean (last changed 7f9e95840, sha256 0a2a451808add8dc779d26475d080ad2381c967dafe7824438c56dd667f6da87).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.OrientationLift

/-! # The two lifts of a unit direction (`lem:orientation-lift`) -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

open UnitTangent

variable (g : SmoothMetric B M)

local notation "gu" => metric g

theorem sphereProjection_deck (z : (gu).Sphere) :
    sphereProjection g (sphereDeck g z) = sphereProjection g z := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  apply Subtype.ext
  change tangentMap IB IB (projection B M) (tangentMap IB IB (deck B M) z.val) =
    tangentMap IB IB (projection B M) z.val
  rw [← tangentMap_comp_at z.val ((projection_isometry g).mdifferentiableAt _)
    ((deck_isometry g).mdifferentiableAt _),
    show projection B M ∘ deck B M = (projection B M : Mc → M) from
      funext (twoSheeted B M).proj_deck]

theorem sphereTwoSheeted : TwoSheeted (sphereProjection g) (sphereDeck g) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hinj (z w : (gu).Sphere) (h : (gu).base z = (gu).base w)
      (he : sphereProjection g z = sphereProjection g w) : z = w :=
    directionMap_inj_fiber (projection_isometry g) h he
  refine ⟨directionMap_surjective (projection_isometry g) (twoSheeted B M).surjective,
    fun z ↦ hinj _ _ ((twoSheeted B M).involutive ((gu).base z))
      ((sphereProjection_deck g _).trans (sphereProjection_deck g z)),
    fun z he ↦ (twoSheeted B M).free ((gu).base z) (congrArg (gu).base he), ?_⟩
  intro z w
  constructor
  · intro he
    rcases ((twoSheeted B M).fiber ((gu).base z) ((gu).base w)).mp
        (congrArg g.base he) with h|h
    · exact .inl (hinj _ _ h he)
    · exact .inr (hinj _ _ h (he.trans (sphereProjection_deck g z).symm))
  · rintro (rfl|rfl)
    · rfl
    · exact sphereProjection_deck g _

theorem sphereProjection_reverse (z : (gu).Sphere) :
    sphereProjection g ((gu).reverse z) = g.reverse (sphereProjection g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact directionMap_reverse (projection_isometry g) z

theorem sphereDeck_reverse (z : (gu).Sphere) :
    sphereDeck g ((gu).reverse z) = (gu).reverse (sphereDeck g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  exact directionMap_reverse (deck_isometry g) z

variable [CompactSpace M] [T2Space M]

theorem sphereProjection_flow (t : ℝ) (z : (gu).Sphere) :
    sphereProjection g ((gu).flow t z) = g.flow t (sphereProjection g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact directionMap_flow (projection_isometry g) t z

theorem sphereDeck_flow (t : ℝ) (z : (gu).Sphere) :
    sphereDeck g ((gu).flow t z) = (gu).flow t (sphereDeck g z) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  exact directionMap_flow (deck_isometry g) t z

end GrassmannianEquidistribution.OrientationLift
