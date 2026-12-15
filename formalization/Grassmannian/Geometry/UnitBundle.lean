module

public import Grassmannian.Foundations.Geometry.SmoothMetric
public import TauCeti.Dynamics.Flow.ClosedOrbit
public import Grassmannian.Geometry.Jacobi.ConjugatePoints

/-! Surface notation for the intrinsic metric constructions. -/

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- The actual unit tangent bundle of g.
Reuses `Grassmannian.SmoothMetric.Sphere`. -/
abbrev UnitSphere
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : Type (max u v) :=
  g.Sphere

/-- The complete unit-speed geodesic flow.
Reuses `Grassmannian.SmoothMetric.flow`. -/
abbrev geodesicFlow
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Flow ℝ (UnitSphere g) :=
  g.flow

/-- The footpoint of a unit tangent vector.
Reuses `Grassmannian.SmoothMetric.base`. -/
abbrev baseProjection
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : C(UnitSphere g, M) :=
  g.base

/-- Negation in the tangent fibre.
Reuses `Grassmannian.SmoothMetric.reverse`. -/
abbrev reversal
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : C(UnitSphere g, UnitSphere g) :=
  g.reverse

/-- A nonstationary return with its entire positive period.
Reuses `Flow.PeriodicTrajectory`. -/
abbrev MarkedOrbit
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Type (max u v) :=
  (geodesicFlow g).PeriodicTrajectory

/-- Absence of conjugate times on every complete geodesic.
Reuses `Grassmannian.SmoothMetric.noConjugatePoints`. -/
abbrev NoConjugatePoints
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Prop :=
  g.noConjugatePoints

/-- A Jacobi field on the full real parameter line vanishes at two distinct
times and is nonzero somewhere. Uses the Levi-Civita connection of `g`. -/
abbrev HasConjugatePoints
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [T2Space M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) (γ : ℝ → M) : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  Grassmannian.HasConjugatePoints 𝓘(ℝ, B) γ

end Grassmannian.Surfaces
