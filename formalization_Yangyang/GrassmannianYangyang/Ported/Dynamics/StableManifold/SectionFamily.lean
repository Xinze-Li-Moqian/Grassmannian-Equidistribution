-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/SectionFamily.lean (last changed 7f9e95840, sha256 0e8f904f357226accaf827cedbfee6b4af822657b1dd883584df8fff9318078f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.EmbeddedFlow

/-! # Transverse disks for a family of embedded flows -/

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

/-- A family of local sections, specified by two inverse germs.
The ambient map returns flight time followed by section coordinates. -/
structure SectionFamily (F : EmbeddedFlow I j φ) where
  slice : ℝ → P → N
  read : ℝ → Z → W
  smooth_slice : ContMDiffAt 𝓘(ℝ,W) I 1 (fun v : W ↦ j (slice v.1 v.2)) 0
  smooth_read : ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ,W) 1 (Function.uncurry read) (0,j (slice 0 0))
  encode : ∀ᶠ v : ℝ × W in 𝓝 0,
    read v.1 (j (φ v.1 v.2.1 (slice v.1 v.2.2))) = v.2
  decode : ∀ᶠ v : ℝ × N in 𝓝 (0,slice 0 0),
    φ v.1 (read v.1 (j v.2)).1 (slice v.1 (read v.1 (j v.2)).2) = v.2

namespace SectionFamily

variable {F : EmbeddedFlow I j φ} (D : SectionFamily F)

def coords (s : ℝ) (z : N) := D.read s (j z)
def locate (s : ℝ) (w : W) := φ s w.1 (D.slice s w.2)
def returns (T : ℝ → ℝ) (s : ℝ) (y : P) :=
  (D.coords s (φ s (T s) (D.slice s y))).2

theorem slice_tendsto : Tendsto (Function.uncurry D.slice) (𝓝 0) (𝓝 (D.slice 0 0)) :=
  F.embedding.tendsto_nhds_iff.mpr D.smooth_slice.continuousAt.tendsto

theorem coords_center : D.coords 0 (D.slice 0 0) = 0 := by
  have h := D.encode.self_of_nhds
  change D.read 0 (j (φ 0 0 (D.slice 0 0))) = 0 at h
  simpa only [Flow.map_zero,id_eq,coords] using h

theorem coords_tendsto : Tendsto (Function.uncurry D.coords) (𝓝 (0,D.slice 0 0)) (𝓝 0) := by
  have h := D.smooth_read.continuousAt.comp_of_eq
    (continuousAt_fst.prodMk (F.embedding.continuous.continuousAt.comp continuousAt_snd))
    (x := (0,D.slice 0 0)) rfl
  rw [← D.coords_center]
  exact h.tendsto

theorem smooth_returns {T : ℝ → ℝ} (ht : ContDiffAt ℝ 1 T 0)
    (h0 : φ 0 (T 0) (D.slice 0 0) = D.slice 0 0) :
    ContDiffAt ℝ 1 (Function.uncurry (D.returns T)) 0 := by
  have hf : ContMDiffAt 𝓘(ℝ,W) 𝓘(ℝ) 1 Prod.fst 0 :=
    contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
  have hs := F.smooth_comp hf (contMDiffAt_iff_contDiffAt.mpr
    (ht.comp (0 : W) contDiffAt_fst)) (x := Function.uncurry D.slice) D.smooth_slice
  have h := D.smooth_read.comp_of_eq (hf.prodMk hs) (Prod.ext rfl (congrArg j h0))
  exact (contMDiffAt_iff_contDiffAt.mp h).snd

variable [IsManifold I 1 Z]

theorem regular_near : ∀ᶠ s in 𝓝 0,
    MDifferentiableAt 𝓘(ℝ,P) I (j ∘ D.slice s) 0 ∧
      MDifferentiableAt I 𝓘(ℝ,W) (D.read s) (j (D.slice s 0)) := by
  have h : Tendsto (fun s : ℝ ↦ (s,(0 : P))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  have hc := tendsto_id.prodMk_nhds
    (F.embedding.continuous.continuousAt.tendsto.comp (D.slice_tendsto.comp h))
  filter_upwards [h.eventually ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp D.smooth_slice),
    hc.eventually ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp D.smooth_read)] with s hs hr
  refine ⟨?_,?_⟩
  · exact (hs.comp (0 : P) (contMDiffAt_iff_contDiffAt.mpr
      ((contDiffAt_const (c := s)).prodMk contDiffAt_id))).mdifferentiableAt one_ne_zero
  · exact (hr.comp (j (D.slice s 0))
      ((contMDiffAt_const (c := s)).prodMk contMDiffAt_id)).mdifferentiableAt one_ne_zero

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
