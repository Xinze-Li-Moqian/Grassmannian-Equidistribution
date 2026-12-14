module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.HopfAveragedIndex

public noncomputable section

open Bundle MeasureTheory Module
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- The Liouville-averaged normal index is nonnegative for tests lifted from the base
of a closed surface without conjugate points. -/
theorem hopfAveragedIndexNonnegative
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    (f : M → ℝ) (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f) :
    0 ≤ ∫ z : UnitSphere g,
      (let df : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd
       df ^ 2 - (g.scalarCurvature (baseProjection g z) / 2) * (f (baseProjection g z)) ^ 2)
        ∂(liouville g : Measure (UnitSphere g)) :=
  Provider.hopfAveragedIndexNonnegative g hg f hf

end GrassmannianYangyang
