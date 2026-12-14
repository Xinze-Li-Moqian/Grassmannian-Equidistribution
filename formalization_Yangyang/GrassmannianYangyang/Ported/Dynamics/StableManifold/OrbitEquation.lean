-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/OrbitEquation.lean (last changed 7f9e95840c, sha256 35b425d998b125e0152de951f0d36440848aaa919433dddd5a56ef48e8b44914).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Sequence

/-! # The equation for forward orbits with prescribed stable coordinate -/

@[expose] public noncomputable section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Saddle

local notation "P" => ℝ × ℝ
local notation "K" => OnePoint ℕ
local notation "X" => C(K,P)

variable {R : ℝ → (ℝ × ℝ) → ℝ × ℝ}
local notation "U" => (ℝ × ℝ) × X

/-- The parameters are the family index and the prescribed first coordinate.
Only values near the zero sequence are used. -/
def orbitOperator (b : ℝ) (R : ℝ → P → P) (u : U) : X :=
  update b (u.1.2, ContinuousMap.mkD (fun i ↦ R u.1.1 (u.2 i)) 0, u.2)

theorem pointwise_maps (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ContDiffAt ℝ 1 (fun u : ℝ × X ↦
      ContinuousMap.mkD (fun i ↦ R u.1 (u.2 i)) (0 : X)) 0 ∧
    ∀ᶠ u : ℝ × X in 𝓝 0,
      ∀ i : K, ContinuousMap.mkD (fun i ↦ R u.1 (u.2 i)) (0 : X) i = R u.1 (u.2 i) := by
  obtain ⟨W,hW,ho,h0⟩ := mem_nhds_iff.mp (hR.eventually (by simp))
  have hs : ContDiffOn ℝ 1 (Function.uncurry R) W :=
    fun x hx ↦ (show ContDiffAt ℝ 1 (Function.uncurry R) x from hW hx).contDiffWithinAt
  have hw (i : K) : withParameter 0 i ∈ W := by rw [map_zero]; exact h0
  constructor
  · have h := (ContinuousMap.contDiffAt_mkD_comp 1 ho hs hw (0 : X)).comp
      (0 : ℝ × X) withParameter.contDiff.contDiffAt
    simpa only [Function.comp_def,withParameter_apply,Function.uncurry_apply_pair] using! h
  · have hh := withParameter.continuous.continuousAt.eventually
      (ContinuousMap.eventually_mapsTo isCompact_univ ho (fun t _ ↦ hw t))
    filter_upwards [hh] with u hu i
    have hc : Continuous (fun i ↦ R u.1 (u.2 i)) := by
      simpa only [Function.comp_def,withParameter_apply,Function.uncurry_apply_pair] using
        hs.continuousOn.comp_continuous (withParameter u).continuous (fun i ↦ hu (mem_univ i))
    rw [ContinuousMap.mkD_apply_of_continuous hc]

theorem operator_smooth (b : ℝ) (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ContDiffAt ℝ 1 (orbitOperator b R) 0 := by
  have ht : ContDiffAt ℝ 1 (fun u : U ↦ (u.1.1,u.2)) 0 :=
    (contDiffAt_fst.fst).prodMk contDiffAt_snd
  have hc := (pointwise_maps hR).1.comp (0 : U) ht
  exact (update b).contDiff.contDiffAt.comp _ (contDiffAt_fst.snd.prodMk
    (hc.prodMk contDiffAt_snd))

theorem operator_pointwise (b : ℝ) (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ∀ᶠ u : U in 𝓝 0,
      (orbitOperator b R u (0 : ℕ)).1 = u.1.2 ∧
      (∀ n : ℕ, (orbitOperator b R u (n+1 : ℕ)).1 = (R u.1.1 (u.2 n)).1) ∧
      (∀ n : ℕ, (orbitOperator b R u n).2 =
        (u.2 n).2 + b⁻¹ * ((u.2 (n+1 : ℕ)).2 - (R u.1.1 (u.2 n)).2)) := by
  have h : Tendsto (fun u : U ↦ (u.1.1,u.2)) (𝓝 0) (𝓝 0) :=
    continuousAt_fst.fst.tendsto.prodMk_nhds continuousAt_snd.tendsto
  filter_upwards [h.eventually (pointwise_maps hR).2] with u hu
  refine ⟨update_fst_zero ..,fun n ↦ ?_,fun n ↦ ?_⟩
  · unfold orbitOperator
    rw [update_fst_succ,hu]
  · unfold orbitOperator
    rw [update_snd,hu]

theorem operator_fixed_iff {b : ℝ} (hb : b ≠ 0)
    (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0) :
    ∀ᶠ u : U in 𝓝 0, orbitOperator b R u = u.2 ↔
      (u.2 (0 : ℕ)).1 = u.1.2 ∧ ∀ n : ℕ, u.2 (n+1 : ℕ) = R u.1.1 (u.2 n) := by
  filter_upwards [operator_pointwise b hR] with u hu
  obtain ⟨h0,h1,h2⟩ := hu
  constructor
  · intro h
    rw [h] at h0 h1 h2
    refine ⟨h0,fun n ↦ Prod.ext (h1 n) ?_⟩
    have ht := h2 n
    exact sub_eq_zero.mp ((mul_eq_zero.mp (add_left_cancel (ht.symm.trans (add_zero _).symm))).resolve_left
      (inv_ne_zero hb))
  · rintro ⟨h,hh⟩
    refine ext_nat fun n ↦ Prod.ext ?_ ?_
    · cases n with
      | zero => exact h0.trans h.symm
      | succ n => exact (h1 n).trans (congrArg Prod.fst (hh n).symm)
    · rw [h2,hh n,sub_self,mul_zero,add_zero]

end GrassmannianEquidistribution.Saddle
