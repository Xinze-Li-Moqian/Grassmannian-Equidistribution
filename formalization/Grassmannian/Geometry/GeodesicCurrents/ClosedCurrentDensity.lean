module

public import Grassmannian.Geometry.GeodesicCurrents.KleinFrameMeasure
public import Grassmannian.Geometry.GeodesicCurrents.FrameLeaf
public import Grassmannian.Geometry.GeodesicCurrents.ReturnAverage
public import Grassmannian.Geometry.GeodesicCurrents.VagueCone

@[expose] public noncomputable section

open MeasureTheory Set
open scoped CompactlySupported ENNReal NNReal Topology UpperHalfPlane

namespace Grassmannian.Surfaces.Measures

open ClosingMatrix

private theorem count_orbit_map {Γ : Type*} [Group Γ]
    (a : Γ →* (KleinLine ≃ₜ KleinLine)) (l : KleinLine) (b : Γ) :
    (Measure.count.restrict (range fun c : Γ ↦ a c l)).map (a b) =
      Measure.count.restrict (range fun c : Γ ↦ a c l) := by
  ext S hS
  rw [Measure.map_apply (a b).continuous.measurable hS,
    Measure.restrict_apply ((a b).continuous.measurable hS), Measure.restrict_apply hS,
    count_eq_encard, count_eq_encard, ← (a b).injective.encard_image]
  congr 2
  ext z
  constructor
  · rintro ⟨_, ⟨hz, c, rfl⟩, rfl⟩
    refine ⟨hz, b * c, ?_⟩
    change a (b * c) l = a b (a c l)
    rw [map_mul, Homeomorph.mul_apply]
  · rintro ⟨hz, c, rfl⟩
    refine ⟨a (b⁻¹ * c) l, ⟨?_, b⁻¹ * c, rfl⟩, ?_⟩
    · change a b (a (b⁻¹ * c) l) ∈ S
      rwa [← Homeomorph.mul_apply, ← map_mul, ← mul_assoc, mul_inv_cancel, one_mul]
    · rw [← Homeomorph.mul_apply, ← map_mul, ← mul_assoc, mul_inv_cancel, one_mul]

private theorem exists_even_time_cutoff :
    ∃ ρ : ℝ → ℝ, Continuous ρ ∧ HasCompactSupport ρ ∧
      (∀ t, ρ (-t) = ρ t) ∧ (∫ t, ρ t ∂volume) = 1 := by
  let f (t : ℝ) := max 0 (1 - |t|)
  have hc : Continuous f := continuous_const.max (continuous_const.sub continuous_abs)
  have hs : HasCompactSupport f := by
    refine (isCompact_Icc (a := (-1 : ℝ)) (b := 1)).of_isClosed_subset isClosed_closure
      (closure_minimal (fun t ht ↦ ?_) isClosed_Icc)
    have ht' : 0 < f t := lt_of_le_of_ne (le_max_left _ _) (Ne.symm ht)
    have ht'' : |t| ≤ 1 := by
      dsimp [f] at ht'
      rw [lt_max_iff] at ht'
      linarith [ht'.resolve_left (lt_irrefl _)]
    exact abs_le.mp ht''
  let I := ∫ t, f t ∂volume
  have hI : 0 < I := integral_pos_of_integrable_nonneg_ne_zero hc
    (hc.integrable_of_hasCompactSupport hs) (fun _ ↦ le_max_left _ _) (x := 0) (by simp [f])
  refine ⟨fun t ↦ I⁻¹ * f t, continuous_const.mul hc,
    hs.mono (fun t ht h ↦ ht (by simp [h])), fun t ↦ by simp [f], ?_⟩
  rw [integral_const_mul, inv_mul_cancel₀ hI.ne']

variable {Γ : Type*} [Group Γ] [Countable Γ]
variable (d : Γ →* (Disk ≃ₜ Disk)) (a : Γ →* (KleinLine ≃ₜ KleinLine))

omit [Countable Γ] in
private theorem quotient_neg (g : Frame) :
    frameQuotientMk (frameDeck d) (-g) = frameQuotientMk (frameDeck d) g := by
  apply (frameQuotientMk_eq_iff _ _ _).mpr
  exact ⟨⟨-1, neg_one_mem_frameDeck d⟩, by rw [neg_mul, one_mul]⟩

omit [Countable Γ] in
private theorem quotient_orbit_of_line
    (hon : ∀ b l x, onLine (a b l) (d b x) ↔ onLine l x)
    (hD : Function.Injective d) (hsurj : ∀ b, ∃ g : Frame, kleinFrameAction g = d b)
    (g h : Frame) (hl : frameLine g ∈ range (fun b : Γ ↦ a b (frameLine h))) :
    ∃ t : ℝ, frameQuotientMk (frameDeck d) g =
        quotientFrameFlow (frameDeck d) t (frameQuotientMk _ h) ∨
      frameQuotientMk (frameDeck d) g =
        quotientFrameReverse (frameDeck d) (quotientFrameFlow (frameDeck d) t (frameQuotientMk _ h)) := by
  obtain ⟨b, hb⟩ := hl
  obtain ⟨δ, hδ⟩ := frameDeckLabel_surjective d hD hsurj b
  have hl' : frameLine g = frameLine (δ.val * h) := by
    rw [frameDeck_line d a hon, hδ]
    exact hb.symm
  rcases (mkE_eq_iff _ _).mp (endpointLineHomeo.injective hl') with he | he
  · obtain ⟨t, ht | ht⟩ := exists_frameTranslation_of_same_endpoints g (δ.val * h) he.1 he.2
    all_goals
      use t
      left
      rw [quotientFrameFlow_mk, ht]
    · exact (frameQuotientMk_eq_iff _ _ _).mpr ⟨δ, mul_assoc _ _ _⟩
    · rw [quotient_neg d]
      exact (frameQuotientMk_eq_iff _ _ _).mpr ⟨δ, mul_assoc _ _ _⟩
  · obtain ⟨t, ht | ht⟩ := exists_frameTranslation_of_same_endpoints g (δ.val * h * frameFlip)
      (he.1.trans (frameEnd_flip_zero _).symm) (he.2.trans (frameEnd_flip_one _).symm)
    all_goals
      use -t
      right
      rw [quotientFrameReverse, quotientFrameFlow_mk, frameRight_mk, ht]
    · rw [mul_assoc (δ.val * h), frameFlip_mul]
      exact (frameQuotientMk_eq_iff _ _ _).mpr ⟨δ, by simp only [mul_assoc]⟩
    · rw [quotient_neg d, mul_assoc (δ.val * h), frameFlip_mul]
      exact (frameQuotientMk_eq_iff _ _ _).mpr ⟨δ, by simp only [mul_assoc]⟩

variable (D : Set Frame)

private def quotientCurrent (α : Measure KleinLine) : Measure (FrameQuotient (frameDeck d)) :=
  ((kleinFrameMeasure α).restrict D).map (frameQuotientMk (frameDeck d))

omit [Countable Γ] in
private theorem isFiniteMeasure_quotientCurrent {B : Set Frame}
    (hB : IsCompact B) (hDB : D ⊆ B) (α : Measure KleinLine) [SFinite α]
    [IsFiniteMeasureOnCompacts α] : IsFiniteMeasure (quotientCurrent d D α) := by
  let _ := kleinFrameMeasure_finiteOnCompacts α
  constructor
  rw [quotientCurrent, Measure.map_apply (continuous_frameQuotientMk _).measurable MeasurableSet.univ,
    preimage_univ, Measure.restrict_apply_univ]
  exact (measure_mono hDB).trans_lt hB.measure_lt_top

private theorem frame_test_compact (ψ : KleinLine →C_c ℝ) {ρ : ℝ → ℝ} (hs : HasCompactSupport ρ) :
    HasCompactSupport (fun g : Frame ↦ ψ (frameLine g) * ρ (frameTime g)) := by
  obtain ⟨R, hR⟩ := (hs.image continuous_abs).bddAbove
  refine (isCompact_frameWindow ψ.hasCompactSupport R).of_isClosed_subset isClosed_closure
    (closure_minimal (fun g hg ↦ ?_) (ψ.hasCompactSupport.isClosed.preimage continuous_frameLine |>.inter
      (isClosed_le continuous_frameTime.abs continuous_const)))
  exact ⟨subset_closure (left_ne_zero_of_mul hg),
    hR (mem_image_of_mem _ (subset_closure (right_ne_zero_of_mul hg)))⟩

private theorem integrate_quotient_test [ProperlyDiscontinuousSMul (frameDeck d) Frame]
    {B : Set Frame} (hB : IsCompact B) (hD : MeasurableSet D) (hDB : D ⊆ B)
    (htrans : ∀ x, ∃! g ∈ D, frameQuotientMk (frameDeck d) g = x)
    (α : Measure KleinLine) [SFinite α] [IsFiniteMeasureOnCompacts α]
    [SMulInvariantMeasure (frameDeck d) Frame (kleinFrameMeasure α)]
    (ψ : KleinLine →C_c ℝ) {ρ : ℝ → ℝ} (hc : Continuous ρ) (hs : HasCompactSupport ρ)
    (hI : (∫ t, ρ t ∂volume) = 1) :
    (∫ x, orbitTest (G := frameDeck d) (fun g : Frame ↦ ψ (frameLine g) * ρ (frameTime g)) x
      ∂quotientCurrent d D α) = 4 * ∫ l, ψ l ∂α := by
  let _ : Countable (frameDeck d) := countable_frameDeck d
  let f (g : Frame) := ψ (frameLine g) * ρ (frameTime g)
  have hf : Continuous f := (ψ.continuous.comp continuous_frameLine).mul (hc.comp continuous_frameTime)
  have hfc := frame_test_compact ψ hs
  let _ := kleinFrameMeasure_finiteOnCompacts α
  obtain ⟨s, hper, hzero⟩ := orbitTest_finite_support (G := frameDeck d) f hfc hB
  change (∫ x, orbitTest f x ∂((kleinFrameMeasure α).restrict D).map (frameQuotientMk _)) = _
  rw [integral_periodization_of_finite_support (frameTransversal_fundamentalDomain _ hD htrans)
    hD (continuous_frameQuotientMk _).measurable (hf.integrable_of_hasCompactSupport hfc)
    (continuous_orbitTest hf hfc).measurable s (fun g hg ↦ hper g (hDB hg))
    (fun g hg x hx ↦ hzero g hg x (hDB hx))]
  simpa [kleinFrameMeasure] using integral_currentSuspension_transverse α frameChart measurable_frameChart (f := fun l ↦ ψ l)
    (ψ.continuous.integrable_of_hasCompactSupport ψ.hasCompactSupport)
    (hc.integrable_of_hasCompactSupport hs) hI hf.measurable
    (fun i l t ↦ by simp only [f, frameLine_frameChart, frameTime_frameChart])

private theorem quotient_count_support [T2Space (FrameQuotient (frameDeck d))]
    (hon : ∀ b l x, onLine (a b l) (d b x) ↔ onLine l x)
    (hd : Function.Injective d) (hsurj : ∀ b, ∃ g : Frame, kleinFrameAction g = d b)
    (h : Frame) (α : Measure KleinLine) (hα : α = Measure.count.restrict
      (range (fun b : Γ ↦ a b (frameLine h)))) [SFinite α] :
    ∀ᵐ y ∂quotientCurrent d D α, ∃ t : ℝ,
      y = quotientFrameFlow (frameDeck d) t (frameQuotientMk _ h) ∨
        y = quotientFrameReverse (frameDeck d) (quotientFrameFlow (frameDeck d) t (frameQuotientMk _ h)) := by
  let S := range (fun b : Γ ↦ a b (frameLine h))
  let F (t : ℝ) := quotientFrameFlow (frameDeck d) t (frameQuotientMk _ h)
  let R (t : ℝ) := quotientFrameReverse (frameDeck d) (F t)
  have hF : Continuous F := by
    change Continuous (fun t : ℝ ↦ frameRight (frameDeck d)
      (frameTranslation t) (frameQuotientMk _ h))
    have hparam : Continuous (fun t : ℝ ↦ (frameTranslation t, frameQuotientMk (frameDeck d) h)) :=
      continuous_frameTranslation.prodMk continuous_const
    exact (continuous_frameRight (frameDeck d)).comp hparam
  have hR : Continuous R := (continuous_frameRight_apply _ frameFlip).comp hF
  have hmeas {f : ℝ → FrameQuotient (frameDeck d)} (hf : Continuous f) : MeasurableSet (range f) := by
    rw [show range f = ⋃ n : ℕ, f '' Icc (-(n : ℝ)) n by
      ext y
      constructor
      · rintro ⟨t, rfl⟩
        obtain ⟨n, hn⟩ := exists_nat_ge |t|
        exact mem_iUnion.mpr ⟨n, t, abs_le.mp hn, rfl⟩
      · intro hy
        obtain ⟨n, t, _, rfl⟩ := mem_iUnion.mp hy
        exact mem_range_self t]
    exact MeasurableSet.iUnion (fun n ↦ (isCompact_Icc.image hf).isClosed.measurableSet)
  let E := (range F ∪ range R)ᶜ
  have hE : MeasurableSet E := ((hmeas hF).union (hmeas hR)).compl
  have hmem (y) : (∃ t, y = F t ∨ y = R t) ↔ y ∈ range F ∪ range R := by
    constructor
    · rintro ⟨t, ht | ht⟩
      exacts [Or.inl ⟨t, ht.symm⟩, Or.inr ⟨t, ht.symm⟩]
    · rintro (⟨t, ht⟩ | ⟨t, ht⟩)
      exacts [⟨t, Or.inl ht.symm⟩, ⟨t, Or.inr ht.symm⟩]
  change ∀ᵐ y ∂quotientCurrent d D α, ∃ t, y = F t ∨ y = R t
  simp_rw [hmem]
  rw [ae_iff]
  change quotientCurrent d D α E = 0
  rw [quotientCurrent, Measure.map_apply (continuous_frameQuotientMk _).measurable hE]
  rw [Measure.restrict_apply ((continuous_frameQuotientMk _).measurable hE)]
  apply measure_mono_null inter_subset_left
  rw [kleinFrameMeasure, currentSuspension, sum_apply]
  apply Finset.sum_eq_zero
  intro i _
  rw [Measure.map_apply (measurable_frameChart i) ((continuous_frameQuotientMk _).measurable hE)]
  apply measure_mono_null (t := Sᶜ ×ˢ (univ : Set ℝ))
  · intro z hz
    refine ⟨fun hS ↦ hz ?_, mem_univ _⟩
    have hl : frameLine (frameChart i z) ∈ S := by rw [frameLine_frameChart]; exact hS
    obtain ⟨t, ht | ht⟩ := quotient_orbit_of_line d a hon hd hsurj _ _ hl
    exacts [Or.inl ⟨t, ht.symm⟩, Or.inr ⟨t, ht.symm⟩]
  · rw [Measure.prod_prod, hα, Measure.restrict_apply (countable_range _).measurableSet.compl,
      compl_inter_self, measure_empty, zero_mul]

private theorem quotient_count_mass_pos
    (hD : MeasurableSet D) (htrans : ∀ x, ∃! g ∈ D, frameQuotientMk (frameDeck d) g = x)
    (l : KleinLine) (α : Measure KleinLine)
    (hα : α = Measure.count.restrict (range (fun b : Γ ↦ a b l))) [SFinite α]
    [SMulInvariantMeasure (frameDeck d) Frame (kleinFrameMeasure α)]
    [IsFiniteMeasure (quotientCurrent d D α)] : 0 < (quotientCurrent d D α).real univ := by
  classical
  let _ : Countable (frameDeck d) := countable_frameDeck d
  rw [measureReal_def]
  apply ENNReal.toReal_pos _ (measure_lt_top _ _).ne
  intro hz
  have hzd : kleinFrameMeasure α D = 0 := by
    simpa [quotientCurrent, Measure.map_apply (continuous_frameQuotientMk _).measurable
      MeasurableSet.univ] using hz
  have hdom := frameTransversal_fundamentalDomain (frameDeck d) (μ := kleinFrameMeasure α) hD htrans
  have hzero : kleinFrameMeasure α = 0 := by
    rw [← hdom.sum_restrict]
    apply Measure.sum_eq_zero.mpr
    intro γ
    rw [Measure.restrict_eq_zero]
    exact (measure_smul (kleinFrameMeasure α) γ D).trans hzd
  let E : Set Frame := frameLine ⁻¹' {l} ∩ frameTime ⁻¹' Icc (0 : ℝ) 1
  have hE : MeasurableSet E := ((continuous_frameLine.measurable) (measurableSet_singleton l)).inter
    (continuous_frameTime.measurable measurableSet_Icc)
  have hu : kleinFrameMeasure α E ≠ 0 := by
    rw [kleinFrameMeasure, currentSuspension, sum_apply]
    have hterm (i : FrameBranch) : ((α.prod volume).map (frameChart i)) E = 1 := by
      rw [Measure.map_apply (measurable_frameChart i) hE,
        show frameChart i ⁻¹' E = {l} ×ˢ Icc (0 : ℝ) 1 by
          ext z
          simp [E, frameLine_frameChart, frameTime_frameChart],
        Measure.prod_prod, hα, Measure.restrict_apply (measurableSet_singleton l),
        inter_eq_left.mpr (singleton_subset_iff.mpr (show l ∈ range _ from ⟨1, by simp⟩)),
        Measure.count_singleton, Real.volume_Icc]
      norm_num
    simp [hterm]
  exact hu (by rw [hzero]; simp)

private theorem exists_periodic_frame {Λ : Subgroup Frame}
    {B : Set Frame} (hB : IsCompact B)
    (hcover : ∀ x : FrameQuotient Λ, ∃ g ∈ B, frameQuotientMk Λ g = x) :
    ∃ (h : Frame) (P : ℝ), 0 < P ∧
      quotientFrameFlow Λ P (frameQuotientMk Λ h) = frameQuotientMk Λ h := by
  classical
  obtain ⟨T₀, n, cell, hclose⟩ := close_returns_of_compact_frame_representatives
    (frameQuotientMk Λ) (quotientFrameFlow Λ) (quotientFrameFlow_mk Λ)
    (frameQuotientMk_eq_iff Λ) hB hcover (Filter.univ_mem : univ ∈ 𝓝 (1 : Frame)) zero_lt_one
  let L := max 1 T₀
  let x := frameQuotientMk Λ 1
  let y (k : ℕ) := quotientFrameFlow Λ ((k : ℝ) * L) x
  have hni : ¬ Function.Injective (cell ∘ y) := fun hi ↦
    Infinite.not_finite (Finite.of_injective _ hi)
  obtain ⟨i, j, hij, hne⟩ := Function.not_injective_iff.mp hni
  wlog hlt : i < j generalizing i j
  · exact this j i hij.symm hne.symm (lt_of_le_of_ne (le_of_not_gt hlt) hne.symm)
  let T := ((j : ℝ) - i) * L
  have hT : T₀ ≤ T := by
    have hL : 0 ≤ L := zero_le_one.trans (le_max_left _ _)
    have hgap : (1 : ℝ) ≤ (j : ℝ) - i := by
      have hi : (i : ℝ) + 1 ≤ j := by exact_mod_cast Nat.succ_le_of_lt hlt
      linarith
    have hmul : L ≤ T := by
      have h := mul_le_mul_of_nonneg_right hgap hL
      rwa [one_mul] at h
    exact (show T₀ ≤ L from le_max_right _ _).trans hmul
  have hy : quotientFrameFlow Λ T (y i) = y j := by
    change quotientFrameFlow Λ T (quotientFrameFlow Λ ((i : ℝ) * L) x) =
      quotientFrameFlow Λ ((j : ℝ) * L) x
    rw [← quotientFrameFlow_add, show T + (i : ℝ) * L = (j : ℝ) * L by dsimp [T]; ring]
  obtain ⟨g, H, P, _, hP, _, hp, _⟩ := hclose (y i) T hT (by rw [hy]; exact hij.symm)
  exact ⟨g * H, P, hP, hp⟩

set_option maxHeartbeats 1000000 in
/-- Finite positive combinations of counting currents of closed Klein lines
are vaguely dense in the invariant Radon currents of a compact orientable
hyperbolic quotient. -/
theorem closedCurrentDensity
    (hcosh : ∀ b x y, kleinCoshSq (d b x) (d b y) = kleinCoshSq x y)
    (harea : ∀ b (x y z : Disk), 0 < kleinArea (y.val - x.val) (z.val - x.val) →
      0 < kleinArea ((d b y).val - (d b x).val) ((d b z).val - (d b x).val))
    (hfree : ∀ b x, d b x = x → b = 1)
    (hproper : ∀ K : Set Disk, IsCompact K → {b : Γ | (d b '' K ∩ K).Nonempty}.Finite)
    (hon : ∀ b l x, onLine (a b l) (d b x) ↔ onLine l x)
    (hcocompact : ∃ K : Set Disk, IsCompact K ∧ ∀ x : Disk, ∃ b : Γ, d b x ∈ K) :
    let C := {α : Measure KleinLine | α.Regular ∧ ∀ b : Γ, α.map (a b) = α}
    letI : TopologicalSpace (Measure KleinLine) := TopologicalSpace.induced
      (fun α : Measure KleinLine ↦ fun f : KleinLine →C_c ℝ ↦ ∫ l, f l ∂α) inferInstance
    let closedLeaf := fun l : KleinLine ↦ ∃ b : Γ, b ≠ 1 ∧ a b l = l
    let leaf := fun l : KleinLine ↦ (Measure.count : Measure KleinLine).restrict (range fun b : Γ ↦ a b l)
    ∀ α ∈ C, ∀ U ∈ 𝓝 α, ∃ (n : ℕ) (w : Fin (n + 1) → ℝ≥0) (l : Fin (n + 1) → KleinLine),
      (∀ i, 0 < w i ∧ closedLeaf (l i) ∧ leaf (l i) ∈ C) ∧
      (∑ i, (w i : ℝ≥0∞) • leaf (l i)) ∈ U := by
  classical
  intro C closedLeaf leaf α hα U hU
  let _ := KleinCover.ends_locallyCompact
  let _ : LocallyCompactSpace KleinLine := endpointLineHomeo.symm.isClosedEmbedding.locallyCompactSpace
  let _ : α.Regular := hα.1
  let _ : SFinite α := KleinCover.sFinite_of_regular α
  have hlift (b : Γ) : ∃ g : Frame, kleinFrameAction g = d b :=
    kleinFrameAction_surjects_isometries (d b) (hcosh b) (harea b)
  have hd : Function.Injective d := by
    intro b c h
    have hfix : d (c⁻¹ * b) (halfPlaneKlein UpperHalfPlane.I) = halfPlaneKlein UpperHalfPlane.I := by
      rw [map_mul, h, ← map_mul, inv_mul_cancel, map_one, Homeomorph.one_apply]
    exact (inv_mul_eq_one.mp (hfree _ _ hfix)).symm
  let Λ := frameDeck d
  let _ : Countable Λ := countable_frameDeck d
  let _ : ProperlyDiscontinuousSMul Λ Frame := frameDeck_proper d hproper
  obtain ⟨K, hK, hcov⟩ := hcocompact
  let K' := halfPlaneKlein.symm '' K
  have hK' : IsCompact K' := hK.image halfPlaneKlein.symm.continuous
  have hcov' (z : ℍ) : ∃ γ : Λ, γ.val • z ∈ K' := by
    obtain ⟨b, hb⟩ := hcov (halfPlaneKlein z)
    obtain ⟨γ, hγ⟩ := frameDeckLabel_surjective d hd hlift b
    exact ⟨γ, ⟨d b (halfPlaneKlein z), hb, halfPlaneKlein.injective (by simp [frameDeck_action, hγ])⟩⟩
  let _ : CompactSpace (FrameQuotient Λ) := compactSpace_frameQuotient Λ K' hK' hcov'
  let _ : SecondCountableTopology (FrameQuotient Λ) :=
    ContinuousConstSMul.secondCountableTopology
  obtain ⟨D, B, hD, hB, hDB, htrans⟩ := compact_frame_borel_transversal Λ K' hK' hcov'
  have hcover (x : FrameQuotient Λ) : ∃ g ∈ B, frameQuotientMk Λ g = x := by
    obtain ⟨g, hg, _⟩ := htrans x
    exact ⟨g, hDB hg.1, hg.2⟩
  let φ := quotientFrameFlow Λ
  let π := frameQuotientMk Λ
  let L := {l : KleinLine // ∃ h P, frameLine h = l ∧ 0 < P ∧ φ P (π h) = π h}
  have hL (l : L) : closedLeaf l.val ∧ leaf l.val ∈ C := by
    obtain ⟨h, P, hline, hP, hfix⟩ := l.property
    obtain ⟨hclosed, K, hK, hcov⟩ := frameDeck_period_axis d a hon h hP hfix
    refine ⟨hline ▸ hclosed, ?_, count_orbit_map a l.val⟩
    rw [← hline]
    exact regular_count_orbit_of_cocompact_stabilizer d a hproper hon _ K hK hcov
  let _ : Nonempty L := by
    obtain ⟨h, P, hP, hfix⟩ := exists_periodic_frame hB hcover
    exact ⟨⟨frameLine h, h, P, rfl, hP, hfix⟩⟩
  let _ : ∀ l : L, IsFiniteMeasureOnCompacts (leaf l.val) := fun l ↦ (hL l).2.1.toIsFiniteMeasureOnCompacts
  suffices hpos : ∀ ψ : KleinLine →C_c ℝ, (∀ l : L, 0 ≤ ∫ x, ψ x ∂leaf l.val) →
      0 ≤ ∫ x, ψ x ∂α by
    obtain ⟨n, w, l, hw, hmem⟩ :=
      finite_measure_combinations_vaguely_dense α (fun l : L ↦ leaf l.val) hpos U hU
    exact ⟨n, w, fun i ↦ (l i).val, fun i ↦ ⟨hw i, hL (l i)⟩, hmem⟩
  intro ψ hψ
  obtain ⟨ρ, hρc, hρs, hρeven, hρI⟩ := exists_even_time_cutoff
  let f (g : Frame) := ψ (frameLine g) * ρ (frameTime g)
  let F : FrameQuotient Λ → ℝ := orbitTest f
  have hf : Continuous f := (ψ.continuous.comp continuous_frameLine).mul (hρc.comp continuous_frameTime)
  have hF : Continuous F := continuous_orbitTest hf (frame_test_compact ψ hρs)
  have hFR (x) : F (quotientFrameReverse Λ x) = F x := by
    refine Quotient.inductionOn x fun g ↦ ?_
    change (∑' γ : Λ, f (γ • (g * frameFlip))) = ∑' γ : Λ, f (γ • g)
    apply tsum_congr
    intro γ
    change f (γ.val * (g * frameFlip)) = f (γ.val * g)
    rw [← mul_assoc, show f ((γ.val * g) * frameFlip) = f (γ.val * g) by
      simp [f, frameLine_flip, frameTime_flip, hρeven]]
  have hper (x : FrameQuotient Λ) (P : ℝ) (hP : 0 < P) (hfix : φ P x = x) :
      0 ≤ ∫ t in (0 : ℝ)..P, F (φ t x) := by
    revert hfix
    refine Quotient.inductionOn x (fun h hfix ↦ ?_)
    let l : L := ⟨frameLine h, h, P, rfl, hP, hfix⟩
    let β := leaf l.val
    have hβ := (hL l).2
    let _ : β.Regular := hβ.1
    let _ : SFinite β := KleinCover.sFinite_of_regular β
    let _ := frameMeasure_deck_invariant d a hon β hβ.2
    let _ := isFiniteMeasure_quotientCurrent d D hB hDB β
    have hmass := quotient_count_mass_pos d a D hD htrans (frameLine h) β rfl
    have hsupport := quotient_count_support d a D hon hd hlift h β rfl
    have hμ (t : ℝ) : MeasurePreserving (φ t) (quotientCurrent d D β) (quotientCurrent d D β) :=
      frameMeasurePreserving_quotientFlow Λ hD htrans β t
    have hav := integral_of_periodic_and_reverse (μ := quotientCurrent d D β) (φ := φ)
      (continuous_quotientFrameFlow Λ) (quotientFrameFlow_add Λ) hμ (quotientFrameReverse Λ)
      (quotientFrameFlow_reverse Λ) F hF hFR (π h) hP hfix hsupport
    have heval := integrate_quotient_test d D hB hD hDB htrans β ψ hρc hρs hρI
    change (∫ x, F x ∂quotientCurrent d D β) = _ at heval
    have hh : 0 ≤ (quotientCurrent d D β).real univ *
        ((∫ t in (0 : ℝ)..P, F (φ t (π h))) / P) := by
      rw [← hav, heval]
      exact mul_nonneg (by norm_num) (hψ l)
    have hle := (le_div_iff₀ hP).mp (nonneg_of_mul_nonneg_right hh hmass)
    rw [zero_mul] at hle
    change 0 ≤ ∫ t in (0 : ℝ)..P, F (φ t (π h))
    exact hle
  let _ := frameMeasure_deck_invariant d a hon α hα.2
  let _ := isFiniteMeasure_quotientCurrent d D hB hDB α
  have hμ (t : ℝ) : MeasurePreserving (φ t) (quotientCurrent d D α) (quotientCurrent d D α) :=
    frameMeasurePreserving_quotientFlow Λ hD htrans α t
  have hnonneg := integral_nonneg_of_long_returns (μ := quotientCurrent d D α) (φ := φ)
    (continuous_quotientFrameFlow Λ) (quotientFrameFlow_zero Λ) (quotientFrameFlow_add Λ) hμ hF
    (fun ε hε ↦ long_return_lower_bound_of_periodic_integrals π φ (quotientFrameFlow_mk Λ)
      (continuous_quotientFrameFlow Λ) (frameQuotientMk_eq_iff Λ) hB hcover F hF
      (hF.comp (continuous_frameQuotientMk Λ)) hper hε)
  have heval := integrate_quotient_test d D hB hD hDB htrans α ψ hρc hρs hρI
  change (∫ x, F x ∂quotientCurrent d D α) = _ at heval
  rw [heval] at hnonneg
  linarith

end Grassmannian.Surfaces.Measures
