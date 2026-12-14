module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MinimizeLift
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Nonconjugate
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints

public noncomputable section

open Bundle Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v w

/-- The no-conjugate-points exponential covering and the minimizing property of all
lifted geodesics on a simply connected Riemannian cover. -/
theorem universalCoverMinimization
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
    {X : Type w} [MetricSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsRiemannianManifold 𝓘(ℝ, B) X] [SimplyConnectedSpace X]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    (q : X → M) (hq : IsCoveringMap q) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q →
      (∀ p : M, IsCoveringMap (riemannianExp 𝓘(ℝ, B) M p)) ∧
      (∀ x : X, Function.Bijective (riemannianExp 𝓘(ℝ, B) X x)) ∧
      (∀ x : X, ∀ v : TangentSpace 𝓘(ℝ, B) x,
        dist x (riemannianExp 𝓘(ℝ, B) X x v) = ‖v‖) ∧
      ∀ γ : ℝ → X, IsGeodesicCurve 𝓘(ℝ, B) γ →
        (∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) γ t‖ = 1) →
        ∀ s t : ℝ, dist (γ s) (γ t) = |t - s| := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    instIsContMDiffRiemannianBundle g
  intro localIsometry
  have baseCovering (p : M) : IsCoveringMap (riemannianExp 𝓘(ℝ, B) M p) :=
    GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate hg p
  have complete (x : X) : IsGeodesicallyCompleteAt 𝓘(ℝ, B) X x :=
    localIsometry.isGeodesicallyCompleteAt_of_isCoveringMap hq
      (isGeodesicallyCompleteAt_of_compactSpace (q x))
  have bijective (x : X) : Function.Bijective (riemannianExp 𝓘(ℝ, B) X x) :=
    GrassmannianEquidistribution.bijective_exp_on_cover hq localIsometry x (complete x)
      (baseCovering (q x))
  have radialDistance (x : X) (v : TangentSpace 𝓘(ℝ, B) x) :
      dist x (riemannianExp 𝓘(ℝ, B) X x v) = ‖v‖ :=
    GrassmannianEquidistribution.dist_exp_of_injective (complete x) (bijective x).injective v
  refine ⟨baseCovering, bijective, radialDistance, ?_⟩
  intro γ geodesic unitSpeed s t
  rw [geodesic.eq_riemannianExp_sub_smul s t, radialDistance, norm_smul,
    Real.norm_eq_abs, unitSpeed s, mul_one]

end GrassmannianYangyang.Provider
