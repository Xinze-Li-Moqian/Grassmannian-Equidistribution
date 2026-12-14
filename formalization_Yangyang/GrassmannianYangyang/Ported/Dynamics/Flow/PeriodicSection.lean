-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/PeriodicSection.lean (last changed 7f9e95840, sha256 c7a94b6baabfb945cdf622ec7a5088cd2e457d03905bbcae7bbae4e0436e9223).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.TransverseSection

/-! # A section at a periodic point isolates the marked orbit locally -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
variable {B : Type*} [TopologicalSpace B] [Zero B]

namespace FlowCoordinates

variable [T2Space N] (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point B)

/-- The orbit carries its circle topology, including when the indicated
period is not primitive. -/
theorem orbit_filter :
    map (fun t ↦ φ t γ.point) (𝓝 0) = 𝓝[φ.orbit γ.point] γ.point := by
  let f := fun t : ℝ ↦ (t : AddCircle γ.primitive.period)
  have ho : IsOpenMap f := QuotientAddGroup.isOpenMap_coe
  have h : Continuous f := QuotientAddGroup.continuous_mk
  have hi := (γ.primitive.continuous_circleMap.isClosedEmbedding
    γ.circleMap_primitive_injective).isEmbedding
  have he : (fun t ↦ φ t γ.point) = γ.primitive.circleMap ∘ f := by
    ext t
    simpa only [Flow.PeriodicTrajectory.point_primitive,Function.comp_apply,f] using
      (γ.primitive.circleMap_coe t).symm
  rw [he,← map_map,ho.map_nhds_eq h.continuousAt,hi.map_nhds_eq]
  simp [f]

theorem project_orbit_near :
    ∀ᶠ z in 𝓝 γ.point, z ∈ φ.orbit γ.point → e.project z = 0 := by
  change ∀ᶠ z in 𝓝 γ.point, z ∈ φ.orbit γ.point → z ∈ {w | e.project w = 0}
  rw [← mem_nhdsWithin_iff_eventually,← orbit_filter]
  exact e.project_orbit

/-- In a fixed neighborhood of the marked point, approach to the whole
orbit forces convergence of the section coordinate to zero. -/
theorem trap [RegularSpace N] :
    ∃ V ∈ 𝓝 γ.point, ∀ W ∈ 𝓝 (0 : B),
      {z | z ∈ V → e.project z ∈ W} ∈ 𝓝ˢ (φ.orbit γ.point) := by
  obtain ⟨V,hv,hc,hs⟩ := exists_mem_nhds_isClosed_subset
    (inter_mem (e.toOpenPartialHomeomorph.open_source.mem_nhds e.mem) e.project_orbit_near)
  refine ⟨V,hv,fun W hw ↦ mem_nhdsSet_iff_forall.mpr ?_⟩
  intro z hz
  by_cases h : z ∈ V
  · have he : e.project z = 0 := (hs h).2 hz
    have ht : ContinuousAt e.project z := (e.toOpenPartialHomeomorph.continuousAt (hs h).1).snd
    exact mem_of_superset (ht.preimage_mem_nhds (he.symm ▸ hw)) fun _ hx _ ↦ hx
  · exact mem_of_superset (hc.isOpen_compl.mem_nhds h) fun _ hx hy ↦ (hx hy).elim

end FlowCoordinates
end GrassmannianEquidistribution
