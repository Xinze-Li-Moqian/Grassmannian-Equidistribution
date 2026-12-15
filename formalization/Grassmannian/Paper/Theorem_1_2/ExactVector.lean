module

public import Grassmannian.Paper.Theorem_1_2.Pullback
public import Grassmannian.Paper.Theorem_1_2.Rescaling
public import Grassmannian.Geometry.Riemannian.Topology

/-!
# Theorem 1.2. Closing with a prescribed tangent vector

Equality in the fixed tangent bundle prescribes both the point and the
velocity. Normalization followed by a pullback lets us use continuity
of pullback in a finite dimensional family at a *fixed* metric.
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
variable [CompactSpace M] [T2Space M]

theorem closing_of_dense_periodic_metrics
    (hd : Dense {h : SmoothMetric B M |
      Dense {w : h.Sphere | ∃ T : ℝ, 0 < T ∧ h.flow T w = w}})
    (g : SmoothMetric B M) (z : g.Sphere) :
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u := by
  have := smoothMetric_completelyMetrizable B M
  obtain ⟨F, hc, h0, hF⟩ := g.exists_normalization z
  let S := {k : SmoothMetric B M | ∃ u : k.Sphere,
      u.val = z.val ∧ ∃ T : ℝ, 0 < T ∧ k.flow T u = u}
  have hpre : g ∈ F ⁻¹' closure S := by
    refine closure_minimal ?_ (isClosed_closure.preimage hc) (hd g)
    intro h hh
    obtain ⟨hz, c, hpos, he⟩ := hF h
    let u : (F h).Sphere := ⟨z.val, ((F h).unit_iff _).mpr hz⟩
    have hd' : Dense {w : (F h).Sphere | ∃ T : ℝ, 0 < T ∧ (F h).flow T w = w} := by
      rw [he]
      exact h.dense_periodic_rescale hh hpos
    exact (F h).close_at_fixed_metric hd' u
  rw [mem_preimage, h0] at hpre
  obtain ⟨k, hk, hlim⟩ := mem_closure_iff_seq_limit.mp hpre
  have hr (j : ℕ) : ∃ T : ℝ, 0 < T ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
      ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow T u = u := by
    obtain ⟨u, hu, T, hT, hr⟩ := hk j
    refine ⟨T, hT, ?_, u, hu, hr⟩
    rw [← hu]
    exact (k j).unit_inner u
  choose T hT using hr
  exact ⟨k, T, hlim, hT⟩

end Grassmannian
