-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchGraph.lean (last changed 7f9e95840, sha256 25713bafd382cc9c5c0c8182bdb7f67aebe833953a84edd17424ff8f52bc9432).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Bounds
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Graph
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.BranchTails

/-! # The parameter-dependent graph describes precisely the immersed branch germ -/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

namespace EmbeddedFlow

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P

namespace SectionFamily

variable {F : EmbeddedFlow I j φ} (D : SectionFamily F)
variable {D} {T : ℝ → ℝ}

variable [IsManifold I 1 Z] [T2Space N] [RegularSpace N]

theorem Periodic.branch_graph (h : D.Periodic T) (hd : DiagonalSaddle (D.returns T 0)) :
    ∃ w : P → ℝ, w 0 = 0 ∧ ContDiffAt ℝ 1 w 0 ∧
      (∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ᶠ v : W in 𝓝 0,
      v.2 ∈ trappedStable (D.returns T v.1) r ↔ v.2.2 = w (v.1,v.2.1)) ∧
      ∀ᶠ v : W in 𝓝 0, v.2.2 = w (v.1,v.2.1) →
      ∀ c : ℝ → P, ContinuousAt c 0 → c 0 = v.2 →
        (StableBranch (φ v.1) (D.slice v.1 0) (D.slice v.1 ∘ c) ↔
          ∀ᶠ a in 𝓝 0, (c a).2 = w (v.1,(c a).1)) := by
  obtain ⟨w,h0,hc,hg,hu⟩ := Saddle.stable_graph h.differentiable h.returns_zero hd
  refine ⟨w,h0,hc,hg,?_⟩
  obtain ⟨r,⟨hp,hr⟩,hh⟩ := (((show ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < r from self_mem_nhdsWithin).and
    h.bounds).and hg).exists
  obtain ⟨δ,hδ,hg'⟩ := (((eventually_lt_nhds hp).filter_mono nhdsWithin_le_nhds).and hg).exists
  have ht : Tendsto (fun v : W ↦ (v.1,v.2.1)) (𝓝 0) (𝓝 0) :=
    continuousAt_fst.tendsto.prodMk_nhds continuousAt_snd.fst.tendsto
  have hs : Tendsto (@Prod.fst ℝ P) (𝓝 0) (𝓝 0) := continuousAt_fst.tendsto
  filter_upwards [hs.eventually D.fiber,hs.eventually h.trajectory,hs.eventually hr,
    hh.eventually_nhds,hg',ht.eventually hu] with v he hγ hbound hiff hsmall htail hg0 c hc' heq
  obtain ⟨e,_,hes,her⟩ := he
  obtain ⟨δ',hp',ht'⟩ := hγ
  let γ : (φ v.1).PeriodicTrajectory := ⟨D.slice v.1 0,T v.1,
    by rw [← ht']; exact δ'.period_pos,by rw [← ht',← hp']; exact δ'.apply_period,by
      rw [← hp']; exact δ'.exists_apply_ne⟩
  have hγT : γ.period = T v.1 := rfl
  have hid : e.poincare (T v.1) = D.returns T v.1 := D.poincare_eq hes her T
  have hw : ∀ᶠ a in 𝓝 0, c a ∈ trappedStable (D.returns T v.1) r ↔
      (c a).2 = w (v.1,(c a).1) := by
    have ht' : Tendsto (fun a ↦ (v.1,c a)) (𝓝 0) (𝓝 v) := by
      simpa only [heq,Prod.mk.eta] using
        (tendsto_const_nhds (x := v.1)).prodMk_nhds hc'.tendsto
    exact ht'.eventually hiff
  have hb := hsmall.mpr hg0
  have hlt : ∀ n : ℕ, ‖(D.returns T v.1)^[n] (c 0)‖ < r := by
    rw [heq]; exact fun n ↦ (hb.1 n).trans_lt hδ
  have hlim : Tendsto (fun n : ℕ ↦ (D.returns T v.1)^[n] (c 0)) atTop (𝓝 0) := by
    rw [heq]; exact hb.2
  have hstep : ∀ y : P, ‖y‖ ≤ r → ContinuousAt (e.poincare γ.period) y ∧
      ∃ t ∈ Icc (γ.period/2) (2*γ.period), e.slice (e.poincare γ.period y) =
        φ v.1 t (e.slice y) := by
    rwa [hγT,hid,hes]
  have hf : e.poincare γ.period = D.returns T v.1 := by rwa [hγT]
  rw [← hf] at hlt hlim
  rw [← hes,e.slice_zero]
  constructor
  · intro hc''
    have hh' := FlowCoordinates.trapped_germ_of_stable (γ := γ) (e := e) hstep hc' hlt hlim hc''
    rw [hf] at hh'
    exact (hw.and hh').mono fun _ h ↦ h.1.mp h.2
  · intro hgerm
    apply FlowCoordinates.stable_of_trapped_tails (γ := γ) (e := e) hstep hc' hlt
    intro ε hε
    obtain ⟨n,hn⟩ := htail ε hε
    refine ⟨n,?_⟩
    have hc'' : Tendsto (fun a ↦ (v.1,(c a).1)) (𝓝 0) (𝓝 (v.1,v.2.1)) := by
      rw [← heq]; exact tendsto_const_nhds.prodMk_nhds hc'.fst.tendsto
    filter_upwards [hgerm,hc''.eventually hn] with a ha hna
    rw [hf,show c a = ((c a).1,w (v.1,(c a).1)) from Prod.ext rfl ha]
    exact hna

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
