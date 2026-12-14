-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Bounds.lean (last changed 7f9e95840, sha256 fd5713980fb46084d098549c8adda38b7349547c1397b5ea85dc9691c8f6b2bd).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Periodic

/-! # Uniform passage bounds near the moving orbit -/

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

theorem Periodic.trajectory (h : D.Periodic T) :
    ∀ᶠ s in 𝓝 0, ∃ γ : (φ s).PeriodicTrajectory, γ.point = D.slice s 0 ∧ γ.period = T s := by
  have ht : Tendsto (fun s : ℝ ↦ (s,(0 : W))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [h.closes,h.eventually_pos,ht.eventually D.encode.eventually_nhds]
    with s hs hp he
  have hh : Tendsto (fun t : ℝ ↦ (s,t,(0 : P))) (𝓝[>] 0) (𝓝 (s,0)) :=
    tendsto_const_nhds.prodMk_nhds (tendsto_nhdsWithin_of_tendsto_nhds
      (tendsto_id.prodMk_nhds tendsto_const_nhds))
  obtain ⟨t,ht',heq⟩ := ((show ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t from self_mem_nhdsWithin).and
    (hh.eventually he)).exists
  have hx : φ s t (D.slice s 0) ≠ D.slice s 0 := by
    intro h'
    have he0 := he.self_of_nhds
    change D.read s (j (φ s 0 (D.slice s 0))) = 0 at he0
    change D.read s (j (φ s t (D.slice s 0))) = (t,0) at heq
    rw [Flow.map_zero_apply] at he0
    rw [h',he0] at heq
    exact ht'.ne (congrArg Prod.fst heq)
  exact ⟨⟨D.slice s 0,T s,hp,hs,t,hx⟩,rfl,rfl⟩

theorem Periodic.step (h : D.Periodic T) :
    ∀ᶠ v : W in 𝓝 0, ContinuousAt (D.returns T v.1) v.2 ∧
      ∃ t ∈ Icc (T v.1/2) (2*T v.1), D.slice v.1 (D.returns T v.1 v.2) =
        φ v.1 t (D.slice v.1 v.2) := by
  let q := fun v : W ↦ φ v.1 (T v.1) (D.slice v.1 v.2)
  let τ := fun v ↦ T v.1 - (D.coords v.1 (q v)).1
  have ht : Tendsto (fun v : W ↦ T v.1) (𝓝 0) (𝓝 (T 0)) :=
    h.smooth.continuousAt.tendsto.comp continuousAt_fst.tendsto
  have hq : Tendsto q (𝓝 0) (𝓝 (D.slice 0 0)) := by
    have hq' := F.tendsto_comp (continuousAt_fst.tendsto (x := (0 : W))) ht D.slice_tendsto
    rw [show (0 : W).1 = 0 from rfl,h.closes.self_of_nhds] at hq'
    exact hq'
  have hm := continuousAt_fst.tendsto.prodMk_nhds hq
  have hτ : Tendsto τ (𝓝 0) (𝓝 (T 0)) := by
    have hc : Tendsto (fun v ↦ (D.coords v.1 (q v)).1) (𝓝 0) (𝓝 0) :=
      continuousAt_fst.tendsto.comp (D.coords_tendsto.comp hm)
    simpa only [sub_zero] using! ht.sub hc
  filter_upwards [hm.eventually D.decode,h.differentiable.eventually (by simp),
    (ht.div_const 2).eventually_lt hτ (by linarith [h.positive]),
    hτ.eventually_lt (ht.const_mul 2) (by linarith [h.positive])] with v hv hc hl hu
  refine ⟨hc.continuousAt.comp_of_eq (continuousAt_const.prodMk continuousAt_id) rfl,
    τ v,⟨hl.le,hu.le⟩,?_⟩
  change φ v.1 (D.coords v.1 (q v)).1 (D.slice v.1 (D.returns T v.1 v.2)) = q v at hv
  have he := congrArg (φ v.1 (-(D.coords v.1 (q v)).1)) hv
  rw [← (φ v.1).map_add,neg_add_cancel,Flow.map_zero_apply] at he
  refine he.trans ?_
  rw [show τ v = -(D.coords v.1 (q v)).1 + T v.1 by unfold τ; ring,(φ v.1).map_add]

theorem Periodic.bounds (h : D.Periodic T) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ᶠ s in 𝓝 0, ∀ y : P, ‖y‖ ≤ r →
      ContinuousAt (D.returns T s) y ∧
      ∃ t ∈ Icc (T s/2) (2*T s), D.slice s (D.returns T s y) = φ s t (D.slice s y) := by
  obtain ⟨δ,hδ,hh⟩ := Metric.eventually_nhds_iff_ball.mp h.step
  filter_upwards [(eventually_lt_nhds hδ).filter_mono nhdsWithin_le_nhds] with r hr
  filter_upwards [Metric.ball_mem_nhds (0 : ℝ) hδ] with s hs y hy
  exact hh (s,y) (mem_ball_zero_iff.mpr (by
    rw [Prod.norm_def]
    exact max_lt (mem_ball_zero_iff.mp hs) (hy.trans_lt hr)))

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
