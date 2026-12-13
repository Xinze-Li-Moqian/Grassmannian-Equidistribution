module

public import Mathlib.Topology.Baire.Lemmas
import GrassmannianYangyang.Provider.Paper.ResidualOfComplAndInterior

public section

open Filter Set

namespace GrassmannianYangyang

/-- A predicate that holds residually on the complement and interior of a closed set
holds residually on the ambient space (§6, lines 36–41). -/
theorem residualOfComplAndInterior
    {X : Type*} [TopologicalSpace X] {s : Set X} {P : X → Prop}
    (hs : IsClosed s)
    (hc : ∀ᶠ x : ↥sᶜ in residual (↥sᶜ), P x.val)
    (ho : ∀ᶠ x : interior s in residual (interior s), P x.val) :
    ∀ᶠ x : X in residual X, P x :=
  Provider.residualOfComplAndInterior hs hc ho

end GrassmannianYangyang
