module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Bases

/-!
# Generic approximation from open hitting conditions

Only the target needs a countable basis. The parameter space can be
arbitrary. A Baire assumption on it makes the resulting residual set dense.
-/

@[expose] public section

open TopologicalSpace Filter Set
open scoped Topology

namespace Grassmannian

/-- If each point of A can be matched by a point of B after arbitrarily
small parameter perturbations and hitting an open set by B persists,
then generically B approximates A without any change of parameter. -/
theorem residual_of_open_hits {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology Y] (A B : X → Set Y)
    (ho : ∀ W : Set Y, IsOpen W → IsOpen {x | ∃ y ∈ B x, y ∈ W})
    (hpert : ∀ x, ∀ y ∈ A x, x ∈ closure {x' | y ∈ B x'}) :
    ∀ᶠ x in residual X, A x ⊆ closure (B x) := by
  let H := fun W : Set Y ↦ {x | ∃ y ∈ B x, y ∈ W}
  obtain ⟨b,hb,_,hbase⟩ := exists_countable_basis Y
  have h : ∀ᶠ x in residual X, ∀ W ∈ b, x ∈ closure (H W) ↔ x ∈ H W :=
    (eventually_countable_ball hb).mpr fun W hW ↦
      eventuallyEqSet_iff.mp (closure_residualEq (ho W (hbase.isOpen hW)).isLocallyClosed)
  filter_upwards [h] with x hx y hy
  rw [mem_closure_iff]
  intro V hV hv
  obtain ⟨W,hW,hw,hWV⟩ := hbase.mem_nhds_iff.mp (hV.mem_nhds hv)
  have hsub : {x' | y ∈ B x'} ⊆ H W := fun _ hz ↦ ⟨y,hz,hw⟩
  have hm : x ∈ closure (H W) := closure_mono hsub (hpert x y hy)
  obtain ⟨z,hz,hzW⟩ := (hx W hW).mp hm
  exact ⟨z,hWV hzW,hz⟩

end Grassmannian
