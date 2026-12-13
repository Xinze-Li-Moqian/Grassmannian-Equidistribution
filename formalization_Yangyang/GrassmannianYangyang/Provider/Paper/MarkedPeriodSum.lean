module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianEquidistribution.Paper.Section06.WeightedAverages.Proof
import GrassmannianYangyang.Frozen.Paper.UniformPeriodLowerBound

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
  exact GrassmannianEquidistribution.tendsto_length_sum hb (fun j ↦ hbound (γ j))

end GrassmannianYangyang.Provider
