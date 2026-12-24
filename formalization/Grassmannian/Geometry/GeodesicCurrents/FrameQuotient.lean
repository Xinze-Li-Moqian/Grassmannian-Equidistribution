module

public import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection
public import Mathlib.Analysis.Complex.UpperHalfPlane.ProperAction
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Algebra.Group.DiscontinuousSubgroup

@[expose] public section

open Set MeasureTheory
open scoped MatrixGroups UpperHalfPlane

namespace Grassmannian.Surfaces.ClosingMatrix

noncomputable section

abbrev Frame := SL(2, ℝ)

abbrev FrameQuotient (Γ : Subgroup Frame) := Quotient (MulAction.orbitRel Γ Frame)

instance : MeasurableSpace Frame := borel _
instance : BorelSpace Frame := ⟨rfl⟩
instance (Γ : Subgroup Frame) : MeasurableSpace (FrameQuotient Γ) := borel _
instance (Γ : Subgroup Frame) : BorelSpace (FrameQuotient Γ) := ⟨rfl⟩

def frameQuotientMk (Γ : Subgroup Frame) : Frame → FrameQuotient Γ := Quotient.mk _

theorem frameQuotientMk_eq_iff (Γ : Subgroup Frame) (g h : Frame) :
    frameQuotientMk Γ g = frameQuotientMk Γ h ↔ ∃ γ : Γ, g = γ.val * h := by
  change (Quotient.mk _ g = Quotient.mk _ h) ↔ _
  rw [Quotient.eq'']
  change (∃ γ : Γ, γ • h = g) ↔ _
  exact exists_congr fun _ ↦ eq_comm

/-- Properness of a deck action on the base also gives properness on the frame
space when each deck transformation has finitely many frame lifts. -/
theorem frameAction_properlyDiscontinuous_of_finite_lifts
    {Γ : Type*} [Group Γ] (D : Γ → ℍ → ℍ) (Λ : Subgroup Frame)
    (deck : Λ → Γ)
    (hproper : ∀ K : Set ℍ, IsCompact K →
      {γ : Γ | (D γ '' K ∩ K).Nonempty}.Finite)
    (hdeck : ∀ (l : Λ) (z : ℍ),  l.val • z = D (deck l) z)
    (hf : ∀ γ : Γ, (deck ⁻¹' {γ}).Finite) :
    ProperlyDiscontinuousSMul Λ Frame := by
  constructor
  intro K L hK hL
  let p (g : Frame) := g • UpperHalfPlane.I
  have hp : Continuous p := continuous_id.smul continuous_const
  let B := p '' K ∪ p '' L
  have hB : IsCompact B := (hK.image hp).union (hL.image hp)
  let E := {γ : Γ | (D γ '' B ∩ B).Nonempty}
  have hE : E.Finite := hproper B hB
  have hE' : (deck ⁻¹' E).Finite := by
    rw [show deck ⁻¹' E = ⋃ γ : E, deck ⁻¹' {γ.val} by ext k; simp]
    have : Finite E := hE
    exact Set.finite_iUnion (fun γ : E ↦ hf γ.val)
  refine hE'.subset ?_
  intro γ hγ
  obtain ⟨x, ⟨y, hy, hxy⟩, hx⟩ := hγ
  refine ⟨p x, ⟨p y, Or.inl (mem_image_of_mem p hy), ?_⟩, Or.inr (mem_image_of_mem p hx)⟩
  dsimp [p]
  rw [← hxy, ← hdeck, ← mul_smul]
  rfl

/-- A compact set meeting every base orbit pulls back to a compact set that
meets every frame orbit. -/
theorem compact_frame_representatives (Γ : Subgroup Frame)
    (K : Set ℍ) (hK : IsCompact K) (hc : ∀ z : ℍ, ∃ γ : Γ, γ.val • z ∈ K) :
    ∃ B : Set Frame, IsCompact B ∧ ∀ x : FrameQuotient Γ, ∃ g ∈ B, frameQuotientMk Γ g = x := by
  let B : Set Frame := (fun g : Frame ↦ (g • UpperHalfPlane.I : ℍ)) ⁻¹' K
  refine ⟨B, UpperHalfPlane.isProperMap_smul_I.isCompact_preimage hK, ?_⟩
  intro x
  refine Quotient.inductionOn x (fun g ↦ ?_)
  obtain ⟨γ, hγ⟩ := hc (g • UpperHalfPlane.I)
  exact ⟨γ.val * g, by simpa [B, mul_smul] using hγ, (frameQuotientMk_eq_iff Γ _ _).mpr ⟨γ, rfl⟩⟩

theorem compactSpace_frameQuotient (Γ : Subgroup Frame)
    (K : Set ℍ) (hK : IsCompact K) (hc : ∀ z : ℍ, ∃ γ : Γ, γ.val • z ∈ K) :
    CompactSpace (FrameQuotient Γ) := by
  obtain ⟨B, hB, hcov⟩ := compact_frame_representatives Γ K hK hc
  have hm : frameQuotientMk Γ '' B = univ := eq_univ_of_forall fun x ↦ hcov x
  exact ⟨hm ▸ hB.image continuous_quotient_mk'⟩

/-- When the deck subgroup acts properly discontinuously, the compact frame
quotient has a relatively compact Borel transversal. -/
theorem compact_frame_borel_transversal (Γ : Subgroup Frame)
    [ProperlyDiscontinuousSMul Γ Frame]
    (K : Set ℍ) (hK : IsCompact K) (hc : ∀ z : ℍ, ∃ γ : Γ, γ.val • z ∈ K) :
    ∃ D B : Set Frame, MeasurableSet D ∧ IsCompact B ∧ D ⊆ B ∧
      ∀ x : FrameQuotient Γ, ∃! g : Frame, g ∈ D ∧ frameQuotientMk Γ g = x := by
  let _ := compactSpace_frameQuotient Γ K hK hc
  exact KleinCover.exists_compact_borel_section
    (isLocalHomeomorph_quotientMk_of_properlyDiscontinuousSMul (G := Γ) (E := Frame))
    Quotient.mk_surjective

end

end Grassmannian.Surfaces.ClosingMatrix
