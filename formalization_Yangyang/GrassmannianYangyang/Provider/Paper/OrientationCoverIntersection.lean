module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.ExternalBonahon
import GrassmannianYangyang.Frozen.Paper.IntersectionFundamentalDomain
import GrassmannianYangyang.Provider.Paper.OrientationCoverIntersection.Cover
import GrassmannianYangyang.Provider.Paper.OrientationCoverIntersection.KleinDisk
import Mathlib.MeasureTheory.Group.FundamentalDomain
import TauCeti.AlgebraicTopology.UniversalCover.Countable
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

/-! # Native provider for `GE-S4-pair` (`orientationCoverIntersection`) -/

public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti TauCeti.Manifold
open GrassmannianYangyang.Provider.OrientationCoverIntersection
open scoped CompactlySupported ComplexConjugate ContDiff ENNReal Manifold NNReal Pointwise Topology

namespace GrassmannianYangyang.Provider

universe u v

/-- Distinct-root endpoint pairs form a locally compact space. -/
private theorem ends_locallyCompact : LocallyCompactSpace Ends := by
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
private theorem sFinite_of_regular {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [SecondCountableTopology X] [T2Space X] [MeasurableSpace X] [BorelSpace X]
    (μ : Measure X) [μ.Regular] : SFinite μ := by
  have _ : IsFiniteMeasureOnCompacts μ := inferInstance
  have _ : IsLocallyFiniteMeasure μ := inferInstance
  have _ : SigmaFinite μ := inferInstance
  infer_instance

/-- Diagonal action on `Ends × Ends` induced by an endpoint action. -/
private abbrev diagAction {Γ : Type*} [Group Γ] (action : Γ →* (Ends ≃ₜ Ends)) :
    MulAction Γ (Ends × Ends) where
  smul γ q := (action γ q.1, action γ q.2)
  one_smul q := by change (action 1 q.1, action 1 q.2) = q; simp
  mul_smul γ δ q := by
    change (action (γ * δ) q.1, action (γ * δ) q.2) =
      (action γ (action δ q.1), action γ (action δ q.2))
    simp

/-- A finite cover by relatively compact injective sheets yields a compactly contained Borel
section of a surjective local homeomorphism onto a compact space. -/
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
private theorem transversal_measure_eq {Γ X : Type*} [Group Γ] [Countable Γ]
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

/-- The linked locus `(currentIntersection action).1` is measurable. -/
private theorem linked_measurable {Γ : Type*} [Group Γ]
    (action : Γ →* (Ends ≃ₜ Ends)) :
    MeasurableSet (currentIntersection action).1 := by
  let cross (q : Ends × Ends) : ℂ := conj ((q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2))
  have hchar : (currentIntersection action).1 =
      {q : Ends × Ends | q.1.val.2 ≠ q.2.val.2} ∩ {q : Ends × Ends | ‖cross q‖ < 1} := by
    ext q
    rw [linked_iff_chords_cross]
    constructor
    · rintro ⟨hne, w, h₁, h₂⟩
      have hp : q.1.val.2 ≠ q.2.val.2 := by
        intro hp
        have hs : q.1.val.1 = q.2.val.1 := by
          dsimp only [MeetsChord] at h₁ h₂; rw [← h₁, ← h₂, hp]
        exact hne (Subtype.ext (Prod.ext hs hp))
      have hcw : cross q = w.val := by
        have h : conj w.val = (q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2) :=
          (eq_div_iff (sub_ne_zero.mpr hp)).mpr
            (by dsimp only [MeetsChord] at h₁ h₂; linear_combination h₁ - h₂)
        simp only [cross, ← h, Complex.conj_conj]
      exact ⟨hp, by change ‖cross q‖ < 1; rw [hcw]; exact disk_norm_lt_one w⟩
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
      refine ⟨hne, ⟨cross q, Metric.mem_ball.mpr (by rwa [dist_zero_right])⟩, ?_, ?_⟩
      · simpa only [MeetsChord, cross, Complex.conj_conj] using h1
      · simpa only [MeetsChord, cross, Complex.conj_conj] using h2
  rw [hchar]
  have hcross : Measurable cross := by unfold cross; fun_prop
  have hp₁ : Measurable fun q : Ends × Ends ↦ q.1.val.2 := by fun_prop
  have hp₂ : Measurable fun q : Ends × Ends ↦ q.2.val.2 := by fun_prop
  exact (measurableSet_eq_fun hp₁ hp₂).compl.inter
    (measurableSet_lt (continuous_norm.measurable.comp hcross) measurable_const)

/-- The deck action on the universal cover preserves `diskRatio` in Poincaré coordinates. -/
private theorem deck_preserves_diskRatio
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
private theorem universalCover_proper_compact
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
private theorem continuous_map_lineEquiv {Γ : Type*} [Group Γ]
    (action : Γ →* (Ends ≃ₜ Ends)) :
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

/-- Transport of Klein chord incidence under a deck transformation. -/
private lemma meetsChord_transport
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun u : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) u) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ u v : UniversalCover o, Manifold.riemannianEDist 𝓘(ℝ, B) u v =
        ENNReal.ofReal (2 * Real.arsinh (‖(e u).val - (e v).val‖ /
          Real.sqrt ((1 - ‖(e u).val‖ ^ 2) * (1 - ‖(e v).val‖ ^ 2)))))
    (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M o →* (Ends ≃ₜ Ends))
    (hdeck : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M o) (u : UniversalCover o),
        (deck δ ⟨(e u).val, Metric.ball_subset_closedBall (e u).property⟩).val = (e (δ • u)).val)
    (hbnd : ∀ (δ : FundamentalGroup M o) (z : Circle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (hact : ∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Ends),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    (δ : FundamentalGroup M o) (q : Ends) (z : Disk) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    MeetsChord (toKlein z.val) q →
      MeetsChord (toKlein (e (δ • e.symm z)).val) (action δ q) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  obtain ⟨a₀, b₀, ha₀, hb₀, _, hq⟩ := q.property
  let ca : Circle := ⟨a₀, by simpa [Metric.mem_sphere, dist_zero_right] using ha₀⟩
  let cb : Circle := ⟨b₀, by simpa [Metric.mem_sphere, dist_zero_right] using hb₀⟩
  have hact' := hact δ ca cb q hq.symm
  have hf' : ∀ w : Disk,
      (deck δ ⟨w.val, Metric.ball_subset_closedBall w.property⟩).val =
        (e (δ • e.symm w)).val := fun w ↦ by simpa using hdeck δ (e.symm w)
  have hratio := deck_preserves_diskRatio h o e hdist δ
  intro hm
  have hm' : toKlein z.val + conj (toKlein z.val) * (ca.val * cb.val) = ca.val + cb.val := by
    simpa only [MeetsChord, ca, cb, ← (Prod.mk.inj hq).1, ← (Prod.mk.inj hq).2] using hm
  have htr := ideal_chord_transport (deck δ) (fun w ↦ e (δ • e.symm w))
    (boundary δ) hf' (hbnd δ) hratio z ca cb hm'
  simpa only [MeetsChord, (Prod.mk.inj hact').1, (Prod.mk.inj hact').2] using htr

/-- Equivariance and freeness of the diagonal deck action on linked pairs of ends. -/
private lemma linked_equivariant_and_free
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk)
    (action : FundamentalGroup M o →* (Ends ≃ₜ Ends))
    (hmeets : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M o) (q : Ends) (z : Disk),
        MeetsChord (toKlein z.val) q →
          MeetsChord (toKlein (e (δ • e.symm z)).val) (action δ q)) :
    (∀ (δ : FundamentalGroup M o) (q : Ends × Ends),
      (action δ q.1, action δ q.2) ∈ (currentIntersection action).1 ↔
        q ∈ (currentIntersection action).1) ∧
    (∀ q ∈ (currentIntersection action).1, ∀ δ₁ δ₂ : FundamentalGroup M o,
      (action δ₁ q.1, action δ₁ q.2) = (action δ₂ q.1, action δ₂ q.2) → δ₁ = δ₂) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have htk (w : Disk) : toKlein (toKleinEquiv.symm w).val = w.val :=
    congrArg Subtype.val (toKleinEquiv.apply_symm_apply w)
  have hfwd (δ : FundamentalGroup M o) (q : Ends × Ends)
      (hq : q ∈ (currentIntersection action).1) :
      (action δ q.1, action δ q.2) ∈ (currentIntersection action).1 := by
    obtain ⟨hne, w, h1, h2⟩ := (linked_iff_chords_cross action q).mp hq
    rw [linked_iff_chords_cross]
    refine ⟨fun heq ↦ hne ((action δ).injective heq),
      toKleinEquiv (e (δ • e.symm (toKleinEquiv.symm w))), ?_, ?_⟩
    · exact hmeets δ q.1 (toKleinEquiv.symm w) (by rwa [htk w])
    · exact hmeets δ q.2 (toKleinEquiv.symm w) (by rwa [htk w])
  refine ⟨fun δ q ↦ ⟨fun hq ↦ ?_, hfwd δ q⟩, fun q hq δ₁ δ₂ heq ↦ ?_⟩
  · have hb' := hfwd δ⁻¹ (action δ q.1, action δ q.2) hq
    simpa [← Homeomorph.mul_apply, ← map_mul] using hb'
  · obtain ⟨hne, w, h1, h2⟩ := (linked_iff_chords_cross action q).mp hq
    let w1 := toKleinEquiv (e (δ₁ • e.symm (toKleinEquiv.symm w)))
    let w2 := toKleinEquiv (e (δ₂ • e.symm (toKleinEquiv.symm w)))
    have h11 : MeetsChord w1.val (action δ₁ q.1) :=
      hmeets δ₁ q.1 (toKleinEquiv.symm w) (by rwa [htk w])
    have h12 : MeetsChord w1.val (action δ₁ q.2) :=
      hmeets δ₁ q.2 (toKleinEquiv.symm w) (by rwa [htk w])
    have h21 : MeetsChord w2.val (action δ₁ q.1) := by
      rw [(Prod.mk.inj heq).1]
      exact hmeets δ₂ q.1 (toKleinEquiv.symm w) (by rwa [htk w])
    have h22 : MeetsChord w2.val (action δ₁ q.2) := by
      rw [(Prod.mk.inj heq).2]
      exact hmeets δ₂ q.2 (toKleinEquiv.symm w) (by rwa [htk w])
    have hw_eq : w1 = w2 := meetsChord_unique (fun h' ↦ hne ((action δ₁).injective h'))
      h11 h12 h21 h22
    exact IsCancelSMul.right_cancel δ₁ δ₂ (e.symm (toKleinEquiv.symm w))
      (e.injective (toKleinEquiv.injective hw_eq))

/-- Measurability of the crossing locus `{q | q.1 ≠ q.2 ∧ ∃ w ∈ W, onLine q.1 w ∧ onLine q.2 w}`. -/
private lemma bonahon_crossingSet_measurable {G : Type*} [Group G] (action : G →* (Ends ≃ₜ Ends))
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

/-- Klein-disk action of `FundamentalGroup Cover x`. -/
private def upstairsKleinAction
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover ((orientationCover h).1 x) ≃ₜ Disk) :
    FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x →* (Disk ≃ₜ Disk) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let j := FundamentalGroup.map (orientationCover h).1 x
  let P (δ : FundamentalGroup M ((orientationCover h).1 x)) : Disk ≃ₜ Disk :=
    { toFun := fun z ↦ e (δ • e.symm z)
      invFun := fun z ↦ e (δ⁻¹ • e.symm z)
      left_inv := fun z ↦ by simp
      right_inv := fun z ↦ by simp
      continuous_toFun := e.continuous.comp ((continuous_const_smul δ).comp e.symm.continuous)
      continuous_invFun := e.continuous.comp ((continuous_const_smul δ⁻¹).comp e.symm.continuous) }
  exact
    { toFun := fun γ ↦ toKleinEquiv.symm.trans ((P (j γ)).trans toKleinEquiv)
      map_one' := by ext z; simp [P]
      map_mul' := fun γ₁ γ₂ ↦ by
        ext z
        change (toKleinEquiv (e (j (γ₁ * γ₂) • e.symm (toKleinEquiv.symm z)))).val =
          (toKleinEquiv (e (j γ₁ • e.symm (toKleinEquiv.symm
            (toKleinEquiv (e (j γ₂ • e.symm (toKleinEquiv.symm z)))))))).val
        rw [Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply, map_mul, mul_smul] }

/-- Line action of `FundamentalGroup Cover x` conjugated by `lineEquiv`. -/
private def upstairsLineAction {G : Type*} [Group G] (upstairs : G →* (Ends ≃ₜ Ends)) :
    G →* (Line ≃ₜ Line) where
  toFun γ := lineEquiv.symm.trans ((upstairs γ).trans lineEquiv)
  map_one' := by apply Homeomorph.ext; intro l; simp
  map_mul' γ₁ γ₂ := by apply Homeomorph.ext; intro l; simp

/-- Verification of Bonahon's geometric action hypotheses for the upstairs Klein action. -/
private lemma upstairs_bonahon_hypotheses
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover ((orientationCover h).1 x) ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle
          (fun u : UniversalCover ((orientationCover h).1 x) ↦ TangentSpace 𝓘(ℝ, B) u) :=
        ⟨(h.universalCover ((orientationCover h).1 x)).toRiemannianMetric⟩
      ∀ u v : UniversalCover ((orientationCover h).1 x),
        Manifold.riemannianEDist 𝓘(ℝ, B) u v =
          ENNReal.ofReal (2 * Real.arsinh (‖(e u).val - (e v).val‖ /
            Real.sqrt ((1 - ‖(e u).val‖ ^ 2) * (1 - ‖(e v).val‖ ^ 2)))))
    (action : FundamentalGroup M ((orientationCover h).1 x) →* (Ends ≃ₜ Ends))
    (hmeets : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M ((orientationCover h).1 x)) (q : Ends) (z : Disk),
        MeetsChord (toKlein z.val) q →
          MeetsChord (toKlein (e (δ • e.symm z)).val) (action δ q)) :
    let d := upstairsKleinAction h x e
    let a := upstairsLineAction (action.comp (FundamentalGroup.map (orientationCover h).1 x))
    (∀ γ z w, coshSq (d γ z) (d γ w) = coshSq z w) ∧
    (∀ γ z₁ z₂ z₃, 0 < area (z₂.val - z₁.val) (z₃.val - z₁.val) →
      0 < area ((d γ z₂).val - (d γ z₁).val) ((d γ z₃).val - (d γ z₁).val)) ∧
    (∀ γ z, d γ z = z → γ = 1) ∧
    (∀ K : Set Disk, IsCompact K → {γ | (d γ '' K ∩ K).Nonempty}.Finite) ∧
    (∀ γ l w, onLine (a γ l) (d γ w) ↔ onLine l w) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let o : M := (orientationCover h).1 x
  let j := FundamentalGroup.map (orientationCover h).1 x
  let upstairs := action.comp j
  let d := upstairsKleinAction h x e
  let a := upstairsLineAction upstairs
  let φ : UniversalCover o ≃ₜ Disk := e.trans toKleinEquiv
  have hj_inj : Injective j := fundamentalGroup_map_injective h x
  have hd_ratio := deck_preserves_diskRatio h o e hdist
  have htk (w : Disk) : toKlein (toKleinEquiv.symm w).val = w.val :=
    congrArg Subtype.val (toKleinEquiv.apply_symm_apply w)
  refine ⟨fun γ z w ↦ ?_, fun γ z₁ z₂ z₃ hpos ↦ ?_, fun γ z hdz ↦ ?_, fun K hK ↦ ?_,
    fun γ l w ↦ ?_⟩
  · change coshSq (toKleinEquiv (e (j γ • e.symm (toKleinEquiv.symm z))))
      (toKleinEquiv (e (j γ • e.symm (toKleinEquiv.symm w)))) = coshSq z w
    rw [coshSq_toKlein, hd_ratio (j γ), ← coshSq_toKlein,
      Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
  · obtain ⟨hdiff, hpres⟩ := halfSpaceDeck_preserves_orientation h x e hdist γ
    obtain ⟨u, hu, hhol⟩ := disk_isometry_holomorphic
      (fun z ↦ e (j γ • e.symm z)) (hd_ratio (j γ)) hdiff hpres
    exact klein_preserves_area_of_holomorphic (disk_norm_lt_one _) hu hhol hpos
  · have hdz' : toKleinEquiv (e (j γ • e.symm (toKleinEquiv.symm z))) =
        toKleinEquiv (e (e.symm (toKleinEquiv.symm z))) := by
      simpa [d, upstairsKleinAction] using hdz
    have heq := e.injective (toKleinEquiv.injective hdz')
    exact hj_inj ((IsCancelSMul.right_cancel (j γ) 1 _ (heq.trans (one_smul _ _).symm)).trans
      (map_one j).symm)
  · have hU := universalCover_proper_compact (B := B) o (φ.symm '' K) (hK.image φ.symm.continuous)
    refine (hU.preimage hj_inj.injOn).subset fun γ hγ ↦ ?_
    obtain ⟨y, ⟨z, hzK, rfl⟩, hdyK⟩ := hγ
    refine ⟨φ.symm (d γ z), ⟨φ.symm z, mem_image_of_mem _ hzK, ?_⟩, mem_image_of_mem _ hdyK⟩
    change j γ • e.symm (toKleinEquiv.symm z) =
      e.symm (toKleinEquiv.symm (toKleinEquiv (e (j γ • e.symm (toKleinEquiv.symm z)))))
    rw [Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply]
  · let q := lineEquiv.symm l
    have hq_eq : l = lineEquiv q := (lineEquiv.apply_symm_apply l).symm
    have ha_eq : a γ l = lineEquiv (upstairs γ q) := rfl
    rw [ha_eq, onLine_lineEquiv_iff, hq_eq, onLine_lineEquiv_iff]
    constructor
    · intro h'
      have hback := hmeets (j γ)⁻¹ (upstairs γ q) (e (j γ • e.symm (toKleinEquiv.symm w)))
      have h3 : action (j γ)⁻¹ (upstairs γ q) = q := by
        change (action (j γ)⁻¹) (action (j γ) q) = q
        rw [← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel, map_one]; rfl
      have h2 : e ((j γ)⁻¹ • e.symm (e (j γ • e.symm (toKleinEquiv.symm w)))) =
          toKleinEquiv.symm w := by simp
      rw [h2, h3, htk w] at hback
      exact hback h'
    · intro h'
      have hfwd := hmeets (j γ) q (toKleinEquiv.symm w)
      rw [htk w] at hfwd
      exact hfwd h'

/-- Identification of the upstairs intersection pairing on `Dhat` with Bonahon's pairing on `X`. -/
private lemma upstairs_transversal_eq_bonahon
    {G : Type*} [Group G] [Countable G]
    (upstairs : G →* (Ends ≃ₜ Ends)) (d : G →* (Disk ≃ₜ Disk))
    (hfree : ∀ γ z, d γ z = z → γ = 1)
    (honLine : ∀ γ l w, onLine (upstairsLineAction upstairs γ l) (d γ w) ↔ onLine l w)
    (hInv : ∀ γ (q : Ends × Ends),
      (upstairs γ q.1, upstairs γ q.2) ∈ (currentIntersection upstairs).1 ↔
        q ∈ (currentIntersection upstairs).1)
    (hFree_linked : ∀ q ∈ (currentIntersection upstairs).1, ∀ γ₁ γ₂ : G,
      (upstairs γ₁ q.1, upstairs γ₁ q.2) = (upstairs γ₂ q.1, upstairs γ₂ q.2) → γ₁ = γ₂)
    {W : Set Disk} (hWm : MeasurableSet W)
    (hWfund : ∀ z : Disk, ∃! y : Disk, y ∈ W ∧ ∃ γ : G, y = d γ z)
    (Dhat : {S : Set (Ends × Ends) // MeasurableSet S ∧ S ⊆ (currentIntersection upstairs).1 ∧
      ∀ q : Ends × Ends, q ∈ (currentIntersection upstairs).1 → ∃! z : Ends × Ends, z ∈ S ∧
        ∃ γ : G, z = (upstairs γ q.1, upstairs γ q.2)})
    (μ ν : (geodesicCurrents upstairs).1) :
    (currentIntersection upstairs).2 Dhat μ ν =
      ((μ.val.map lineEquiv).prod (ν.val.map lineEquiv))
        {q : Line × Line | q.1 ≠ q.2 ∧ ∃ w ∈ W, onLine q.1 w ∧ onLine q.2 w} := by
  let a := upstairsLineAction upstairs
  let X : Set (Line × Line) := {q | q.1 ≠ q.2 ∧ ∃ w ∈ W, onLine q.1 w ∧ onLine q.2 w}
  let DW : Set (Ends × Ends) := Prod.map lineEquiv lineEquiv ⁻¹' X
  obtain ⟨hX_meas, hDW_meas⟩ := bonahon_crossingSet_measurable upstairs hWm
  have ha_line (γ : G) (e₀ : Ends) :
      upstairsLineAction upstairs γ (lineEquiv e₀) = lineEquiv (upstairs γ e₀) := by
    simp [upstairsLineAction]
  have hDW_sub : DW ⊆ (currentIntersection upstairs).1 := fun q hq ↦ by
    obtain ⟨hne, w, _, h1, h2⟩ := hq
    exact (linked_iff_chords_cross upstairs q).mpr
      ⟨fun h ↦ hne (congrArg lineEquiv h), w,
        (onLine_lineEquiv_iff q.1 w).mp h1, (onLine_lineEquiv_iff q.2 w).mp h2⟩
  have hDW_trans : ∀ q ∈ (currentIntersection upstairs).1,
      ∃! z : Ends × Ends, z ∈ DW ∧ ∃ γ : G, z = (upstairs γ q.1, upstairs γ q.2) := by
    intro q hq
    obtain ⟨hne, w, h1, h2⟩ := (linked_iff_chords_cross upstairs q).mp hq
    obtain ⟨y, ⟨hyW, γ, rfl⟩, hy_uniq⟩ := hWfund w
    refine ⟨(upstairs γ q.1, upstairs γ q.2), ⟨?_, γ, rfl⟩, ?_⟩
    · refine ⟨fun heq ↦ hne ((upstairs γ).injective (lineEquiv.injective heq)), d γ w, hyW, ?_, ?_⟩
      · simpa only [Prod.map_apply, ha_line] using
          (honLine γ (lineEquiv q.1) w).mpr ((onLine_lineEquiv_iff q.1 w).mpr h1)
      · simpa only [Prod.map_apply, ha_line] using
          (honLine γ (lineEquiv q.2) w).mpr ((onLine_lineEquiv_iff q.2 w).mpr h2)
    · rintro z ⟨⟨_, w', hw'W, h1', h2'⟩, γ', rfl⟩
      have h1_d : MeetsChord (d γ' w).val (upstairs γ' q.1) := (onLine_lineEquiv_iff _ _).mp (by
        simpa only [ha_line] using
          (honLine γ' (lineEquiv q.1) w).mpr ((onLine_lineEquiv_iff q.1 w).mpr h1))
      have h2_d : MeetsChord (d γ' w).val (upstairs γ' q.2) := (onLine_lineEquiv_iff _ _).mp (by
        simpa only [ha_line] using
          (honLine γ' (lineEquiv q.2) w).mpr ((onLine_lineEquiv_iff q.2 w).mpr h2))
      have hw'_eq : w' = d γ' w := meetsChord_unique (fun heq ↦ hne ((upstairs γ').injective heq))
        ((onLine_lineEquiv_iff _ _).mp h1') ((onLine_lineEquiv_iff _ _).mp h2') h1_d h2_d
      have hdw_eq : d γ' w = d γ w := hy_uniq (d γ' w) ⟨hw'_eq ▸ hw'W, γ', rfl⟩
      have hγ_eq : γ' = γ := by
        have h1 : d (γ⁻¹ * γ') w = w := by
          rw [map_mul, Homeomorph.mul_apply, hdw_eq, ← Homeomorph.mul_apply, ← map_mul,
            inv_mul_cancel, map_one]; rfl
        exact (eq_of_inv_mul_eq_one (hfree _ w h1)).symm
      subst hγ_eq; rfl
  have _ : LocallyCompactSpace Ends := ends_locallyCompact
  have _ : μ.val.Regular := μ.property.1
  have _ : ν.val.Regular := ν.property.1
  have _ : SFinite μ.val := sFinite_of_regular μ.val
  have _ : SFinite ν.val := sFinite_of_regular ν.val
  rw [Measure.map_prod_map μ.val ν.val lineEquiv.measurable lineEquiv.measurable,
    Measure.map_apply (lineEquiv.measurable.prodMap lineEquiv.measurable) hX_meas]
  let _ : MulAction G (Ends × Ends) := diagAction upstairs
  let _ : MeasurableConstSMul G (Ends × Ends) :=
    ⟨fun γ ↦ (upstairs γ).measurable.prodMap (upstairs γ).measurable⟩
  let _ : SMulInvariantMeasure G (Ends × Ends) (μ.val.prod ν.val) :=
    ⟨fun γ s hs ↦ by
      have hmap : (μ.val.prod ν.val).map (Prod.map (upstairs γ) (upstairs γ)) = μ.val.prod ν.val :=
        by rw [← Measure.map_prod_map _ _ (upstairs γ).measurable (upstairs γ).measurable,
          μ.property.2 γ, ν.property.2 γ]
      change (μ.val.prod ν.val) (Prod.map (upstairs γ) (upstairs γ) ⁻¹' s) = (μ.val.prod ν.val) s
      rw [← Measure.map_apply ((upstairs γ).measurable.prodMap (upstairs γ).measurable) hs]
      exact congrArg (fun m : Measure (Ends × Ends) ↦ m s) hmap⟩
  exact transversal_measure_eq (linked_measurable upstairs) hInv hFree_linked
    Dhat.property.1 hDW_meas Dhat.property.2.1 hDW_sub Dhat.property.2.2 hDW_trans

/-- Borel fundamental domain `W` and compact fundamental set `K` for the upstairs Klein action. -/
private lemma upstairs_fundamental_domain
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover ((orientationCover h).1 x) ≃ₜ Disk) :
    let d := upstairsKleinAction h x e
    ∃ W K : Set Disk, MeasurableSet W ∧ IsCompact K ∧
      (∀ z : Disk, ∃! y : Disk, y ∈ W ∧
        ∃ γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x, y = d γ z) ∧
      (∀ z : Disk, ∃ γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x,
        d γ z ∈ K) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
  let o : M := (orientationCover h).1 x
  let j := FundamentalGroup.map (orientationCover h).1 x
  let d := upstairsKleinAction h x e
  let φ : UniversalCover o ≃ₜ Disk := e.trans toKleinEquiv
  let _ : MeasurableSpace Cover := borel Cover
  have _ : BorelSpace Cover := ⟨rfl⟩
  let _ : MeasurableSpace (UniversalCover o) := borel (UniversalCover o)
  have _ : BorelSpace (UniversalCover o) := ⟨rfl⟩
  have _ : LocallyCompactSpace (UniversalCover o) :=
    Manifold.locallyCompact_of_finiteDimensional 𝓘(ℝ, B)
  obtain ⟨W₀, K₀, hW₀m, hK₀c, hW₀K₀, hW₀sec⟩ :=
    exists_compact_borel_section (isLocalHomeomorph_coverProj h x) (surjective_coverProj h x)
  refine ⟨φ '' W₀, φ '' K₀, φ.measurableEmbedding.measurableSet_image.mpr hW₀m,
    hK₀c.image φ.continuous, ?_, ?_⟩
  · intro z
    obtain ⟨u, ⟨huW₀, hpu⟩, huniq⟩ := hW₀sec (coverProj h x (φ.symm z))
    obtain ⟨γ, hγ⟩ := (coverProj_eq_iff h x u (φ.symm z)).mp hpu
    refine ⟨φ u, ⟨mem_image_of_mem _ huW₀, γ, by
      change φ u = toKleinEquiv (e (j γ • e.symm (toKleinEquiv.symm z))); rw [← hγ]; rfl⟩, ?_⟩
    rintro y ⟨⟨u', hu'W₀, rfl⟩, γ', hy⟩
    have hu'_eq : u' = j γ' • φ.symm z := φ.injective (by
      simpa [d, upstairsKleinAction, φ] using hy)
    exact congrArg φ (huniq u' ⟨hu'W₀, by rw [hu'_eq]; exact coverProj_smul h x γ' _⟩)
  · intro z
    obtain ⟨u, ⟨huW₀, hpu⟩, _⟩ := hW₀sec (coverProj h x (φ.symm z))
    obtain ⟨γ, hγ⟩ := (coverProj_eq_iff h x u (φ.symm z)).mp hpu
    refine ⟨γ, ?_⟩
    have hdu : d γ z = φ u := by
      change toKleinEquiv (e (j γ • e.symm (toKleinEquiv.symm z))) = φ u; rw [← hγ]; rfl
    exact hdu ▸ mem_image_of_mem _ (hW₀K₀ huW₀)

/-- Upstairs pairing properties obtained by applying `externalBonahon` (`GE-S4-Bonahon`). -/
private theorem upstairs_pairing_properties
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
    [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover ((orientationCover h).1 x) ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle
          (fun u : UniversalCover ((orientationCover h).1 x) ↦ TangentSpace 𝓘(ℝ, B) u) :=
        ⟨(h.universalCover ((orientationCover h).1 x)).toRiemannianMetric⟩
      ∀ u v : UniversalCover ((orientationCover h).1 x),
        Manifold.riemannianEDist 𝓘(ℝ, B) u v =
          ENNReal.ofReal (2 * Real.arsinh (‖(e u).val - (e v).val‖ /
            Real.sqrt ((1 - ‖(e u).val‖ ^ 2) * (1 - ‖(e v).val‖ ^ 2)))))
    (action : FundamentalGroup M ((orientationCover h).1 x) →* (Ends ≃ₜ Ends))
    (hmeets : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M ((orientationCover h).1 x)) (q : Ends) (z : Disk),
        MeetsChord (toKlein z.val) q →
          MeetsChord (toKlein (e (δ • e.symm z)).val) (action δ q))
    (Dhat : {S : Set (Ends × Ends) // MeasurableSet S ∧
      S ⊆ (currentIntersection action).1 ∧
      ∀ q : Ends × Ends, q ∈ (currentIntersection action).1 → ∃! z : Ends × Ends, z ∈ S ∧
        ∃ γ : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x,
          z = ((action.comp (FundamentalGroup.map (orientationCover h).1 x)) γ q.1,
            (action.comp (FundamentalGroup.map (orientationCover h).1 x)) γ q.2)}) :
    let j := FundamentalGroup.map (orientationCover h).1 x
    let upstairs := action.comp j
    letI : TopologicalSpace (Measure Ends) := (geodesicCurrents upstairs).2
    let Iup := (currentIntersection upstairs).2 Dhat
    (∀ μ ν : (geodesicCurrents upstairs).1, Iup μ ν ≠ ⊤ ∧ Iup μ ν = Iup ν μ) ∧
      Continuous (fun q : (geodesicCurrents upstairs).1 × (geodesicCurrents upstairs).1 ↦
        Iup q.1 q.2) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
  let o : M := (orientationCover h).1 x
  let j := FundamentalGroup.map (orientationCover h).1 x
  let upstairs := action.comp j
  let d := upstairsKleinAction h x e
  let a := upstairsLineAction upstairs
  let _ : Countable (FundamentalGroup Cover x) := countable_fundamentalGroup_cover x
  obtain ⟨hcosh, harea, hfree, hproper, honLine⟩ :=
    upstairs_bonahon_hypotheses h x e hdist action hmeets
  obtain ⟨hlink_inv, hlink_free⟩ := linked_equivariant_and_free (B := B) o e action hmeets
  obtain ⟨W, K, hWm, hKc, hWfund, hKcover⟩ := upstairs_fundamental_domain h x e
  have hcore : {z : Disk | z.val ∈ closure (convexHull ℝ (Metric.sphere (0 : ℂ) 1 ∩
      closure (range (fun γ : FundamentalGroup Cover x ↦
        (d γ ⟨0, Metric.mem_ball_self zero_lt_one⟩).val))))} = univ := by
    rw [limitSet_eq_circle d hcosh hKc hKcover]
    exact eq_univ_of_forall fun z ↦ subset_closure (disk_subset_convexHull_circle z)
  obtain ⟨hbon_symm, hbon_cont, _, _⟩ :=
    (externalBonahon d a hcosh harea hfree hproper honLine
      (by rw [hcore, interior_univ]; exact ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩, mem_univ _⟩)
      ⟨K, hKc, by rw [hcore]; exact subset_univ K, fun z _ ↦ hKcover z⟩).2 W hWm hWfund
  have hIup_eq (μ ν : (geodesicCurrents upstairs).1) :=
    upstairs_transversal_eq_bonahon upstairs d hfree honLine
      (fun γ q ↦ hlink_inv (j γ) q)
      (fun q hq γ₁ γ₂ heq ↦ fundamentalGroup_map_injective h x (hlink_free q hq (j γ₁) (j γ₂) heq))
      hWm hWfund Dhat μ ν
  have hmemC (μ : (geodesicCurrents upstairs).1) :
      (μ.val.map lineEquiv).Regular ∧ (∀ γ : FundamentalGroup Cover x,
        (μ.val.map lineEquiv).map (a γ) = μ.val.map lineEquiv) ∧
        ∀ᵐ l ∂(μ.val.map lineEquiv), ∀ w : Disk, onLine l w →
          w.val ∈ closure (convexHull ℝ (Metric.sphere (0 : ℂ) 1 ∩
            closure (range (fun γ : FundamentalGroup Cover x ↦
              (d γ ⟨0, Metric.mem_ball_self zero_lt_one⟩).val)))) := by
    have _ : μ.val.Regular := μ.property.1
    refine ⟨Measure.Regular.map lineEquiv, fun γ ↦ ?_,
      Filter.Eventually.of_forall fun _ w _ ↦ by
        have hw : w ∈ (univ : Set Disk) := mem_univ w; rwa [← hcore] at hw⟩
    rw [Measure.map_map (a γ).measurable lineEquiv.measurable]
    have hcomp : (a γ : Line → Line) ∘ lineEquiv = lineEquiv ∘ upstairs γ := by
      funext q; change lineEquiv (upstairs γ (lineEquiv.symm (lineEquiv q))) = _
      rw [lineEquiv.symm_apply_apply]; rfl
    rw [hcomp, ← Measure.map_map lineEquiv.measurable (upstairs γ).measurable, μ.property.2 γ]
  refine ⟨fun μ ν ↦ by rw [hIup_eq μ ν, hIup_eq ν μ]; exact hbon_symm _ (hmemC μ) _ (hmemC ν), ?_⟩
  let _ : TopologicalSpace (Measure Ends) := (geodesicCurrents upstairs).2
  let _ : TopologicalSpace (Measure Line) := TopologicalSpace.induced
    (fun α : Measure Line ↦ fun f : Line →C_c ℝ ↦ ∫ l, f l ∂α) inferInstance
  have hpush : Continuous (fun q : (geodesicCurrents upstairs).1 × (geodesicCurrents upstairs).1 ↦
      (q.1.val.map lineEquiv, q.2.val.map lineEquiv)) :=
    (continuous_map_lineEquiv upstairs).prodMap (continuous_map_lineEquiv upstairs)
  exact (hbon_cont.comp_continuous hpush fun q ↦ ⟨hmemC q.1, hmemC q.2⟩).congr
    fun q ↦ (hIup_eq q.1 q.2).symm

/-- Index-two decomposition `D ⊔ T_b D` is a disjoint Borel upstairs transversal. -/
private lemma indexTwo_double_transversal
    {G H : Type*} [Group G] [Group H] (j : H →* G) (action : G →* (Ends ≃ₜ Ends))
    (hlinked_inv : ∀ (δ : G) (q : Ends × Ends),
      (action δ q.1, action δ q.2) ∈ (currentIntersection action).1 ↔
        q ∈ (currentIntersection action).1)
    (hlinked_free : ∀ q ∈ (currentIntersection action).1, ∀ δ₁ δ₂ : G,
      (action δ₁ q.1, action δ₁ q.2) = (action δ₂ q.1, action δ₂ q.2) → δ₁ = δ₂)
    (b : G) (hb : b ∉ range j) (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    (D : {S : Set (Ends × Ends) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
      ∀ q : Ends × Ends, q ∈ (currentIntersection action).1 → ∃! z : Ends × Ends, z ∈ S ∧
        ∃ δ : G, z = (action δ q.1, action δ q.2)}) :
    let Tb : (Ends × Ends) ≃ₜ (Ends × Ends) := (action b).prodCongr (action b)
    MeasurableSet (Tb '' D.val) ∧ Tb '' D.val ⊆ (currentIntersection action).1 ∧
      Disjoint D.val (Tb '' D.val) ∧
      ∀ q ∈ (currentIntersection action).1,
        ∃! z : Ends × Ends, z ∈ D.val ∪ Tb '' D.val ∧
          ∃ γ : H, z = (action.comp j γ q.1, action.comp j γ q.2) := by
  let Tb : (Ends × Ends) ≃ₜ (Ends × Ends) := (action b).prodCongr (action b)
  obtain ⟨γbb, hγbb⟩ : b * b ∈ range j := by
    rcases hcoset (b * b) with hmem | ⟨γ, heq⟩
    · exact hmem
    · exfalso; exact hb ⟨γ, mul_left_cancel heq.symm⟩
  have hTb_inv (u q : Ends × Ends) (δ : G) (hu : Tb u = (action δ q.1, action δ q.2)) :
      u = (action (b⁻¹ * δ) q.1, action (b⁻¹ * δ) q.2) := by
    have h1 := congrArg Tb.symm hu
    rw [Tb.symm_apply_apply] at h1
    rw [h1]
    change ((action b).symm (action δ q.1), (action b).symm (action δ q.2)) = _
    have hinv : (action b).symm = action b⁻¹ := (map_inv action b).symm
    rw [hinv, map_mul, Homeomorph.mul_apply, Homeomorph.mul_apply]
  refine ⟨Tb.measurableEmbedding.measurableSet_image.mpr D.property.1,
    fun _ ⟨q, hqD, hqeq⟩ ↦ hqeq ▸ (hlinked_inv b q).mpr (D.property.2.1 hqD), ?_, ?_⟩
  · rw [Set.disjoint_left]
    rintro z hzD ⟨w, hwD, hzw⟩
    have hzL : z ∈ (currentIntersection action).1 := D.property.2.1 hzD
    have hwz : w = (action b⁻¹ z.1, action b⁻¹ z.2) := by
      have h1 := hTb_inv w z 1 (by simpa [Tb] using hzw)
      simpa using h1
    have hw_eq : w = z := (D.property.2.2 z hzL).unique ⟨hwD, b⁻¹, hwz⟩ ⟨hzD, 1, by simp⟩
    subst hw_eq
    have hzw' : (action b w.1, action b w.2) = (action 1 w.1, action 1 w.2) := by
      change (action b w.1, action b w.2) = w at hzw; simpa using hzw
    exact hb ⟨1, (map_one j).trans (hlinked_free w hzL b 1 hzw').symm⟩
  · intro q hq
    obtain ⟨z, ⟨hzD, δ, hzq⟩, _⟩ := D.property.2.2 q hq
    have hex : ∃ z' : Ends × Ends, z' ∈ D.val ∪ Tb '' D.val ∧
        ∃ γ : H, z' = (action.comp j γ q.1, action.comp j γ q.2) := by
      rcases hcoset δ with ⟨γ, rfl⟩ | ⟨γ, rfl⟩
      · exact ⟨z, Or.inl hzD, γ, hzq⟩
      · refine ⟨Tb z, Or.inr ⟨z, hzD, rfl⟩, γbb * γ, ?_⟩
        rw [hzq]
        change (action b (action (b * j γ) q.1), action b (action (b * j γ) q.2)) = _
        simp only [← Homeomorph.mul_apply, ← map_mul, ← mul_assoc, ← hγbb]; rfl
    obtain ⟨z₀, hz₀⟩ := hex
    refine ⟨z₀, hz₀, ?_⟩
    rintro z' ⟨hz'U, γ', hz'q⟩
    obtain ⟨hz₀U, γ₀, hz₀q⟩ := hz₀
    have hcomp (u v : Ends × Ends) (hu : u ∈ D.val) (hv : v ∈ D.val) (a₁ a₂ : G)
        (huq : u = (action a₁ q.1, action a₁ q.2)) (hvq : v = (action a₂ q.1, action a₂ q.2)) :
        u = v := (D.property.2.2 q hq).unique ⟨hu, a₁, huq⟩ ⟨hv, a₂, hvq⟩
    rcases hz'U with hz'D | ⟨w', hw'D, rfl⟩ <;> rcases hz₀U with hz₀D | ⟨w₀, hw₀D, rfl⟩
    · exact hcomp z' z₀ hz'D hz₀D (j γ') (j γ₀) hz'q hz₀q
    · exfalso
      have hw₀q := hTb_inv w₀ q (j γ₀) hz₀q
      have hδ := hlinked_free q hq (j γ') (b⁻¹ * j γ₀)
        (hz'q.symm.trans ((hcomp z' w₀ hz'D hw₀D (j γ') (b⁻¹ * j γ₀) hz'q hw₀q).trans hw₀q))
      exact hb ⟨γ₀ * γ'⁻¹, by
        rw [map_mul, map_inv]
        simpa [mul_assoc] using (congrArg (fun g ↦ b * g * (j γ')⁻¹) hδ).symm⟩
    · exfalso
      have hw'q := hTb_inv w' q (j γ') hz'q
      have hδ := hlinked_free q hq (b⁻¹ * j γ') (j γ₀)
        (hw'q.symm.trans ((hcomp w' z₀ hw'D hz₀D (b⁻¹ * j γ') (j γ₀) hw'q hz₀q).trans hz₀q))
      exact hb ⟨γ' * γ₀⁻¹, by
        rw [map_mul, map_inv]
        simpa [mul_assoc] using congrArg (fun g ↦ b * g * (j γ₀)⁻¹) hδ⟩
    · exact congrArg Tb (hcomp w' w₀ hw'D hw₀D (b⁻¹ * j γ') (b⁻¹ * j γ₀)
        (hTb_inv w' q (j γ') hz'q) (hTb_inv w₀ q (j γ₀) hz₀q))

/-- Doubling identity `I_up(J α, J β) = 2 * I_down(α, β)` on index-two transversals. -/
private lemma indexTwo_pairing_double
    {G H : Type*} [Group G] [Group H] [Countable H]
    (j : H →* G) (hj_inj : Injective j) (action : G →* (Ends ≃ₜ Ends))
    (hlinked_inv : ∀ (δ : G) (q : Ends × Ends),
      (action δ q.1, action δ q.2) ∈ (currentIntersection action).1 ↔
        q ∈ (currentIntersection action).1)
    (hlinked_free : ∀ q ∈ (currentIntersection action).1, ∀ δ₁ δ₂ : G,
      (action δ₁ q.1, action δ₁ q.2) = (action δ₂ q.1, action δ₂ q.2) → δ₁ = δ₂)
    (b : G) (hb : b ∉ range j) (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    (D : {S : Set (Ends × Ends) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
      ∀ q : Ends × Ends, q ∈ (currentIntersection action).1 → ∃! z : Ends × Ends, z ∈ S ∧
        ∃ δ : G, z = (action δ q.1, action δ q.2)})
    (Dhat : {S : Set (Ends × Ends) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
      ∀ q : Ends × Ends, q ∈ (currentIntersection action).1 → ∃! z : Ends × Ends, z ∈ S ∧
        ∃ γ : H, z = (action.comp j γ q.1, action.comp j γ q.2)})
    (α β : (geodesicCurrents action).1) :
    let J : (geodesicCurrents action).1 → (geodesicCurrents (action.comp j)).1 := fun μ ↦
      ⟨μ.val, μ.property.1, fun γ ↦ μ.property.2 (j γ)⟩
    (currentIntersection (action.comp j)).2 Dhat (J α) (J β) =
      2 * (currentIntersection action).2 D α β := by
  let upstairs := action.comp j
  let Tb : (Ends × Ends) ≃ₜ (Ends × Ends) := (action b).prodCongr (action b)
  obtain ⟨hTbD_meas, hTbD_sub, hdisj, hD2_trans⟩ :=
    indexTwo_double_transversal j action hlinked_inv hlinked_free b hb hcoset D
  have _ : LocallyCompactSpace Ends := ends_locallyCompact
  have _ : α.val.Regular := α.property.1
  have _ : β.val.Regular := β.property.1
  have _ : SFinite α.val := sFinite_of_regular α.val
  have _ : SFinite β.val := sFinite_of_regular β.val
  let _ : MulAction H (Ends × Ends) := diagAction upstairs
  let _ : MeasurableConstSMul H (Ends × Ends) :=
    ⟨fun γ ↦ (upstairs γ).measurable.prodMap (upstairs γ).measurable⟩
  let _ : SMulInvariantMeasure H (Ends × Ends) (α.val.prod β.val) :=
    ⟨fun γ s hs ↦ by
      have hmap : (α.val.prod β.val).map (Prod.map (upstairs γ) (upstairs γ)) = α.val.prod β.val :=
        by
          have hαg : α.val.map (upstairs γ) = α.val := α.property.2 (j γ)
          have hβg : β.val.map (upstairs γ) = β.val := β.property.2 (j γ)
          rw [← Measure.map_prod_map _ _ (upstairs γ).measurable (upstairs γ).measurable, hαg, hβg]
      change (α.val.prod β.val) (Prod.map (upstairs γ) (upstairs γ) ⁻¹' s) = (α.val.prod β.val) s
      rw [← Measure.map_apply ((upstairs γ).measurable.prodMap (upstairs γ).measurable) hs]
      exact congrArg (fun m : Measure (Ends × Ends) ↦ m s) hmap⟩
  have hDhat_eq : (α.val.prod β.val) Dhat.val = (α.val.prod β.val) (D.val ∪ Tb '' D.val) :=
    transversal_measure_eq (linked_measurable action) (fun γ q ↦ hlinked_inv (j γ) q)
      (fun q hq γ₁ γ₂ heq ↦ hj_inj (hlinked_free q hq (j γ₁) (j γ₂) heq))
      Dhat.property.1 (D.property.1.union hTbD_meas)
      Dhat.property.2.1 (union_subset D.property.2.1 hTbD_sub) Dhat.property.2.2 hD2_trans
  have hTb_mass : (α.val.prod β.val) (Tb '' D.val) = (α.val.prod β.val) D.val := by
    have hmap : (α.val.prod β.val).map Tb = α.val.prod β.val := by
      change (α.val.prod β.val).map (Prod.map (action b) (action b)) = α.val.prod β.val
      rw [← Measure.map_prod_map _ _ (action b).measurable (action b).measurable,
        α.property.2 b, β.property.2 b]
    calc (α.val.prod β.val) (Tb '' D.val)
        = ((α.val.prod β.val).map Tb) (Tb '' D.val) :=
            congrArg (fun m : Measure (Ends × Ends) ↦ m (Tb '' D.val)) hmap.symm
      _ = (α.val.prod β.val) (Tb ⁻¹' (Tb '' D.val)) := Measure.map_apply Tb.measurable hTbD_meas
      _ = (α.val.prod β.val) D.val := by rw [Set.preimage_image_eq D.val Tb.injective]
  change (α.val.prod β.val) Dhat.val = 2 * (α.val.prod β.val) D.val
  rw [hDhat_eq, measure_union hdisj hTbD_meas, hTb_mass, two_mul]

/-- Additivity and `ℝ≥0`-scaling of product measures evaluated on a measurable domain `D`. -/
private lemma pairing_bilinearity {G : Type*} [Group G] (action : G →* (Ends ≃ₜ Ends))
    (D : {S : Set (Ends × Ends) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
      ∀ q : Ends × Ends, q ∈ (currentIntersection action).1 → ∃! z : Ends × Ends, z ∈ S ∧
        ∃ δ : G, z = (action δ q.1, action δ q.2)})
    (α₁ α₂ β₁ β₂ : (geodesicCurrents action).1) (r : ℝ≥0) :
    let pairing := (currentIntersection action).2 D
    ((α₁.val + α₂.val).prod β₁.val) D.val = pairing α₁ β₁ + pairing α₂ β₁ ∧
    (α₁.val.prod (β₁.val + β₂.val)) D.val = pairing α₁ β₁ + pairing α₁ β₂ ∧
    (((r : ℝ≥0∞) • α₁.val).prod β₁.val) D.val = (r : ℝ≥0∞) * pairing α₁ β₁ ∧
    (α₁.val.prod ((r : ℝ≥0∞) • β₁.val)) D.val = (r : ℝ≥0∞) * pairing α₁ β₁ := by
  have _ : LocallyCompactSpace Ends := ends_locallyCompact
  have _ : α₁.val.Regular := α₁.property.1
  have _ : α₂.val.Regular := α₂.property.1
  have _ : β₁.val.Regular := β₁.property.1
  have _ : β₂.val.Regular := β₂.property.1
  have _ : SFinite α₁.val := sFinite_of_regular α₁.val
  have _ : SFinite α₂.val := sFinite_of_regular α₂.val
  have _ : SFinite β₁.val := sFinite_of_regular β₁.val
  have _ : SFinite β₂.val := sFinite_of_regular β₂.val
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ((α₁.val + α₂.val).prod β₁.val) D.val =
      (α₁.val.prod β₁.val) D.val + (α₂.val.prod β₁.val) D.val
    rw [Measure.prod_apply D.property.1, Measure.prod_apply D.property.1,
      Measure.prod_apply D.property.1, lintegral_add_measure]
  · change (α₁.val.prod (β₁.val + β₂.val)) D.val =
      (α₁.val.prod β₁.val) D.val + (α₁.val.prod β₂.val) D.val
    rw [Measure.prod_apply D.property.1, Measure.prod_apply D.property.1,
      Measure.prod_apply D.property.1]
    simp only [add_apply]
    exact lintegral_add_left (measurable_measure_prodMk_left D.property.1) _
  · change (((r : ℝ≥0∞) • α₁.val).prod β₁.val) D.val = (r : ℝ≥0∞) * (α₁.val.prod β₁.val) D.val
    rw [Measure.prod_apply D.property.1, Measure.prod_apply D.property.1, lintegral_smul_measure]
    rfl
  · change (α₁.val.prod ((r : ℝ≥0∞) • β₁.val)) D.val = (r : ℝ≥0∞) * (α₁.val.prod β₁.val) D.val
    rw [Measure.prod_apply D.property.1, Measure.prod_apply D.property.1]
    simp only [smul_apply, smul_eq_mul]
    exact lintegral_const_mul _ (measurable_measure_prodMk_left D.property.1)

/-- Native provider for `GE-S4-pair` (`GrassmannianYangyang.orientationCoverIntersection`). -/
theorem orientationCoverIntersection
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    let projection := (orientationCover h).1
    let o := projection x
    let j := FundamentalGroup.map projection x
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
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ b : FundamentalGroup M o, b ∉ range j →
          (∀ a : FundamentalGroup M o, a ∈ range j ∨ ∃ γ : FundamentalGroup Cover x, a = b * j γ) →
          let upstairs := action.comp j
          let linked := (currentIntersection action).1
          let Domain := {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
            ∀ q : E × E, q ∈ linked → ∃! z : E × E, z ∈ S ∧
              ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)}
          let UpstairsDomain := {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
            ∀ q : E × E, q ∈ linked → ∃! z : E × E, z ∈ S ∧
              ∃ δ : FundamentalGroup Cover x, z = (upstairs δ q.1, upstairs δ q.2)}
          letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
          let Downstairs := (geodesicCurrents action).1
          ∀ (D : Domain) (Dhat : UpstairsDomain),
            let pairing := (currentIntersection action).2 D
            let J : Downstairs → (geodesicCurrents upstairs).1 := fun α ↦
              ⟨α.val, α.property.1, fun γ ↦ α.property.2 (j γ)⟩
            (∀ α β : Downstairs,
              (currentIntersection upstairs).2 Dhat (J α) (J β) = 2 * pairing α β ∧
                pairing α β ≠ ⊤ ∧ pairing α β = pairing β α) ∧
            Continuous (fun q : Downstairs × Downstairs ↦ pairing q.1 q.2) ∧
            ∀ (α₁ α₂ β₁ β₂ : Downstairs) (r : ℝ≥0),
              ((α₁.val + α₂.val).prod β₁.val) D.val = pairing α₁ β₁ + pairing α₂ β₁ ∧
              (α₁.val.prod (β₁.val + β₂.val)) D.val = pairing α₁ β₁ + pairing α₁ β₂ ∧
              (((r : ℝ≥0∞) • α₁.val).prod β₁.val) D.val = (r : ℝ≥0∞) * pairing α₁ β₁ ∧
              (α₁.val.prod ((r : ℝ≥0∞) • β₁.val)) D.val = (r : ℝ≥0∞) * pairing α₁ β₁ := by
  dsimp only
  intro e hdist deck boundary action hdeck hbnd hact b hb hcoset D Dhat
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :=
    connectedSpace_cover h x b hb
  let o := (orientationCover h).1 x
  let j := FundamentalGroup.map (orientationCover h).1 x
  let _ : Countable (FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x) :=
    countable_fundamentalGroup_cover x
  have hmeets := meetsChord_transport h o e hdist deck boundary action hdeck hbnd hact
  obtain ⟨hlink_inv, hlink_free⟩ := linked_equivariant_and_free (B := B) o e action hmeets
  obtain ⟨hup_symm, hup_cont⟩ := upstairs_pairing_properties h x e hdist action hmeets Dhat
  have hdouble (α β : (geodesicCurrents action).1) := indexTwo_pairing_double j
    (fundamentalGroup_map_injective h x) action hlink_inv hlink_free b hb hcoset D Dhat α β
  have hfin (α β : (geodesicCurrents action).1) :=
    ((intersectionFundamentalDomain h o e hdist deck boundary action hdeck hbnd hact).2 α β D D).1
  let J : (geodesicCurrents action).1 → (geodesicCurrents (action.comp j)).1 := fun μ ↦
    ⟨μ.val, μ.property.1, fun γ ↦ μ.property.2 (j γ)⟩
  refine ⟨fun α β ↦ ⟨hdouble α β, hfin α β, ?_⟩, ?_, pairing_bilinearity action D⟩
  · have hsymm := (hup_symm (J α) (J β)).2
    rw [hdouble α β, hdouble β α] at hsymm
    simpa [← mul_assoc, ENNReal.inv_mul_cancel two_ne_zero (by simp)] using
      congrArg (fun r : ℝ≥0∞ ↦ (2 : ℝ≥0∞)⁻¹ * r) hsymm
  · let _ : TopologicalSpace (Measure Ends) := (geodesicCurrents action).2
    have hJ : Continuous J := by
      let _ : TopologicalSpace (Measure Ends) := (geodesicCurrents (action.comp j)).2
      exact continuous_subtypeVal.subtype_mk _
    have hmul : Continuous (fun r : ℝ≥0∞ ↦ (2 : ℝ≥0∞)⁻¹ * r) :=
      ENNReal.continuous_const_mul (by simp)
    refine (hmul.comp (hup_cont.comp (hJ.prodMap hJ))).congr fun q ↦ ?_
    have hq : (currentIntersection (action.comp j)).2 Dhat (J q.1) (J q.2) =
        2 * (currentIntersection action).2 D q.1 q.2 := hdouble q.1 q.2
    rw [Function.comp_apply, Function.comp_apply, Prod.map_fst, Prod.map_snd, hq, ← mul_assoc,
      ENNReal.inv_mul_cancel two_ne_zero (by simp), one_mul]

end GrassmannianYangyang.Provider
