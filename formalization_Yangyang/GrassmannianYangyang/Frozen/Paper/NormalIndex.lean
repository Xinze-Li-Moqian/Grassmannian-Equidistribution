module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic

@[expose] public noncomputable section

open Bundle MeasureTheory ContMDiffRiemannianMetric
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- The diagonal normal index on the full parameter line. A negative compact
variation is a smooth compactly supported test for which this integral is
strictly negative. On a surface the Gaussian curvature is half the scalar curvature. -/
def normalIndex
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) (b : ℝ → ℝ) : ℝ :=
  ∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * b t ^ 2

end GrassmannianYangyang
