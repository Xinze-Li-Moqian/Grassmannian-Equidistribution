-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/StableSequences.lean (last changed 7f9e95840, sha256 6db55c23e252d169049ef93fe5826cb3fe263fafd0faf32e5a040d8652469a6d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Linearization
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Continuation
import TauCeti.Analysis.Calculus.ImplicitFunction.FixedPoint

/-! # Convergent forward orbits with prescribed stable coordinate -/

@[expose] public section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Saddle

local notation "P" => ℝ × ℝ
local notation "K" => OnePoint ℕ
local notation "X" => C(K,P)

variable {R : ℝ → (ℝ × ℝ) → ℝ × ℝ}
local notation "U" => (ℝ × ℝ) × X

/-- The entire positive orbit, including its limit, depends differentiably on
both parameters in the uniform norm. Only the small solutions are unique. -/
theorem stable_sequences (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : ∀ᶠ s in 𝓝 0, R s 0 = 0) (hd : DiagonalSaddle (R 0)) :
    ∃ W : P → X, W 0 = 0 ∧ ContDiffAt ℝ 1 W 0 ∧
      (∀ᶠ v : U in 𝓝 0, W v.1 = v.2 ↔
        (v.2 (0 : ℕ)).1 = v.1.2 ∧ ∀ n : ℕ, v.2 (n+1 : ℕ) = R v.1.1 (v.2 n)) ∧
      ∀ᶠ u : P in 𝓝 0, (W u (0 : ℕ)).1 = u.2 ∧
        (∀ n : ℕ, W u (n+1 : ℕ) = R u.1 (W u n)) ∧ W u OnePoint.infty = 0 := by
  have hi := isolated_fixedPoint hR h0 hd
  obtain ⟨a,b,_,ha,hb,hd⟩ := hd
  have hf := operator_fixed_iff (abs_pos.mp (zero_lt_one.trans hb)) hR
  have he : orbitOperator b R 0 = 0 := hf.self_of_nhds.mpr
    ⟨rfl,fun _ ↦ h0.self_of_nhds.symm⟩
  obtain ⟨W,hW,hc,hf'⟩ :=
    (operator_smooth b hR).exists_contDiffAt_and_eventually_apply_eq_iff_of_norm_lt_one
      one_ne_zero he (operator_partial_norm ha hb hR hd)
  change W 0 = 0 at hW
  change ContDiffAt ℝ 1 W 0 at hc
  have hu := (hf'.and hf).mono fun _ h ↦ h.1.symm.trans h.2
  refine ⟨W,hW,hc,hu,?_⟩
  have ht : Tendsto (fun u : P ↦ (u,W u)) (𝓝 0) (𝓝 0) := by
    simpa only [id_eq,hW,Prod.mk_zero_zero] using (tendsto_id (x := 𝓝 (0 : P))).prodMk_nhds
      hc.continuousAt.tendsto
  have hl : Tendsto (fun u : P ↦ (u.1,W u OnePoint.infty)) (𝓝 0) (𝓝 0) := by
    have hw := (ContinuousMap.evalCLM ℝ (M := P) (OnePoint.infty : K)).continuous.continuousAt.comp hc.continuousAt
    simpa only [Function.comp_def,hW,map_zero,Prod.fst_zero,Prod.mk_zero_zero] using!
      (continuousAt_fst.prodMk hw).tendsto
  filter_upwards [ht.eventually hu,hl.eventually hi,hl.eventually (hR.eventually (by simp))]
    with u hstep his hsu
  obtain ⟨hs,hr⟩ := hstep.mp rfl
  refine ⟨hs,hr,his ?_⟩
  have ht' := converges (W u)
  have hnext := ht'.comp (tendsto_add_atTop_nat 1)
  apply tendsto_nhds_unique _ hnext
  exact (hsu.continuousAt.tendsto.comp
    ((tendsto_const_nhds (x := u.1)).prodMk_nhds ht')).congr (fun n ↦ (hr n).symm)

end GrassmannianEquidistribution.Saddle
