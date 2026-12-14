-- Ported from formalization/GrassmannianEquidistribution/Topology/Diagonal.lean (last changed 7f9e95840, sha256 ddd842bf5f5c8ffbbcd9fa5d83838518fc229afbd9b33832b37b460df1316945).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Analysis.SpecificLimits.Basic

/-! # Successive perturbations with a convergent diagonal -/

@[expose] public section

open Filter TopologicalSpace
open scoped Topology

namespace GrassmannianEquidistribution

/-- In each row take one step near the current point. No invariant metric
or norm on the space of perturbations is needed. -/
theorem convergent_diagonal_steps {X : Type*} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] (x : X) (f : ℕ → ℕ → X → X)
    (h : ∀ i y, Tendsto (fun n ↦ f i n y) atTop (𝓝 y)) :
    ∃ (k : ℕ → ℕ) (u : ℕ → X) (z : X), Tendsto k atTop atTop ∧
      u 0 = x ∧ (∀ i, u (i+1) = f i (k i) (u i)) ∧ Tendsto u atTop (𝓝 z) := by
  let _ := completelyMetrizableMetric X
  have := complete_completelyMetrizableMetric X
  have he (i : ℕ) (y : X) : ∃ n ≥ i, dist y (f i n y) ≤ (1 / 2 : ℝ) ^ i := by
    have ht := (h i y).eventually (Metric.ball_mem_nhds _ (show 0 < (1 / 2 : ℝ) ^ i by positivity))
    obtain ⟨n,hn,hs⟩ := ((eventually_ge_atTop i).and ht).exists
    exact ⟨n,hn,by rw [dist_comm]; exact (Metric.mem_ball.mp hs).le⟩
  choose k hk hs using he
  let u : ℕ → X := Nat.rec x fun i y ↦ f i (k i y) y
  have hu : CauchySeq u := cauchySeq_of_le_geometric (1 / 2) 1 (by norm_num)
    fun i ↦ by rw [one_mul]; exact hs i (u i)
  obtain ⟨z,hz⟩ := cauchySeq_tendsto_of_complete hu
  exact ⟨fun i ↦ k i (u i),u,z,tendsto_atTop_mono (fun i ↦ hk i (u i)) tendsto_id,
    rfl,fun _ ↦ rfl,hz⟩

end GrassmannianEquidistribution
