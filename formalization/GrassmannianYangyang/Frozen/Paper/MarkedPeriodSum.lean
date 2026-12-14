module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.MarkedPeriodSum

public noncomputable section

open Filter
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- The sums of marked periods of any sequence for a fixed compact smooth metric
tend to infinity (§6, lines 25–29). -/
theorem tendstoMarkedPeriodSum
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    {g : SmoothMetric B M} (γ : ℕ → MarkedOrbit g) :
    Tendsto (fun n : ℕ ↦ ∑ j ∈ Finset.range n, (γ j).period) atTop atTop :=
  Provider.tendstoMarkedPeriodSum γ

end GrassmannianYangyang
