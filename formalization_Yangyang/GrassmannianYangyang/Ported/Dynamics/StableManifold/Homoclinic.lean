-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Homoclinic.lean (last changed 7f9e95840, sha256 105d44d194e911610aba3f842b640d2b5e22c51a484a44dcb3493eadcab09b32).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Crossing
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.BranchExistence
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Reverse
import Mathlib.Algebra.Field.Periodic

/-! # A transverse homoclinic of the continued periodic orbit -/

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

theorem center_tendsto (D : SectionFamily F) :
    Tendsto (fun s ↦ D.slice s 0) (𝓝 0) (𝓝 (D.slice 0 0)) :=
  D.slice_tendsto.comp (tendsto_id.prodMk_nhds tendsto_const_nhds)

variable [T2Space N]

/-- Exclude the *whole* moving periodic trajectory using a compact
time interval, including when the chosen period is a multiple. -/
theorem Periodic.off_orbit (h : D.Periodic T) {q : N}
    (ho : q ∉ (φ 0).orbit (D.slice 0 0))
    {z : ℝ → N} (hz : Tendsto z (𝓝 0) (𝓝 q)) :
    ∀ᶠ s in 𝓝 0, z s ∉ (φ s).orbit (D.slice s 0) := by
  have hsep : ∀ᶠ s in 𝓝 0, ∀ t ∈ Icc 0 (T 0 + 1), φ s t (D.slice s 0) ≠ z s := by
    apply isCompact_Icc.eventually_forall_of_forall_eventually
    intro t _
    have ht : Tendsto (fun v : ℝ × ℝ ↦ φ v.1 v.2 (D.slice v.1 0))
        (𝓝 (0,t)) (𝓝 (φ 0 t (D.slice 0 0))) :=
      F.tendsto_comp continuousAt_fst.tendsto continuousAt_snd.tendsto
        (D.center_tendsto.comp continuousAt_fst.tendsto)
    have hz' : Tendsto (fun v : ℝ × ℝ ↦ z v.1) (𝓝 (0,t)) (𝓝 q) :=
      hz.comp continuousAt_fst.tendsto
    have hne : (φ 0 t (D.slice 0 0),q) ∈ (Set.diagonal N)ᶜ := fun he ↦ ho ⟨t,he⟩
    exact (ht.prodMk_nhds hz').eventually (isClosed_diagonal.isOpen_compl.mem_nhds hne)
  filter_upwards [hsep,h.closes,h.eventually_pos,h.smooth.continuousAt.eventually
    (eventually_lt_nhds (show T 0 < T 0 + 1 by linarith))] with s hs he hp hb
  have hper : Function.Periodic (fun t ↦ φ s t (D.slice s 0)) (T s) := by
    intro t
    change φ s (t+T s) (D.slice s 0) = _
    rw [(φ s).map_add,he]
  rintro ⟨t,ht⟩
  obtain ⟨y,hy,hye⟩ := hper.exists_mem_Ico₀ hp t
  exact hs y ⟨hy.1,(hy.2.trans hb).le⟩ (hye.symm.trans ht)

variable [IsManifold I 1 Z] [RegularSpace N]

theorem Periodic.homoclinic (h : D.Periodic T)
    (hd : DiagonalSaddle (D.returns T 0))
    {q : N} (ho : q ∉ (φ 0).orbit (D.slice 0 0))
    (hs : Approaches (φ 0) (D.slice 0 0) q atTop)
    (hu : Approaches (φ 0) (D.slice 0 0) q atBot)
    (ht : TransverseBranches I j (φ 0) (D.slice 0 0) (D.slice 0 0) q) :
    ∀ᶠ s in 𝓝 0, ∃ z : N, z ∉ (φ s).orbit (D.slice s 0) ∧
      Approaches (φ s) (D.slice s 0) z atTop ∧ Approaches (φ s) (D.slice s 0) z atBot ∧
        TransverseBranches I j (φ s) (D.slice s 0) (D.slice s 0) z := by
  obtain ⟨B⟩ := h.coordinates hd hs ho
  have hrev : Approaches (φ 0).reverse (D.slice 0 0) q atTop := by
    unfold Approaches at hu ⊢
    rw [Flow.orbit_reverse]
    exact (hu.comp tendsto_neg_atTop_atBot).congr fun t ↦ by simp [Flow.reverse_apply]
  have h' : q ∉ (φ 0).reverse.orbit (D.flipped.slice 0 0) := by
    rwa [flipped_center,Flow.orbit_reverse]
  rw [← D.flipped_center 0] at hrev
  obtain ⟨U⟩ := h.flipped.coordinates (h.flipped_saddle hd) hrev h'
  have he : (fun s ↦ D.flipped.slice s 0) = (fun s ↦ D.slice s 0) :=
    funext D.flipped_center
  rw [he] at U
  obtain ⟨z,_,hz,hb⟩ := B.crossing U ht
  filter_upwards [h.off_orbit ho hz,hb] with s hs' hb'
  exact ⟨z s,hs',hb'⟩

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
