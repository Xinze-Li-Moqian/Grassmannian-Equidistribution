-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/LocalBranch.lean (last changed 7f9e95840, sha256 ec95c8a623316639f4221c125c205f7605e9c4cc3b5451e342d43019bc6040d1).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Flatten
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Transport

/-! # A local chart adapted to the chosen stable sheet -/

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

variable [IsManifold I 1 Z] (w : P → ℝ)

theorem sheet_branch (hg : ∀ᶠ v : W in 𝓝 0, v.2.2 = w (v.1,v.2.1) →
      ∀ c : ℝ → P, ContinuousAt c 0 → c 0 = v.2 →
        (StableBranch (φ v.1) (D.slice v.1 0) (D.slice v.1 ∘ c) ↔
          ∀ᶠ a in 𝓝 0, (c a).2 = w (v.1,(c a).1))) :
    ∀ᶠ v : ℝ × N in 𝓝 (0,D.slice 0 0), (D.sheetRead w v.1 (j v.2)).2.2 = 0 →
      ∀ c : ℝ → N, ContinuousAt c 0 → c 0 = v.2 →
        (StableBranch (φ v.1) (D.slice v.1 0) c ↔
          ∀ᶠ a in 𝓝 0, (D.sheetRead w v.1 (j (c a))).2.2 = 0) := by
  have ht := continuousAt_fst.tendsto.prodMk_nhds
    (continuousAt_snd.tendsto.comp D.coords_tendsto)
  have h' : Tendsto (fun v : ℝ × N ↦ (v.1,j v.2)) (𝓝 (0,D.slice 0 0))
      (𝓝 (0,j (D.slice 0 0))) :=
    (continuous_fst.prodMk (F.embedding.continuous.comp continuous_snd)).tendsto _
  filter_upwards [ht.eventually hg,D.decode.eventually_nhds,
    h'.eventually ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp D.smooth_read)]
    with v hv hd hr hz c hc h0
  let u := fun a ↦ D.coords v.1 (c a)
  have hu : ContinuousAt u 0 := hr.continuousAt.comp_of_eq
    (continuousAt_const.prodMk (F.embedding.continuous.continuousAt.comp hc))
    (by simp [h0])
  have he : Tendsto (fun a ↦ (v.1,c a)) (𝓝 0) (𝓝 v) := by
    simpa only [h0,Prod.mk.eta] using
      (tendsto_const_nhds (x := v.1)).prodMk_nhds hc.tendsto
  have hiff := stableBranch_iff_shift (φ := φ v.1) (p := D.slice v.1 0)
    (c := D.slice v.1 ∘ fun a ↦ (u a).2) (d := c) hu.fst
    ((he.eventually hd).mono fun _ h ↦ h.symm)
  refine hiff.symm.trans ?_
  have h := hv (sub_eq_zero.mp hz) (fun a ↦ (u a).2) hu.snd (by simp [u,h0,Function.uncurry])
  simpa only [sheetRead,flatten,sub_eq_zero] using! h

theorem local_branch (hw : w 0 = 0) (hc : ContDiffAt ℝ 1 w 0)
    (hg : ∀ᶠ v : W in 𝓝 0, v.2.2 = w (v.1,v.2.1) →
      ∀ c : ℝ → P, ContinuousAt c 0 → c 0 = v.2 →
        (StableBranch (φ v.1) (D.slice v.1 0) (D.slice v.1 ∘ c) ↔
          ∀ᶠ a in 𝓝 0, (c a).2 = w (v.1,(c a).1))) :
    ∀ᶠ z in 𝓝 (D.slice 0 0), (D.sheetRead w 0 (j z)).2.2 = 0 →
      Nonempty (BranchCoordinates F (fun s ↦ D.slice s 0) z) := by
  have ht : Tendsto (fun z ↦ ((0 : ℝ),z)) (𝓝 (D.slice 0 0)) (𝓝 (0,D.slice 0 0)) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  have hu : Tendsto (fun z ↦ ((0 : ℝ),j z)) (𝓝 (D.slice 0 0)) (𝓝 (0,j (D.slice 0 0))) :=
    tendsto_const_nhds.prodMk_nhds F.embedding.continuous.continuousAt.tendsto
  have hs := D.smooth_sheetRead w hc
  have hx : Tendsto (fun z ↦ ((0 : ℝ),D.sheetRead w 0 (j z))) (𝓝 (D.slice 0 0)) (𝓝 0) := by
    have h : Tendsto (fun z ↦ D.sheetRead w 0 (j z)) (𝓝 (D.slice 0 0)) (𝓝 0) := by
      rw [← D.sheetRead_center w hw]
      exact hs.continuousAt.tendsto.comp hu
    exact tendsto_const_nhds.prodMk_nhds h
  filter_upwards [ht.eventually (D.sheet_branch w hg).eventually_nhds,
    ht.eventually (D.sheet_decode w).eventually_nhds,
    hx.eventually (D.sheet_encode w hw hc).eventually_nhds,
    hu.eventually ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp hs),
    hx.eventually ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp
      (D.smooth_sheetBack w hw hc))] with z hb hd he hr hi hz
  exact ⟨⟨D.sheetRead w,D.sheetBack w,hz,hr,hi,he,hd,hb⟩⟩

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
