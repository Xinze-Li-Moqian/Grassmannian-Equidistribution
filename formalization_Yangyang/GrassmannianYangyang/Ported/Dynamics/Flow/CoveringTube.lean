-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/CoveringTube.lean (last changed 7f9e95840, sha256 1cf5a1f168a320e8a99fff7158c7c483f91745e4e2ec8bb88f8696aed4cc4635).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.Asymptotic
public import TauCeti.Dynamics.Flow.Basic
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Connected.Basic

/-! # Separating the two lifts of a periodic orbit

When the two marked lifts are in one orbit we use an empty second tube.
When they are on distinct orbits, connectedness of a time half-line
keeps an approaching trajectory on a specified sheet at large times.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {φ : Flow ℝ X} {ψ : Flow ℝ Y}
  {π : X → Y} {p : X}

theorem tail_in_component {U V : Set X} (ho : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) {T : ℝ} {x : X}
    (ha : φ T x ∈ U) (ht : ∀ t ≥ T, φ t x ∈ U ∪ V) :
    ∀ t ≥ T, φ t x ∈ U := by
  let f : ℝ → X := fun t ↦ φ t x
  have h : IsPreconnected (f '' Ici T) :=
    isPreconnected_Ici.image f (by fun_prop : Continuous f).continuousOn
  have hs : f '' Ici T ⊆ U ∪ V := image_subset_iff.mpr fun t hh ↦ ht t hh
  intro t h'
  exact h.subset_left_of_subset_union ho hv hd hs ⟨_,⟨T,le_rfl,rfl⟩,ha⟩ ⟨_,h',rfl⟩

theorem separated_orbit_tubes [T2Space X] {q : X}
    (hp : IsCompact (φ.orbit p)) (hq : IsCompact (φ.orbit q)) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ φ.orbit p ⊆ U ∧
      (φ.orbit p ∪ φ.orbit q) ⊆ φ.orbit p ∪ V := by
  by_cases h : φ.orbit p = φ.orbit q
  · exact ⟨univ,∅,isOpen_univ,isOpen_empty,disjoint_empty _,subset_univ _,by simp [h]⟩
  have hd : Disjoint (φ.orbit p) (φ.orbit q) := disjoint_left.mpr fun _ hx hy ↦
    h (((φ.orbit_eq_iff).mpr hx).symm.trans ((φ.orbit_eq_iff).mpr hy))
  obtain ⟨U,V,ho,hv,hu,hv',hdis⟩ := SeparatedNhds.of_isCompact_isCompact hp hq hd
  exact ⟨U,V,ho,hv,hdis,hu,union_subset_union_right _ hv'⟩

/-- Shrink a downstairs tube to control its full inverse image. -/
theorem covering_tube [CompactSpace X] [T2Space Y]
    (hc : Continuous π) {S : Set Y} {U : Set X} (ho : IsOpen U)
    (hs : π ⁻¹' S ⊆ U) : ∃ W ∈ 𝓝ˢ S, π ⁻¹' W ⊆ U := by
  refine ⟨(π '' Uᶜ)ᶜ,mem_nhdsSet_iff_exists.mpr ⟨_,(hc.isClosedMap _ ho.isClosed_compl).isOpen_compl,
    ?_,Subset.rfl⟩,?_⟩
  · rintro _ hx ⟨z,hz,rfl⟩
    exact hz (hs hx)
  · intro x hx
    by_contra hn
    exact hx ⟨x,hn,rfl⟩

end GrassmannianEquidistribution

