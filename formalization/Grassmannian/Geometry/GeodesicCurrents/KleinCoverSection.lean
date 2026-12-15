module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Grassmannian.Geometry.GeodesicCurrents.KleinCover
public import Grassmannian.Geometry.GeodesicCurrents.KleinCoverDisk
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Mathlib.MeasureTheory.Group.FundamentalDomain
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

/-!
# Borel sections, properness, and crossing measurability for Klein-disk actions

Shared library lemmas supporting Bonahon continuity and transversal measure comparisons:
- `ends_locallyCompact` and `sFinite_of_regular`
- `exists_compact_borel_section`
- `transversal_measure_eq`
- `linked_measurable` and `bonahon_crossingSet_measurable`
- `deck_preserves_diskRatio` and `universalCover_proper_compact`
- `continuous_map_lineEquiv`
-/

public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped CompactlySupported ComplexConjugate ContDiff ENNReal Manifold NNReal Pointwise Topology

namespace Grassmannian.Surfaces.KleinCover

universe u v

/-- Distinct-root endpoint pairs form a locally compact space. -/
theorem ends_locallyCompact : LocallyCompactSpace Ends := by
  let coeff (p : Circle × Circle) := (p.1.val + p.2.val, p.1.val * p.2.val)
  let C : Set (ℂ × ℂ) := range coeff
  have hc : Continuous coeff := by
    have h₁ : Continuous fun p : Circle × Circle ↦ p.1.val :=
      continuous_subtypeVal.comp continuous_fst
    have h₂ : Continuous fun p : Circle × Circle ↦ p.2.val :=
      continuous_subtypeVal.comp continuous_snd
    exact (h₁.add h₂).prodMk (h₁.mul h₂)
  let _ : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_range hc)
  let U : Set C := {x | x.val.1 ^ 2 ≠ 4 * x.val.2}
  have hU : IsOpen U := isOpen_ne_fun ((continuous_fst.comp continuous_subtypeVal).pow 2)
    (continuous_const.mul (continuous_snd.comp continuous_subtypeVal))
  let _ : LocallyCompactSpace U := hU.locallyCompactSpace
  have hC (q : Ends) : q.val ∈ C := by
    obtain ⟨a, b, ha, hb, _, hq⟩ := q.property
    exact ⟨(⟨a, by simpa [Metric.mem_sphere, dist_zero_right] using ha⟩,
      ⟨b, by simpa [Metric.mem_sphere, dist_zero_right] using hb⟩), hq⟩
  have hdist (q : Ends) : (⟨q.val, hC q⟩ : C) ∈ U := by
    obtain ⟨a, b, _, _, hab, hq⟩ := q.property
    intro h
    change q.val.1 ^ 2 = 4 * q.val.2 at h
    rw [← hq] at h
    have hz : (a - b) ^ 2 = 0 := by linear_combination h
    exact hab (sub_eq_zero.mp (sq_eq_zero_iff.mp hz))
  have hEnds (x : U) :
      ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = x.val.val := by
    obtain ⟨⟨a, b⟩, h⟩ := x.val.property
    change (a.val + b.val, a.val * b.val) = x.val.val at h
    refine ⟨a.val, b.val, ?_, ?_, ?_, h⟩
    · rw [← dist_zero_right]; exact Metric.mem_sphere.mp a.property
    · rw [← dist_zero_right]; exact Metric.mem_sphere.mp b.property
    · intro heq
      have hp := Prod.mk.inj h
      apply x.property
      rw [← hp.1, ← hp.2, heq]
      ring
  let homeo : Ends ≃ₜ U :=
    { toFun := fun q ↦ ⟨⟨q.val, hC q⟩, hdist q⟩
      invFun := fun x ↦ ⟨x.val.val, hEnds x⟩
      left_inv := fun _ ↦ Subtype.ext rfl
      right_inv := fun _ ↦ Subtype.ext (Subtype.ext rfl)
      continuous_toFun := (continuous_subtypeVal.subtype_mk hC).subtype_mk hdist
      continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _ }
  exact homeo.isClosedEmbedding.locallyCompactSpace

/-- A regular measure on a locally compact, second-countable Hausdorff space is `SFinite`. -/
theorem sFinite_of_regular {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [SecondCountableTopology X] [T2Space X] [MeasurableSpace X] [BorelSpace X]
    (μ : Measure X) [μ.Regular] : SFinite μ := by
  have _ : IsFiniteMeasureOnCompacts μ := inferInstance
  have _ : IsLocallyFiniteMeasure μ := inferInstance
  have _ : SigmaFinite μ := inferInstance
  infer_instance

/-- A finite cover by relatively compact injective sheets yields a compactly contained Borel
section of a surjective local homeomorphism onto a compact space. -/
theorem exists_compact_borel_section {X Y : Type*}
    [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X] [MeasurableSpace X] [BorelSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {p : X → Y} (hp : IsLocalHomeomorph p) (hs : Surjective p) :
    ∃ W K : Set X, MeasurableSet W ∧ IsCompact K ∧ W ⊆ K ∧
      ∀ y : Y, ∃! x : X, x ∈ W ∧ p x = y := by
  classical
  choose x hx using hs
  choose A hAo hAx hAi using fun y ↦ hp.isLocallyInjective (x y)
  choose K hK hxK using fun y ↦ exists_compact_mem_nhds (x y)
  let V (y : Y) := A y ∩ interior (K y)
  have hVo (y : Y) : IsOpen (V y) := (hAo y).inter isOpen_interior
  have hcover : (univ : Set Y) ⊆ ⋃ y, p '' V y := fun y _ ↦
    mem_iUnion.mpr ⟨y, x y, ⟨hAx y, mem_interior_iff_mem_nhds.mpr (hxK y)⟩, hx y⟩
  obtain ⟨s, hscover⟩ := isCompact_univ.elim_finite_subcover
    (fun y ↦ p '' V y) (fun y ↦ hp.isOpenMap _ (hVo y)) hcover
  let index := Fintype.equivFin {y // y ∈ s}
  let F : Fin (Fintype.card {y // y ∈ s}) → Y := fun i ↦ (index.symm i).val
  let U i := p '' V (F i)
  have hUo (i) : IsOpen (U i) := hp.isOpenMap _ (hVo (F i))
  let piece i := U i \ ⋃ j, ⋃ _ : j < i, U j
  let sheets i := V (F i) ∩ p ⁻¹' piece i
  have hWm : MeasurableSet (⋃ i, sheets i) :=
    MeasurableSet.iUnion fun i ↦ (hVo (F i)).measurableSet.inter (hp.continuous.measurable
      ((hUo i).measurableSet.diff (MeasurableSet.iUnion fun j ↦
        MeasurableSet.iUnion fun _ ↦ (hUo j).measurableSet)))
  refine ⟨⋃ i, sheets i, ⋃ i, K (F i), hWm, isCompact_iUnion (fun i ↦ hK (F i)), ?_, ?_⟩
  · intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨i, interior_subset hi.1.2⟩
  · intro y
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hscover (mem_univ y))
    obtain ⟨hjs, hyj⟩ := mem_iUnion.mp hj
    let I := Finset.univ.filter fun i ↦ y ∈ U i
    have hI : I.Nonempty := ⟨index ⟨j, hjs⟩, by simpa [I, U, F] using hyj⟩
    let i := I.min' hI
    have hi : y ∈ U i := (Finset.mem_filter.mp (I.min'_mem hI)).2
    have hpi : y ∈ piece i := ⟨hi, fun h ↦ by
      obtain ⟨k, hk⟩ := mem_iUnion.mp h
      obtain ⟨hki, hyk⟩ := mem_iUnion.mp hk
      exact (not_lt_of_ge (I.min'_le _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hyk⟩))) hki⟩
    obtain ⟨z, hz, hpz⟩ := hi
    have hzp : z ∈ p ⁻¹' piece i := by change p z ∈ piece i; rw [hpz]; exact hpi
    refine ⟨z, ⟨mem_iUnion.mpr ⟨i, hz, hzp⟩, hpz⟩, ?_⟩
    rintro w ⟨hw, hpw⟩
    obtain ⟨k, hwk, hpk⟩ := mem_iUnion.mp hw
    have hpy : y ∈ piece k := hpw ▸ hpk
    have hki : k = i := by
      rcases lt_trichotomy k i with h | h | h
      · exact (hpi.2 (mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨h, hpy.1⟩⟩)).elim
      · exact h
      · exact (hpy.2 (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨h, hpi.1⟩⟩)).elim
    subst k
    exact hAi (F i) hwk.1 hz.1 (hpw.trans hpz.symm)

/-- On an invariant measurable locus with free action of a countable group, any two Borel
transversals have equal mass for any invariant measure. -/
theorem transversal_measure_eq {Γ X : Type*} [Group Γ] [Countable Γ]
    [MeasurableSpace X] [MulAction Γ X] [MeasurableConstSMul Γ X] {μ : Measure X}
    [SMulInvariantMeasure Γ X μ] {L D D' : Set X} (hL : MeasurableSet L)
    (hInv : ∀ (γ : Γ) (x : X), γ • x ∈ L ↔ x ∈ L)
    (hFree : ∀ x ∈ L, ∀ γ δ : Γ, γ • x = δ • x → γ = δ)
    (hmD : MeasurableSet D) (hmD' : MeasurableSet D') (hsD : D ⊆ L) (hsD' : D' ⊆ L)
    (hD : ∀ x ∈ L, ∃! y : X, y ∈ D ∧ ∃ γ : Γ, y = γ • x)
    (hD' : ∀ x ∈ L, ∃! y : X, y ∈ D' ∧ ∃ γ : Γ, y = γ • x) : μ D = μ D' := by
  let ν := μ.restrict L
  let _ : SMulInvariantMeasure Γ X ν := ⟨fun γ s hs ↦ by
    rw [Measure.restrict_apply ((measurable_const_smul γ) hs), Measure.restrict_apply hs]
    have heq : (fun x : X ↦ γ • x) ⁻¹' (s ∩ L) = (fun x : X ↦ γ • x) ⁻¹' s ∩ L := by
      ext x; exact and_congr_right fun _ ↦ hInv γ x
    rw [← heq]
    exact SMulInvariantMeasure.measure_preimage_smul γ (hs.inter hL)⟩
  have fundamental (V : Set X) (hmV : MeasurableSet V) (hsV : V ⊆ L)
      (hV : ∀ x ∈ L, ∃! y : X, y ∈ V ∧ ∃ γ : Γ, y = γ • x) :
      IsFundamentalDomain Γ V ν := by
    refine ⟨hmV.nullMeasurableSet, ?_, ?_⟩
    · filter_upwards [ae_restrict_mem hL] with x hx
      obtain ⟨_, ⟨hm, γ, rfl⟩, _⟩ := hV x hx
      exact ⟨γ, hm⟩
    · intro γ δ hne
      apply Disjoint.aedisjoint
      rw [Set.disjoint_left]
      intro x hxγ hxδ
      rw [mem_smul_set_iff_inv_smul_mem] at hxγ hxδ
      have hx : x ∈ L := (hInv γ⁻¹ x).mp (hsV hxγ)
      have eq := (hV x hx).unique ⟨hxγ, γ⁻¹, rfl⟩ ⟨hxδ, δ⁻¹, rfl⟩
      exact hne (inv_injective (hFree x hx _ _ eq))
  have heq := (fundamental D hmD hsD hD).measure_eq (fundamental D' hmD' hsD' hD')
  simpa [ν, Measure.restrict_apply, hmD, hmD', inter_eq_left.mpr hsD, inter_eq_left.mpr hsD']
    using heq

/-- The intersection of two nonparallel chords, computed in Klein coordinates. -/
@[expose] def kleinCross (q : Ends × Ends) : ℂ :=
  conj ((q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2))

/-- Two chords cross precisely when their nonparallel lines meet inside the disk. -/
theorem linked_iff_kleinCross {Γ : Type*} [Group Γ] (action : Γ →* (Ends ≃ₜ Ends))
    (q : Ends × Ends) :
    q ∈ (currentIntersection action).1 ↔
      q.1.val.2 ≠ q.2.val.2 ∧ ‖kleinCross q‖ < 1 := by
  rw [linked_iff_chords_cross]
  constructor
  · rintro ⟨hne, w, h₁, h₂⟩
    have hp : q.1.val.2 ≠ q.2.val.2 := by
      intro hp
      have hs : q.1.val.1 = q.2.val.1 := by
        dsimp only [MeetsChord] at h₁ h₂; rw [← h₁, ← h₂, hp]
      exact hne (Subtype.ext (Prod.ext hs hp))
    have hcw : kleinCross q = w.val := by
      have h : conj w.val = (q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2) :=
        (eq_div_iff (sub_ne_zero.mpr hp)).mpr
          (by dsimp only [MeetsChord] at h₁ h₂; linear_combination h₁ - h₂)
      simp only [kleinCross, ← h, Complex.conj_conj]
    exact ⟨hp, by rw [hcw]; exact disk_norm_lt_one w⟩
  · rintro ⟨hp, hw⟩
    have hne : q.1 ≠ q.2 := fun h ↦ hp (congrArg (fun e : Ends ↦ e.val.2) h)
    have hconj (e : Ends) : conj e.val.1 * e.val.2 = e.val.1 ∧ conj e.val.2 * e.val.2 = 1 := by
      obtain ⟨a, b, ha, hb, _, heq⟩ := e.property
      have hca : conj a * a = 1 := by rw [mul_comm, Complex.mul_conj', ha]; norm_num
      have hcb : conj b * b = 1 := by rw [mul_comm, Complex.mul_conj', hb]; norm_num
      rw [← heq]
      refine ⟨by simp only [map_add]; linear_combination b * hca + a * hcb, ?_⟩
      simp only [map_mul]
      calc conj a * conj b * (a * b) = (conj a * a) * (conj b * b) := by ring
        _ = 1 := by rw [hca, hcb, one_mul]
    obtain ⟨hs, hpp⟩ := hconj q.1
    obtain ⟨ht, hrr⟩ := hconj q.2
    let v := (q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2)
    have hn : q.1.val.2 - q.2.val.2 ≠ 0 := sub_ne_zero.mpr hp
    have hv : v * (q.1.val.2 - q.2.val.2) = q.1.val.1 - q.2.val.1 := div_mul_cancel₀ _ hn
    have hc : conj v * (conj q.1.val.2 - conj q.2.val.2) = conj q.1.val.1 - conj q.2.val.1 := by
      simpa only [map_mul, map_sub] using congrArg (starRingEnd ℂ) hv
    have hc' : conj v * (q.1.val.2 - q.2.val.2) =
        q.1.val.2 * q.2.val.1 - q.2.val.2 * q.1.val.1 := by
      calc conj v * (q.1.val.2 - q.2.val.2) =
            -(conj v * (conj q.1.val.2 - conj q.2.val.2) * (q.1.val.2 * q.2.val.2)) := by
            linear_combination (conj v * q.2.val.2) * hpp - (conj v * q.1.val.2) * hrr
        _ = q.1.val.2 * q.2.val.1 - q.2.val.2 * q.1.val.1 := by
            rw [hc]; linear_combination q.1.val.2 * ht - q.2.val.2 * hs
    have h1 : conj v + v * q.1.val.2 = q.1.val.1 :=
      mul_right_cancel₀ hn (by linear_combination hc' + q.1.val.2 * hv)
    have h2 : conj v + v * q.2.val.2 = q.2.val.1 :=
      mul_right_cancel₀ hn (by linear_combination hc' + q.2.val.2 * hv)
    refine ⟨hne, ⟨kleinCross q, Metric.mem_ball.mpr (by rwa [dist_zero_right])⟩, ?_, ?_⟩
    · simpa only [MeetsChord, kleinCross, Complex.conj_conj] using h1
    · simpa only [MeetsChord, kleinCross, Complex.conj_conj] using h2

/-- Clearing the denominator gives a strict inequality valid also for parallel chords. -/
theorem linked_open {Γ : Type*} [Group Γ] (action : Γ →* (Ends ≃ₜ Ends)) :
    IsOpen (currentIntersection action).1 := by
  have hchar : (currentIntersection action).1 =
      {q : Ends × Ends | ‖q.1.val.1 - q.2.val.1‖ < ‖q.1.val.2 - q.2.val.2‖} := by
    ext q
    rw [linked_iff_kleinCross]
    simp only [mem_ofPred_eq, kleinCross, Complex.norm_conj, norm_div]
    by_cases hp : q.1.val.2 = q.2.val.2
    · simp [hp]
    · rw [div_lt_iff₀ (norm_pos_iff.mpr (sub_ne_zero.mpr hp)), one_mul, and_iff_right hp]
  rw [hchar]
  exact isOpen_lt (by fun_prop) (by fun_prop)

/-- The linked locus is measurable. -/
theorem linked_measurable {Γ : Type*} [Group Γ] (action : Γ →* (Ends ≃ₜ Ends)) :
    MeasurableSet (currentIntersection action).1 :=
  (linked_open action).measurableSet

/-- Measurability of the crossing locus `{q | q.1 ≠ q.2 ∧ ∃ w ∈ W, onLine q.1 w ∧ onLine q.2 w}`. -/
theorem bonahon_crossingSet_measurable {G : Type*} [Group G] (action : G →* (Ends ≃ₜ Ends))
    {W : Set Disk} (hWm : MeasurableSet W) :
    let X : Set (Line × Line) := {q | q.1 ≠ q.2 ∧ ∃ w ∈ W, onLine q.1 w ∧ onLine q.2 w}
    MeasurableSet X ∧ MeasurableSet (Prod.map lineEquiv lineEquiv ⁻¹' X) := by
  let X : Set (Line × Line) := {q | q.1 ≠ q.2 ∧ ∃ w ∈ W, onLine q.1 w ∧ onLine q.2 w}
  let DW : Set (Ends × Ends) := Prod.map lineEquiv lineEquiv ⁻¹' X
  let cross (q : Ends × Ends) : ℂ := conj ((q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2))
  let dCross (q : Ends × Ends) : Disk :=
    if hw : ‖cross q‖ < 1 then ⟨cross q, Metric.mem_ball.mpr (by rwa [dist_zero_right])⟩
    else ⟨0, Metric.mem_ball_self zero_lt_one⟩
  have hdCross_m : Measurable dCross := by
    have hc : Measurable cross := by unfold cross; fun_prop
    have hs : MeasurableSet {q : Ends × Ends | ‖cross q‖ < 1} :=
      measurableSet_lt (continuous_norm.measurable.comp hc) measurable_const
    have hv : Measurable fun q : Ends × Ends ↦ (dCross q).val := by
      rw [show (fun q ↦ (dCross q).val) = {q | ‖cross q‖ < 1}.piecewise cross (fun _ ↦ 0) by
        funext q; by_cases h : ‖cross q‖ < 1 <;> simp [dCross, h]]
      exact hc.piecewise hs measurable_const
    exact hv.subtype_mk
  have hdCross_eq {q : Ends × Ends} {w : Disk} (hne : q.1 ≠ q.2)
      (hm1 : MeetsChord w.val q.1) (hm2 : MeetsChord w.val q.2) : dCross q = w := by
    have hp : q.1.val.2 ≠ q.2.val.2 := fun hp ↦ hne (Subtype.ext (Prod.ext
      (by dsimp only [MeetsChord] at hm1 hm2; rw [← hm1, ← hm2, hp]) hp))
    have h0 : conj w.val = (q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2) :=
      (eq_div_iff (sub_ne_zero.mpr hp)).mpr
        (by dsimp only [MeetsChord] at hm1 hm2; linear_combination hm1 - hm2)
    have hcw : cross q = w.val := by simp only [cross, ← h0, Complex.conj_conj]
    exact Subtype.ext (by simp only [dCross, hcw, disk_norm_lt_one w, ↓reduceDIte])
  have hDW_eq : DW = (currentIntersection action).1 ∩ dCross ⁻¹' W := by
    ext q
    constructor
    · intro hq
      obtain ⟨hne, w, hwW, h1, h2⟩ := hq
      have hm1 := (onLine_lineEquiv_iff q.1 w).mp h1
      have hm2 := (onLine_lineEquiv_iff q.2 w).mp h2
      have hne' : q.1 ≠ q.2 := fun h ↦ hne (congrArg lineEquiv h)
      have hlink : q ∈ (currentIntersection action).1 :=
        (linked_iff_chords_cross action q).mpr ⟨hne', w, hm1, hm2⟩
      exact ⟨hlink, by change dCross q ∈ W; rwa [hdCross_eq hne' hm1 hm2]⟩
    · rintro ⟨hlink, hwW⟩
      obtain ⟨hne, w, hm1, hm2⟩ := (linked_iff_chords_cross action q).mp hlink
      exact ⟨fun heq ↦ hne (lineEquiv.injective heq), w, (hdCross_eq hne hm1 hm2) ▸ hwW,
        (onLine_lineEquiv_iff q.1 w).mpr hm1, (onLine_lineEquiv_iff q.2 w).mpr hm2⟩
  have hDW_meas : MeasurableSet DW := hDW_eq ▸ (linked_measurable action).inter (hdCross_m hWm)
  have hprod_eq : X = (Prod.map lineEquiv lineEquiv) '' DW := by
    ext p
    constructor
    · intro hp; exact ⟨(lineEquiv.symm p.1, lineEquiv.symm p.2), by simpa [DW] using hp, by simp⟩
    · rintro ⟨q, hq, rfl⟩; exact hq
  have hX_meas : MeasurableSet X := by
    rw [hprod_eq]
    exact (lineEquiv.prodCongr lineEquiv).measurableEmbedding.measurableSet_image.mpr hDW_meas
  exact ⟨hX_meas, hDW_meas⟩

/-- The deck action on the universal cover preserves `diskRatio` in Poincaré coordinates. -/
theorem deck_preserves_diskRatio
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ u v : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) u v =
          ENNReal.ofReal (2 * Real.arsinh (‖(e u).val - (e v).val‖ /
            Real.sqrt ((1 - ‖(e u).val‖ ^ 2) * (1 - ‖(e v).val‖ ^ 2)))))
    (δ : FundamentalGroup M o) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ z w : Disk,
      diskRatio (e (δ • e.symm z)).val (e (δ • e.symm w)).val = diskRatio z.val w.val := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨h.toRiemannianMetric⟩
  let iso := (UniversalCover.isQuotientCoveringMap (x₀ := o)).deckIsometry
    (h.isLocalRiemannianIsometry_universalCoverProj o) δ
  intro z w
  have hed : Manifold.riemannianEDist 𝓘(ℝ, B) (δ • e.symm z) (δ • e.symm w) =
      Manifold.riemannianEDist 𝓘(ℝ, B) (e.symm z) (e.symm w) := by
    simpa [iso, IsQuotientCoveringMap.coe_deckIsometry] using
      iso.riemannianEDist_eq (e.symm z) (e.symm w)
  rw [hdist, hdist, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at hed
  have hnn (a b : Disk) : 0 ≤ 2 * Real.arsinh (‖a.val - b.val‖ /
      Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2))) := by
    have : 0 ≤ ‖a.val - b.val‖ / Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2)) :=
      div_nonneg (norm_nonneg _) (Real.sqrt_nonneg _)
    exact mul_nonneg zero_le_two (Real.arsinh_nonneg_iff.mpr this)
  have hreal := (ENNReal.ofReal_eq_ofReal_iff (hnn _ _) (hnn _ _)).mp hed
  exact diskRatio_eq_of_dist_eq hreal

/-- Properness of the fundamental-group action on compact subsets of the universal cover. -/
theorem universalCover_proper_compact
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ K : Set (UniversalCover o), IsCompact K →
      {a : FundamentalGroup M o | ((a • ·) '' K ∩ K).Nonempty}.Finite := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro K hK
  have hloc : ∀ p : UniversalCover o × UniversalCover o,
      ∃ U V : Set (UniversalCover o), IsOpen U ∧ IsOpen V ∧ p.1 ∈ U ∧ p.2 ∈ V ∧
        {a : FundamentalGroup M o | ((a • ·) '' U ∩ V).Nonempty}.Finite := by
    intro ⟨u, v⟩
    by_cases hp : u.proj = v.proj
    · obtain ⟨a₀, ha₀⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp hp.symm
      change a₀ • u = v at ha₀
      obtain ⟨V, hVnhds, hVdisj⟩ := UniversalCover.exists_nhds_smul_disjoint v
      obtain ⟨V', hV'sub, hV'o, hvV'⟩ := mem_nhds_iff.mp hVnhds
      let U' := (fun w : UniversalCover o ↦ a₀ • w) ⁻¹' V'
      have hU'o : IsOpen U' := hV'o.preimage (continuous_const_smul a₀)
      have huU' : u ∈ U' := by change a₀ • u ∈ V'; rwa [ha₀]
      refine ⟨U', V', hU'o, hV'o, huU', hvV', (Set.finite_singleton a₀).subset fun a ha ↦ ?_⟩
      obtain ⟨_, ⟨w, hwU', rfl⟩, hawV'⟩ := ha
      have h2 : a₀ • w ∈ V := hV'sub hwU'
      have hmul : a * a₀⁻¹ = 1 := hVdisj (a * a₀⁻¹) ⟨a • w, ⟨a₀ • w, h2, by
        change (a * a₀⁻¹) • (a₀ • w) = a • w
        rw [smul_smul, inv_mul_cancel_right]⟩, hV'sub hawV'⟩
      exact mul_inv_eq_one.mp hmul
    · obtain ⟨A, B', hAo, hBo, huA, hvB, hdisj⟩ := t2_separation hp
      let U : Set (UniversalCover o) := UniversalCover.proj ⁻¹' A
      let V : Set (UniversalCover o) := UniversalCover.proj ⁻¹' B'
      refine ⟨U, V, hAo.preimage (UniversalCover.continuous_proj o),
        hBo.preimage (UniversalCover.continuous_proj o), huA, hvB, Set.finite_empty.subset ?_⟩
      rintro a ⟨_, ⟨w, hwU, rfl⟩, hawV⟩
      have : w.proj ∈ A ∩ B' := ⟨hwU, by simpa [V, UniversalCover.proj_smul] using hawV⟩
      exact Set.disjoint_left.mp hdisj this.1 this.2
  choose U V hUo hVo huU hvV hfin using hloc
  have hcover : K ×ˢ K ⊆ ⋃ p : UniversalCover o × UniversalCover o, U p ×ˢ V p := fun p _ ↦
    mem_iUnion.mpr ⟨p, huU p, hvV p⟩
  obtain ⟨s, hs⟩ := (hK.prod hK).elim_finite_subcover (fun p ↦ U p ×ˢ V p)
    (fun p ↦ (hUo p).prod (hVo p)) hcover
  refine (s.finite_toSet.biUnion fun p _ ↦ hfin p).subset fun a ha ↦ ?_
  obtain ⟨y, ⟨w, hwK, rfl⟩, hyK⟩ := ha
  obtain ⟨p, hp⟩ := mem_iUnion.mp (hs (mk_mem_prod hwK hyK))
  obtain ⟨hps, hwU, hawV⟩ := mem_iUnion.mp hp
  exact mem_biUnion hps ⟨a • w, ⟨w, hwU, rfl⟩, hawV⟩

/-- Continuity of pushing forward a geodesic current along `lineEquiv` into Bonahon's vague
topology on `Measure Line`. -/
theorem continuous_map_lineEquiv {Γ : Type*} [Group Γ] (action : Γ →* (Ends ≃ₜ Ends)) :
    letI : TopologicalSpace (Measure Ends) := (geodesicCurrents action).2
    letI : TopologicalSpace (Measure Line) := TopologicalSpace.induced
      (fun α : Measure Line ↦ fun f : Line →C_c ℝ ↦ ∫ l, f l ∂α) inferInstance
    Continuous (fun α : (geodesicCurrents action).1 ↦ α.val.map lineEquiv) := by
  let _ : TopologicalSpace (Measure Ends) := (geodesicCurrents action).2
  let _ : TopologicalSpace (Measure Line) := TopologicalSpace.induced
    (fun α : Measure Line ↦ fun f : Line →C_c ℝ ↦ ∫ l, f l ∂α) inferInstance
  rw [continuous_induced_rng]
  refine continuous_pi fun f ↦ ?_
  let g : Ends →C_c ℝ :=
    { toFun := f ∘ lineEquiv
      continuous_toFun := f.continuous.comp lineEquiv.continuous
      hasCompactSupport' := f.hasCompactSupport.comp_homeomorph lineEquiv }
  have heq : (fun α : (geodesicCurrents action).1 ↦ ∫ l, f l ∂(α.val.map lineEquiv)) =
      fun α : (geodesicCurrents action).1 ↦ ∫ e, g e ∂α.val := by
    funext α
    exact integral_map lineEquiv.measurable.aemeasurable f.continuous.aestronglyMeasurable
  change Continuous (fun α : (geodesicCurrents action).1 ↦ ∫ l, f l ∂(α.val.map lineEquiv))
  rw [heq]
  have hdom : Continuous (fun (α : Measure Ends) (h : Ends →C_c ℝ) ↦ ∫ e, h e ∂α) :=
    continuous_induced_dom
  exact ((continuous_apply g).comp hdom).comp continuous_subtypeVal

end Grassmannian.Surfaces.KleinCover
