module

public import Optimization.Evolve
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn

/-!
# A one-test criterion for cumulative probability convergence

Positive costs can vary with each action and need not be bounded above.
The only divergence hypothesis is that every infinite play has infinite
total cost. In the application the compact nonsingular flow supplies this.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Greedy

theorem scalar_limit (T e : ℕ → ℝ) (hp : ∀ n, 0 < T n)
    (hd : Tendsto T atTop atTop) (hn : ∀ n, 0 ≤ e n)
    (h : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop,
      T (n+1) * e (n+1) ≤ T n * e n + (T (n+1) - T n) * ε) :
    Tendsto e atTop (𝓝 0) := by
  refine tendsto_order.mpr ⟨fun b hb ↦ Eventually.of_forall (fun n ↦ hb.trans_le (hn n)),
    fun ε hε ↦ ?_⟩
  obtain ⟨N,hN⟩ := eventually_atTop.mp (h _ (half_pos hε))
  have he : ∀ n ≥ N, T n * e n ≤ T N * e N + (T n - T N) * (ε / 2) := by
    intro n hi
    induction n,hi using Nat.le_induction with
    | base => simp
    | succ n hge ih => linarith only [ih,hN n hge]
  filter_upwards [eventually_ge_atTop N, hd.eventually
    (eventually_gt_atTop ((T N * e N) / (ε / 2)))] with n hi hs
  have ht := (div_lt_iff₀ (half_pos hε)).mp hs
  apply lt_of_mul_lt_mul_left _ (hp n).le
  linarith only [ht,he n hi,mul_pos (hp N) (half_pos hε)]

variable {M U : Type*} [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [T2Space M] [SecondCountableTopology M]
local notation "P" => ProbabilityMeasure M

/-- A single sequence whose cumulative probabilities converge at *all* indices.
This does not assert convergence of the individual observations. -/
theorem cumulative_of_single_test (a : P) (ν : U → P)
    (ℓ : U → ℝ) (h : ∀ u, 0 < ℓ u)
    (hd : ∀ s : ℕ → U, Tendsto (fun n ↦ ∑ j ∈ Finset.range n, ℓ (s j)) atTop atTop)
    (ho : Oracle a ν) :
    ∃ s : ℕ → U, Tendsto
      (cumulative (fun j ↦ h (s j)) (fun j ↦ ν (s j))) atTop (𝓝 a) := by
  obtain ⟨F,hF⟩ := exists_dense_seq C(M,ℝ)
  obtain ⟨rule,hr⟩ := choose_rule a F ν ℓ ho
  obtain ⟨u,-⟩ := ho 0 1 zero_lt_one
  obtain ⟨s,hs⟩ := construct ν ℓ h rule u
  let p := law ν ℓ h s
  let e := fun m ↦ pair a F m m
  have ht : Tendsto (total ℓ s) atTop atTop := (hd s).comp (tendsto_add_atTop_nat 1)
  have hh : Tendsto (e ∘ p) atTop (𝓝 0) := by
    apply scalar_limit (total ℓ s) _ (total_pos ℓ h s) ht (fun n ↦ pair_nonneg a F (p n))
    intro ε hε
    filter_upwards [(tendsto_inv_atTop_nhdsGT_zero.comp ht).eventually (hr ε hε)] with n hn
    have hj : score a F ν ℓ (total ℓ s n)⁻¹ (p n) (s (n+1)) < ε := by
      rw [hs]
      exact hn (p n)
    rw [show total ℓ s (n+1) - total ℓ s n = ℓ (s (n+1)) by rw [total_succ]; ring]
    exact energy_step ν ℓ h a F s n hε hj
  change ∃ s : ℕ → U, Tendsto (law ν ℓ h s) atTop (𝓝 a)
  refine ⟨s,tendsto_nhds_of_unique_mapClusterPt (fun m hm ↦ ?_)⟩
  have hc : Continuous e := (pair_continuous a F).comp (continuous_id.prodMk continuous_id)
  exact pair_zero a F hF m (eq_of_nhds_neBot
    ((hm.continuousAt_comp hc.continuousAt).clusterPt.mono hh))

end Grassmannian.Optimization.Greedy

