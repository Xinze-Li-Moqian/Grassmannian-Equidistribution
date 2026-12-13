module

public import GrassmannianEquidistribution.Geometry.Manifold.FiniteOrder
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.AnalyticDensity
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric

/-! # Whitney's analytic model and finite-order approximation (`prop:density`)

Use §8, Theorems 1 and 2(a),(d) separately. The first assertion changes
the analytic atlas. The second concerns functions on that embedded model.
Neither assertion supplies approximating metrics.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Module Function
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty TauCeti.ManifoldWeakWhitney

namespace GrassmannianEquidistribution

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]

local notation "IB" => 𝓘(ℝ,B)
local notation "H₅" => EuclideanSpace ℝ (Fin 5)
local notation "I₅" => 𝓘(ℝ,H₅)

variable (B M) in
/-- The model of the surface may have a different type and different
chosen charts, even when the underlying points can be identified. -/
def External.WhitneyEmbedding [IsManifold 𝓘(ℝ,B) ∞ M] : Prop :=
  finrank ℝ B = 2 →
  ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace B N)
    (_ : IsManifold IB ω N) (_ : M ≃ₘ^∞⟮IB,IB⟯ N) (ι : N → H₅),
    Topology.IsEmbedding ι ∧ ContMDiff IB I₅ ω ι ∧ ∀ x, Injective (mfderiv IB I₅ ι x)

variable (B M) in
/-- Finite differentiability order and finite-dimensional vector target.
The neighborhood topology on the compact source tests derivatives
through that order, in source coordinates. -/
def External.WhitneyApproximation [IsManifold 𝓘(ℝ,B) ω M] : Prop :=
  ∀ ι : M → H₅, Topology.IsEmbedding ι → ContMDiff IB I₅ ω ι →
    (∀ x, Injective (mfderiv IB I₅ ι x)) →
    ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (r : ℕ) (f : C^r⟮IB,M; 𝓘(ℝ,E),E⟯) (U : Set C^r⟮IB,M; 𝓘(ℝ,E),E⟯),
      IsOpen U → f ∈ U → ∃ g ∈ U, ContMDiff IB 𝓘(ℝ,E) ω (g : C^r⟮IB,M; 𝓘(ℝ,E),E⟯)

variable [IsManifold 𝓘(ℝ,B) ω M] [CompactSpace M] [T2Space M]

/-- Approximate the finite-dimensional field of coefficients and use
openness of the cone of positive symmetric sections. -/
theorem analytic_metric_density (hw : External.WhitneyApproximation B M)
    {ι : M → H₅} (he : Topology.IsEmbedding ι) (ha : ContMDiff IB I₅ ω ι)
    (hi : ∀ x, Injective (mfderiv IB I₅ ι x)) :
    Dense {g : SmoothMetric B M | g.IsAnalytic} :=
  dense_analytic_metrics ha hi (dense_analytic_of_finite_order
    (hw ι he ha hi (symmetricBilinearMaps ℝ H₅ ℝ)))

end GrassmannianEquidistribution
