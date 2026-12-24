module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.GDelta.Basic

/-! The Baire argument for a common set of closable rays in one conformal class. -/

@[expose] public section

open Set TopologicalSpace

namespace Grassmannian

/-- The open dense unions of periodic rays over metric neighborhoods give
one dense Gδ of rays with periodic witnesses arbitrarily close to every metric. -/
theorem exists_common_closable_rays {X Y : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] [TopologicalSpace Y] [BaireSpace Y] (per : X → Set Y)
    (hopen : ∀ W : Set X, IsOpen W → IsOpen {y | ∃ x ∈ W, y ∈ per x})
    (hdense : ∀ W : Set X, IsOpen W → W.Nonempty → Dense {y | ∃ x ∈ W, y ∈ per x}) :
    ∃ D : Set Y, Dense D ∧ IsGδ D ∧
      ∀ y ∈ D, ∀ x : X, x ∈ closure {z | y ∈ per z} := by
  obtain ⟨b, hb, -, hbasis⟩ := exists_countable_basis X
  let windows : Set (Set X) := {W | W ∈ b ∧ W.Nonempty}
  have hw : windows ⊆ b := fun _ hW ↦ hW.1
  have : Countable windows := (hb.mono hw).to_subtype
  let rays : windows → Set Y := fun W ↦ {y | ∃ x ∈ W.val, y ∈ per x}
  have ho (W : windows) : IsOpen (rays W) := hopen W.val (hbasis.isOpen W.property.1)
  have hd (W : windows) : Dense (rays W) := hdense W.val (hbasis.isOpen W.property.1) W.property.2
  refine ⟨⋂ W, rays W, dense_iInter_of_isOpen ho hd, IsGδ.iInter_of_isOpen ho, ?_⟩
  intro y hy x
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨W, hW, hxW, hWU⟩ := hbasis.mem_nhds_iff.mp (hU.mem_nhds hx)
  obtain ⟨z, hzW, hyz⟩ := mem_iInter.mp hy (⟨W, hW, ⟨x, hxW⟩⟩ : windows)
  exact ⟨z, hWU hzW, hyz⟩

end Grassmannian
