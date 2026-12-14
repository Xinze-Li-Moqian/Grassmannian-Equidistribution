module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Provider.Paper.PositiveJacobiIndex

@[expose] public noncomputable section

open Bundle MeasureTheory ContMDiffRiemannianMetric
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- A positive global normal Jacobi solution converts the index on every
smooth compactly supported test into an integral of a weighted square. -/
theorem normalIndex_eq_of_positive_jacobi
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) (j : ℝ → ℝ)
    (smooth : ContDiff ℝ 2 j) (positive : ∀ (t : ℝ), 0 < j t)
    (jacobi : ∀ (t : ℝ), deriv (deriv j) t =
      -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t)
    (b : ℝ → ℝ) (smoothTest : ContDiff ℝ ∞ b) (support : HasCompactSupport b) :
    normalIndex g z b = ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 :=
  Provider.normalIndex_eq_of_positive_jacobi g z j smooth positive jacobi b smoothTest support

end GrassmannianYangyang
