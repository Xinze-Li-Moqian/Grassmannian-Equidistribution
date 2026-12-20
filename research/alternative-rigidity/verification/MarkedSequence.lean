module

public import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
public import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureTests
public import Grassmannian.Geometry.Liouville.SegmentAverage
import all Grassmannian.Paper.Preliminaries.ExtendTests
import TauCeti.Dynamics.Flow.PeriodBound
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-! # One nondegenerate trajectory sequence with nested prefixes

Choose each approximating marked trajectory only once. For the j-th
trajectory, require summably small errors in its period and in the
arclength integrals of the first j+1 members of a dense sequence of
base tests. The total marked length diverges by the uniform period bound.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set Module Real TopologicalSpace
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric TauCeti.MetricCInfty

namespace Grassmannian.Surfaces.Alternative

private def prefixSum (u : ℕ → ℝ) (n : ℕ) : ℝ := ∑ j ∈ Finset.range (n + 1), u j

private theorem prefixSum_error {a b c : ℕ → ℝ}
    (hs : Summable (fun j ↦ b j - a j)) (hc : Tendsto (prefixSum c) atTop atTop) :
    Tendsto (fun n ↦ (prefixSum b n - prefixSum a n) / prefixSum c n)
      atTop (𝓝 0) := by
  have he := (hs.hasSum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)).div_atTop hc
  simpa only [Function.comp_apply, prefixSum, Finset.sum_sub_distrib] using he

private theorem prefixRatio_of_summable {a b c d : ℕ → ℝ} {L : ℝ}
    (hs : Summable (fun j ↦ b j - a j)) (ht : Summable (fun j ↦ d j - c j))
    (hc : Tendsto (prefixSum c) atTop atTop) (hp : ∀ n, 0 < prefixSum c n)
    (he : Tendsto (fun n ↦ prefixSum a n / prefixSum c n) atTop (𝓝 L)) :
    Tendsto (fun n ↦ prefixSum b n / prefixSum d n) atTop (𝓝 L) := by
  have hn : Tendsto (fun n ↦ prefixSum b n / prefixSum c n) atTop (𝓝 L) := by
    have h := he.add (prefixSum_error hs hc)
    rw [add_zero] at h
    exact h.congr (fun n ↦ by rw [← add_div, add_sub_cancel])
  have hd : Tendsto (fun n ↦ prefixSum d n / prefixSum c n) atTop (𝓝 1) := by
    have h := (prefixSum_error ht hc).add_const 1
    rw [zero_add] at h
    exact h.congr (fun n ↦ by rw [sub_div, div_self (hp n).ne', sub_add_cancel])
  have h := hn.div hd one_ne_zero
  rw [div_one] at h
  exact h.congr fun n ↦ div_div_div_cancel_right₀ (hp n).ne' _ _

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] {g : SmoothMetric B M}

/-- Recover the unnormalized arclength integral by multiplying the
continuous segment average by the marked time. -/
private theorem arclength_tendsto (g : SmoothMetric B M) (H : C(M, ℝ))
    (γ : g.flow.PeriodicTrajectory) (δ : ℕ → g.flow.PeriodicTrajectory)
    (hd : Tendsto (fun n ↦ ((δ n).point, (δ n).period)) atTop (𝓝 (γ.point, γ.period))) :
    Tendsto (fun n ↦ ∫ t in (0 : ℝ)..(δ n).period, H (g.base (g.flow t (δ n).point)))
      atTop (𝓝 (∫ t in (0 : ℝ)..γ.period, H (g.base (g.flow t γ.point)))) := by
  have hp : Tendsto (fun n ↦ (g, g.radial g (δ n).point, (δ n).period)) atTop
      (𝓝 (g, g.radial g γ.point, γ.period)) :=
    tendsto_const_nhds.prodMk_nhds
      ((((g.radial g).continuous.tendsto _).comp hd.fst_nhds).prodMk_nhds hd.snd_nhds)
  have he (β : g.flow.PeriodicTrajectory) :
      g.segmentAverage H (g, g.radial g β.point, β.period) * β.period =
        ∫ t in (0 : ℝ)..β.period, H (g.base (g.flow t β.point)) := by
    rw [g.segmentAverage_eq H g β.point β.period_pos, div_mul_cancel₀ _ β.period_pos.ne']
  simpa only [Function.comp_apply, he] using
    (((g.continuous_segmentAverage H).tendsto _).comp hp).mul hd.snd_nhds

private theorem periods_tendsto_atTop (g : SmoothMetric B M)
    (γ : ℕ → g.flow.PeriodicTrajectory) :
    Tendsto (prefixSum fun j ↦ (γ j).period) atTop atTop := by
  let _ : CompactSpace g.Sphere := g.sphere_compact
  obtain ⟨ε, hε, hbound⟩ := g.flow.exists_pos_period_le_closedOrbit g.exists_flow_ne
  have H : Tendsto (fun n : ℕ ↦ ((n + 1 : ℕ) : ℝ) * ε) atTop atTop :=
    (tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)).atTop_mul_const hε
  refine tendsto_atTop_mono (fun n ↦ ?_) H
  have hle : ∑ _j ∈ Finset.range (n + 1), ε ≤ prefixSum (fun j ↦ (γ j).period) n :=
    Finset.sum_le_sum fun j _ ↦ by
      simpa only [Flow.ClosedOrbit.period_mk] using hbound (Flow.ClosedOrbit.mk (γ j))
  simpa only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] using hle

variable [MeasurableSpace M] [BorelSpace M] [Nonempty M]

private theorem projected_of_denseSeq (g : SmoothMetric B M)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (F : ℕ → C(M, ℝ)) (hF : DenseRange F)
    (he : ∀ m, Tendsto (fun n ↦
      prefixSum (fun j ↦ ∫ t in (0 : ℝ)..(γ j).period,
        F m (g.base (g.flow t (γ j).point))) n / prefixSum (fun j ↦ (γ j).period) n)
      atTop (𝓝 (∫ x, F m x ∂(g.areaProbability : Measure M)))) :
    ProjectedEquidistributed γ g.base g.areaProbability := by
  intro H
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hδ : 0 < ε / 3 := by positivity
  obtain ⟨m, hm⟩ := Metric.denseRange_iff.mp hF H _ hδ
  have hu : ∀ x : M, dist (H x) (F m x) ≤ ε / 3 := fun x ↦
    (ContinuousMap.dist_apply_le_dist x).trans hm.le
  have hv : ∀ x : M, dist (F m x) (H x) ≤ ε / 3 := fun x ↦
    (dist_comm _ _).trans_le (hu x)
  filter_upwards [Metric.tendsto_nhds.mp (he m) _ hδ] with n hn
  have h₁ := cumulativeAvg_dist_le g γ H (F m) hu n
  have h₂ := probIntegral_dist_le g.areaProbability (F m) H hv
  exact (dist_triangle4 _ _ _ _).trans_lt
    ((add_lt_add_of_lt_of_le (add_lt_add_of_le_of_lt h₁ hn) h₂).trans_le (by linarith))

variable [SecondCountableTopology M]

/-- Each member of the new sequence may be required to lie in an
independently prescribed neighborhood of the corresponding phase-time
pair. All prefixes are prefixes of the very same sequence. -/
theorem MarkedApproximation.nondegenerateSequenceIn (ha : MarkedApproximation g)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (he : ProjectedEquidistributed γ g.base g.areaProbability)
    (U : ℕ → Set (g.Sphere × ℝ))
    (hU : ∀ j, U j ∈ 𝓝 ((γ j).point, (γ j).period)) :
    ∃ β : ℕ → g.flow.PeriodicTrajectory,
      (∀ j, g.NondegenerateReturn (β j).point (β j).period) ∧
      (∀ j, ((β j).point, (β j).period) ∈ U j) ∧
      Summable (fun j ↦ (β j).period - (γ j).period) ∧
      ProjectedEquidistributed β g.base g.areaProbability := by
  let F := denseSeq C(M, ℝ)
  let I (m : ℕ) (b : g.flow.PeriodicTrajectory) :=
    ∫ t in (0 : ℝ)..b.period, F m (g.base (g.flow t b.point))
  let ε (j : ℕ) := (1 / 2 : ℝ) ^ j
  have hε (j : ℕ) : 0 < ε j := by unfold ε; positivity
  have hsum : Summable ε := summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have chooseOne (j : ℕ) : ∃ b : g.flow.PeriodicTrajectory,
      g.NondegenerateReturn b.point b.period ∧ (b.point, b.period) ∈ U j ∧
      ‖b.period - (γ j).period‖ ≤ ε j ∧
      ∀ i ∈ Finset.range (j + 1), ‖I i b - I i (γ j)‖ ≤ ε j := by
    obtain ⟨δ, hnd, hd⟩ := ha.sequence (γ j).point (γ j).period_pos (γ j).apply_period
    have ht : ∀ᶠ k in atTop, ‖(δ k).period - (γ j).period‖ ≤ ε j := by
      filter_upwards [Metric.tendsto_nhds.mp hd.snd_nhds _ (hε j)] with k hk
      exact (dist_eq_norm _ _).symm.trans_le hk.le
    have hi : ∀ᶠ k in atTop, ∀ i ∈ Finset.range (j + 1),
        ‖I i (δ k) - I i (γ j)‖ ≤ ε j := by
      refine (eventually_all_finset _).mpr (fun i _ ↦ ?_)
      filter_upwards [Metric.tendsto_nhds.mp (arclength_tendsto g (F i) (γ j) δ hd) _
        (hε j)] with k hk
      exact (dist_eq_norm _ _).symm.trans_le hk.le
    have hm : ∀ᶠ k in atTop, ((δ k).point, (δ k).period) ∈ U j := hd (hU j)
    obtain ⟨k, hu, htk, hik⟩ := (hm.and (ht.and hi)).exists
    exact ⟨δ k, hnd k, hu, htk, hik⟩
  choose β hnd hu ht hi using chooseOne
  have hp : Summable (fun j ↦ (β j).period - (γ j).period) := hsum.of_norm_bounded ht
  refine ⟨β, hnd, hu, hp, projected_of_denseSeq g β F (denseRange_denseSeq _) (fun i ↦ ?_)⟩
  have hI : Summable (fun j ↦ I i (β j) - I i (γ j)) := by
    refine Summable.of_norm_bounded_eventually_nat hsum ?_
    filter_upwards [eventually_ge_atTop i] with j hj
    exact hi j i (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
  exact prefixRatio_of_summable hI hp (periods_tendsto_atTop g γ)
    (fun n ↦ Finset.sum_pos (fun j _ ↦ (γ j).period_pos)
      ⟨0, Finset.mem_range.mpr (Nat.succ_pos n)⟩) (he (F i))

theorem MarkedApproximation.nondegenerateSequence (ha : MarkedApproximation g)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (he : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ β : ℕ → g.flow.PeriodicTrajectory,
      (∀ j, g.NondegenerateReturn (β j).point (β j).period) ∧
      ProjectedEquidistributed β g.base g.areaProbability := by
  obtain ⟨β, hnd, _, _, hβ⟩ := ha.nondegenerateSequenceIn γ he (fun _ ↦ univ) (fun _ ↦ univ_mem)
  exact ⟨β, hnd, hβ⟩

#print axioms MarkedApproximation.nondegenerateSequenceIn
#print axioms MarkedApproximation.nondegenerateSequence

end Grassmannian.Surfaces.Alternative
