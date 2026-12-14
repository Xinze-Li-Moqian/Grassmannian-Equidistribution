-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/LiftBranch.lean (last changed 7f9e95840c, sha256 9a7da92a30e5fbd5ca560ffe29abf3d32318a3dd411b0258cdd75d871bfb0d25).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.CoveringTube

/-! # Transport of the topology on immersed weak branches -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {φ : Flow ℝ X} {ψ : Flow ℝ Y}
  {π : X → Y} {p : X}

variable (hc : Continuous π) (hf : ∀ t z, π (φ t z) = ψ t (π z))
include hc hf

theorem orbit_tube_preimage {U : Set Y} (hu : U ∈ 𝓝ˢ (ψ.orbit (π p))) :
    π ⁻¹' U ∈ 𝓝ˢ (φ.orbit p) := by
  apply mem_nhdsSet_iff_forall.mpr
  rintro _ ⟨t,rfl⟩
  exact hc.continuousAt.preimage_mem_nhds
    (mem_nhdsSet_iff_forall.mp hu _ ⟨t,(hf t p).symm⟩)

theorem Approaches.project {l : Filter ℝ} {x : X} (h : Approaches φ p x l) :
    Approaches ψ (π p) (π x) l := by
  intro U hu
  have hw : ∀ᶠ t in l, π (φ t x) ∈ U := h (orbit_tube_preimage hc hf hu)
  change ∀ᶠ t in l, ψ t (π x) ∈ U
  exact hw.mono fun t ht ↦ (hf t x) ▸ ht

theorem StableBranch.project {c : ℝ → X} (h : StableBranch φ p c) :
    StableBranch ψ (π p) (π ∘ c) := by
  refine ⟨h.1.mono fun _ ha ↦ ha.project hc hf,?_⟩
  intro U hu
  obtain ⟨T,hT⟩ := h.2 _ (orbit_tube_preimage hc hf hu)
  refine ⟨T,hT.mono fun a ha t ht ↦ ?_⟩
  change ψ t (π (c a)) ∈ U
  rw [← hf]
  exact ha t ht

variable [T2Space X] [CompactSpace X] [T2Space Y]

/-- A downstairs branch through the projection of the crossing lifts to
the specified orbit, not merely to the union of the two orbits. Only
continuity at the crossing is used. -/
theorem lift_stable_branch {q : X} {c : ℝ → X} {b : ℝ → Y}
    (hp : IsCompact (φ.orbit p)) (hq : IsCompact (φ.orbit q))
    (hfib : π ⁻¹' ψ.orbit (π p) ⊆ φ.orbit p ∪ φ.orbit q)
    (ha : Approaches φ p (c 0) atTop) (hcont : ContinuousAt c 0)
    (he : π ∘ c =ᶠ[𝓝 0] b) (hb : StableBranch ψ (π p) b) :
    StableBranch φ p c := by
  obtain ⟨U,V,ho,hv,hd,hU,hV⟩ := separated_orbit_tubes hp hq
  have shrink : ∀ W ∈ 𝓝ˢ (φ.orbit p), ∃ D ∈ 𝓝ˢ (ψ.orbit (π p)),
      ∀ z ∈ U, π z ∈ D → z ∈ W := by
    intro W hw
    obtain ⟨A,hA,hpA,hAW⟩ := mem_nhdsSet_iff_exists.mp hw
    obtain ⟨D,hD,h⟩ := covering_tube hc (hA.union hv)
      (hfib.trans (hV.trans (union_subset_union hpA (Subset.rfl (s := V)))))
    exact ⟨D,hD,fun z hz hm ↦ hAW ((h hm).resolve_right (disjoint_left.mp hd hz))⟩
  have trap : ∃ T : ℝ, ∀ᶠ a in 𝓝 0, ∀ t ≥ T, φ t (c a) ∈ U := by
    obtain ⟨D,hD,h⟩ := covering_tube hc (ho.union hv)
      (hfib.trans (hV.trans (union_subset_union hU (Subset.rfl (s := V)))))
    obtain ⟨S,hS⟩ := hb.2 D hD
    obtain ⟨T,hT,hTS⟩ := ((ha.map fun _ hx ↦ ho.mem_nhds (hU hx)).and
      (eventually_ge_atTop S)).exists
    have hx : ContinuousAt (fun a ↦ φ T (c a)) 0 :=
      (show Continuous (φ T) by fun_prop).continuousAt.comp hcont
    refine ⟨T,?_⟩
    filter_upwards [hx.preimage_mem_nhds (ho.mem_nhds hT),hS,he] with a ha' hS' he'
    apply tail_in_component ho hv hd ha'
    intro t ht
    apply h
    rw [mem_preimage,hf,show π (c a) = b a from he']
    exact hS' t (hTS.trans ht)
  obtain ⟨T,hT⟩ := trap
  constructor
  · filter_upwards [hT,hb.1,he] with a ha' ha'' he'
    intro W hw
    obtain ⟨D,hD,h⟩ := shrink W hw
    change ∀ᶠ t in atTop, φ t (c a) ∈ W
    have htd : ∀ᶠ t in atTop, ψ t (b a) ∈ D := ha'' hD
    filter_upwards [eventually_ge_atTop T,htd] with t ht ht'
    apply h _ (ha' t ht)
    rwa [hf,show π (c a) = b a from he']
  · intro W hw
    obtain ⟨D,hD,h⟩ := shrink W hw
    obtain ⟨S,hS⟩ := hb.2 D hD
    refine ⟨max T S,?_⟩
    filter_upwards [hT,hS,he] with a ha' ha'' he' t ht
    apply h _ (ha' t (le_max_left _ _ |>.trans ht))
    rw [hf,show π (c a) = b a from he']
    exact ha'' t (le_max_right _ _ |>.trans ht)

end GrassmannianEquidistribution

