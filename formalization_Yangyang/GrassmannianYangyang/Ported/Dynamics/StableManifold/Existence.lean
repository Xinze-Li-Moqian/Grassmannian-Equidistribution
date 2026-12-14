-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Existence.lean (last changed 7f9e95840, sha256 89085f4bd36190b66caef8a9d17d1966ab89d8888a9d5e0a9111f6b3e30ceaf4).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.SectionFamily
public import GrassmannianYangyang.Ported.Dynamics.Flow.FlowBoxDerivative
import GrassmannianYangyang.Ported.Dynamics.StableManifold.ParameterInverse

/-! # Solving simultaneously for time and section coordinates -/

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

variable (F : EmbeddedFlow I j φ)
  {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [CompleteSpace B]

theorem section_of_disk {p : N} (A : Z → B)
    (ha : ContMDiffAt I 𝓘(ℝ,B) 1 A (j p))
    {U : Set N} (hu : U ∈ 𝓝 p) (hi : InjOn (A ∘ j) U)
    (L : W ≃L[ℝ] B) (ht : HasDerivAt (fun t ↦ A (j (φ 0 t p))) (L (1,0)) (0 : ℝ))
    (S : P → N) (h0 : S 0 = p) (hs : ContMDiffAt 𝓘(ℝ,P) I 1 (j ∘ S) 0)
    (he : ∀ᶠ y in 𝓝 0, A (j (S y)) = A (j p) + L (0,y)) :
    ∃ D : SectionFamily F, D.slice 0 0 = p := by
  let K := fun s : ℝ ↦ fun w : W ↦ A (j (φ s w.1 (S w.2)))
  have hk0 : K 0 0 = A (j p) := by simp [K,h0]
  have hsl : Tendsto S (𝓝 0) (𝓝 p) := by
    rw [← h0]
    exact F.embedding.tendsto_nhds_iff.mpr hs.continuousAt.tendsto
  have hk : ContDiffAt ℝ 1 (Function.uncurry K) 0 := by
    have hf : ContMDiffAt 𝓘(ℝ,ℝ × W) 𝓘(ℝ) 1 Prod.fst 0 :=
      contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
    have h := F.smooth_comp hf
      (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd.fst) (x := fun v : ℝ × W ↦ S v.2.2)
      (hs.comp_of_eq (x := (0 : ℝ × W)) (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd.snd) rfl)
    exact contMDiffAt_iff_contDiffAt.mp (ha.comp_of_eq h (by simp [h0]))
  have hd : HasFDerivAt (K 0) L.toContinuousLinearMap 0 := by
    have h : ContDiffAt ℝ 1 (K 0) 0 :=
      hk.comp (0 : W) (contDiffAt_const.prodMk contDiffAt_id)
    apply flowBox_derivative L (h.differentiableAt one_ne_zero)
    · simpa only [K,h0] using ht
    · rw [hk0]
      simpa only [K,Flow.map_zero,id_eq] using he
  obtain ⟨π,hπ,hc,hg⟩ := parameter_inverse hk hk0 hd
  have hae : Tendsto (A ∘ j) (𝓝 p) (𝓝 (A (j p))) :=
    ha.continuousAt.tendsto.comp F.embedding.continuous.continuousAt.tendsto
  let read : ℝ → Z → W := fun s z ↦ π (s,A z)
  have hr : ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ,W) 1 (Function.uncurry read) (0,j p) :=
    (contMDiffAt_iff_contDiffAt.mpr hc).comp_of_eq
      (contMDiffAt_fst.prodMk_space (ha.comp (0,j p) contMDiffAt_snd)) rfl
  have enc : ∀ᶠ v : ℝ × W in 𝓝 0, read v.1 (j (φ v.1 v.2.1 (S v.2.2))) = v.2 := by
    have hh : Tendsto (Function.uncurry K) (𝓝 0) (𝓝 (A (j p))) := by
      rw [← hk0]
      exact hk.continuousAt.tendsto
    have hh' := (continuousAt_fst.tendsto.prodMk_nhds hh).prodMk_nhds
      continuousAt_snd.tendsto
    exact (hh'.eventually hg).mono fun _ h ↦ h.mp rfl
  have dec : ∀ᶠ v : ℝ × N in 𝓝 (0,p),
      φ v.1 (read v.1 (j v.2)).1 (S (read v.1 (j v.2)).2) = v.2 := by
    have hh : Tendsto (fun v : ℝ × N ↦ (v.1,A (j v.2))) (𝓝 (0,p)) (𝓝 (0,A (j p))) :=
      continuousAt_fst.tendsto.prodMk_nhds (hae.comp continuousAt_snd.tendsto)
    have hpr : Tendsto (fun v : ℝ × N ↦ read v.1 (j v.2)) (𝓝 (0,p)) (𝓝 0) := by
      rw [← hπ]
      exact hc.continuousAt.tendsto.comp hh
    have ha' := F.tendsto_comp continuousAt_fst.tendsto (continuousAt_fst.tendsto.comp hpr)
      (hsl.comp (continuousAt_snd.tendsto.comp hpr))
    change Tendsto _ _ (𝓝 (φ 0 0 p)) at ha'
    rw [Flow.map_zero_apply] at ha'
    filter_upwards [(hh.prodMk_nhds hpr).eventually hg,ha' hu,
      continuousAt_snd.preimage_mem_nhds hu] with v hv hvu hu'
    exact hi hvu hu' (hv.mpr rfl)
  let D : SectionFamily F := {
    slice := fun _ ↦ S
    read := read
    smooth_slice := hs.comp_of_eq (x := (0 : W)) (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd) rfl
    smooth_read := by rwa [h0]
    encode := enc
    decode := by rwa [h0] }
  exact ⟨D,h0⟩

/-- A nonzero velocity in a regular embedded chart gives such a section. -/
theorem section_of_chart {p : N} (a : OpenPartialHomeomorph N B)
    (hp : p ∈ a.source) (A : Z → B) (he : ∀ z, a z = A (j z))
    (ha : ContMDiffAt I 𝓘(ℝ,B) 1 A (j p))
    (hs : ContMDiffAt 𝓘(ℝ,B) I 1 (j ∘ a.symm) (a p))
    (L : W ≃L[ℝ] B) (ht : HasDerivAt (fun t ↦ a (φ 0 t p)) (L (1,0)) (0 : ℝ)) :
    ∃ D : SectionFamily F, D.slice 0 0 = p := by
  let u := fun y : P ↦ a p + L (0,y)
  have hu : ContDiff ℝ 1 u := by unfold u; fun_prop
  have hu0 : u 0 = a p := by simp [u]
  have hut : Tendsto u (𝓝 0) (𝓝 (a p)) := by rw [← hu0]; exact hu.continuous.tendsto _
  refine F.section_of_disk A ha (a.open_source.mem_nhds hp) ?_ L ?_ (a.symm ∘ u) ?_ ?_ ?_
  · exact (show A ∘ j = a from funext fun z ↦ (he z).symm).symm ▸ a.injOn
  · simpa only [he] using ht
  · rw [Function.comp_apply,hu0,a.left_inv hp]
  · exact hs.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr hu.contDiffAt) hu0
  · filter_upwards [hut (a.open_target.mem_nhds (a.map_source hp))] with y hy
    rw [← he,← he,Function.comp_apply,a.right_inv hy]

end EmbeddedFlow
end GrassmannianEquidistribution
