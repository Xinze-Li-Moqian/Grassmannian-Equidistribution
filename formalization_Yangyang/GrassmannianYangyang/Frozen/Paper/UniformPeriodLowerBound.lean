module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- A fixed compact smooth metric has a uniform positive lower bound on marked
periods, counting every traversal (§6, lines 27–29). -/
theorem existsUniformPeriodLowerBound
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) :
    ∃ b : ℝ, 0 < b ∧ ∀ γ : MarkedOrbit g, b ≤ γ.period := by sorry

end GrassmannianYangyang
