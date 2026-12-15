module

public import Grassmannian.Geometry.Riemannian.SmoothMetric

@[expose] public section

open Filter Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

/-- Theorem 1.2. Equality in the fixed tangent bundle keeps both x and v unchanged. -/
def Target12 (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] (M : Type*) [TopologicalSpace M]
    [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [ConnectedSpace M] : Prop :=
  ∀ (g : SmoothMetric B M) (z : g.Sphere),
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u

end Grassmannian
