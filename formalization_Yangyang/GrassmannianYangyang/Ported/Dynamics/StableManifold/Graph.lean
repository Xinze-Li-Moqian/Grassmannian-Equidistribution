-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Graph.lean (last changed 7f9e95840, sha256 a78eeb794bcc6400bdc9688c94da1527e49950b6ea8b36c2027444e062463702).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.StableSequences

/-! # Stable graphs with a parameter

The radius in the graph characterization is chosen before the parameter.
Near each mark on the graph, entire tails enter any prescribed smaller ball
after a common finite number of iterates.
-/

@[expose] public section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Saddle

local notation "P" => ℝ × ℝ
local notation "K" => OnePoint ℕ
local notation "X" => C(K,P)

variable {R : ℝ → (ℝ × ℝ) → ℝ × ℝ}
local notation "U" => (ℝ × ℝ) × X

open Metric

private theorem limit_iterates {x : X} {F : P → P} {y : P}
    (hx : x (0 : ℕ) = y) (hr : ∀ n : ℕ, x (n+1 : ℕ) = F (x n))
    (hl : x OnePoint.infty = 0) :
    (∀ n : ℕ, F^[n] y = x n) ∧ Tendsto (fun n : ℕ ↦ F^[n] y) atTop (𝓝 0) := by
  have hi (n : ℕ) : F^[n] y = x n := by
    induction n with
    | zero => exact hx.symm
    | succ n ih => rw [Function.iterate_succ_apply',ih,hr]
  refine ⟨hi,?_⟩
  rw [← hl]
  exact (converges x).congr fun n ↦ (hi n).symm

private theorem uniform_tail {W : P → X} {u : P}
    (hc : ContinuousAt W u) (hl : W u OnePoint.infty = 0) {ε : ℝ} (he : 0 < ε) :
    ∃ n : ℕ, ∀ᶠ v in 𝓝 u, ∀ m ≥ n, ‖W v (m : ℕ)‖ ≤ ε := by
  have ht := converges (W u)
  rw [hl] at ht
  obtain ⟨n,hn⟩ := eventually_atTop.mp (ht.eventually (ball_mem_nhds _ (half_pos he)))
  refine ⟨n,?_⟩
  filter_upwards [hc.eventually (ball_mem_nhds _ (half_pos he))] with v hv m hm
  have h1 : dist (W v m) (W u m) ≤ ε / 2 := (ContinuousMap.dist_apply_le_dist _).trans
    (mem_ball.mp hv).le
  have h2 := (mem_ball.mp (hn m hm)).le
  rw [← dist_zero_right]
  exact (dist_triangle _ _ _).trans (by linarith)

theorem stable_graph (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : ∀ᶠ s in 𝓝 0, R s 0 = 0) (hd : DiagonalSaddle (R 0)) :
    ∃ w : P → ℝ, w 0 = 0 ∧ ContDiffAt ℝ 1 w 0 ∧
      (∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ᶠ v : ℝ × P in 𝓝 0,
        v.2 ∈ trappedStable (R v.1) r ↔ v.2.2 = w (v.1,v.2.1)) ∧
      ∀ᶠ u : P in 𝓝 0, ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, ∀ᶠ v in 𝓝 u,
        (R v.1)^[n] (v.2,w v) ∈ trappedStable (R v.1) ε := by
  obtain ⟨W,hW,hc,hu,hs⟩ := stable_sequences hR h0 hd
  let w : P → ℝ := fun u ↦ (W u (0 : ℕ)).2
  have ht := (ContinuousMap.evalCLM ℝ (M := P) (↑(0 : ℕ) : K)).contDiff.contDiffAt.comp
    (0 : P) hc
  refine ⟨w,by simp [w,hW],ht.snd,?_,?_⟩
  · obtain ⟨δ,hd',hδ⟩ := Metric.eventually_nhds_iff_ball.mp hu
    filter_upwards [self_mem_nhdsWithin,
      (eventually_lt_nhds hd').filter_mono nhdsWithin_le_nhds] with r hr hrd
    have hr' : 0 < r := hr
    have hl : Tendsto (fun v : ℝ × P ↦ (v.1,v.2.1)) (𝓝 0) (𝓝 0) :=
      continuousAt_fst.tendsto.prodMk_nhds continuousAt_snd.fst.tendsto
    have hw : Tendsto W (𝓝 0) (𝓝 0) := hW ▸ hc.continuousAt.tendsto
    filter_upwards [hl.eventually hs,hl.eventually (ball_mem_nhds 0 hd'),
      (hw.comp hl).eventually (ball_mem_nhds 0 hr')] with v hvs hv hvw
    let u := (v.1,v.2.1)
    constructor
    · intro hy
      let x := OnePoint.continuousMapMkNat (fun n : ℕ ↦ (R v.1)^[n] v.2) 0 hy.2
      have hx : ‖x‖ ≤ r := norm_le_of_nat hr'.le hy.1
      have hb : (u,x) ∈ ball (0 : U) δ := by
        rw [mem_ball_zero_iff,Prod.norm_def]
        exact max_lt (mem_ball_zero_iff.mp hv) (hx.trans_lt hrd)
      have he : W u = x :=
        (hδ _ hb).mpr ⟨rfl,fun n ↦ Function.iterate_succ_apply' (R v.1) n v.2⟩
      change _ = (W u (0 : ℕ)).2
      rw [he]
      rfl
    · intro he
      have hx : W u (0 : ℕ) = v.2 := Prod.ext hvs.1 he.symm
      obtain ⟨hi,ht'⟩ := limit_iterates hx hvs.2.1 hvs.2.2
      refine ⟨fun n ↦ ?_,ht'⟩
      rw [hi]
      exact ((W u).norm_coe_le_norm _).trans (mem_ball_zero_iff.mp hvw).le
  · filter_upwards [eventually_eventually_nhds.mpr hs,hc.eventually (by simp)] with u hu' hcu
    intro ε he
    obtain ⟨n,hn⟩ := uniform_tail hcu.continuousAt hu'.self_of_nhds.2.2 he
    refine ⟨n,?_⟩
    filter_upwards [hu',hn] with v hv hnv
    obtain ⟨hi,ht'⟩ := limit_iterates (show W v (0 : ℕ) = (v.2,w v) from Prod.ext hv.1 rfl)
      hv.2.1 hv.2.2
    constructor
    · intro m
      rw [← Function.iterate_add_apply,hi]
      exact hnv (m+n) (Nat.le_add_left ..)
    · exact (ht'.comp (tendsto_add_atTop_nat n)).congr fun m ↦ Function.iterate_add_apply ..

end GrassmannianEquidistribution.Saddle
