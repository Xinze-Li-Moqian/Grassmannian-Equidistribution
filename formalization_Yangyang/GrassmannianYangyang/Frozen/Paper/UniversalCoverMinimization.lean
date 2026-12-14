module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MinimizeLift
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Nonconjugate
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianYangyang.Provider.Paper.UniversalCoverMinimization

public noncomputable section

open Bundle Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v w

/-- For a compact metric without conjugate points, the exponential maps are coverings.
On a simply connected Riemannian cover they are bijective, radial geodesic segments
minimize, and each complete unit-speed geodesic is an isometric copy of the real line. -/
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
        ∀ s t : ℝ, dist (γ s) (γ t) = |t - s| :=
  GrassmannianYangyang.Provider.universalCoverMinimization g hg q hq

end GrassmannianYangyang
