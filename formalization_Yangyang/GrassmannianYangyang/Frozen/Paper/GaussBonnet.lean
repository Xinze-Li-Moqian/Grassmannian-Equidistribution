module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.GaussBonnet

public noncomputable section

open Bundle MeasureTheory Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Gauss–Bonnet for a closed Riemannian surface, with Gaussian curvature equal to
half the scalar curvature and unnormalized area (Burrin, Theorem 6, p. 11). -/
theorem gaussBonnet
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) :
    (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) =
      2 * Real.pi * (surfaceEuler B M : ℝ) :=
  Provider.gaussBonnet g

end GrassmannianYangyang
