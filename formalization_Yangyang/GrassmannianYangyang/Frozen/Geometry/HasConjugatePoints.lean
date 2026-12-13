module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.ConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open Bundle
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- A Jacobi field on the full real parameter line vanishes at two distinct
times and is nonzero somewhere. Uses the Levi-Civita connection of `g`. -/
abbrev HasConjugatePoints
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [T2Space M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) (γ : ℝ → M) : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  GrassmannianEquidistribution.HasConjugatePoints 𝓘(ℝ, B) γ

end GrassmannianYangyang
