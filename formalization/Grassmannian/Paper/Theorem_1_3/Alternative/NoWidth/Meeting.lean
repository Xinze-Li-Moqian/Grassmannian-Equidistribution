module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Iteration

/-! Compare two levels for fixed initial phases. The slow time can depend
on the pair. For each fixed admissible slow time we let n tend to infinity. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

open DiscreteDrift

namespace Band

variable {g : SmoothMetric B M} (b : Band g)

local notation "G" => SmoothMetric B M

theorem offset_control (h : ℝ → G) {K : ℝ} (hK : 0 < K)
    (hV : ∀ᶠ s in 𝓝[>] (0:ℝ), ∀ p ∈ b.region,
      ‖b.field (timeStep g h) s p‖ ≤ K ∧
      b.F (b.tick p (s • b.field (timeStep g h) s p)) = g.radialFlow (h s) 1 (b.F p))
    {L ε : ℝ} (hL : 0 < L) (hsmall : L*K ≤ b.r/4) (hbound : L*K ≤ ε)
    {i : ℝ} (hi : i ∈ b.levels) (x : Phase) :
    let w := offset b.v (b.field (timeStep g h)) i x L
    ∀ᶠ n : ℕ in atTop, ‖w n‖ ≤ ε ∧ g.radialFlow (h (L/n)) (n:ℝ) (b.F (x,i)) =
      b.F (shift (x + wrap ((n:ℝ) • b.v)) i (w n)) := by
  intro w
  have ht : Tendsto (fun n : ℕ ↦ L/n) atTop (𝓝[>] (0:ℝ)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨tendsto_const_div_atTop_nhds_zero_nat L,?_⟩
    filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
    change 0 < L/(n:ℝ)
    exact div_pos hL (Nat.cast_pos.mpr hn)
  filter_upwards [ht.eventually hV,eventually_gt_atTop (0:ℕ)] with n hs hn
  have hn' : 0 < (n:ℝ) := by exact_mod_cast hn
  have he : (n:ℝ) * (L/n) * K = L*K := by rw [mul_div_cancel₀ L hn'.ne']
  have hstep := b.iterate_bound (g.radialFlow (h (L/n))) (L/n)
    (b.field (timeStep g h)) hK.le hs (div_pos hL hn').le
    (he.le.trans hsmall) hi x n le_rfl
  exact ⟨hstep.1.trans (he.le.trans hbound),hstep.2⟩

theorem meet [SecondCountableTopology M] (hs : PairStable g)
    (h : ℝ → G) (hp : b.RegularStep (timeStep g h)) (hh : Tendsto h (𝓝 0) (𝓝 g))
    {i j : ℝ} (hi : i ∈ b.levels) (hj : j ∈ b.levels) (x : Phase) :
    ∃ᶠ L : ℝ in 𝓝[>] 0, Tendsto (fun n ↦
      offset b.v (b.field (timeStep g h)) i x L n -
      offset b.v (b.field (timeStep g h)) j x L n) atTop (𝓝 0) := by
  obtain ⟨K,hK,hV⟩ := b.bounded_step h hp
  obtain ⟨ε,hε,hlim⟩ := b.pair_limit hs (b.level_lt hi) (b.level_lt hj) x x
  have hpos : 0 < min ((b.r/4)/K) (ε/K) :=
    lt_min (div_pos (by linarith [b.pos]) hK) (div_pos hε hK)
  apply Eventually.frequently
  filter_upwards [Ioo_mem_nhdsGT hpos] with L hL
  obtain ⟨h1,h2⟩ := lt_min_iff.mp hL.2
  have hm := ((lt_div_iff₀ hK).mp h1).le
  have hb := ((lt_div_iff₀ hK).mp h2).le
  exact hlim (fun n ↦ h (L/n)) (fun n ↦ (n:ℝ)) (fun n ↦ wrap ((n:ℝ) • b.v))
    (offset b.v (b.field (timeStep g h)) i x L)
    (offset b.v (b.field (timeStep g h)) j x L)
    (hh.comp (tendsto_const_div_atTop_nhds_zero_nat L))
    (b.offset_control h hK hV hL.1 hm hb hi x) (b.offset_control h hK hV hL.1 hm hb hj x)

end Band
end Grassmannian.NoWidth
