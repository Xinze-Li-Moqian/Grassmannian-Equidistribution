-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/LocalInverse.lean (last changed 7f9e95840c, sha256 c7654619ac259acbc3b407e640ab1517faafca5b76fef5ef3b7cfdf05fc1b773).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Topology.OpenPartialHomeomorph.Continuity

/-! # Local inverses given by identities of germs -/

@[expose] public section

open Set Filter
open scoped Topology

namespace GrassmannianEquidistribution

theorem local_homeomorph_of_germs {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} {g : B → A} {a : A} {b : B}
    (ha : f a = b)
    (hl : ∀ᶠ x in 𝓝 a, ContinuousAt f x ∧ g (f x) = x)
    (hr : ∀ᶠ y in 𝓝 b, ContinuousAt g y ∧ f (g y) = y) :
    ∃ e : OpenPartialHomeomorph A B, a ∈ e.source ∧ ⇑e = f ∧ ⇑e.symm = g := by
  obtain ⟨U,hU,hu,ha'⟩ := mem_nhds_iff.mp hl
  obtain ⟨V,hV,hv,hb⟩ := mem_nhds_iff.mp hr
  let e : OpenPartialHomeomorph A B := {
    toFun := f
    invFun := g
    source := U ∩ f ⁻¹' V
    target := V ∩ g ⁻¹' U
    map_source' := fun x h ↦ ⟨h.2,show g (f x) ∈ U by rw [(hU h.1).2]; exact h.1⟩
    map_target' := fun y h ↦ ⟨h.2,show f (g y) ∈ V by rw [(hV h.1).2]; exact h.1⟩
    left_inv' := fun _ h ↦ (hU h.1).2
    right_inv' := fun _ h ↦ (hV h.1).2
    open_source := isOpen_iff_mem_nhds.mpr fun _ h ↦ inter_mem (hu.mem_nhds h.1)
      ((hU h.1).1.preimage_mem_nhds (hv.mem_nhds h.2))
    open_target := isOpen_iff_mem_nhds.mpr fun _ h ↦ inter_mem (hv.mem_nhds h.1)
      ((hV h.1).1.preimage_mem_nhds (hu.mem_nhds h.2))
    continuousOn_toFun := fun _ h ↦ (hU h.1).1.continuousWithinAt
    continuousOn_invFun := fun _ h ↦ (hV h.1).1.continuousWithinAt }
  exact ⟨e,⟨ha',show f a ∈ V by rwa [ha]⟩,rfl,rfl⟩

end GrassmannianEquidistribution
