module

public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Relative residual sets in the proof of `thm:main`

The two open pieces need not be dense individually. The residual
filters allow either piece to be empty.
-/

@[expose] public section

open Set Filter

namespace GrassmannianEquidistribution

variable {X : Type*} [TopologicalSpace X] {s : Set X} {P : X → Prop}

theorem residual_on_open (hs : IsOpen s) (h : ∀ᶠ x in residual X, P x) :
    ∀ᶠ x : s in residual s, P x :=
  (tendsto_residual_of_isOpenMap continuous_subtypeVal hs.isOpenMap_subtypeVal).eventually h

theorem residual_imp_of_subtype (h : ∀ᶠ x : s in residual s, P x) :
    ∀ᶠ x in residual X, x ∈ s → P x := by
  have hm : IsMeagre {x : s | ¬ P x} := by
    exact h.mono fun _ hx hn ↦ hn hx
  filter_upwards [hm.image_val] with x hx hxs
  by_contra hn
  exact hx ⟨⟨x, hxs⟩, hn, rfl⟩

theorem residual_of_compl_and_interior (hs : IsClosed s)
    (hc : ∀ᶠ x : ↥sᶜ in residual (↥sᶜ), P x)
    (ho : ∀ᶠ x : interior s in residual (interior s), P x) :
    ∀ᶠ x in residual X, P x := by
  have hd : Dense (frontier s)ᶜ := interior_eq_empty_iff_dense_compl.mp (interior_frontier hs)
  filter_upwards [residual_imp_of_subtype hc, residual_imp_of_subtype ho,
    residual_of_dense_open isClosed_frontier.isOpen_compl hd] with x h₁ h₂ hf
  by_cases hx : x ∈ s
  · exact h₂ (by_contra fun hn ↦ hf ⟨subset_closure hx, hn⟩)
  · exact h₁ hx

end GrassmannianEquidistribution
