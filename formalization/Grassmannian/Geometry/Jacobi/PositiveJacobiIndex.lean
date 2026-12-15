module

public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.Geometry.IndexForm.Scalar

@[expose] public noncomputable section

open Bundle MeasureTheory ContMDiffRiemannianMetric
open scoped ContDiff Manifold

namespace Grassmannian.Surfaces

universe u v

/-- The scalar weighted-square identity at the Gaussian curvature along the
given complete geodesic, specialized to a smooth compact test. -/
theorem normalIndex_eq_of_positive_jacobi
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) (j : ℝ → ℝ)
    (smooth : ContDiff ℝ 2 j) (positive : ∀ (t : ℝ), 0 < j t)
    (jacobi : ∀ (t : ℝ), deriv (deriv j) t =
      -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t)
    (b : ℝ → ℝ) (smoothTest : ContDiff ℝ ∞ b) (support : HasCompactSupport b) :
    Grassmannian.SmoothMetric.normalIndex g z b = ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 :=
  Grassmannian.Microlocal.index_eq_of_positive_jacobi
    smooth positive jacobi (smoothTest.of_le (by simp)) support

end Grassmannian.Surfaces
