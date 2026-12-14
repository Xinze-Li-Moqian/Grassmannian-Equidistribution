-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean (last changed 7f9e95840, sha256 4f9fcd3c2f471228f38c9e3416e28fb33a328c69a64ea2e2e0a3f223cf4a1fd2).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.LocalIsometry
public import GrassmannianYangyang.Ported.MeasureTheory.Measure.TwoSheeted
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback
public import TauCeti.Topology.VectorBundle.Orientation.Cover.Quotient

/-! # The orientation cover with precisely the pulled-back metric -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

variable (B M) in
def projection : C(Mc, M) :=
  ⟨VectorBundleOrientationCover.proj, (OrientationCover.isCoveringMap_proj IB M).continuous⟩

variable (B M) in
def deck : C(Mc, Mc) :=
  ⟨VectorBundleOrientationCover.deck, VectorBundleOrientationCover.deck.continuous⟩

variable (B M) in
theorem quotient : IsQuotientCoveringMap (projection B M) ℤˣ :=
  VectorBundleOrientationCover.isQuotientCoveringMap_proj (Fintype.card_fin _)

variable (B M) in
theorem twoSheeted : TwoSheeted (projection B M) (deck B M) where
  surjective := (quotient B M).surjective
  involutive := VectorBundleOrientationCover.deck_deck
  free := VectorBundleOrientationCover.deck_ne_self
  fiber := fun _ _ ↦ ⟨VectorBundleOrientationCover.eq_or_eq_deck (Fintype.card_fin _),
    by rintro (rfl|rfl); · rfl
       exact VectorBundleOrientationCover.proj_deck _⟩

theorem connected [ConnectedSpace M] (h : ¬Orientable IB M) :
    ConnectedSpace Mc :=
  not_not.mp (mt OrientationCover.orientable_iff_not_connectedSpace.mpr h)

variable (B M) in
theorem secondCountable [CompactSpace M] : SecondCountableTopology Mc :=
  ChartedSpace.secondCountable_of_sigmaCompact B _

variable (B M) in
@[instance_reducible] def measurable : MeasurableSpace Mc := borel _

attribute [scoped instance] measurable secondCountable

variable (B M) in
omit [FiniteDimensional ℝ B] in
theorem borelSpace : BorelSpace Mc := ⟨rfl⟩

attribute [scoped instance] borelSpace

variable (B M) in
def canonical [Fact (finrank ℝ B = 2)] : TauCeti.Manifold.Orientation IB Mc (Fin 2) := by
  rw [← Fact.out (p := finrank ℝ B = 2)]
  exact OrientationCover.canonicalOrientation

variable (B M) in
omit [FiniteDimensional ℝ B] in
theorem invertible (x : Mc) : (mfderiv IB IB (projection B M) x).IsInvertible :=
  (OrientationCover.isLocalDiffeomorph_proj (n := ∞)).isInvertible_mfderiv (by simp) x

variable (g : SmoothMetric B M)

/-- The metric used upstairs. -/
def metric : SmoothMetric B Mc :=
  g.pullback (projection B M) OrientationCover.contMDiff_proj
    (fun x ↦ (invertible B M x).injective)

local notation "gu" => metric g

theorem projection_isometry :
    letI : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry IB IB (projection B M) :=
  g.isLocalRiemannianIsometry_pullback_of_isInvertible OrientationCover.contMDiff_proj
    (invertible B M)

theorem deck_isometry :
    letI : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
    IsLocalRiemannianIsometry IB IB (deck B M) := by
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  apply IsLocalRiemannianIsometry.of_comp_left _ (projection_isometry g)
    (show ContMDiff IB IB ∞ (deck B M) from OrientationCover.contMDiff_deck)
  rw [show projection B M ∘ deck B M = (projection B M : Mc → M) from
    funext (twoSheeted B M).proj_deck]
  exact projection_isometry g

def sphereProjection : C((gu).Sphere, g.Sphere) :=
  letI : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.directionMap (projection_isometry g)

def sphereDeck : C((gu).Sphere, (gu).Sphere) :=
  letI : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(gu).toRiemannianMetric⟩
  UnitTangent.directionMap (deck_isometry g)

end GrassmannianEquidistribution.OrientationLift
