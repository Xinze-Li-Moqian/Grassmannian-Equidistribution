module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Mathlib.MeasureTheory.Group.FundamentalDomain
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti
open scoped ComplexConjugate ContDiff ENNReal Manifold Pointwise Topology

namespace GrassmannianYangyang.Provider

private abbrev DomainDisk := Metric.ball (0 : ℂ) 1
private abbrev DomainClosedDisk := Metric.closedBall (0 : ℂ) 1
private abbrev DomainCircle := Metric.sphere (0 : ℂ) 1
private abbrev DomainEnds := {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

/-- Distinct-root endpoint pairs form an open subset of the compact coefficient space. -/
private theorem domainEnds_locallyCompact : LocallyCompactSpace DomainEnds := by
  let coeff (p : DomainCircle × DomainCircle) := (p.1.val + p.2.val, p.1.val * p.2.val)
  let C : Set (ℂ × ℂ) := range coeff
  have hc : Continuous coeff := by
    have h₁ : Continuous fun p : DomainCircle × DomainCircle ↦ p.1.val :=
      continuous_subtypeVal.comp continuous_fst
    have h₂ : Continuous fun p : DomainCircle × DomainCircle ↦ p.2.val :=
      continuous_subtypeVal.comp continuous_snd
    exact (h₁.add h₂).prodMk (h₁.mul h₂)
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_range hc)
  let U : Set C := {x | x.val.1 ^ 2 ≠ 4 * x.val.2}
  have hU : IsOpen U := isOpen_ne_fun ((continuous_fst.comp continuous_subtypeVal).pow 2)
    (continuous_const.mul (continuous_snd.comp continuous_subtypeVal))
  let : LocallyCompactSpace U := hU.locallyCompactSpace
  have hC (q : DomainEnds) : q.val ∈ C := by
    obtain ⟨a, b, ha, hb, _, hq⟩ := q.property
    exact ⟨(⟨a, by simpa [Metric.mem_sphere, dist_zero_right] using ha⟩,
      ⟨b, by simpa [Metric.mem_sphere, dist_zero_right] using hb⟩), hq⟩
  have hdist (q : DomainEnds) : (⟨q.val, hC q⟩ : C) ∈ U := by
    obtain ⟨a, b, _, _, hab, hq⟩ := q.property
    intro h
    change q.val.1 ^ 2 = 4 * q.val.2 at h
    rw [← hq] at h
    have hz : (a - b) ^ 2 = 0 := by linear_combination h
    exact hab (sub_eq_zero.mp (sq_eq_zero_iff.mp hz))
  have hEnds (x : U) :
      ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = x.val.val := by
    obtain ⟨⟨a,b⟩, h⟩ := x.val.property
    change (a.val + b.val, a.val * b.val) = x.val.val at h
    refine ⟨a.val, b.val, ?_, ?_, ?_, h⟩
    · rw [← dist_zero_right]
      exact Metric.mem_sphere.mp a.property
    · rw [← dist_zero_right]
      exact Metric.mem_sphere.mp b.property
    · intro heq
      have hp := Prod.mk.inj h
      apply x.property
      rw [← hp.1, ← hp.2, heq]
      ring
  let homeo : DomainEnds ≃ₜ U :=
    { toFun := fun q ↦ ⟨⟨q.val, hC q⟩, hdist q⟩
      invFun := fun x ↦ ⟨x.val.val, hEnds x⟩
      left_inv := fun _ ↦ Subtype.ext rfl
      right_inv := fun _ ↦ Subtype.ext (Subtype.ext rfl)
      continuous_toFun := (continuous_subtypeVal.subtype_mk hC).subtype_mk hdist
      continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _ }
  exact homeo.isClosedEmbedding.locallyCompactSpace

/-- The ordered linked-pair action induced by the boundary-pair action. -/
private abbrev diagonalDeck {Γ E : Type*} [Group Γ] [TopologicalSpace E]
    (action : Γ →* (E ≃ₜ E)) : MulAction Γ (E × E) where
  smul γ q := (action γ q.1, action γ q.2)
  one_smul q := by change (action 1 q.1, action 1 q.2) = q; simp
  mul_smul γ δ q := by
    change (action (γ * δ) q.1, action (γ * δ) q.2) =
      (action γ (action δ q.1), action γ (action δ q.2))
    simp

/-- A finite cover by relatively compact injective sheets gives a Borel section. -/
private theorem exists_compact_borel_section {X Y : Type*}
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
  have hcover : (univ : Set Y) ⊆ ⋃ y, p '' V y := by
    intro y _
    exact mem_iUnion.mpr ⟨y, x y, ⟨hAx y, mem_interior_iff_mem_nhds.mpr (hxK y)⟩, hx y⟩
  obtain ⟨s, hscover⟩ := isCompact_univ.elim_finite_subcover
    (fun y ↦ p '' V y) (fun y ↦ hp.isOpenMap _ (hVo y)) hcover
  let index := Fintype.equivFin {y // y ∈ s}
  let F : Fin (Fintype.card {y // y ∈ s}) → Y := fun i ↦ (index.symm i).val
  let U i := p '' V (F i)
  have hUo (i) : IsOpen (U i) := hp.isOpenMap _ (hVo (F i))
  let piece i := U i \ ⋃ j, ⋃ _ : j < i, U j
  let sheets i := V (F i) ∩ p ⁻¹' piece i
  have hWm : MeasurableSet (⋃ i, sheets i) := by
    apply MeasurableSet.iUnion
    intro i
    exact (hVo (F i)).measurableSet.inter (hp.continuous.measurable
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
    have hI : I.Nonempty := ⟨index ⟨j,hjs⟩, by simpa [I, U, F] using hyj⟩
    let i := I.min' hI
    have hi : y ∈ U i := (Finset.mem_filter.mp (I.min'_mem hI)).2
    have hpi : y ∈ piece i := ⟨hi, fun h ↦ by
      obtain ⟨k, hk⟩ := mem_iUnion.mp h
      obtain ⟨hki, hyk⟩ := mem_iUnion.mp hk
      exact (not_lt_of_ge (I.min'_le _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hyk⟩))) hki⟩
    obtain ⟨z, hz, hpz⟩ := hi
    have hzp : z ∈ p ⁻¹' piece i := by
      change p z ∈ piece i
      rw [hpz]
      exact hpi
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

/-- On the invariant linked set, any two Borel transversals have equal quotient mass. -/
private theorem deckDomain_measure_eq {Γ X : Type*} [Group Γ] [Countable Γ]
    [MeasurableSpace X] [MulAction Γ X] [MeasurableConstSMul Γ X] {μ : Measure X}
    [SMulInvariantMeasure Γ X μ] {L D D' : Set X} (hL : MeasurableSet L)
    (hInv : ∀ (γ : Γ) (x : X), γ • x ∈ L ↔ x ∈ L)
    (hFree : ∀ x ∈ L, ∀ γ δ : Γ, γ • x = δ • x → γ = δ)
    (hmD : MeasurableSet D) (hmD' : MeasurableSet D') (hsD : D ⊆ L) (hsD' : D' ⊆ L)
    (hD : ∀ x ∈ L, ∃! y : X, y ∈ D ∧ ∃ γ : Γ, y = γ • x)
    (hD' : ∀ x ∈ L, ∃! y : X, y ∈ D' ∧ ∃ γ : Γ, y = γ • x) : μ D = μ D' := by
  let ν := μ.restrict L
  let : SMulInvariantMeasure Γ X ν := ⟨fun γ s hs ↦ by
    rw [Measure.restrict_apply ((measurable_const_smul γ) hs), Measure.restrict_apply hs]
    have heq : (fun x : X ↦ γ • x) ⁻¹' (s ∩ L) =
        (fun x : X ↦ γ • x) ⁻¹' s ∩ L := by
      ext x
      exact and_congr_right fun _ ↦ hInv γ x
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

private def chordDet (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

private theorem circle_conj_mul {a : ℂ} (ha : ‖a‖ = 1) : conj a * a = 1 := by
  rw [mul_comm, Complex.mul_conj', ha]
  norm_num

private theorem chord_direction {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    conj (b - a) * (a * b) = -(b - a) := by
  rw [map_sub]
  have h₁ := circle_conj_mul ha
  have h₂ := circle_conj_mul hb
  linear_combination a * h₂ - b * h₁

/-- In Klein coordinates the real affine line through two ideal points is one complex equation. -/
private theorem chordEquation_iff_det {a b w : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1)
    (hab : a ≠ b) :
    w + conj w * (a * b) = a + b ↔ chordDet (b - a) (w - a) = 0 := by
  let u := b - a
  let v := w - a
  have hu : conj u ≠ 0 := fun h ↦ sub_ne_zero.mpr hab.symm
    (by simpa using congrArg (starRingEnd ℂ) h)
  have hva : conj a * (a * b) = b := by rw [← mul_assoc, circle_conj_mul ha, one_mul]
  have hdir := chord_direction ha hb
  change _ ↔ chordDet u v = 0
  have h₁ : w + conj w * (a * b) = a + b ↔ v + conj v * (a * b) = 0 := by
    simp only [v, map_sub]
    constructor
    · intro h
      linear_combination h - hva
    · intro h
      linear_combination h + hva
  have h₂ : (v + conj v * (a * b)) * conj u = v * conj u - conj v * u := by
    rw [add_mul, mul_assoc (conj v), mul_comm (a * b), show conj u * (a * b) = -u from hdir]
    ring
  rw [h₁, ← mul_eq_zero_iff_right hu, h₂, sub_eq_zero]
  constructor
  · intro h
    have hi := congrArg Complex.im h
    simp only [chordDet, Complex.mul_im, Complex.conj_re, Complex.conj_im] at hi ⊢
    linarith
  · intro h
    apply Complex.ext <;>
      simp only [Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im]
    · ring
    · unfold chordDet at h
      linarith

private theorem chord_det_affine (u a c d : ℂ) (t : ℝ) :
    chordDet u ((1 - t) • c + t • d - a) =
      (1 - t) * chordDet u (c - a) + t * chordDet u (d - a) := by
  simp only [chordDet, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
    Complex.smul_re, Complex.smul_im, smul_eq_mul]
  ring

private theorem chord_normSq_affine {c d : ℂ} (hc : ‖c‖ = 1) (hd : ‖d‖ = 1) (t : ℝ) :
    Complex.normSq ((1 - t) • c + t • d) = 1 - t * (1 - t) * Complex.normSq (c - d) := by
  have hc' : Complex.normSq c = 1 := by simp [Complex.normSq_eq_norm_sq, hc]
  have hd' : Complex.normSq d = 1 := by simp [Complex.normSq_eq_norm_sq, hd]
  simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
    Complex.sub_im, Complex.smul_re, Complex.smul_im, smul_eq_mul] at hc' hd' ⊢
  linear_combination (1 - t) * hc' + t * hd'

private theorem chord_affine_of_det_zero {a b w : ℂ} (hab : a ≠ b)
    (hw : chordDet (b - a) (w - a) = 0) :
    ∃ t : ℝ, w = (1 - t) • a + t • b := by
  have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
  let q := (w - a) / (b - a)
  have hq : q.im = 0 := by
    dsimp only [q]
    rw [Complex.div_im, ← sub_div, div_eq_zero_iff]
    exact Or.inl (by simpa [chordDet, mul_comm] using hw)
  refine ⟨q.re, ?_⟩
  have hreal : (q.re : ℂ) = q := Complex.ext (by simp) (by simp [hq])
  have hmul : q * (b - a) = w - a := div_mul_cancel₀ _ hba
  rw [← hreal] at hmul
  simp only [Complex.real_smul, Complex.ofReal_sub, Complex.ofReal_one]
  linear_combination -hmul

private theorem chord_affine_interior {a b w : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1)
    (hab : a ≠ b) (hw : ‖w‖ < 1) (h : chordDet (b - a) (w - a) = 0) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ w = (1 - t) • a + t • b := by
  obtain ⟨t, ht⟩ := chord_affine_of_det_zero hab h
  have hsq : Complex.normSq w < 1 := by
    rw [Complex.normSq_eq_norm_sq]
    nlinarith [norm_nonneg w]
  rw [ht, chord_normSq_affine ha hb] at hsq
  have hprod : 0 < t * (1 - t) :=
    pos_of_mul_pos_left (by linarith : 0 < t * (1 - t) * Complex.normSq (a - b))
      (Complex.normSq_nonneg _)
  rcases mul_pos_iff.mp hprod with ⟨ht₀, ht₁⟩ | ⟨ht₀, ht₁⟩
  · exact ⟨t, ht₀, by linarith, ht⟩
  · linarith

private abbrev MeetsChord (w : ℂ) (q : DomainEnds) : Prop :=
  w + conj w * q.val.2 = q.val.1

private theorem circle_point_chord {a b c : ℂ} (hc : ‖c‖ = 1)
    (h : c + conj c * (a * b) = a + b) : c = a ∨ c = b := by
  have hprod : (c - a) * (c - b) = 0 := by
    linear_combination c * h - (a * b) * circle_conj_mul hc
  simpa only [mul_eq_zero, sub_eq_zero] using hprod

private theorem endpoints_meet_chord {a b : ℂ} (ha : ‖a‖ = 1) :
    a + conj a * (a * b) = a + b := by rw [← mul_assoc, circle_conj_mul ha, one_mul]

private theorem oppositeSigns_interpolate {r s : ℝ} (h : r * s < 0) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ (1 - t) * r + t * s = 0 := by
  have hn : r - s ≠ 0 := by
    intro h
    have he := sub_eq_zero.mp h
    rw [he] at ‹r * s < 0›
    nlinarith
  refine ⟨r / (r - s), ?_, ?_, ?_⟩
  · rcases mul_neg_iff.mp h with ⟨hr, hs⟩ | ⟨hr, hs⟩
    · exact div_pos hr (by linarith)
    · exact div_pos_of_neg_of_neg hr (by linarith)
  · rcases mul_neg_iff.mp h with ⟨hr, hs⟩ | ⟨hr, hs⟩
    · exact (div_lt_iff₀ (by linarith)).mpr (by linarith)
    · exact (div_lt_iff_of_neg (by linarith)).mpr (by linarith)
  · field_simp [hn]
    ring

private theorem linked_has_kleinCrossing {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) {q : DomainEnds × DomainEnds}
    (hq : q ∈ (currentIntersection action).1) :
    q.1.val.2 ≠ q.2.val.2 ∧
      ∃ w : ℂ, ‖w‖ < 1 ∧ MeetsChord w q.1 ∧ MeetsChord w q.2 := by
  obtain ⟨a, b, c, d, ha, hb, hc, hd, hab, hcd, hsign⟩ := hq
  have hsign' : chordDet (b - a) (c - a) * chordDet (b - a) (d - a) < 0 := hsign
  have ha_ne_b : a ≠ b := by
    rintro rfl
    simp [chordDet] at hsign'
  have hc_ne_d : c ≠ d := by
    rintro rfl
    exact (not_lt_of_ge (mul_self_nonneg _)) hsign'
  obtain ⟨t, ht₀, ht₁, ht⟩ := oppositeSigns_interpolate hsign'
  let w := (1 - t) • c + t • d
  have hw₂ : w + conj w * (c * d) = c + d := by
    apply (chordEquation_iff_det hc hd hc_ne_d).mpr
    rw [show w = (1 - t) • c + t • d from rfl, chord_det_affine]
    simp [chordDet, mul_comm]
  have hw₁ : w + conj w * (a * b) = a + b :=
    (chordEquation_iff_det ha hb ha_ne_b).mpr ((chord_det_affine _ _ _ _ _).trans ht)
  have hnorm : ‖w‖ < 1 := by
    have hpos : 0 < Complex.normSq (c - d) := Complex.normSq_pos.mpr (sub_ne_zero.mpr hc_ne_d)
    have hlt : Complex.normSq w < 1 := by
      rw [chord_normSq_affine hc hd]
      exact sub_lt_self _ (mul_pos (mul_pos ht₀ (by linarith)) hpos)
    rw [Complex.normSq_eq_norm_sq] at hlt
    nlinarith [norm_nonneg w]
  have hp : a * b ≠ c * d := by
    intro hp
    have hs : a + b = c + d := hw₁.symm.trans (hp ▸ hw₂)
    have hz : chordDet (b - a) (c - a) = 0 := (chordEquation_iff_det ha hb ha_ne_b).mp
      (by rw [hp, hs]; exact endpoints_meet_chord hc)
    rw [hz, zero_mul] at hsign'
    exact (lt_irrefl 0) hsign'
  refine ⟨?_, w, hnorm, ?_, ?_⟩
  · simpa only [← (Prod.mk.inj hab).2, ← (Prod.mk.inj hcd).2] using hp
  · simpa only [MeetsChord, ← (Prod.mk.inj hab).1, ← (Prod.mk.inj hab).2] using hw₁
  · simpa only [MeetsChord, ← (Prod.mk.inj hcd).1, ← (Prod.mk.inj hcd).2] using hw₂

private theorem linked_of_chords_cross {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) {q : DomainEnds × DomainEnds} {w : ℂ}
    (hp : q.1.val.2 ≠ q.2.val.2) (hw : ‖w‖ < 1)
    (h₁ : MeetsChord w q.1) (h₂ : MeetsChord w q.2) : q ∈ (currentIntersection action).1 := by
  obtain ⟨a, b, ha, hb, hane, hab⟩ := q.1.property
  obtain ⟨c, d, hc, hd, hcne, hcd⟩ := q.2.property
  have h₁' : w + conj w * (a * b) = a + b := by
    simpa only [MeetsChord, ← (Prod.mk.inj hab).1, ← (Prod.mk.inj hab).2] using h₁
  have h₂' : w + conj w * (c * d) = c + d := by
    simpa only [MeetsChord, ← (Prod.mk.inj hcd).1, ← (Prod.mk.inj hcd).2] using h₂
  have hdet₁ := (chordEquation_iff_det ha hb hane).mp h₁'
  have hdet₂ := (chordEquation_iff_det hc hd hcne).mp h₂'
  obtain ⟨t, ht₀, ht₁, hwt⟩ := chord_affine_interior hc hd hcne hw hdet₂
  let r := chordDet (b - a) (c - a)
  let s := chordDet (b - a) (d - a)
  have hzero : (1 - t) * r + t * s = 0 := by
    rw [← chord_det_affine, ← hwt]
    exact hdet₁
  have hr : r ≠ 0 := by
    intro hr
    have hs : s = 0 := by
      have hm : t * s = 0 := by simpa [hr] using hzero
      exact (mul_eq_zero.mp hm).resolve_left ht₀.ne'
    have hc' := circle_point_chord hc ((chordEquation_iff_det ha hb hane).mpr hr)
    have hd' := circle_point_chord hd ((chordEquation_iff_det ha hb hane).mpr hs)
    apply hp
    rw [← (Prod.mk.inj hab).2, ← (Prod.mk.inj hcd).2]
    rcases hc' with rfl | rfl <;> rcases hd' with rfl | rfl
    · exact (hcne rfl).elim
    · rfl
    · exact mul_comm _ _
    · exact (hcne rfl).elim
  refine ⟨a, b, c, d, ha, hb, hc, hd, hab, hcd, ?_⟩
  change r * s < 0
  rcases lt_or_gt_of_ne hr with hr' | hr'
  · refine mul_neg_iff.mpr (Or.inr ⟨hr', ?_⟩)
    by_contra! hs
    linarith only [hzero, mul_neg_of_pos_of_neg (sub_pos.mpr ht₁) hr',
      mul_nonpos_of_nonneg_of_nonpos ht₀.le hs]
  · refine mul_neg_iff.mpr (Or.inl ⟨hr', ?_⟩)
    by_contra! hs
    linarith only [hzero, mul_pos (sub_pos.mpr ht₁) hr', mul_nonneg ht₀.le hs]

private def kleinCross (q : DomainEnds × DomainEnds) : ℂ :=
  conj ((q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2))

private theorem kleinCross_eq_of_meets {q : DomainEnds × DomainEnds} {w : ℂ}
    (hp : q.1.val.2 ≠ q.2.val.2) (h₁ : MeetsChord w q.1) (h₂ : MeetsChord w q.2) :
    kleinCross q = w := by
  have h : conj w = (q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2) :=
    (eq_div_iff (sub_ne_zero.mpr hp)).mpr (by
      dsimp only [MeetsChord] at h₁ h₂
      linear_combination h₁ - h₂)
  simp only [kleinCross, ← h, Complex.conj_conj]

private theorem end_coeff_conj (q : DomainEnds) :
    conj q.val.1 * q.val.2 = q.val.1 ∧ conj q.val.2 * q.val.2 = 1 := by
  obtain ⟨a, b, ha, hb, _, hq⟩ := q.property
  rw [← hq]
  constructor
  · simp only [map_add]
    linear_combination b * circle_conj_mul ha + a * circle_conj_mul hb
  · simp only [map_mul]
    calc conj a * conj b * (a * b) = (conj a * a) * (conj b * b) := by ring
      _ = 1 := by rw [circle_conj_mul ha, circle_conj_mul hb, one_mul]

private theorem klein_formula_meets {s p t r : ℂ} (hpr : p ≠ r)
    (hsp : conj s * p = s) (hpp : conj p * p = 1)
    (htr : conj t * r = t) (hrr : conj r * r = 1) :
    let v := (s - t) / (p - r)
    conj v + v * p = s ∧ conj v + v * r = t := by
  dsimp only
  let v := (s - t) / (p - r)
  have hn := sub_ne_zero.mpr hpr
  have hv : v * (p - r) = s - t := div_mul_cancel₀ _ hn
  have hc : conj v * (conj p - conj r) = conj s - conj t := by
    simpa only [map_mul, map_sub] using congrArg (starRingEnd ℂ) hv
  have hc' : conj v * (p - r) = p * t - r * s := by
    calc conj v * (p - r) = -(conj v * (conj p - conj r) * (p * r)) := by
          linear_combination (conj v * r) * hpp - (conj v * p) * hrr
      _ = p * t - r * s := by
        rw [hc]
        linear_combination p * htr - r * hsp
  change conj v + v * p = s ∧ conj v + v * r = t
  constructor
  · apply mul_right_cancel₀ hn
    linear_combination hc' + p * hv
  · apply mul_right_cancel₀ hn
    linear_combination hc' + r * hv

private theorem linked_iff_kleinCross {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) (q : DomainEnds × DomainEnds) :
    q ∈ (currentIntersection action).1 ↔
      q.1.val.2 ≠ q.2.val.2 ∧ ‖kleinCross q‖ < 1 := by
  constructor
  · intro hq
    obtain ⟨hp, w, hw, h₁, h₂⟩ := linked_has_kleinCrossing action hq
    exact ⟨hp, by rwa [kleinCross_eq_of_meets hp h₁ h₂]⟩
  · rintro ⟨hp, hw⟩
    obtain ⟨hs, hpp⟩ := end_coeff_conj q.1
    obtain ⟨ht, hrr⟩ := end_coeff_conj q.2
    obtain ⟨h₁,h₂⟩ := klein_formula_meets hp hs hpp ht hrr
    apply linked_of_chords_cross action hp hw
    · simpa only [MeetsChord, kleinCross, Complex.conj_conj] using h₁
    · simpa only [MeetsChord, kleinCross, Complex.conj_conj] using h₂

private def diskGap (z : ℂ) := 1 - Complex.normSq z

private theorem diskGap_pos (z : DomainDisk) : 0 < diskGap z.val := by
  have hz : ‖z.val‖ < 1 := by
    rw [← dist_zero_right]
    exact z.property
  dsimp only [diskGap]
  rw [Complex.normSq_eq_norm_sq]
  nlinarith [norm_nonneg z.val]

private def toKlein (z : ℂ) : ℂ := (2 / (1 + Complex.normSq z) : ℝ) • z

private def fromKlein (w : ℂ) : ℂ := (1 / (1 + Real.sqrt (diskGap w)) : ℝ) • w

private theorem real_smul_normSq (r : ℝ) (z : ℂ) : Complex.normSq (r • z) =
    r ^ 2 * Complex.normSq z := by
  rw [Complex.normSq_eq_norm_sq, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
    ← Complex.normSq_eq_norm_sq]

private theorem toKlein_gap (z : ℂ) : diskGap (toKlein z) =
    (diskGap z / (1 + Complex.normSq z)) ^ 2 := by
  unfold diskGap toKlein
  rw [real_smul_normSq]
  have h : 1 + Complex.normSq z ≠ 0 := by linarith [Complex.normSq_nonneg z]
  field_simp [h]
  ring

private theorem fromKlein_norm_lt {w : ℂ} (hw : ‖w‖ < 1) : ‖fromKlein w‖ < 1 := by
  have hd : 1 ≤ 1 + Real.sqrt (diskGap w) := le_add_of_nonneg_right (Real.sqrt_nonneg _)
  unfold fromKlein
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  calc 1 / (1 + Real.sqrt (diskGap w)) * ‖w‖ ≤ 1 * ‖w‖ := by
        gcongr
        exact (div_le_one (by positivity)).mpr hd
    _ < 1 := by simpa using hw

private theorem toKlein_fromKlein {w : ℂ} (hw : ‖w‖ < 1) : toKlein (fromKlein w) = w := by
  let r := Real.sqrt (diskGap w)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hgap : 0 ≤ diskGap w := by
    rw [diskGap, Complex.normSq_eq_norm_sq]
    nlinarith [norm_nonneg w]
  have hrsq : r ^ 2 + Complex.normSq w = 1 := by
    have h := Real.sq_sqrt hgap
    unfold diskGap at h
    change r ^ 2 = _ at h
    linarith
  unfold toKlein fromKlein
  change (2 / (1 + Complex.normSq ((1 / (1 + r) : ℝ) • w)) : ℝ) •
    ((1 / (1 + r) : ℝ) • w) = w
  rw [real_smul_normSq, smul_smul]
  have hden : 1 + (1 / (1 + r)) ^ 2 * Complex.normSq w = 2 / (1 + r) := by
    field_simp
    nlinarith only [hrsq]
  rw [hden]
  have heq : 2 / (2 / (1 + r)) * (1 / (1 + r)) = 1 := by field_simp
  rw [heq, one_smul]

private theorem fromKlein_toKlein (z : DomainDisk) : fromKlein (toKlein z.val) = z.val := by
  have hp : 0 < 1 + Complex.normSq z.val := by linarith [Complex.normSq_nonneg z.val]
  have hr : 0 ≤ diskGap z.val / (1 + Complex.normSq z.val) := by
    exact div_nonneg (diskGap_pos z).le hp.le
  unfold fromKlein
  rw [toKlein_gap, Real.sqrt_sq hr]
  unfold toKlein
  rw [smul_smul]
  have heq : 1 / (1 + diskGap z.val / (1 + Complex.normSq z.val)) *
      (2 / (1 + Complex.normSq z.val)) = 1 := by
    have hne : 1 + diskGap z.val / (1 + Complex.normSq z.val) ≠ 0 := by linarith
    unfold diskGap at hne ⊢
    field_simp [hp.ne', hne]
    ring
  rw [heq, one_smul]

private theorem toKlein_norm_lt (z : DomainDisk) : ‖toKlein z.val‖ < 1 := by
  have h : 0 < diskGap (toKlein z.val) := by
    rw [toKlein_gap]
    exact pow_pos (div_pos (diskGap_pos z) (by linarith [Complex.normSq_nonneg z.val])) _
  rw [diskGap, Complex.normSq_eq_norm_sq] at h
  nlinarith [norm_nonneg (toKlein z.val)]

/-- The crossing point in Poincaré coordinates, extended measurably away from linked pairs. -/
private def diskCross (q : DomainEnds × DomainEnds) : DomainDisk :=
  if h : ‖kleinCross q‖ < 1 then
    ⟨fromKlein (kleinCross q), Metric.mem_ball.mpr (by
      rw [dist_zero_right]; exact fromKlein_norm_lt h)⟩
  else ⟨0, Metric.mem_ball_self zero_lt_one⟩

private theorem toKlein_diskCross {q : DomainEnds × DomainEnds} (hq : ‖kleinCross q‖ < 1) :
    toKlein (diskCross q).val = kleinCross q := by
  simp only [diskCross, dite_eq_left hq]
  exact toKlein_fromKlein hq

private theorem measurable_diskCross : Measurable diskCross := by
  have hk : Measurable kleinCross := by unfold kleinCross; fun_prop
  have hs : MeasurableSet {q | ‖kleinCross q‖ < 1} :=
    measurableSet_lt (continuous_norm.measurable.comp hk) measurable_const
  have hf : Measurable fromKlein := by unfold fromKlein diskGap; fun_prop
  have hm : Measurable fun q => (diskCross q).val := by
    rw [show (fun q => (diskCross q).val) =
      {q | ‖kleinCross q‖ < 1}.piecewise (fromKlein ∘ kleinCross) (fun _ ↦ 0) by
      funext q
      by_cases h : ‖kleinCross q‖ < 1 <;> simp [diskCross, h]]
    exact (hf.comp hk).piecewise hs measurable_const
  exact hm.subtype_mk

private theorem linked_measurable {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) :
    MeasurableSet (currentIntersection action).1 := by
  have hk : Measurable kleinCross := by unfold kleinCross; fun_prop
  have hp₁ : Measurable fun q : DomainEnds × DomainEnds ↦ q.1.val.2 := by fun_prop
  have hp₂ : Measurable fun q : DomainEnds × DomainEnds ↦ q.2.val.2 := by fun_prop
  rw [show (currentIntersection action).1 =
      {q | q.1.val.2 ≠ q.2.val.2} ∩ {q | ‖kleinCross q‖ < 1} from
    Set.ext fun q => linked_iff_kleinCross action q]
  exact (measurableSet_eq_fun hp₁ hp₂).compl.inter
    (measurableSet_lt (continuous_norm.measurable.comp hk) measurable_const)

private theorem circle_denominator_normSq {a z : ℂ} (ha : ‖a‖ = 1) :
    Complex.normSq (1 - conj z * a) = Complex.normSq (a - z) := by
  have h : conj (a - z) * a = 1 - conj z * a := by
    rw [map_sub, sub_mul, circle_conj_mul ha]
  rw [← h, map_mul, Complex.normSq_conj, Complex.normSq_eq_norm_sq a, ha]
  norm_num

/-- A point is on the hyperbolic chord exactly when its boundary distance ratio equals four. -/
private theorem ideal_chord_distance_identity (z : ℂ) {a b : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    toKlein z + conj (toKlein z) * (a * b) = a + b ↔
      Complex.normSq (a - b) * diskGap z ^ 2 =
        4 * (Complex.normSq (a - z) * Complex.normSq (b - z)) := by
  let u := (a - z) * (1 - conj z * b)
  let v := (b - z) * (1 - conj z * a)
  let p := Complex.normSq (a - z) * Complex.normSq (b - z)
  have hz : z * conj z = (Complex.normSq z : ℂ) := Complex.mul_conj z
  have hu : Complex.normSq u = p := by
    simp only [u, p, map_mul, circle_denominator_normSq hb]
  have hv : Complex.normSq v = p := by
    simp only [v, p, map_mul, circle_denominator_normSq ha]
    ring
  have hsub : u - v = (a - b) * (diskGap z : ℂ) := by
    simp only [u, v, diskGap, Complex.ofReal_sub, Complex.ofReal_one]
    linear_combination (b - a) * hz
  have hnorm : Complex.normSq (u + v) = 4 * p - Complex.normSq (a - b) * diskGap z ^ 2 := by
    have hp : Complex.normSq (u + v) + Complex.normSq (u - v) =
        2 * (Complex.normSq u + Complex.normSq v) := by
      simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im]
      ring
    rw [hu, hv, hsub, map_mul, Complex.normSq_ofReal] at hp
    linarith
  have hadd : u + v = ((1 + Complex.normSq z : ℝ) : ℂ) * (a + b) -
      2 * (z + conj z * (a * b)) := by
    simp only [u, v, Complex.ofReal_add, Complex.ofReal_one]
    linear_combination (a + b) * hz
  have hd : (1 + (Complex.normSq z : ℂ)) ≠ 0 := by
    rw [← Complex.ofReal_one, ← Complex.ofReal_add, Complex.ofReal_ne_zero]
    linarith [Complex.normSq_nonneg z]
  have hline : toKlein z + conj (toKlein z) * (a * b) = a + b ↔ u + v = 0 := by
    simp only [toKlein, Complex.real_smul, Complex.ofReal_div, Complex.ofReal_ofNat,
      Complex.ofReal_add, Complex.ofReal_one, map_mul, map_div₀, Complex.conj_ofReal,
      map_add, map_one, map_ofNat, hadd]
    constructor
    · intro h
      field_simp [hd] at h
      linear_combination -h
    · intro h
      field_simp [hd]
      linear_combination -h
  rw [hline, ← Complex.normSq_eq_zero, hnorm, sub_eq_zero, eq_comm]

private def diskRatio (z w : ℂ) : ℝ := Complex.normSq (z - w) / (diskGap z * diskGap w)

private theorem diskRatio_mul_gaps (z w : DomainDisk) :
    diskRatio z.val w.val * (diskGap z.val * diskGap w.val) = Complex.normSq (z.val - w.val) :=
  div_mul_cancel₀ _ (mul_pos (diskGap_pos z) (diskGap_pos w)).ne'

private theorem diskRatio_eq_of_dist_eq {a b c d : DomainDisk}
    (h : (2 * Real.arsinh (‖a.val - b.val‖ /
      Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2)))) =
      2 * Real.arsinh (‖c.val - d.val‖ /
        Real.sqrt ((1 - ‖c.val‖ ^ 2) * (1 - ‖d.val‖ ^ 2)))) :
    diskRatio a.val b.val = diskRatio c.val d.val := by
  have hg (x y : DomainDisk) : 0 ≤ (1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2) := by
    simpa only [diskGap, Complex.normSq_eq_norm_sq] using
      (mul_pos (diskGap_pos x) (diskGap_pos y)).le
  have hr : ‖a.val - b.val‖ / Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2)) =
      ‖c.val - d.val‖ / Real.sqrt ((1 - ‖c.val‖ ^ 2) * (1 - ‖d.val‖ ^ 2)) :=
    Real.arsinh_injective (by linarith only [h])
  have hs := congrArg (fun t : ℝ => t ^ 2) hr
  rwa [div_pow, div_pow, Real.sq_sqrt (hg a b), Real.sq_sqrt (hg c d),
    ← Complex.normSq_eq_norm_sq (a.val - b.val), ← Complex.normSq_eq_norm_sq (c.val - d.val),
    ← Complex.normSq_eq_norm_sq a.val, ← Complex.normSq_eq_norm_sq b.val,
    ← Complex.normSq_eq_norm_sq c.val, ← Complex.normSq_eq_norm_sq d.val] at hs

private theorem crossRatio_product (F : DomainDisk → DomainDisk)
    (hF : ∀ a b : DomainDisk, diskRatio (F a).val (F b).val = diskRatio a.val b.val)
    (z a b : DomainDisk) :
    Complex.normSq ((F a).val - (F b).val) * diskGap (F z).val ^ 2 *
      (Complex.normSq (a.val - z.val) * Complex.normSq (b.val - z.val)) =
    Complex.normSq (a.val - b.val) * diskGap z.val ^ 2 *
      (Complex.normSq ((F a).val - (F z).val) * Complex.normSq ((F b).val - (F z).val)) := by
  rw [← diskRatio_mul_gaps (F a) (F b), ← diskRatio_mul_gaps a z,
    ← diskRatio_mul_gaps b z, ← diskRatio_mul_gaps a b, ← diskRatio_mul_gaps (F a) (F z),
    ← diskRatio_mul_gaps (F b) (F z), hF a b, hF a z, hF b z]
  ring

private def radialApprox (a : DomainCircle) (n : ℕ) : DomainDisk :=
  ⟨(1 - 1 / ((n : ℝ) + 1) : ℝ) • a.val, by
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have ht : 0 ≤ 1 - 1 / ((n : ℝ) + 1) := sub_nonneg.mpr
      ((div_le_one hn).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n]))
    rw [Metric.mem_ball, dist_zero_right, norm_smul, Real.norm_eq_abs, abs_of_nonneg ht]
    have ha : ‖a.val‖ = 1 := by rw [← dist_zero_right]; exact a.property
    rw [ha, mul_one]
    exact sub_lt_self _ (one_div_pos.mpr hn)⟩

private theorem radialApprox_tendsto (a : DomainCircle) :
    Tendsto (fun n => (radialApprox a n).val) atTop (𝓝 a.val) := by
  have h : Tendsto (fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 1)) atTop (𝓝 (1 - 0 : ℝ)) :=
    tendsto_const_nhds.sub tendsto_one_div_add_atTop_nhds_zero_nat
  simpa only [radialApprox, sub_zero, one_smul] using h.smul (tendsto_const_nhds (x := a.val))

private def diskInClosed (z : DomainDisk) : DomainClosedDisk :=
  ⟨z.val, Metric.ball_subset_closedBall z.property⟩

private def circleInClosed (a : DomainCircle) : DomainClosedDisk :=
  ⟨a.val, Metric.sphere_subset_closedBall a.property⟩

private theorem radialApprox_map_tendsto
    (F : DomainClosedDisk ≃ₜ DomainClosedDisk) (f : DomainDisk → DomainDisk)
    (bnd : DomainCircle → DomainCircle)
    (hf : ∀ z, (F (diskInClosed z)).val = (f z).val)
    (hB : ∀ a, (F (circleInClosed a)).val = (bnd a).val) (a : DomainCircle) :
    Tendsto (fun n => (f (radialApprox a n)).val) atTop (𝓝 (bnd a).val) := by
  have h : Tendsto (fun n => diskInClosed (radialApprox a n)) atTop (𝓝 (circleInClosed a)) :=
    tendsto_subtype_rng.mpr (radialApprox_tendsto a)
  have hF := (continuous_subtypeVal.comp F.continuous).continuousAt.tendsto.comp h
  simpa only [Function.comp_def, hf, hB] using hF

private theorem boundary_crossRatio_product
    (F : DomainClosedDisk ≃ₜ DomainClosedDisk) (f : DomainDisk → DomainDisk)
    (bnd : DomainCircle → DomainCircle)
    (hf : ∀ z, (F (diskInClosed z)).val = (f z).val)
    (hB : ∀ a, (F (circleInClosed a)).val = (bnd a).val)
    (hRatio : ∀ a b : DomainDisk, diskRatio (f a).val (f b).val = diskRatio a.val b.val)
    (z : DomainDisk) (a b : DomainCircle) :
    Complex.normSq ((bnd a).val - (bnd b).val) * diskGap (f z).val ^ 2 *
      (Complex.normSq (a.val - z.val) * Complex.normSq (b.val - z.val)) =
    Complex.normSq (a.val - b.val) * diskGap z.val ^ 2 *
      (Complex.normSq ((bnd a).val - (f z).val) * Complex.normSq ((bnd b).val - (f z).val)) := by
  have ha := radialApprox_tendsto a
  have hb := radialApprox_tendsto b
  have hfa := radialApprox_map_tendsto F f bnd hf hB a
  have hfb := radialApprox_map_tendsto F f bnd hf hB b
  have hz : Tendsto (fun _ : ℕ ↦ z.val) atTop (𝓝 z.val) := tendsto_const_nhds
  have hfz : Tendsto (fun _ : ℕ ↦ (f z).val) atTop (𝓝 (f z).val) := tendsto_const_nhds
  have hleft := ((Complex.continuous_normSq.continuousAt.tendsto.comp (hfa.sub hfb)).mul
      (tendsto_const_nhds (x := diskGap (f z).val ^ 2))).mul
    ((Complex.continuous_normSq.continuousAt.tendsto.comp (ha.sub hz)).mul
      (Complex.continuous_normSq.continuousAt.tendsto.comp (hb.sub hz)))
  have hright := ((Complex.continuous_normSq.continuousAt.tendsto.comp (ha.sub hb)).mul
      (tendsto_const_nhds (x := diskGap z.val ^ 2))).mul
    ((Complex.continuous_normSq.continuousAt.tendsto.comp (hfa.sub hfz)).mul
      (Complex.continuous_normSq.continuousAt.tendsto.comp (hfb.sub hfz)))
  apply tendsto_nhds_unique hleft
  exact hright.congr fun n ↦
    (crossRatio_product f hRatio z (radialApprox a n) (radialApprox b n)).symm

private theorem ideal_chord_transport
    (F : DomainClosedDisk ≃ₜ DomainClosedDisk) (f : DomainDisk → DomainDisk)
    (bnd : DomainCircle → DomainCircle)
    (hf : ∀ z, (F (diskInClosed z)).val = (f z).val)
    (hB : ∀ a, (F (circleInClosed a)).val = (bnd a).val)
    (hRatio : ∀ a b : DomainDisk, diskRatio (f a).val (f b).val = diskRatio a.val b.val)
    (z : DomainDisk) (a b : DomainCircle)
    (hm : toKlein z.val + conj (toKlein z.val) * (a.val * b.val) = a.val + b.val) :
    toKlein (f z).val + conj (toKlein (f z).val) * ((bnd a).val * (bnd b).val) =
      (bnd a).val + (bnd b).val := by
  have hc (u : DomainCircle) : ‖u.val‖ = 1 := by
    rw [← dist_zero_right]
    exact Metric.mem_sphere.mp u.property
  have hn (u : DomainCircle) : Complex.normSq (u.val - z.val) ≠ 0 := by
    intro h₀
    have h := sub_eq_zero.mp (Complex.normSq_eq_zero.mp h₀)
    have hz : ‖z.val‖ < 1 := by rw [← dist_zero_right]; exact z.property
    rw [← h, hc u] at hz
    exact (lt_irrefl 1) hz
  have h₀ := (ideal_chord_distance_identity z.val (hc a) (hc b)).mp hm
  have h := boundary_crossRatio_product F f bnd hf hB hRatio z a b
  rw [h₀] at h
  apply (ideal_chord_distance_identity (f z).val (hc (bnd a)) (hc (bnd b))).mpr
  apply mul_right_cancel₀ (mul_ne_zero (hn a) (hn b))
  linear_combination h

private theorem continuous_toKlein : Continuous toKlein := by
  unfold toKlein
  exact (continuous_const.div (continuous_const.add Complex.continuous_normSq)
    (fun z ↦ by change 1 + Complex.normSq z ≠ 0; linarith [Complex.normSq_nonneg z])).smul
    continuous_id

/-- The compact incidence space produces a single compact bound on the endpoint pairs. -/
private theorem compact_endpoints_over_disk {K : Set DomainDisk} (hK : IsCompact K) :
    ∃ C : Set DomainEnds, IsCompact C ∧ ∀ (z : DomainDisk) (q : DomainEnds),
      z ∈ K → MeetsChord (toKlein z.val) q → q ∈ C := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let P := K × DomainCircle × DomainCircle
  let w (x : P) := toKlein x.1.val.val
  let a (x : P) := x.2.1.val
  let b (x : P) := x.2.2.val
  let L : Set P := {x | w x + conj (w x) * (a x * b x) = a x + b x}
  have hw : Continuous w :=
    continuous_toKlein.comp (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst))
  have ha : Continuous a := continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)
  have hb : Continuous b := continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)
  have hL : IsClosed L := isClosed_eq
    (hw.add ((Complex.continuous_conj.comp hw).mul (ha.mul hb))) (ha.add hb)
  let : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  have hne (x : L) : a x.val ≠ b x.val := by
    intro heq
    have hc : ‖a x.val‖ = 1 := by rw [← dist_zero_right]; exact x.val.2.1.property
    have hx := x.property
    change w x.val + conj (w x.val) * (a x.val * b x.val) = a x.val + b x.val at hx
    rw [← heq] at hx
    have h := (ideal_chord_distance_identity x.val.1.val.val hc hc).mp hx
    have hz : ‖x.val.1.val.val‖ < 1 := by rw [← dist_zero_right]; exact x.val.1.val.property
    have hn : a x.val - x.val.1.val.val ≠ 0 := by
      intro hzero
      have hsame := sub_eq_zero.mp hzero
      rw [← hsame, hc] at hz
      exact (lt_irrefl _) hz
    have hp := Complex.normSq_pos.mpr hn
    simp only [sub_self, map_zero, zero_mul] at h
    nlinarith only [h, mul_pos hp hp]
  let endpoint (x : L) : DomainEnds :=
    ⟨(a x.val + b x.val, a x.val * b x.val), a x.val, b x.val,
      by rw [← dist_zero_right]; exact x.val.2.1.property,
      by rw [← dist_zero_right]; exact x.val.2.2.property, hne x, rfl⟩
  have he : Continuous endpoint :=
    (((ha.add hb).prodMk (ha.mul hb)).comp continuous_subtypeVal).subtype_mk _
  refine ⟨range endpoint, isCompact_range he, ?_⟩
  rintro z q hz hq
  obtain ⟨u, v, hu, hv, _, huv⟩ := q.property
  let uc : DomainCircle := ⟨u, by rw [Metric.mem_sphere, dist_zero_right]; exact hu⟩
  let vc : DomainCircle := ⟨v, by rw [Metric.mem_sphere, dist_zero_right]; exact hv⟩
  have hmem : (⟨z, hz⟩, uc, vc) ∈ L := by
    change toKlein z.val + conj (toKlein z.val) * (u * v) = u + v
    simpa only [MeetsChord, ← (Prod.mk.inj huv).1, ← (Prod.mk.inj huv).2] using hq
  refine ⟨⟨(⟨z,hz⟩, uc, vc), hmem⟩, Subtype.ext ?_⟩
  exact huv

/-- Disk isometries with compatible boundary values preserve linked pairs and their crossing. -/
private theorem diskCross_transport {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) (γ : Γ)
    (F : DomainClosedDisk ≃ₜ DomainClosedDisk) (f : DomainDisk → DomainDisk)
    (bnd : DomainCircle ≃ₜ DomainCircle)
    (hf : ∀ z, (F (diskInClosed z)).val = (f z).val)
    (hB : ∀ a, (F (circleInClosed a)).val = (bnd a).val)
    (hRatio : ∀ a b : DomainDisk, diskRatio (f a).val (f b).val = diskRatio a.val b.val)
    (hAct : ∀ (a b : DomainCircle) (q : DomainEnds),
      q.val = (a.val + b.val, a.val * b.val) →
        (action γ q).val = ((bnd a).val + (bnd b).val, (bnd a).val * (bnd b).val))
    (q : DomainEnds × DomainEnds) (hq : q ∈ (currentIntersection action).1) :
    let q' := (action γ q.1, action γ q.2)
    q' ∈ (currentIntersection action).1 ∧ diskCross q' = f (diskCross q) := by
  let z := diskCross q
  let q' := (action γ q.1, action γ q.2)
  obtain ⟨hp, w, hw, h₁, h₂⟩ := linked_has_kleinCrossing action hq
  have hz : toKlein z.val = w :=
    (toKlein_diskCross ((linked_iff_kleinCross action q).mp hq).2).trans
      (kleinCross_eq_of_meets hp h₁ h₂)
  have transport (p : DomainEnds) (hm : MeetsChord (toKlein z.val) p) :
      MeetsChord (toKlein (f z).val) (action γ p) := by
    obtain ⟨a,b,ha,hb,_,hab⟩ := p.property
    let u : DomainCircle := ⟨a, by rw [Metric.mem_sphere, dist_zero_right]; exact ha⟩
    let v : DomainCircle := ⟨b, by rw [Metric.mem_sphere, dist_zero_right]; exact hb⟩
    have hline : toKlein z.val + conj (toKlein z.val) * (u.val * v.val) = u.val + v.val := by
      simpa only [MeetsChord, u, v, ← (Prod.mk.inj hab).1, ← (Prod.mk.inj hab).2] using hm
    have hact := hAct u v p hab.symm
    unfold MeetsChord
    rw [hact]
    exact ideal_chord_transport F f bnd hf hB hRatio z u v hline
  have h₁' := transport q.1 (by rwa [hz])
  have h₂' := transport q.2 (by rwa [hz])
  have hp' : q'.1.val.2 ≠ q'.2.val.2 := by
    intro h
    have hs : q'.1.val.1 = q'.2.val.1 := by
      rw [← h₁', ← h₂', h]
    have heq : q'.1 = q'.2 := Subtype.ext (Prod.ext hs h)
    have hqeq : q.1 = q.2 := (action γ).injective heq
    exact hp (congrArg (fun p : DomainEnds ↦ p.val.2) hqeq)
  have hq' : q' ∈ (currentIntersection action).1 :=
    linked_of_chords_cross action hp' (toKlein_norm_lt (f z)) h₁' h₂'
  refine ⟨hq', Subtype.ext ?_⟩
  have hK := toKlein_diskCross ((linked_iff_kleinCross action q').mp hq').2
  rw [kleinCross_eq_of_meets hp' h₁' h₂'] at hK
  simpa only [fromKlein_toKlein] using congrArg fromKlein hK

private abbrev BorelDeckDomain (Γ : Type*) {X : Type*} [Group Γ] [MulAction Γ X]
    [MeasurableSpace X] (L : Set X) := {D : Set X // MeasurableSet D ∧ D ⊆ L ∧
      ∀ q ∈ L, ∃! r : X, r ∈ D ∧ ∃ γ : Γ, r = γ • q}

/-- Pull a compactly bounded Borel section back along the equivariant crossing map. -/
private theorem domain_over_cover {Γ X Y Q : Type*} [Group Γ]
    [MulAction Γ X] [IsCancelSMul Γ X] [MulAction Γ Q]
    [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X] [MeasurableSpace X] [BorelSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace Q]
    {p : X → Y} (hp : IsLocalHomeomorph p) (hs : Surjective p)
    (hpγ : ∀ (γ : Γ) (x : X), p (γ • x) = p x)
    (hOrbit : ∀ x y, p x = p y → ∃ γ : Γ, γ • y = x)
    {L : Set Q} (hL : MeasurableSet L) (hInv : ∀ (γ : Γ) q, γ • q ∈ L ↔ q ∈ L)
    {cross : Q → X} (hm : Measurable cross)
    (hCross : ∀ (γ : Γ) q, q ∈ L → cross (γ • q) = γ • cross q) :
    ∃ (D : BorelDeckDomain Γ L) (K : Set X), IsCompact K ∧ ∀ q ∈ D.val, cross q ∈ K := by
  obtain ⟨W, K, hmW, hK, hWK, hW⟩ := exists_compact_borel_section hp hs
  let D := L ∩ cross ⁻¹' W
  have hD (q) (hq : q ∈ L) : ∃! r : Q, r ∈ D ∧ ∃ γ : Γ, r = γ • q := by
    obtain ⟨x, ⟨hx, hpx⟩, hx_unique⟩ := hW (p (cross q))
    obtain ⟨γ, hγ⟩ := hOrbit x (cross q) hpx
    refine ⟨γ • q, ⟨⟨(hInv γ q).mpr hq, ?_⟩, γ, rfl⟩, ?_⟩
    · change cross (γ • q) ∈ W
      rwa [hCross γ q hq, hγ]
    · rintro _ ⟨⟨_, hxδ⟩, δ, rfl⟩
      have hδ : p (cross (δ • q)) = p (cross q) := by rw [hCross δ q hq, hpγ]
      have heq := hx_unique (cross (δ • q)) ⟨hxδ, hδ⟩
      rw [hCross δ q hq, ← hγ] at heq
      have hδγ : δ = γ := IsCancelSMul.right_cancel δ γ (cross q) heq
      rw [hδγ]
  exact ⟨⟨D, hL.inter (hm hmW), inter_subset_left, hD⟩, K, hK, fun _ hq ↦ hWK hq.2⟩

private theorem diskRatio_of_ennrealDistance {a b c d : DomainDisk}
    (heq : ENNReal.ofReal (2 * Real.arsinh (‖a.val - b.val‖ /
      Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2)))) =
      ENNReal.ofReal (2 * Real.arsinh (‖c.val - d.val‖ /
        Real.sqrt ((1 - ‖c.val‖ ^ 2) * (1 - ‖d.val‖ ^ 2))))) :
    diskRatio a.val b.val = diskRatio c.val d.val := by
  have hn (z w : DomainDisk) :
      0 ≤ 2 * Real.arsinh (‖z.val - w.val‖ /
        Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))) :=
    mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr (by positivity))
  exact diskRatio_eq_of_dist_eq ((ENNReal.ofReal_eq_ofReal_iff (hn _ _) (hn _ _)).mp heq)

private theorem diskRatio_conjugation {X : Type*} [TopologicalSpace X] (d : X → X → ℝ≥0∞)
    (e : X ≃ₜ DomainDisk)
    (hd : ∀ x y : X, d x y = ENNReal.ofReal
      (2 * Real.arsinh (‖(e x).val - (e y).val‖ /
        Real.sqrt ((1 - ‖(e x).val‖ ^ 2) * (1 - ‖(e y).val‖ ^ 2)))))
    {g : X → X} (hg : ∀ x y, d (g x) (g y) = d x y) (a b : DomainDisk) :
    diskRatio (e (g (e.symm a))).val (e (g (e.symm b))).val = diskRatio a.val b.val := by
  have hr := hg (e.symm a) (e.symm b)
  rw [hd (g (e.symm a)) (g (e.symm b)), hd (e.symm a) (e.symm b)] at hr
  exact diskRatio_of_ennrealDistance (by simpa only [Homeomorph.apply_symm_apply] using hr)

private theorem current_domains_finite {Γ : Type*} [Group Γ] [Countable Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) :
    letI := diagonalDeck action
    let L := (currentIntersection action).1
    (∀ (γ : Γ) q, γ • q ∈ L ↔ q ∈ L) →
    (∀ q ∈ L, ∀ γ δ : Γ, γ • q = δ • q → γ = δ) →
    ∀ (D : BorelDeckDomain Γ L) {C : Set DomainEnds}, IsCompact C → D.val ⊆ C ×ˢ C →
      ∀ (α β : (geodesicCurrents action).1) (D₁ D₂ : BorelDeckDomain Γ L),
        (α.val.prod β.val) D₁.val ≠ ⊤ ∧
          (α.val.prod β.val) D₁.val = (α.val.prod β.val) D₂.val := by
  dsimp only
  let : MulAction Γ (DomainEnds × DomainEnds) := diagonalDeck action
  intro hInv hFree D C hC hDC α β D₁ D₂
  let : LocallyCompactSpace DomainEnds := domainEnds_locallyCompact
  let : Measure.Regular α.val := α.property.1
  let : Measure.Regular β.val := β.property.1
  let : MeasurableConstSMul Γ (DomainEnds × DomainEnds) :=
    ⟨fun γ ↦ ((action γ).continuous.prodMap (action γ).continuous).measurable⟩
  let μ := α.val.prod β.val
  let : SMulInvariantMeasure Γ (DomainEnds × DomainEnds) μ :=
    ⟨fun γ s hs ↦ by
      have hα : MeasurePreserving (action γ) α.val α.val :=
        ⟨(action γ).continuous.measurable, α.property.2 γ⟩
      have hβ : MeasurePreserving (action γ) β.val β.val :=
        ⟨(action γ).continuous.measurable, β.property.2 γ⟩
      have h := hα.prod hβ
      change μ ((Prod.map (action γ) (action γ)) ⁻¹' s) = μ s
      rw [← Measure.map_apply h.measurable hs, h.map_eq]⟩
  have hEq (V W : BorelDeckDomain Γ (currentIntersection action).1) : μ V.val = μ W.val :=
    deckDomain_measure_eq (μ := μ) (linked_measurable action) hInv hFree
      V.property.1 W.property.1 V.property.2.1 W.property.2.1 V.property.2.2 W.property.2.2
  have hf : μ D.val ≠ ⊤ := by
    have hα : α.val C < ⊤ := hC.measure_lt_top
    have hβ : β.val C < ⊤ := hC.measure_lt_top
    have hprod : μ (C ×ˢ C) = α.val C * β.val C := Measure.prod_prod C C
    have hfin : μ (C ×ˢ C) < ⊤ := by rw [hprod]; exact ENNReal.mul_lt_top hα hβ
    exact ((measure_mono hDC).trans_lt hfin).ne
  refine ⟨?_, hEq D₁ D₂⟩
  change μ D₁.val ≠ ⊤
  rwa [hEq D₁ D]

private theorem countable_deck_of_cover {U M Γ : Type*} [TopologicalSpace U]
    [SecondCountableTopology U] [TopologicalSpace M] [Group Γ] [MulAction Γ U] [IsCancelSMul Γ U]
    {p : U → M} (hp : IsCoveringMap p) (hproj : ∀ (γ : Γ) (z : U), p (γ • z) = p z)
    (z₀ : U) :
    Countable Γ := by
  let fiber := p ⁻¹' {p z₀}
  let : DiscreteTopology fiber := (hp (p z₀)).discreteTopology_fiber
  let : Countable fiber := countable_of_Lindelof_of_discrete
  let point (γ : Γ) : fiber := ⟨γ • z₀, hproj γ z₀⟩
  exact (show Injective point from fun a b he ↦
    IsCancelSMul.right_cancel a b z₀ (congrArg Subtype.val he)).countable

private theorem linked_endpoints_bound {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) {K : Set DomainDisk} (hK : IsCompact K) :
    ∃ C : Set DomainEnds, IsCompact C ∧
      ∀ q ∈ (currentIntersection action).1, diskCross q ∈ K → q ∈ C ×ˢ C := by
  obtain ⟨C, hC, hEnds⟩ := compact_endpoints_over_disk hK
  refine ⟨C, hC, fun q hq hk ↦ ?_⟩
  obtain ⟨hp, w, _, h₁, h₂⟩ := linked_has_kleinCrossing action hq
  have hKlein : toKlein (diskCross q).val = w :=
    (toKlein_diskCross ((linked_iff_kleinCross action q).mp hq).2).trans
      (kleinCross_eq_of_meets hp h₁ h₂)
  exact ⟨hEnds _ _ hk (by rwa [hKlein]), hEnds _ _ hk (by rwa [hKlein])⟩

private theorem crossing_orbit_data {Γ Q U : Type*} [Group Γ] [MulAction Γ Q]
    [MulAction Γ U] [IsCancelSMul Γ U] {L : Set Q} {cross : Q → U}
    (h : ∀ (γ : Γ) q, q ∈ L → γ • q ∈ L ∧ cross (γ • q) = γ • cross q) :
    (∀ (γ : Γ) q, γ • q ∈ L ↔ q ∈ L) ∧
      (∀ q ∈ L, ∀ (γ δ : Γ), γ • q = δ • q → γ = δ) := by
  refine ⟨fun γ q ↦ ⟨fun hq ↦ inv_smul_smul γ q ▸ (h γ⁻¹ (γ • q) hq).1,
    fun hq ↦ (h γ q hq).1⟩, ?_⟩
  intro q hq γ δ heq
  apply IsCancelSMul.right_cancel γ δ (cross q)
  rw [← (h γ q hq).2, ← (h δ q hq).2, heq]

universe u v

/-- Ordered linked-pair product mass is finite and independent of the Borel transversal. -/
theorem intersectionFundamentalDomain
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ e : UniversalCover o ≃ₜ disk,
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val,
                (boundary δ a).val * (boundary δ b).val)) →
        let linked := (currentIntersection action).1
        let Domain := {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
          ∀ q : E × E, q ∈ linked → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)}
        Nonempty Domain ∧
          ∀ (α β : (geodesicCurrents action).1) (D₁ D₂ : Domain),
            (currentIntersection action).2 D₁ α β ≠ ⊤ ∧
              (currentIntersection action).2 D₁ α β =
                (currentIntersection action).2 D₂ α β := by
  classical
  dsimp only
  let I := 𝓘(ℝ, B)
  let : LocallyPathConnectedSpace M := I.locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := I.semilocallySimplyConnectedSpace M
  let : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let U := UniversalCover o
  let Γ := FundamentalGroup M o
  let : RiemannianBundle (fun x : U ↦ TangentSpace I x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  let : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨h.toRiemannianMetric⟩
  intro e hdist deck boundary action hdeck hboundary haction
  let p : U → M := UniversalCover.proj
  have hp : IsQuotientCoveringMap p Γ := UniversalCover.isQuotientCoveringMap
  have hcp : IsCoveringMap p := UniversalCover.isCoveringMap o
  let : SecondCountableTopology U := e.secondCountableTopology
  let : T2Space U := e.isEmbedding.t2Space
  let : LocallyCompactSpace DomainDisk := Metric.isOpen_ball.locallyCompactSpace
  let : LocallyCompactSpace U := e.isClosedEmbedding.locallyCompactSpace
  let : MeasurableSpace U := borel U
  let : BorelSpace U := ⟨rfl⟩
  let : Countable Γ := countable_deck_of_cover hcp UniversalCover.proj_smul
    (UniversalCover.basepointLift o)
  have hlocal : IsLocalRiemannianIsometry I I p :=
    h.isLocalRiemannianIsometry_universalCoverProj o
  let f (γ : Γ) (z : DomainDisk) : DomainDisk := e (γ • e.symm z)
  have hf (γ : Γ) (z : DomainDisk) : (deck γ (diskInClosed z)).val = (f γ z).val := by
    simpa only [f, diskInClosed, Homeomorph.apply_symm_apply] using hdeck γ (e.symm z)
  have hratio (γ : Γ) (a b : DomainDisk) : diskRatio (f γ a).val (f γ b).val =
      diskRatio a.val b.val :=
    diskRatio_conjugation (Manifold.riemannianEDist I) e hdist
      (fun x y ↦ by simpa using (hp.deckIsometry hlocal γ).riemannianEDist_eq x y) a b
  let : MulAction Γ (DomainEnds × DomainEnds) := diagonalDeck action
  let L := (currentIntersection action).1
  let cross (q : DomainEnds × DomainEnds) : U := e.symm (diskCross q)
  have hcross (γ : Γ) (q : DomainEnds × DomainEnds) (hq : q ∈ L) :
      γ • q ∈ L ∧ cross (γ • q) = γ • cross q := by
    obtain ⟨hs, he⟩ := diskCross_transport action γ (deck γ) (f γ) (boundary γ) (hf γ)
      (hboundary γ) (hratio γ) (haction γ) q hq
    refine ⟨hs, ?_⟩
    change e.symm (diskCross (action γ q.1, action γ q.2)) = γ • cross q
    simp only [he, f, Homeomorph.symm_apply_apply, cross]
  obtain ⟨hInv, hFree⟩ := crossing_orbit_data hcross
  obtain ⟨D, K, hK, hDK⟩ := domain_over_cover hcp.isLocalHomeomorph
    (UniversalCover.proj_surjective_of_preconnectedSpace o) UniversalCover.proj_smul
    (fun _ _ h ↦ UniversalCover.proj_eq_iff_mem_orbit.mp h)
    (linked_measurable action) hInv (e.symm.continuous.measurable.comp measurable_diskCross)
    (fun γ q hq ↦ (hcross γ q hq).2)
  obtain ⟨C, hC, hEnds⟩ := linked_endpoints_bound action (hK.image e.continuous)
  have hDC : D.val ⊆ C ×ˢ C := by
    intro q hq
    exact hEnds q (D.property.2.1 hq) ⟨cross q, hDK q hq, e.apply_symm_apply _⟩
  exact ⟨⟨D⟩, current_domains_finite action hInv hFree D hC hDC⟩

end GrassmannianYangyang.Provider
