module

public import Grassmannian.Geometry.Riemannian.Conformal
public import Grassmannian.Geometry.UnitTangentBundle.Radial
public import Mathlib.Topology.GDelta.Basic

@[expose] public section

open Filter Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

/-- Theorem 1.2. Exact closing of every unit vector, and exact closing within
each conformal class on a common dense Gδ of positive rays. The unit bundle
of the class representative serves as the model of the ray bundle. -/
def Target12 (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] (M : Type*) [TopologicalSpace M]
    [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [ConnectedSpace M] : Prop :=
  (∀ (g : SmoothMetric B M) (z : g.Sphere),
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u) ∧
  ∀ g₀ : SmoothMetric B M, ∃ D : Set g₀.Sphere, Dense D ∧ IsGδ D ∧
    ∀ g ∈ g₀.conformalClass, ∀ z : g.Sphere, g.radial g₀ z ∈ D →
      ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
        ∀ j, k j ∈ g₀.conformalClass ∧ 0 < T j ∧
          (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
          ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u

end Grassmannian
