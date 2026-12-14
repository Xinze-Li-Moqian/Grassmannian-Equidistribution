-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/RegularSection.lean (last changed 7f9e95840, sha256 dbb5bb538ce63712f7726eb0e3e90e8f5a67b7f0ec281594489e8e87d6622982).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.SectionFamily
import GrassmannianYangyang.Ported.Dynamics.StableManifold.LocalInverse

/-! # Regular transverse coordinates in each nearby fiber -/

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

theorem locate_zero (s : ℝ) : D.locate s 0 = D.slice s 0 := by
  change φ s 0 (D.slice s 0) = _
  rw [Flow.map_zero]
  rfl

theorem coords_slice :
    ∀ᶠ u : W in 𝓝 0, D.coords u.1 (D.slice u.1 u.2) = (0,u.2) := by
  have ht : Tendsto (fun u : W ↦ (u.1,(0 : ℝ),u.2)) (𝓝 0) (𝓝 0) :=
    continuousAt_fst.tendsto.prodMk_nhds
      (tendsto_const_nhds.prodMk_nhds continuousAt_snd.tendsto)
  filter_upwards [ht.eventually D.encode] with u hu
  simpa only [coords,Flow.map_zero,id_eq] using hu

variable [IsManifold I 1 Z]

theorem fiber_laws : ∀ᶠ s in 𝓝 0,
    (∀ᶠ x in 𝓝 (D.slice s 0), ContinuousAt (D.coords s) x ∧
      D.locate s (D.coords s x) = x) ∧
    (∀ᶠ w in 𝓝 (0 : W), ContinuousAt (D.locate s) w ∧ D.coords s (D.locate s w) = w) := by
  have hsl := (contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp D.smooth_slice
  have hre := (contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp D.smooth_read
  have hl : ∀ᶠ v : ℝ × N in 𝓝 (0,D.slice 0 0), ContinuousAt (D.coords v.1) v.2 ∧
      D.locate v.1 (D.coords v.1 v.2) = v.2 := by
    have ht : Tendsto (fun v : ℝ × N ↦ (v.1,j v.2)) (𝓝 (0,D.slice 0 0))
        (𝓝 (0,j (D.slice 0 0))) := (continuous_fst.prodMk
          (F.embedding.continuous.comp continuous_snd)).tendsto _
    filter_upwards [D.decode,ht.eventually hre] with v hv hvr
    exact ⟨hvr.continuousAt.comp_of_eq (continuousAt_const.prodMk
      F.embedding.continuous.continuousAt) rfl,hv⟩
  have hr : ∀ᶠ v : ℝ × W in 𝓝 0, ContinuousAt (D.locate v.1) v.2 ∧
      D.coords v.1 (D.locate v.1 v.2) = v.2 := by
    have ht : Tendsto (fun v : ℝ × W ↦ (v.1,v.2.2)) (𝓝 0) (𝓝 0) :=
      continuousAt_fst.tendsto.prodMk_nhds continuousAt_snd.snd.tendsto
    filter_upwards [D.encode,ht.eventually hsl] with v hv hvs
    refine ⟨F.continuous_comp (s := fun _ ↦ v.1) (x := fun w : W ↦ D.slice v.1 w.2)
      continuousAt_const continuousAt_fst ?_,hv⟩
    exact F.embedding.isInducing.continuousAt_iff.mpr
      (hvs.continuousAt.comp_of_eq (continuousAt_const.prodMk continuousAt_snd) rfl)
  have ht : Tendsto (fun s : ℝ ↦ (s,(0 : W))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  have hu : Tendsto (fun s : ℝ ↦ (s,D.slice s 0)) (𝓝 0) (𝓝 (0,D.slice 0 0)) :=
    tendsto_id.prodMk_nhds (D.slice_tendsto.comp
      (tendsto_id.prodMk_nhds tendsto_const_nhds))
  filter_upwards [ht.eventually hr.eventually_nhds,hu.eventually hl.eventually_nhds]
    with s hsr hsl'
  exact ⟨(continuousAt_const.prodMk continuousAt_id).eventually hsl',
    (continuousAt_const.prodMk continuousAt_id).eventually hsr⟩

theorem fiber : ∀ᶠ s in 𝓝 0, ∃ e : FlowCoordinates (φ s) (D.slice s 0) P,
    e.Regular I j ∧ e.slice = D.slice s ∧ ⇑e.toOpenPartialHomeomorph = D.coords s := by
  filter_upwards [D.fiber_laws,D.regular_near] with s h hr
  have ha := h.2.self_of_nhds.2
  rw [D.locate_zero] at ha
  obtain ⟨b,hb,he,hi⟩ := local_homeomorph_of_germs ha h.1 h.2
  let e : FlowCoordinates (φ s) (D.slice s 0) P := {
    toOpenPartialHomeomorph := b
    mem := hb
    center := (congrFun he _).trans ha
    time := by
      filter_upwards with w
      change b.symm w = φ s w.1 (b.symm (0,w.2))
      rw [hi]
      simp [locate] }
  have hf : e.slice = D.slice s := by
    ext y
    change b.symm (0,y) = _
    rw [hi]
    simp [locate]
  refine ⟨e,⟨by rw [hf]; exact hr.1,fun z ↦ (D.read s z).2,?_,?_⟩,hf,he⟩
  · exact (mdifferentiableAt_iff_differentiableAt.mpr
      (differentiableAt_snd (𝕜 := ℝ) (p := D.read s (j (D.slice s 0))))).comp _ hr.2
  · exact Eventually.of_forall fun x ↦ congrArg Prod.snd (congrFun he x)

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
