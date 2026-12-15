module

public import Grassmannian.MeasureTheory.Probability.Borel
public import TauCeti.Dynamics.Flow.Conjugacy
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.Riemannian.SmoothMetric
import Grassmannian.MeasureTheory.Probability.Parametric
import Grassmannian.Geometry.Liouville.RadialFlow

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Proof of `Grassmannian.Surfaces.weakLimitsInvariant` (`GE-S2-weak`). -/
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
    have ht := Grassmannian.tendsto_finiteMeasure_map ha hμ
      (f := fun b ↦ (Grassmannian.SmoothMetric.radialFlow r) b t)
      (Grassmannian.SmoothMetric.continuous_radial_time r t)
    exact tendsto_nhds_unique (ht.congr (hf t)) hμ
  · intro hr
    have ht := FiniteMeasure.tendsto_map_of_tendsto_of_continuous _ _ hμ (reversal r).continuous
    exact tendsto_nhds_unique (ht.congr hr) hμ

end Grassmannian.Surfaces
