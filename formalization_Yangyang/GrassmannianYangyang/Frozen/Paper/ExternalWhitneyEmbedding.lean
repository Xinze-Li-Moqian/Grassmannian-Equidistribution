module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v
variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type v} [TopologicalSpace M] [ChartedSpace E M] [T2Space M] [SecondCountableTopology M]
local notation "IE" => 𝓘(ℝ,E)
local notation "Space" => fun m : ℕ ↦ EuclideanSpace ℝ (Fin m)

/-- GE-X-whitneyEmbedding. Analytic realization in dimension twice the dimension plus one. -/
theorem externalWhitneyEmbedding
    (r : WithTop ℕ∞) (hr : 1 ≤ r) (h : r ≤ ∞) [IsManifold IE r M] :
    ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace E N)
      (_ : IsManifold IE ω N) (_ : M ≃ₘ^r⟮IE,IE⟯ N)
      (ι : N → Space (2 * finrank ℝ E + 1)), Topology.IsEmbedding ι ∧
        ContMDiff IE 𝓘(ℝ,Space (2 * finrank ℝ E + 1)) ω ι ∧
        ∀ x : N, Function.Injective (mfderiv IE 𝓘(ℝ,Space (2 * finrank ℝ E + 1)) ι x) := by sorry

end GrassmannianYangyang
