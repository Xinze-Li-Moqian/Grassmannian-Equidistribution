module

public import Grassmannian.Geometry.UnitTangentBundle.Radial
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.OrbitalMeasures.ReferenceOrbit
public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital

/-! Surface notation for the intrinsic metric constructions. -/

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Positive radial identification from g to the reference metric.
Reuses `Grassmannian.SmoothMetric.radial`. -/
abbrev radial
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) (r : SmoothMetric B M) : UnitSphere g ≃ₜ UnitSphere r :=
  g.radial r

/-- Symmetrized probability transported to a fixed reference sphere.
Reuses `Grassmannian.SmoothMetric.referenceOrbit`. -/
abbrev referenceOrbit
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (r g : SmoothMetric B M) (a : MarkedOrbit g) : ProbabilityMeasure (UnitSphere r) :=
  r.referenceOrbit g a

end Grassmannian.Surfaces
