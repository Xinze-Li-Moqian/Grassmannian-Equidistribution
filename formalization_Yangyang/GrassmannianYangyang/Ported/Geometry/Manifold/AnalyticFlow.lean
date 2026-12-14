-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/AnalyticFlow.lean (last changed 7f9e95840, sha256 eb4e7e7083f0408cbe3e3a37a6723571f10d0ab793c81ef546edb5dfb0cc83d9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Dynamics.Flow
public import Mathlib.Geometry.Manifold.ContMDiff.Constructions

/-! # From joint analyticity near time zero to analytic time maps -/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {E M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ω M]
  {φ : Flow ℝ M}

local notation "I" => 𝓘(ℝ, E)

theorem analytic_flow_maps
    (h : ∀ z, ContMDiffAt (𝓘(ℝ).prod I) I ω (fun p : ℝ × M ↦ φ p.1 p.2) (0,z))
    (t : ℝ) : ContMDiff I I ω (φ t) := by
  intro z
  have hnear (w : M) : ∀ᶠ a in 𝓝 ((0 : ℝ),w), ContMDiffAt I I ω (φ a.1) a.2 := by
    filter_upwards [(contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp (h w)] with a ha
    exact ha.comp_of_eq ((contMDiffAt_const (c := a.1)).prodMk contMDiffAt_id) rfl
  let P := fun s ↦ ContMDiffAt I I ω (φ s) z
  have step (r s : ℝ) (hs : ContMDiffAt I I ω (φ (s-r)) (φ r z)) (hr : P r) : P s := by
    have he : (φ (s-r)) ∘ (φ r) = φ s := funext fun y ↦ by
      rw [Function.comp_apply,← φ.map_add,sub_add_cancel]
    unfold P
    rw [← he]
    exact hs.comp z hr
  have hloc (r : ℝ) : ∀ᶠ s in 𝓝 r, P r ↔ P s := by
    have hf : Tendsto (fun s ↦ (s-r,φ r z)) (𝓝 r) (𝓝 (0,φ r z)) := by
      simpa using ((continuous_id.sub (continuous_const (y := r))).prodMk
        (continuous_const (y := φ r z))).tendsto r
    have hb : Tendsto (fun s ↦ (r-s,φ s z)) (𝓝 r) (𝓝 (0,φ r z)) := by
      have hc : Continuous (fun s ↦ (r-s,φ s z)) := by fun_prop
      simpa using hc.tendsto r
    filter_upwards [hf.eventually (hnear _),hb.eventually (hnear _)] with s hs hs'
    exact ⟨step r s hs,step s r hs'⟩
  have h0 : P 0 := by unfold P; rw [Flow.map_zero]; exact contMDiffAt_id
  exact (isPreconnected_univ.induction₂ (fun r s ↦ P r ↔ P s)
    (fun r _ ↦ (hloc r).filter_mono nhdsWithin_le_nhds)
    (fun _ _ _ _ _ _ ↦ Iff.trans) (fun _ _ _ _ ↦ Iff.symm)
    (mem_univ 0) (mem_univ t)).mp h0

end GrassmannianEquidistribution
