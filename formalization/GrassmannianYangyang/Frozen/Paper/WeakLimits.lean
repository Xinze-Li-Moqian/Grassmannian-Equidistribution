module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import TauCeti.Dynamics.Flow.Conjugacy
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.WeakLimits

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`lem:closed-graph`), weak convergence of footpoint projections
and separate preservation of geodesic-flow invariance and reversal invariance
under weak limits of finite measures along smoothly converging metrics. -/
theorem weakLimitsInvariant
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (r g : SmoothMetric B M)
    {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
    {μ : ℕ → FiniteMeasure (UnitSphere r)} {ν : FiniteMeasure (UnitSphere r)}
    (hμ : Tendsto μ atTop (𝓝 ν)) :
    Tendsto (fun j : ℕ ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r))) ∧
    ((∀ (t : ℝ) (j : ℕ),
        (μ j).map ((radial (a j) r).conjFlow (geodesicFlow (a j)) t) = μ j) →
      ∀ (t : ℝ), ν.map ((radial g r).conjFlow (geodesicFlow g) t) = ν) ∧
    ((∀ (j : ℕ), (μ j).map (reversal r) = μ j) →
      ν.map (reversal r) = ν) :=
  Provider.weakLimitsInvariant r g ha hμ

end GrassmannianYangyang
