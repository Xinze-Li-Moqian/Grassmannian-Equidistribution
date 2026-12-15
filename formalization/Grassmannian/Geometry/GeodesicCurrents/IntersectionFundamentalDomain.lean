module

public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection
import Grassmannian.Geometry.GeodesicCurrents.MixedIntersectionBound.DeckFreeness
import Mathlib.MeasureTheory.Group.FundamentalDomain
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti
open scoped ComplexConjugate ContDiff ENNReal Manifold Pointwise Topology

namespace Grassmannian.Surfaces

private abbrev DomainDisk := Metric.ball (0 : ℂ) 1
private abbrev DomainClosedDisk := Metric.closedBall (0 : ℂ) 1
private abbrev DomainCircle := Metric.sphere (0 : ℂ) 1
private abbrev DomainEnds := {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

open Grassmannian.Surfaces.KleinCover
  (ends_locallyCompact exists_compact_borel_section transversal_measure_eq linked_measurable
   linked_iff_chords_cross MeetsChord kleinCross linked_iff_kleinCross fromKlein toKlein
   fromKlein_norm_lt toKlein_norm_lt fromKlein_toKlein toKlein_fromKlein disk_norm_lt_one
   ideal_chord_distance_identity diskRatio diskGap diskRatio_eq_of_dist_eq ideal_chord_transport)

open Grassmannian.Surfaces.MixedIntersectionBound (countable_deck_of_cover)

/-- The ordered linked-pair action induced by the boundary-pair action. -/
private abbrev diagonalDeck {Γ E : Type*} [Group Γ] [TopologicalSpace E]
    (action : Γ →* (E ≃ₜ E)) : MulAction Γ (E × E) where
  smul γ q := (action γ q.1, action γ q.2)
  one_smul q := by change (action 1 q.1, action 1 q.2) = q; simp
  mul_smul γ δ q := by
    change (action (γ * δ) q.1, action (γ * δ) q.2) =
      (action γ (action δ q.1), action γ (action δ q.2))
    simp

private theorem linked_has_kleinCrossing {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) {q : DomainEnds × DomainEnds}
    (hq : q ∈ (currentIntersection action).1) :
    q.1.val.2 ≠ q.2.val.2 ∧
      ∃ w : ℂ, ‖w‖ < 1 ∧ MeetsChord w q.1 ∧ MeetsChord w q.2 := by
  obtain ⟨hne,w,h₁,h₂⟩ := (linked_iff_chords_cross action q).mp hq
  exact ⟨((linked_iff_kleinCross action q).mp hq).1,w.val,disk_norm_lt_one w,h₁,h₂⟩

private theorem linked_of_chords_cross {Γ : Type*} [Group Γ]
    (action : Γ →* (DomainEnds ≃ₜ DomainEnds)) {q : DomainEnds × DomainEnds} {w : ℂ}
    (hp : q.1.val.2 ≠ q.2.val.2) (hw : ‖w‖ < 1)
    (h₁ : MeetsChord w q.1) (h₂ : MeetsChord w q.2) : q ∈ (currentIntersection action).1 := by
  exact (linked_iff_chords_cross action q).mpr
    ⟨fun he ↦ hp (congrArg (fun r : DomainEnds ↦ r.val.2) he),
      ⟨w, Metric.mem_ball.mpr (by rwa [dist_zero_right])⟩, h₁, h₂⟩

private theorem kleinCross_eq_of_meets {q : DomainEnds × DomainEnds} {w : ℂ}
    (hp : q.1.val.2 ≠ q.2.val.2) (h₁ : MeetsChord w q.1) (h₂ : MeetsChord w q.2) :
    kleinCross q = w := by
  have h : conj w = (q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2) :=
    (eq_div_iff (sub_ne_zero.mpr hp)).mpr (by
      dsimp only [MeetsChord] at h₁ h₂
      linear_combination h₁ - h₂)
  simp only [kleinCross, ← h, Complex.conj_conj]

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

private def diskInClosed (z : DomainDisk) : DomainClosedDisk :=
  ⟨z.val, Metric.ball_subset_closedBall z.property⟩

private def circleInClosed (a : DomainCircle) : DomainClosedDisk :=
  ⟨a.val, Metric.sphere_subset_closedBall a.property⟩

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
  let : LocallyCompactSpace DomainEnds := ends_locallyCompact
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
    transversal_measure_eq (μ := μ) (linked_measurable action) hInv hFree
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

end Grassmannian.Surfaces
