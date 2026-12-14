module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import TauCeti.Dynamics.Flow.Conjugacy
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.MeasureTheory.Measure.Parametric
import GrassmannianYangyang.Library.Measures.RadialFlow

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider proof for `GrassmannianYangyang.weakLimitsInvariant` (`GE-S2-weak`). -/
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
      ν.map (reversal r) = ν) := by
  refine ⟨?_, ?_, ?_⟩
  · exact FiniteMeasure.tendsto_map_of_tendsto_of_continuous _ _ hμ (baseProjection r).continuous
  · intro hf t
    have ht := GrassmannianEquidistribution.tendsto_finiteMeasure_map ha hμ
      (f := fun b ↦ (GrassmannianYangyang.Library.Measures.radialFlow r) b t)
      (GrassmannianYangyang.Library.Measures.continuous_radial_time r t)
    exact tendsto_nhds_unique (ht.congr (hf t)) hμ
  · intro hr
    have ht := FiniteMeasure.tendsto_map_of_tendsto_of_continuous _ _ hμ (reversal r).continuous
    exact tendsto_nhds_unique (ht.congr hr) hμ

end GrassmannianYangyang.Provider
