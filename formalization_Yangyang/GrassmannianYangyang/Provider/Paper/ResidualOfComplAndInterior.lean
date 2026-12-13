module

public import Mathlib.Topology.Baire.Lemmas
import GrassmannianEquidistribution.Paper.Section06.ResidualSets.Proof

public section

open Filter Set

namespace GrassmannianYangyang.Provider

/-- Glue the two relative residual predicates across a closed set's nowhere dense frontier. -/
theorem residualOfComplAndInterior
    {X : Type*} [TopologicalSpace X] {s : Set X} {P : X → Prop}
    (hs : IsClosed s)
    (hc : ∀ᶠ x : ↥sᶜ in residual (↥sᶜ), P x.val)
    (ho : ∀ᶠ x : interior s in residual (interior s), P x.val) :
    ∀ᶠ x : X in residual X, P x :=
  GrassmannianEquidistribution.residual_of_compl_and_interior hs hc ho

end GrassmannianYangyang.Provider
