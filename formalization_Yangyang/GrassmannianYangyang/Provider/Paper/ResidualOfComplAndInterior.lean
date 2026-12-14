module

public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.BaireMeasurable

public section

open Filter Set

namespace GrassmannianYangyang.Provider

/-- A relative residual property holds at ambient residually many points of the subset. -/
private theorem eventually_residual_imp_of_subtype
    {X : Type*} [TopologicalSpace X] {s : Set X} {P : X → Prop}
    (h : ∀ᶠ x : s in residual s, P x.val) :
    ∀ᶠ x : X in residual X, x ∈ s → P x := by
  have hmeagre : IsMeagre {x : s | ¬ P x.val} :=
    h.mono fun _ hx hnot ↦ hnot hx
  filter_upwards [hmeagre.image_val] with x hx hxs
  by_contra hnot
  exact hx ⟨⟨x, hxs⟩, hnot, rfl⟩

/-- Glue the two relative residual predicates across a closed set's nowhere dense frontier. -/
theorem residualOfComplAndInterior
    {X : Type*} [TopologicalSpace X] {s : Set X} {P : X → Prop}
    (hs : IsClosed s)
    (hc : ∀ᶠ x : ↥sᶜ in residual (↥sᶜ), P x.val)
    (ho : ∀ᶠ x : interior s in residual (interior s), P x.val) :
    ∀ᶠ x : X in residual X, P x := by
  have hdense : Dense (frontier s)ᶜ :=
    interior_eq_empty_iff_dense_compl.mp (interior_frontier hs)
  filter_upwards [eventually_residual_imp_of_subtype hc,
    eventually_residual_imp_of_subtype ho,
    residual_of_dense_open isClosed_frontier.isOpen_compl hdense] with x hcompl hinter hfront
  by_cases hx : x ∈ s
  · exact hinter (by_contra fun hnot ↦ hfront ⟨subset_closure hx, hnot⟩)
  · exact hcompl hx

end GrassmannianYangyang.Provider
