-- Ported from formalization/GrassmannianEquidistribution/Topology/TwoSheeted.lean (last changed 7f9e95840, sha256 b136bb9cfb1db8e4b0fa2b1f1ca740b9e26e8a7dc195fb9d156729376e078905).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.MeasureTheory.Measure.TwoSheeted
public import Mathlib.Topology.IsLocalHomeomorph

/-! # The local homeomorphism of a compact free two-sheeted quotient -/

@[expose] public section

open Topology Filter Set
open scoped Topology

namespace GrassmannianEquidistribution.TwoSheeted

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space Y] {p : C(X,Y)} {d : C(X,X)} (h : TwoSheeted p d)

include h

theorem isOpenMap : IsOpenMap p := by
  have hq := p.continuous.isClosedMap.isQuotientMap p.continuous h.surjective
  intro U hu
  have he : p ⁻¹' (p '' U) = U ∪ d ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨y,hy,he⟩
      rcases (h.fiber x y).mp he with rfl|rfl
      · exact .inl hy
      · exact .inr hy
    · rintro (hx|hx)
      · exact ⟨x,hx,rfl⟩
      · exact ⟨d x,hx,h.proj_deck x⟩
  rw [← hq.isOpen_preimage,he]
  exact hu.union (hu.preimage d.continuous)

theorem isLocalHomeomorph [T2Space X] : IsLocalHomeomorph p := by
  apply isLocalHomeomorph_iff_isOpenEmbedding_restrict.mpr
  intro x
  obtain ⟨U,V,ho,hv,hx,hd,hdj⟩ := t2_separation (h.free x).symm
  have hW := ho.inter (hv.preimage d.continuous)
  refine ⟨_,hW.mem_nhds ⟨hx,hd⟩,isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨p.continuous.comp continuous_subtypeVal,Set.injOn_iff_injective.mp ?_,
      h.isOpenMap.comp hW.isOpenMap_subtypeVal⟩⟩
  intro y hy z hz he
  exact ((h.fiber y z).mp he.symm).resolve_right (fun hz' ↦
    disjoint_left.mp hdj hz.1 (hz'.symm ▸ (show d y ∈ V from hy.2))) |>.symm

end GrassmannianEquidistribution.TwoSheeted

