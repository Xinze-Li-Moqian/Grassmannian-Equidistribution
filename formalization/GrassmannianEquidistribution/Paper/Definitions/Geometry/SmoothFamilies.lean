module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Topology
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.SmoothInterpolation

/-! # Testing openness of properties of smooth Riemannian metrics -/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ∞ M]


variable [CompactSpace M] [SecondCountableTopology M]

/-- It suffices to test smooth families through the metric, even with
convergence in the topology of metrics required only at the test times. -/
theorem isOpen_of_smooth_families {U : Set (SmoothMetric B M)}
    (h : ∀ (g : ℝ → SmoothMetric B M), IsSmoothMetricFamilyOn g univ → g 0 ∈ U →
      ∀ t : ℕ → ℝ, Tendsto t atTop (𝓝 0) → Tendsto (g ∘ t) atTop (𝓝 (g 0)) →
        ∀ᶠ i in atTop, g (t i) ∈ U) :
    IsOpen U := by
  have := smoothMetric_completelyMetrizable B M
  apply isClosed_compl_iff.mp
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨a,ha,ht⟩ := mem_closure_iff_seq_limit.mp hx
  obtain ⟨k,t,g,hk,hs,hg,h0,he⟩ := smooth_metric_interpolation ht
  intro hu
  have ht' : Tendsto (g ∘ t) atTop (𝓝 (g 0)) := by
    rw [h0, show g ∘ t = a ∘ k from funext he]
    exact ht.comp hk
  obtain ⟨n,hn⟩ := (h g hg (h0.symm ▸ hu) t hs ht').exists
  rw [he] at hn
  exact ha (k n) hn

end GrassmannianEquidistribution.SmoothMetric
