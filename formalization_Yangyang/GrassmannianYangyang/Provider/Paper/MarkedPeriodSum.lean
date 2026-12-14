module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Frozen.Paper.UniformPeriodLowerBound
import Mathlib.Topology.Algebra.Order.Archimedean

public noncomputable section

open Filter
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v

/-- A single uniform positive lower bound implies divergence of the marked period sums. -/
theorem tendstoMarkedPeriodSum
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    {g : SmoothMetric B M} (γ : ℕ → MarkedOrbit g) :
    Tendsto (fun n : ℕ ↦ ∑ j ∈ Finset.range n, (γ j).period) atTop atTop := by
  obtain ⟨b, hb, hbound⟩ := _root_.GrassmannianYangyang.existsUniformPeriodLowerBound g
  refine tendsto_atTop_mono (f := fun n : ℕ ↦ (n : ℝ) * b) (fun n ↦ ?_)
    (tendsto_natCast_atTop_atTop.atTop_mul_const hb)
  simpa using Finset.sum_le_sum (s := Finset.range n) (fun j _ ↦ hbound (γ j))

end GrassmannianYangyang.Provider
