module

public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.Measure.Map
public import Mathlib.Topology.Covering.Basic

/-!
# Borel section and lifted-mass identity for covering maps

Constructs a canonical Borel section `coverSection p hp hsurj : Set E` meeting every fiber of a
surjective covering map `p : E → X` over a compact base `X` in exactly one point, by taking a
finite cover of `X` by evenly covered open sets, disjointifying downstairs, and lifting each piece
into one injective open sheet.

For any measurable footpoint `b : Y → X` and measures `μ : Measure (E × Y)` and `ν : Measure Y`
satisfying `p y.1 = b y.2` `μ`-a.e. and the open-sheet pushforward identity
`(μ.restrict (V ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' V))` on every open set `V` where
`p` is injective, we prove `(μ.restrict (W ×ˢ univ)).map Prod.snd = ν`, `μ (W ×ˢ S) = ν S` for
every measurable `S`, and in particular `μ (W ×ˢ univ) = ν univ`.
-/

public noncomputable section

open MeasureTheory Set
open scoped Topology

namespace GrassmannianYangyang.Provider.Crofton

section SheetCover

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

/-- A finite open cover of `X` equipped with one injective open sheet in `E` above each set. -/
private structure SheetCover (p : E → X) where
  n : ℕ
  U : Fin n → Set X
  V : Fin n → Set E
  open_U : ∀ k, IsOpen (U k)
  cover_U : ⋃ k, U k = univ
  open_V : ∀ k, IsOpen (V k)
  injOn_V : ∀ k, InjOn p (V k)
  image_V : ∀ k, p '' V k = U k

/-- Every point in the base of a surjective covering map has an open neighborhood lifted by an
injective open sheet. -/
private lemma exists_open_sheet {p : E → X} (hp : IsCoveringMap p) (hsurj : Function.Surjective p)
    (x : X) :
    ∃ U : Set X, x ∈ U ∧ IsOpen U ∧
      ∃ V : Set E, IsOpen V ∧ InjOn p V ∧ p '' V = U := by
  obtain ⟨e₀, he₀⟩ := hsurj x
  obtain ⟨hdisc, U, hxU, hU, hpU, H, hH⟩ := hp x
  let i₀ : p ⁻¹' {x} := ⟨e₀, he₀⟩
  let S : Set (p ⁻¹' U) := H ⁻¹' (univ ×ˢ ({i₀} : Set (p ⁻¹' {x})))
  let V : Set E := Subtype.val '' S
  refine ⟨U, hxU, hU, V, ?_, ?_, ?_⟩
  · have hS : IsOpen S := (isOpen_univ.prod (isOpen_discrete _)).preimage H.continuous
    exact hpU.isOpenMap_subtypeVal S hS
  · rintro y₁ ⟨⟨z₁, hz₁⟩, h₁, rfl⟩ y₂ ⟨⟨z₂, hz₂⟩, h₂, rfl⟩ hEq
    have hfst : (H ⟨z₁, hz₁⟩).1 = (H ⟨z₂, hz₂⟩).1 := Subtype.ext (by rw [hH, hH, hEq])
    have hsnd : (H ⟨z₁, hz₁⟩).2 = (H ⟨z₂, hz₂⟩).2 := by
      have h1' : (H ⟨z₁, hz₁⟩).2 = i₀ := h₁.2
      have h2' : (H ⟨z₂, hz₂⟩).2 = i₀ := h₂.2
      exact h1'.trans h2'.symm
    exact congrArg Subtype.val (H.injective (Prod.ext hfst hsnd))
  · ext u
    constructor
    · rintro ⟨_, ⟨⟨z, hz⟩, _, rfl⟩, rfl⟩
      exact hz
    · intro hu
      let z : p ⁻¹' U := H.symm (⟨u, hu⟩, i₀)
      refine ⟨z.val, ⟨z, ?_, rfl⟩, ?_⟩
      · show H z ∈ univ ×ˢ ({i₀} : Set (p ⁻¹' {x}))
        simp [z]
      · have hHz : (H z).1.val = u := by simp [z]
        exact (hH z).symm.trans hHz

/-- Build a finite sheet cover over a compact base from a surjective covering map. -/
private def SheetCover.ofCovering [CompactSpace X] (p : E → X) (hp : IsCoveringMap p)
    (hsurj : Function.Surjective p) : SheetCover p := by
  classical
  choose U hxU hU V hV hinj himg using exists_open_sheet hp hsurj
  choose s hs using isCompact_univ.elim_finite_subcover U hU
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  let e : Fin s.card ≃ s := s.equivFin.symm
  refine
    { n := s.card
      U := fun k ↦ U (e k).val
      V := fun k ↦ V (e k).val
      open_U := fun k ↦ hU (e k).val
      cover_U := ?_
      open_V := fun k ↦ hV (e k).val
      injOn_V := fun k ↦ hinj (e k).val
      image_V := fun k ↦ himg (e k).val }
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact ⟨e.symm ⟨y, hy⟩, by simpa using hxy⟩

/-- Downstairs disjointification of the `k`-th open set in a finite sheet cover. -/
private def SheetCover.piece {p : E → X} (C : SheetCover p) (k : Fin C.n) : Set X :=
  C.U k \ ⋃ (j : Fin C.n) (_ : j < k), C.U j

/-- Lift of the `k`-th disjoint downstairs piece into the `k`-th open sheet. -/
private def SheetCover.liftedPiece {p : E → X} (C : SheetCover p) (k : Fin C.n) : Set E :=
  C.V k ∩ p ⁻¹' C.piece k

/-- Total section obtained by taking the union of all lifted pieces. -/
private def SheetCover.sectionSet {p : E → X} (C : SheetCover p) : Set E :=
  ⋃ k : Fin C.n, C.liftedPiece k

private lemma SheetCover.piece_subset_U {p : E → X} (C : SheetCover p) (k : Fin C.n) :
    C.piece k ⊆ C.U k :=
  sdiff_subset

private lemma SheetCover.pairwise_disjoint_piece {p : E → X} (C : SheetCover p) :
    Pairwise (Function.onFun Disjoint C.piece) := by
  intro j k hjk
  rw [Function.onFun, Set.disjoint_left]
  intro x hxj hxk
  rcases lt_or_gt_of_ne hjk with hlt | hgt
  · exact hxk.2 (mem_iUnion₂.mpr ⟨j, hlt, hxj.1⟩)
  · exact hxj.2 (mem_iUnion₂.mpr ⟨k, hgt, hxk.1⟩)

private lemma SheetCover.iUnion_piece {p : E → X} (C : SheetCover p) :
    ⋃ k : Fin C.n, C.piece k = univ := by
  classical
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  have hex : ∃ k : Fin C.n, x ∈ C.U k := by
    have hx : x ∈ ⋃ k : Fin C.n, C.U k := C.cover_U.symm ▸ mem_univ x
    exact mem_iUnion.mp hx
  let P : ℕ → Prop := fun m ↦ ∃ hm : m < C.n, x ∈ C.U ⟨m, hm⟩
  have hP : ∃ m, P m := by
    obtain ⟨k, hk⟩ := hex
    exact ⟨k.val, k.isLt, hk⟩
  let m₀ := Nat.find hP
  obtain ⟨hm₀, hx₀⟩ := Nat.find_spec hP
  refine ⟨⟨m₀, hm₀⟩, hx₀, ?_⟩
  simp only [mem_iUnion]
  rintro ⟨j, hjlt, hxj⟩
  exact Nat.find_min hP hjlt ⟨j.isLt, hxj⟩

private lemma SheetCover.pairwise_disjoint_liftedPiece {p : E → X} (C : SheetCover p) :
    Pairwise (Function.onFun Disjoint C.liftedPiece) := by
  intro j k hjk
  rw [Function.onFun, Set.disjoint_left]
  intro e hej hek
  exact Set.disjoint_left.mp (C.pairwise_disjoint_piece hjk) hej.2 hek.2

private lemma SheetCover.measurableSet_piece [MeasurableSpace X] [OpensMeasurableSpace X]
    {p : E → X} (C : SheetCover p) (k : Fin C.n) :
    MeasurableSet (C.piece k) := by
  refine (C.open_U k).measurableSet.diff ?_
  exact MeasurableSet.iUnion fun j ↦ MeasurableSet.iUnion fun _ ↦ (C.open_U j).measurableSet

private lemma SheetCover.measurableSet_liftedPiece [MeasurableSpace E] [OpensMeasurableSpace E]
    {p : E → X} (hp : Continuous p) (C : SheetCover p) (k : Fin C.n) :
    MeasurableSet (C.liftedPiece k) := by
  refine (C.open_V k).measurableSet.inter ?_
  have hpre : p ⁻¹' C.piece k = p ⁻¹' C.U k \ ⋃ (j : Fin C.n) (_ : j < k), p ⁻¹' C.U j := by
    ext e
    simp [SheetCover.piece]
  rw [hpre]
  refine ((C.open_U k).preimage hp).measurableSet.diff ?_
  exact MeasurableSet.iUnion fun j ↦ MeasurableSet.iUnion fun _ ↦
    ((C.open_U j).preimage hp).measurableSet

private lemma SheetCover.existsUnique_mem_sectionSet {p : E → X} (C : SheetCover p) (x : X) :
    ∃! e : E, e ∈ C.sectionSet ∧ p e = x := by
  have hx : x ∈ ⋃ k : Fin C.n, C.piece k := C.iUnion_piece.symm ▸ mem_univ x
  obtain ⟨k, hxk⟩ := mem_iUnion.mp hx
  have hxkU : x ∈ p '' C.V k := (C.image_V k).symm ▸ C.piece_subset_U k hxk
  obtain ⟨e, heV, hpe⟩ := hxkU
  refine ⟨e, ⟨mem_iUnion.mpr ⟨k, heV, by rwa [mem_preimage, hpe]⟩, hpe⟩, ?_⟩
  rintro e' ⟨he'W, hpe'⟩
  obtain ⟨k', he'V, he'A⟩ := mem_iUnion.mp he'W
  have hkEq : k' = k := by
    by_contra hne
    exact Set.disjoint_left.mp (C.pairwise_disjoint_piece hne)
      (by rwa [mem_preimage, hpe'] at he'A) hxk
  subst hkEq
  exact C.injOn_V k' he'V heV (hpe'.trans hpe.symm)

private lemma SheetCover.measure_liftedPiece_prod
    [MeasurableSpace E] [OpensMeasurableSpace E] [MeasurableSpace X] [OpensMeasurableSpace X]
    {Y : Type*} [MeasurableSpace Y] {p : E → X} (C : SheetCover p) (b : Y → X)
    (hb : Measurable b) (μ : Measure (E × Y)) (ν : Measure Y)
    (hproj : ∀ᵐ y ∂μ, p y.1 = b y.2)
    (hsheet : ∀ V : Set E, IsOpen V → InjOn p V →
      (μ.restrict (V ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' V)))
    (k : Fin C.n) {S : Set Y} (hS : MeasurableSet S) :
    μ (C.liftedPiece k ×ˢ S) = ν (b ⁻¹' C.piece k ∩ S) := by
  let T : Set Y := b ⁻¹' C.piece k ∩ S
  have hT : MeasurableSet T := ((C.measurableSet_piece k).preimage hb).inter hS
  have hae : C.liftedPiece k ×ˢ S =ᵐ[μ] (Prod.snd ⁻¹' T) ∩ (C.V k ×ˢ univ) := by
    filter_upwards [hproj] with y hy
    change (y.1 ∈ C.V k ∧ p y.1 ∈ C.piece k) ∧ y.2 ∈ S ↔
      (b y.2 ∈ C.piece k ∧ y.2 ∈ S) ∧ (y.1 ∈ C.V k ∧ y.2 ∈ univ)
    simp only [hy, mem_univ, and_true]
    tauto
  rw [measure_congr hae]
  have hmap := congrArg (fun m : Measure Y ↦ m T) (hsheet (C.V k) (C.open_V k) (C.injOn_V k))
  rw [Measure.map_apply measurable_snd hT, Measure.restrict_apply (hT.preimage measurable_snd),
    Measure.restrict_apply hT] at hmap
  rw [hmap]
  congr 1
  ext y
  simp only [T, mem_inter_iff, mem_preimage, C.image_V k]
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, C.piece_subset_U k h.1⟩⟩

private lemma SheetCover.measure_sectionSet_prod
    [MeasurableSpace E] [OpensMeasurableSpace E] [MeasurableSpace X] [OpensMeasurableSpace X]
    {Y : Type*} [MeasurableSpace Y] {p : E → X} (hp : Continuous p) (C : SheetCover p)
    (b : Y → X) (hb : Measurable b) (μ : Measure (E × Y)) (ν : Measure Y)
    (hproj : ∀ᵐ y ∂μ, p y.1 = b y.2)
    (hsheet : ∀ V : Set E, IsOpen V → InjOn p V →
      (μ.restrict (V ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' V)))
    {S : Set Y} (hS : MeasurableSet S) :
    μ (C.sectionSet ×ˢ S) = ν S := by
  have hprod : C.sectionSet ×ˢ S = ⋃ k : Fin C.n, C.liftedPiece k ×ˢ S := by
    ext ⟨e, y⟩
    simp [SheetCover.sectionSet]
  have hdisjE : Pairwise (Function.onFun Disjoint fun k : Fin C.n ↦ C.liftedPiece k ×ˢ S) := by
    intro j k hjk
    rw [Function.onFun, Set.disjoint_left]
    rintro ⟨e, y⟩ ⟨hej, _⟩ ⟨hek, _⟩
    exact Set.disjoint_left.mp (C.pairwise_disjoint_liftedPiece hjk) hej hek
  have hmeasE : ∀ k : Fin C.n, MeasurableSet (C.liftedPiece k ×ˢ S) := fun k ↦
    (C.measurableSet_liftedPiece hp k).prod hS
  have hdisjY : Pairwise (Function.onFun Disjoint fun k : Fin C.n ↦ b ⁻¹' C.piece k ∩ S) := by
    intro j k hjk
    rw [Function.onFun, Set.disjoint_left]
    rintro y ⟨hyj, _⟩ ⟨hyk, _⟩
    exact Set.disjoint_left.mp (C.pairwise_disjoint_piece hjk) hyj hyk
  have hmeasY : ∀ k : Fin C.n, MeasurableSet (b ⁻¹' C.piece k ∩ S) := fun k ↦
    ((C.measurableSet_piece k).preimage hb).inter hS
  have hunionY : (⋃ k : Fin C.n, b ⁻¹' C.piece k ∩ S) = S := by
    rw [← iUnion_inter, ← preimage_iUnion, C.iUnion_piece, preimage_univ, univ_inter]
  rw [hprod, measure_iUnion hdisjE hmeasE]
  calc
    ∑' k : Fin C.n, μ (C.liftedPiece k ×ˢ S)
        = ∑' k : Fin C.n, ν (b ⁻¹' C.piece k ∩ S) :=
          tsum_congr fun k ↦ C.measure_liftedPiece_prod b hb μ ν hproj hsheet k hS
    _ = ν (⋃ k : Fin C.n, b ⁻¹' C.piece k ∩ S) := (measure_iUnion hdisjY hmeasY).symm
    _ = ν S := by rw [hunionY]

end SheetCover

section PublicAPI

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X] [CompactSpace X]

/-- A canonical Borel section meeting every fiber of a surjective covering map `p : E → X`
over a compact base `X` in exactly one point. -/
def coverSection (p : E → X) (hp : IsCoveringMap p) (hsurj : Function.Surjective p) : Set E :=
  (SheetCover.ofCovering p hp hsurj).sectionSet

/-- `coverSection p hp hsurj` is a Borel (measurable) subset of `E`. -/
theorem measurableSet_coverSection [MeasurableSpace E] [OpensMeasurableSpace E]
    (p : E → X) (hp : IsCoveringMap p) (hsurj : Function.Surjective p) :
    MeasurableSet (coverSection p hp hsurj) :=
  MeasurableSet.iUnion fun k ↦
    (SheetCover.ofCovering p hp hsurj).measurableSet_liftedPiece hp.continuous k

/-- `coverSection p hp hsurj` contains exactly one point in each fiber `p ⁻¹' {x}`. -/
theorem existsUnique_mem_coverSection (p : E → X) (hp : IsCoveringMap p)
    (hsurj : Function.Surjective p) (x : X) :
    ∃! e : E, e ∈ coverSection p hp hsurj ∧ p e = x :=
  (SheetCover.ofCovering p hp hsurj).existsUnique_mem_sectionSet x

/-- `p` is injective on `coverSection p hp hsurj`. -/
theorem injOn_coverSection (p : E → X) (hp : IsCoveringMap p) (hsurj : Function.Surjective p) :
    InjOn p (coverSection p hp hsurj) := by
  intro e₁ he₁ e₂ he₂ hEq
  exact (existsUnique_mem_coverSection p hp hsurj (p e₂)).unique ⟨he₁, hEq⟩ ⟨he₂, rfl⟩

/-- `p` maps `coverSection p hp hsurj` onto `univ`. -/
theorem image_coverSection (p : E → X) (hp : IsCoveringMap p) (hsurj : Function.Surjective p) :
    p '' coverSection p hp hsurj = univ := by
  ext x
  simp only [mem_image, mem_univ, iff_true]
  obtain ⟨e, ⟨he, hpe⟩, _⟩ := existsUnique_mem_coverSection p hp hsurj x
  exact ⟨e, he, hpe⟩

/-- Under the open-sheet lifted-measure identity and `μ`-a.e. footpoint compatibility,
the product `coverSection p hp hsurj ×ˢ S` has `μ`-measure equal to `ν S` for every measurable
`S : Set Y`. -/
theorem measure_coverSection_prod [MeasurableSpace E] [OpensMeasurableSpace E]
    [MeasurableSpace X] [OpensMeasurableSpace X] {Y : Type*} [MeasurableSpace Y]
    (p : E → X) (hp : IsCoveringMap p) (hsurj : Function.Surjective p)
    (b : Y → X) (hb : Measurable b) (μ : Measure (E × Y)) (ν : Measure Y)
    (hproj : ∀ᵐ y ∂μ, p y.1 = b y.2)
    (hsheet : ∀ V : Set E, IsOpen V → InjOn p V →
      (μ.restrict (V ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' V)))
    {S : Set Y} (hS : MeasurableSet S) :
    μ (coverSection p hp hsurj ×ˢ S) = ν S :=
  (SheetCover.ofCovering p hp hsurj).measure_sectionSet_prod hp.continuous b hb μ ν hproj hsheet hS

/-- Pushforward of `μ.restrict (coverSection p hp hsurj ×ˢ univ)` along `Prod.snd` equals `ν`. -/
theorem map_snd_restrict_coverSection_eq [MeasurableSpace E] [OpensMeasurableSpace E]
    [MeasurableSpace X] [OpensMeasurableSpace X] {Y : Type*} [MeasurableSpace Y]
    (p : E → X) (hp : IsCoveringMap p) (hsurj : Function.Surjective p)
    (b : Y → X) (hb : Measurable b) (μ : Measure (E × Y)) (ν : Measure Y)
    (hproj : ∀ᵐ y ∂μ, p y.1 = b y.2)
    (hsheet : ∀ V : Set E, IsOpen V → InjOn p V →
      (μ.restrict (V ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' V))) :
    (μ.restrict (coverSection p hp hsurj ×ˢ univ)).map Prod.snd = ν := by
  refine Measure.ext fun S hS ↦ ?_
  rw [Measure.map_apply measurable_snd hS, Measure.restrict_apply (hS.preimage measurable_snd)]
  have hinter : Prod.snd ⁻¹' S ∩ (coverSection p hp hsurj ×ˢ univ) =
      coverSection p hp hsurj ×ˢ S := by
    ext ⟨e, y⟩
    simp [and_comm]
  rw [hinter]
  exact measure_coverSection_prod p hp hsurj b hb μ ν hproj hsheet hS

/-- Total lifted-mass identity `μ (coverSection p hp hsurj ×ˢ univ) = ν univ`. -/
theorem measure_coverSection_prod_univ [MeasurableSpace E] [OpensMeasurableSpace E]
    [MeasurableSpace X] [OpensMeasurableSpace X] {Y : Type*} [MeasurableSpace Y]
    (p : E → X) (hp : IsCoveringMap p) (hsurj : Function.Surjective p)
    (b : Y → X) (hb : Measurable b) (μ : Measure (E × Y)) (ν : Measure Y)
    (hproj : ∀ᵐ y ∂μ, p y.1 = b y.2)
    (hsheet : ∀ V : Set E, IsOpen V → InjOn p V →
      (μ.restrict (V ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' V))) :
    μ (coverSection p hp hsurj ×ˢ univ) = ν univ :=
  measure_coverSection_prod p hp hsurj b hb μ ν hproj hsheet MeasurableSet.univ

end PublicAPI

end GrassmannianYangyang.Provider.Crofton
