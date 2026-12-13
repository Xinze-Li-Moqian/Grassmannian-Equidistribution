module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Uniqueness for compact-valued correspondences

Project the closed exceptional sets off a compact factor. Only the
value space is metrizable. The parameter space need not be compact.
-/

@[expose] public section

open Set TopologicalSpace

namespace GrassmannianEquidistribution

variable {G K : Type*} [TopologicalSpace G] [TopologicalSpace K]
  [CompactSpace K] [MetrizableSpace K] {F : G → Set K} {m : G → K}

theorem isGδ_subset_of_closed_graph
    (hc : IsClosed {p : G × K | p.2 ∈ F p.1}) (hm : Continuous m) :
    IsGδ {g | F g ⊆ {m g}} := by
  obtain ⟨U, hU, hdiag⟩ := (isClosed_diagonal (X := K)).isGδ.eq_iInter_nat
  let B (n : ℕ) : Set (G × K) := {p | p.2 ∈ F p.1} ∩
    (fun p : G × K ↦ (p.2, m p.1)) ⁻¹' (U n)ᶜ
  have hb (n : ℕ) : IsClosed (Prod.fst '' B n) :=
    isClosedMap_fst_of_compactSpace _ (hc.inter ((hU n).isClosed_compl.preimage
      (continuous_snd.prodMk (hm.comp continuous_fst))))
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (Prod.fst '' B n)ᶜ,
    fun n ↦ (hb n).isOpen_compl, ?_⟩
  ext g
  constructor
  · intro hg
    apply mem_iInter.mpr
    rintro n ⟨⟨b, y⟩, ⟨hy, hn⟩, rfl⟩
    apply hn
    have hd : (y, m b) ∈ diagonal K := by
      change y ∈ F b at hy
      exact hg hy
    rw [hdiag] at hd
    exact mem_iInter.mp hd n
  · intro h y hy
    change (y, m g) ∈ diagonal K
    rw [hdiag]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦
      mem_iInter.mp h n ⟨(g, y), ⟨hy, hn⟩, rfl⟩

theorem isGδ_singleton_of_closed_graph
    (hc : IsClosed {p : G × K | p.2 ∈ F p.1}) (hm : Continuous m) (hs : ∀ g, m g ∈ F g) :
    IsGδ {g | F g = {m g}} := by
  convert isGδ_subset_of_closed_graph hc hm using 1
  exact Set.ext fun g ↦ ⟨fun h ↦ (show F g = {m g} from h).le,
    fun h ↦ h.antisymm (singleton_subset_iff.mpr (hs g))⟩

/-- One can also check the reverse inclusion by a closed test if the
parameter space is metrizable. Nonemptiness need not be assumed. -/
theorem isGδ_exact_fiber_of_closed_graph [MetrizableSpace G]
    (hc : IsClosed {p : G × K | p.2 ∈ F p.1}) (hm : Continuous m) :
    IsGδ {g | F g = {m g}} := by
  have hh : IsClosed {g | m g ∈ F g} := hc.preimage (continuous_id.prodMk hm)
  convert (isGδ_subset_of_closed_graph hc hm).inter hh.isGδ using 1
  exact Set.ext fun g ↦ ⟨fun h ↦ ⟨(show F g = {m g} from h).le,
    (show F g = {m g} from h).ge (mem_singleton _)⟩,
    fun h ↦ h.1.antisymm (singleton_subset_iff.mpr h.2)⟩

end GrassmannianEquidistribution
