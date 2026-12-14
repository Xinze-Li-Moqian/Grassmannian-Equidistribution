module

public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Provider.Paper.PositiveJacobiSolutions

@[expose] public noncomputable section

open Bundle MeasureTheory ContMDiffRiemannianMetric
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Lemma 2.4: a positive global normal Jacobi solution gives the weighted
square identity and excludes conjugate times along the geodesic. -/
theorem positiveJacobiSolutions
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (z : UnitSphere g) (j : ℝ → ℝ)
    (smooth : ContDiff ℝ 2 j) (positive : ∀ (t : ℝ), 0 < j t)
    (jacobi : ∀ (t : ℝ), deriv (deriv j) t =
      -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t) :
    (∀ (b : ℝ → ℝ), ContDiff ℝ ∞ b → HasCompactSupport b →
      normalIndex g z b = ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2) ∧
    ¬HasConjugatePoints g (fun t : ℝ ↦ baseProjection g (geodesicFlow g t z)) :=
  Provider.positiveJacobiSolutions g z j smooth positive jacobi

end GrassmannianYangyang
