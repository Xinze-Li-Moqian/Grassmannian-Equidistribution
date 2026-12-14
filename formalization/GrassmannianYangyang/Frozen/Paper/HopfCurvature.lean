module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.HopfCurvature

public noncomputable section

open Bundle MeasureTheory Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- A closed surface without conjugate points has nonpositive total Gaussian curvature,
with equality only when the Gaussian curvature vanishes everywhere (§6, lines 3–7). -/
theorem hopfCurvature
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
    (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) ≤ 0 ∧
      ((∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) = 0 →
        ∀ x : M, g.scalarCurvature x / 2 = 0) :=
  Provider.hopfCurvature g hg

end GrassmannianYangyang
