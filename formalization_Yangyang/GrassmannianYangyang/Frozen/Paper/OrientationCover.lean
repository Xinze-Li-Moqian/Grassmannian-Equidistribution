module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang

universe u v

/-- Prescribed orientation double cover data for a smooth metric `g`:
base covering projection `p`, base deck involution `τ`, pullback metric `ĝ = p* g`,
induced unit-sphere covering `Π`, sphere deck involution `τ_S`, and equal-weight
probability lift `μ ↦ μ̂`. Reuses `GrassmannianEquidistribution.OrientationLift`
and `GrassmannianEquidistribution.TwoSheeted.lift`, proving `TwoSheeted` on the
unit sphere inline from `OrientationLift` with no `Paper/Section*` dependency. -/
abbrev orientationCover
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) :
    C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M, M) ×
    C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M,
      TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) ×
    (Σ (ghat : SmoothMetric B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)),
      C(UnitSphere ghat, UnitSphere g) ×
      C(UnitSphere ghat, UnitSphere ghat) ×
      ([CompactSpace M] → [T2Space M] →
        ProbabilityMeasure (UnitSphere g) → ProbabilityMeasure (UnitSphere ghat))) :=
  (GrassmannianEquidistribution.OrientationLift.projection B M,
    GrassmannianEquidistribution.OrientationLift.deck B M,
    ⟨GrassmannianEquidistribution.OrientationLift.metric g,
      GrassmannianEquidistribution.OrientationLift.sphereProjection g,
      GrassmannianEquidistribution.OrientationLift.sphereDeck g,
      fun (μ : ProbabilityMeasure (UnitSphere g)) ↦
        (show GrassmannianEquidistribution.TwoSheeted
            (GrassmannianEquidistribution.OrientationLift.sphereProjection g)
            (GrassmannianEquidistribution.OrientationLift.sphereDeck g) by
          let IB := 𝓘(ℝ, B)
          let Mc := TauCeti.Manifold.OrientationCover IB M
          let gu := GrassmannianEquidistribution.OrientationLift.metric g
          let _ : Bundle.RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) :=
            ⟨gu.toRiemannianMetric⟩
          let _ : Bundle.RiemannianBundle (fun x : M ↦ TangentSpace IB x) :=
            ⟨g.toRiemannianMetric⟩
          have hproj_iso := GrassmannianEquidistribution.OrientationLift.projection_isometry g
          have hdeck_iso := GrassmannianEquidistribution.OrientationLift.deck_isometry g
          have hbase := GrassmannianEquidistribution.OrientationLift.twoSheeted B M
          have hdeck : ∀ z : gu.Sphere,
              GrassmannianEquidistribution.OrientationLift.sphereProjection g
                (GrassmannianEquidistribution.OrientationLift.sphereDeck g z) =
              GrassmannianEquidistribution.OrientationLift.sphereProjection g z := by
            intro z
            apply Subtype.ext
            change tangentMap IB IB
                (GrassmannianEquidistribution.OrientationLift.projection B M)
                (tangentMap IB IB
                  (GrassmannianEquidistribution.OrientationLift.deck B M) z.val) =
              tangentMap IB IB
                (GrassmannianEquidistribution.OrientationLift.projection B M) z.val
            have hcomp :
                (GrassmannianEquidistribution.OrientationLift.projection B M) ∘
                  (GrassmannianEquidistribution.OrientationLift.deck B M) =
                (GrassmannianEquidistribution.OrientationLift.projection B M : Mc → M) :=
              funext hbase.proj_deck
            rw [← tangentMap_comp_at z.val (hproj_iso.mdifferentiableAt _)
              (hdeck_iso.mdifferentiableAt _), hcomp]
          have hinj : ∀ z w : gu.Sphere, gu.base z = gu.base w →
              GrassmannianEquidistribution.OrientationLift.sphereProjection g z =
                GrassmannianEquidistribution.OrientationLift.sphereProjection g w → z = w :=
            fun _ _ hb hp ↦
              GrassmannianEquidistribution.UnitTangent.directionMap_inj_fiber hproj_iso hb hp
          refine ⟨GrassmannianEquidistribution.UnitTangent.directionMap_surjective
              hproj_iso hbase.surjective, ?_, ?_, ?_⟩
          · intro z
            exact hinj _ _ (hbase.involutive (gu.base z))
              ((hdeck _).trans (hdeck z))
          · intro z heq
            exact hbase.free (gu.base z) (congrArg gu.base heq)
          · intro z w
            constructor
            · intro hp
              rcases (hbase.fiber (gu.base z) (gu.base w)).mp (congrArg g.base hp) with hb | hb
              · exact Or.inl (hinj _ _ hb hp)
              · exact Or.inr (hinj _ _ hb (hp.trans (hdeck z).symm))
            · rintro (rfl | rfl)
              · rfl
              · exact hdeck _).lift μ⟩)

end GrassmannianYangyang
