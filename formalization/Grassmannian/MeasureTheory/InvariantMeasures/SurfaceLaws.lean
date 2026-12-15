module

public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.Geometry.UnitTangentBundle.Surface

/-! Surface notation for the intrinsic metric constructions. -/

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Finite Riemannian area from the metric density.
Reuses `Grassmannian.SmoothMetric.area`. -/
abbrev area
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) : FiniteMeasure M :=
  g.area

/-- Riemannian area divided by total area.
Reuses `Grassmannian.SmoothMetric.areaProbability`. -/
abbrev areaProbability
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) : ProbabilityMeasure M :=
  g.areaProbability

/-- Uniform probability on the unit directions at a point, independent of the
orthonormal frame. Reuses `Grassmannian.SmoothMetric.angular`. -/
abbrev angularLaw
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [SecondCountableTopology M]
    (g : SmoothMetric B M) : C(M, ProbabilityMeasure (UnitSphere g)) :=
  g.angular

/-- Normalized area mixed with uniform angular probability.
Reuses `Grassmannian.SmoothMetric.liouville`. -/
abbrev liouville
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) : ProbabilityMeasure (UnitSphere g) :=
  g.liouville

/-- Flow and reversal invariant probabilities with normalized area marginal.
Reuses `Grassmannian.SmoothMetric.admissible`. -/
abbrev admissible
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) : Set (ProbabilityMeasure (UnitSphere g)) :=
  g.admissible

end Grassmannian.Surfaces
