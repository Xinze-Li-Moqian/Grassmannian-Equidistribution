-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/ReturnGerm.lean (last changed 7f9e95840c, sha256 abe96f9bc9f3ff2709d8c62167b212176ef6d08d3fc51ab4b367aff94820b7e5).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.ReturnConjugacy

/-! # Identifying a variable-time Poincaré germ -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
variable {B : Type*} [TopologicalSpace B] [Zero B]

namespace FlowCoordinates

variable (e d : FlowCoordinates φ p B) {T : ℝ}

/-- Any continuous choice of hitting time with value T through the same
section yields the return defined by the fixed time map and projection. -/
theorem return_eq_of_hitting (hT : φ T p = p)
    {G : B → B} {δ : B → ℝ} (hg : Tendsto G (𝓝 0) (𝓝 0))
    (hδ : Tendsto δ (𝓝 0) (𝓝 T))
    (h : ∀ᶠ y in 𝓝 0, e.slice (G y) = φ (δ y) (e.slice y)) :
    G =ᶠ[𝓝 0] e.poincare T := by
  have ht : Tendsto (fun y ↦ (δ y - T,φ T (e.slice y))) (𝓝 0) (𝓝 (0,p)) := by
    simpa only [sub_self] using (hδ.sub (tendsto_const_nhds (x := T))).prodMk_nhds
      (e.end_tendsto hT)
  filter_upwards [hg.eventually e.project_slice,h,ht.eventually e.project_shift] with y hy hs hh
  change e.project (φ (δ y - T) (φ T (e.slice y))) = e.poincare T y at hh
  rw [← φ.map_add,sub_add_cancel,← hs,hy] at hh
  exact hh

end FlowCoordinates
end GrassmannianEquidistribution
