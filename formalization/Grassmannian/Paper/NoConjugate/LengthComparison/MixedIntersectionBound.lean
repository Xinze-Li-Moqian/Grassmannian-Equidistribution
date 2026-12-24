module

import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.MeasureTheory.Function.JacobianOneDim
public import Grassmannian.Geometry.GeodesicCurrents.IntersectionFundamentalDomain
public import Grassmannian.Paper.NoConjugate.LengthComparison.MixedTangenciesNull
public import Grassmannian.Paper.NoConjugate.Currents.LiouvilleCrossingDensity
public import Grassmannian.MeasureTheory.Disintegration.TransverseDisintegration
import Grassmannian.Paper.NoConjugate.LengthComparison.ArcDensity
import Grassmannian.Geometry.GeodesicCurrents.MixedIntersectionBound.DeckFreeness

noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff Manifold ENNReal Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

private theorem targetSpeedIntegral
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g h : SmoothMetric B M) (ν : FiniteMeasure (UnitSphere g)) :
    let speed := fun z : UnitSphere g ↦ Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
    let μ := (ν : Measure (UnitSphere g))
    Continuous speed ∧
      ENNReal.ofReal (2 / Real.pi) * (∫⁻ z, ENNReal.ofReal (speed z) ∂μ) =
        ENNReal.ofReal ((2 / Real.pi) * ∫ z, speed z ∂μ) := by
  intro speed μ
  have hc : Continuous speed := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨h.toRiemannianMetric⟩
    have := h.continuous_metric
    have hv : Continuous (fun z : UnitSphere g ↦ TotalSpace.mk' B z.val.proj z.val.snd) :=
      continuous_subtypeVal
    exact (hv.inner_bundle hv).sqrt
  refine ⟨hc, ?_⟩
  rw [ENNReal.ofReal_mul (by positivity),
    ofReal_integral_eq_lintegral_ofReal (hc.integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)) (Eventually.of_forall fun _ ↦ Real.sqrt_nonneg _)]

/-- A compact time window makes the projection of the coincidence relation closed. -/
private theorem closedMeet {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] (c d : X → C(ℝ, Y)) (hc : Continuous c) (hd : Continuous d)
    (W : Set Y) (hW : IsClosed W) (K : Set (ℝ × ℝ)) (hK : IsCompact K) :
    IsClosed {x | ∃ q ∈ K, c x q.1 = d x q.2 ∧ c x q.1 ∈ W} := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let f : X × K → Y := fun z ↦ c z.1 z.2.val.1
  let g : X × K → Y := fun z ↦ d z.1 z.2.val.2
  have hf : Continuous f := by unfold f; fun_prop
  have hg : Continuous g := by unfold g; fun_prop
  convert isClosedMap_fst_of_compactSpace _ ((isClosed_eq hf hg).inter (hW.preimage hf)) using 1
  ext x
  constructor
  · rintro ⟨q, hq, he, hw⟩
    exact ⟨(x, ⟨q, hq⟩), ⟨he, hw⟩, rfl⟩
  · rintro ⟨⟨y, q⟩, ⟨he, hw⟩, rfl⟩
    exact ⟨q.val, q.property, he, hw⟩

/-- Exhaust the plane of time pairs and the sheet separately. No joint derivative
measurability on the continuous path space is required. -/
private theorem measurableMeet {X Y : Type*} [TopologicalSpace X] [MeasurableSpace X]
    [OpensMeasurableSpace X] [TopologicalSpace Y] [T2Space Y]
    (c d : X → C(ℝ, Y)) (hc : Continuous c) (hd : Continuous d)
    (W : Set Y) (hW : ∃ U : ℕ → Set Y, (∀ n, IsClosed (U n)) ∧ W = ⋃ n, U n) :
    MeasurableSet {x | ∃ s t : ℝ, c x s = d x t ∧ c x s ∈ W} := by
  obtain ⟨U, hu, rfl⟩ := hW
  let K := compactCovering (ℝ × ℝ)
  have he : {x | ∃ s t : ℝ, c x s = d x t ∧ c x s ∈ ⋃ n, U n} =
      ⋃ n, ⋃ m, {x | ∃ q ∈ K m, c x q.1 = d x q.2 ∧ c x q.1 ∈ U n} := by
    ext x
    constructor
    · rintro ⟨s,t,he,hw⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw
      obtain ⟨m, hm⟩ := exists_mem_compactCovering (s,t)
      exact mem_iUnion₂.mpr ⟨n,m,(s,t),hm,he,hn⟩
    · intro hx
      obtain ⟨n,m,q,hq,he,hw⟩ := mem_iUnion₂.mp hx
      exact ⟨q.1,q.2,he,mem_iUnion.mpr ⟨n,hw⟩⟩
  rw [he]
  exact MeasurableSet.iUnion fun n ↦ MeasurableSet.iUnion fun m ↦
    (closedMeet c d hc hd _ (hu n) _ (isCompact_compactCovering _ m)).measurableSet

/-- Move a hit to the chosen sheet. The translated endpoint domains separate
the summands, even if a pair visits the sheet more than once. -/
private theorem moveHit {X Γ : Type*} [MeasurableSpace X] [Countable Γ]
    (μ : Measure X) (T : Γ → X → X) (hT : ∀ i, MeasurePreserving (T i) μ μ)
    (A H : Set X) (hH : MeasurableSet H)
    (D : Γ → Set X) (hD : ∀ i, MeasurableSet (D i))
    (hd : Pairwise (Function.onFun Disjoint D))
    (hmove : ∀ᵐ x ∂μ, x ∈ A → ∃ i, T i x ∈ H ∩ D i) :
    μ A ≤ μ H := by
  have hm (i : Γ) := hH.inter (hD i)
  calc
    μ A ≤ μ (⋃ i, T i ⁻¹' (H ∩ D i)) := by
      apply measure_mono_ae
      filter_upwards [hmove] with x hx using fun ha ↦ mem_iUnion.mpr (hx ha)
    _ ≤ ∑' i, μ (T i ⁻¹' (H ∩ D i)) := measure_iUnion_le _
    _ = ∑' i, μ (H ∩ D i) := tsum_congr fun i ↦ (hT i).measure_preimage (hm i).nullMeasurableSet
    _ = μ (⋃ i, H ∩ D i) :=
      (measure_iUnion (fun _ _ hij ↦ (hd hij).mono inter_subset_right inter_subset_right) hm).symm
    _ ≤ μ H := measure_mono (iUnion_subset fun _ ↦ inter_subset_left)

/-- The endpoint product and the sectionwise meeting assertion suffice for the
lower bound. Projected tangent sets need no joint measurability. -/
private theorem endpointLower {X Y E : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableSpace E] (μ : Measure X) (ν : Measure Y) [SFinite ν]
    {a : X → E} {b : Y → E} (ha : Measurable a) (hb : Measurable b)
    {D : Set (E × E)} (hD : MeasurableSet D) {H : Set (X × Y)} (hH : MeasurableSet H)
    (h : ∀ᵐ x ∂μ, ∀ᵐ y ∂ν, (a x, b y) ∈ D → (x,y) ∈ H) :
    ((μ.map a).prod (ν.map b)) D ≤ (μ.prod ν) H := by
  rw [Measure.map_prod_map μ ν ha hb, Measure.map_apply (ha.prodMap hb) hD,
    Measure.prod_apply (hD.preimage (ha.prodMap hb)), Measure.prod_apply hH]
  exact lintegral_mono_ae (h.mono fun _ hx ↦ measure_mono_ae hx)

/-- Restrict an open injective sheet to a Borel base piece. -/
private theorem restrictSheet {X V M : Type*} [MeasurableSpace X] [MeasurableSpace V]
    [MeasurableSpace M] (μ : Measure (X × V)) (ν : Measure V)
    (p : X → M) (b : V → M) (hb : Measurable b)
    (hi : ∀ᵐ z ∂μ, p z.1 = b z.2)
    (U : Set X) (S : Set M) (hs : MeasurableSet S) (hsub : S ⊆ p '' U)
    (hl : (μ.restrict (U ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' U))) :
    (μ.restrict ((U ∩ p ⁻¹' S) ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' S) := by
  have he : ((U ∩ p ⁻¹' S) ×ˢ (univ : Set V)) =ᵐ[μ]
      (Prod.snd ⁻¹' (b ⁻¹' S)) ∩ (U ×ˢ univ) := by
    filter_upwards [hi] with z hz
    simp [hz, and_comm]
  rw [Measure.restrict_congr_set he, ← Measure.restrict_restrict
      ((hs.preimage hb).preimage measurable_snd), ← Measure.restrict_map measurable_snd
      (hs.preimage hb), hl, Measure.restrict_restrict (hs.preimage hb),
      inter_eq_self_of_subset_left (preimage_mono hsub)]

/-- Tonelli on the source transverse product, followed by the sheet pushforward.
The estimate in the hypothesis is sectionwise, so joint measurability is needed
only for the meeting event, not for the number of transverse parameters. -/
private theorem sheetBound {X Y V Z : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableSpace V] [MeasurableSpace Z] (μ : Measure X) (ν : Measure Y) [SFinite ν]
    (L : Measure V) (F : X × ℝ → Z × V) (hF : Measurable F)
    (W : Set Z) (hW : MeasurableSet W)
    (hL : (((μ.prod volume).map F).restrict (W ×ˢ univ)).map Prod.snd = L)
    (speed : V → ℝ≥0∞) (hs : Measurable speed) (k : ℝ≥0∞)
    (H : Set (X × Y)) (hH : MeasurableSet H)
    (hd : ∀ᵐ x ∂μ, ν (Prod.mk x ⁻¹' H) ≤
      k * ∫⁻ t : ℝ, (W ×ˢ univ).indicator (speed ∘ Prod.snd) (F (x,t))) :
    (μ.prod ν) H ≤ k * ∫⁻ v, speed v ∂L := by
  have hm : Measurable ((W ×ˢ univ).indicator (fun z : Z × V ↦ speed z.2)) :=
    (hs.comp (measurable_snd (α := Z))).indicator (hW.prod MeasurableSet.univ)
  have hmf : Measurable (fun a ↦ (W ×ˢ univ).indicator
      (fun z : Z × V ↦ speed z.2) (F a)) := hm.comp hF
  rw [Measure.prod_apply hH, ← hL, lintegral_map hs measurable_snd,
    ← lintegral_indicator (hW.prod MeasurableSet.univ), lintegral_map hm hF,
    lintegral_prod _ hmf.aemeasurable,
    ← lintegral_const_mul _ hmf.lintegral_prod_right']
  exact lintegral_mono_ae hd

/-- Glue the lift of disjoint base pieces into a single section. -/
private theorem glueSheets {X V M ι : Type*} [MeasurableSpace X] [MeasurableSpace V]
    [MeasurableSpace M] [Countable ι] (μ : Measure (X × V)) (ν : Measure V)
    (p : X → M) (b : V → M) (hp : Measurable p) (hb : Measurable b)
    (hi : ∀ᵐ z ∂μ, p z.1 = b z.2)
    (U : ι → Set X) (S : ι → Set M) (hu : ∀ i, MeasurableSet (U i))
    (hs : ∀ i, MeasurableSet (S i)) (hsub : ∀ i, S i ⊆ p '' U i)
    (hd : Pairwise (Function.onFun Disjoint S)) (hc : ⋃ i, S i = univ)
    (hl : ∀ i, (μ.restrict (U i ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' U i))) :
    (μ.restrict ((⋃ i, U i ∩ p ⁻¹' S i) ×ˢ univ)).map Prod.snd = ν := by
  let W := fun i ↦ (U i ∩ p ⁻¹' S i) ×ˢ (univ : Set V)
  have hw (i) : MeasurableSet (W i) :=
    ((hu i).inter ((hs i).preimage hp)).prod MeasurableSet.univ
  have hdis : Pairwise (Function.onFun Disjoint W) := by
    intro i j hij
    exact disjoint_left.mpr fun _ ha hb' ↦ disjoint_left.mp (hd hij) ha.1.2 hb'.1.2
  have he (i) : (μ.restrict (W i)).map Prod.snd = ν.restrict (b ⁻¹' S i) :=
    restrictSheet μ ν p b hb hi _ _ (hs i) (hsub i) (hl i)
  have hc' : ⋃ i, b ⁻¹' S i = univ := by rw [← preimage_iUnion, hc, preimage_univ]
  rw [iUnion_prod_const, Measure.restrict_iUnion hdis hw,
    Measure.map_sum measurable_snd.aemeasurable]
  simp_rw [he]
  rw [← Measure.restrict_iUnion (fun i j hij ↦ (hd hij).preimage b)
    (fun i ↦ (hs i).preimage hb), hc', Measure.restrict_univ]

/-- Combine measurable counts on separate framed arcs. An actual hit outside
the null exceptional set supplies one term, with no uniqueness assumption. -/
private theorem sumArcCounts {Y ι : Type*} [MeasurableSpace Y] [Countable ι]
    (ν : Measure Y) (H : Set Y) (V : ι → Y → Set (ℝ × ℝ))
    (S : ι → Set ℝ) (hs : ∀ i, MeasurableSet (S i)) (hd : Pairwise (Function.onFun Disjoint S))
    (k : ℝ≥0∞) (f : ℝ → ℝ≥0∞)
    (hm : ∀ i, Measurable fun y ↦ Measure.count (V i y))
    (hh : ∀ᵐ y ∂ν, y ∈ H → ∃ i, (V i y).Nonempty)
    (hv : ∀ i, (∫⁻ y, Measure.count (V i y) ∂ν) ≤ k * ∫⁻ s in S i, f s) :
    ν H ≤ k * ∫⁻ s, f s := by
  let A := fun i ↦ {y | 1 ≤ Measure.count (V i y)}
  have ha (i) : MeasurableSet (A i) := measurableSet_le measurable_const (hm i)
  calc
    ν H ≤ ν (⋃ i, A i) := by
      apply measure_mono_ae
      filter_upwards [hh] with y hy
      intro hbound
      obtain ⟨i,q,hq⟩ := hy hbound
      refine mem_iUnion.mpr ⟨i, ?_⟩
      exact (Measure.count_singleton q).symm.le.trans (measure_mono (singleton_subset_iff.mpr hq))
    _ ≤ ∑' i, ν (A i) := measure_iUnion_le _
    _ ≤ ∑' i, k * ∫⁻ s in S i, f s := by
      refine tsum_le_tsum fun i ↦ le_trans ?_ (hv i)
      rw [← lintegral_indicator_one (ha i)]
      apply lintegral_mono
      intro y
      by_cases hy : y ∈ A i
      · rw [indicator_of_mem hy]
        exact hy
      · rw [indicator_of_notMem hy]
        exact bot_le
    _ = k * ∫⁻ s in ⋃ i, S i, f s := by rw [lintegral_iUnion hs hd, ← ENNReal.tsum_mul_left]
    _ ≤ _ := mul_le_mul_of_nonneg_left (setLIntegral_le_lintegral _ _) bot_le

/-- Use the folded angle law, which already sums both orientations. -/
private theorem angleFactor :
    (∫⁻ θ in Ioo 0 Real.pi, ENNReal.ofReal (|Real.sin θ| / Real.pi)) =
      ENNReal.ofReal (2 / Real.pi) := by
  have hi : IntegrableOn (fun θ ↦ Real.sin θ / Real.pi) (Ioo 0 Real.pi) :=
    (Real.continuous_sin.div_const Real.pi).integrableOn_Icc.mono_set Ioo_subset_Icc_self
  have hn : ∀ᵐ θ ∂volume.restrict (Ioo 0 Real.pi), 0 ≤ Real.sin θ := by
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with θ hθ
    exact Real.sin_nonneg_of_nonneg_of_le_pi hθ.1.le hθ.2.le
  calc
    _ = ∫⁻ θ in Ioo 0 Real.pi, ENNReal.ofReal (Real.sin θ / Real.pi) := by
      apply lintegral_congr_ae
      filter_upwards [hn] with θ hθ
      rw [abs_of_nonneg hθ]
    _ = ENNReal.ofReal (∫ θ in Ioo 0 Real.pi, Real.sin θ / Real.pi) :=
      (ofReal_integral_eq_lintegral_ofReal hi (hn.mono fun _ h ↦
        div_nonneg h Real.pi_pos.le)).symm
    _ = _ := by
      rw [integral_div, Measure.restrict_congr_set Ioo_ae_eq_Ioc,
        ← intervalIntegral.integral_of_le Real.pi_pos.le, integral_sin, Real.cos_zero,
        Real.cos_pi]
      norm_num

/-- Change the parameter of the folded angle law back to source arclength
on an arbitrary measurable time piece, including half-open pieces. -/
private theorem reparametrizeDensity (S : Set ℝ) (hs : MeasurableSet S)
    (σ speed : ℝ → ℝ) (hσ : MonotoneOn σ S)
    (hderiv : ∀ t ∈ S, HasDerivWithinAt σ (speed t) S t)
    (a b : ℝ) (hsub : σ '' S ⊆ Ioo a b) :
    (∫⁻ z in ((σ '' S) ×ˢ univ) ∩ (Ioo a b ×ˢ Ioo 0 Real.pi),
      ENNReal.ofReal (|Real.sin z.2| / Real.pi) ∂(volume : Measure (ℝ × ℝ))) =
    ENNReal.ofReal (2 / Real.pi) * ∫⁻ t in S, ENNReal.ofReal (speed t) := by
  have he : ((σ '' S) ×ˢ univ) ∩ (Ioo a b ×ˢ Ioo 0 Real.pi) =
      (σ '' S) ×ˢ Ioo 0 Real.pi := by
    ext z
    simp only [mem_inter_iff, mem_prod, mem_univ, and_true]
    exact ⟨fun h ↦ ⟨h.1,h.2.2⟩, fun h ↦ ⟨h.1,hsub h.1,h.2⟩⟩
  rw [he, Measure.volume_eq_prod, ← Measure.prod_restrict,
    lintegral_prod _ (by fun_prop), lintegral_deriv_eq_volume_image_of_monotoneOn hs hderiv hσ]
  simp only [angleFactor, lintegral_const, Measure.restrict_apply_univ]

/-- For each translate pull the endpoint domain back by the inverse action.
Only the actual crossing point is moved, and no measurable time shift is needed. -/
private theorem transportMeet {X Y E Z Γ : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableSpace E] [Countable Γ] (μ : Measure X) (ν : Measure Y) [SFinite μ] [SFinite ν]
    (a : X → E) (b : Y → E) (ha : Measurable a) (hb : Measurable b)
    (c : X → ℝ → Z) (d : Y → ℝ → Z)
    (D : Set (E × E)) (hD : MeasurableSet D)
    (W : Set Z) (δ : Γ → Z → Z) (hw : ∀ z, ∃ i, δ i z ∈ W)
    (A : Γ → E → E) (hA : ∀ i, Measurable (A i))
    (hsep : ∀ x y i j, (A i x, A i y) ∈ D → (A j x, A j y) ∈ D → i = j)
    (T : Γ → X → X) (U : Γ → Y → Y)
    (ht : ∀ i, MeasurePreserving (T i) μ μ) (hu : ∀ i, MeasurePreserving (U i) ν ν)
    (htc : ∀ i, ∀ᵐ x ∂μ, A i (a (T i x)) = a x ∧ ∃ r, ∀ t, c (T i x) t = δ i (c x (t+r)))
    (hud : ∀ i, ∀ᵐ y ∂ν, A i (b (U i y)) = b y ∧ ∃ r, ∀ t, d (U i y) t = δ i (d y (t+r)))
    (h : ∀ᵐ x ∂μ, ∀ᵐ y ∂ν, (a x, b y) ∈ D → ∃ s t, c x s = d y t)
    (hm : MeasurableSet {z : X × Y | ∃ s t, c z.1 s = d z.2 t ∧ c z.1 s ∈ W}) :
    ((μ.map a).prod (ν.map b)) D ≤
      (μ.prod ν) {z | ∃ s t, c z.1 s = d z.2 t ∧ c z.1 s ∈ W} := by
  let H := {z : X × Y | ∃ s t, c z.1 s = d z.2 t ∧ c z.1 s ∈ W}
  let R := fun i ↦ Prod.map (T i) (U i)
  let P := fun i ↦ Prod.map (A i ∘ a) (A i ∘ b) ⁻¹' D
  have hp (i) : MeasurableSet (P i) :=
    hD.preimage (((hA i).comp ha).prodMap ((hA i).comp hb))
  have hr (i) : MeasurePreserving (R i) (μ.prod ν) (μ.prod ν) := (ht i).prod (hu i)
  have hd : Pairwise (Function.onFun Disjoint P) := by
    intro i j hij
    exact disjoint_left.mpr fun z hi hj ↦ hij (hsep (a z.1) (b z.2) i j hi hj)
  let B := ⋃ i, R i ⁻¹' (H ∩ P i)
  have hB : MeasurableSet B := MeasurableSet.iUnion fun i ↦
    (hm.inter (hp i)).preimage (hr i).measurable
  refine le_trans (endpointLower μ ν ha hb hD hB ?_) (moveHit _ R hr B H hm P hp hd ?_)
  · filter_upwards [h, ae_all_iff.mpr htc] with x hx tx
    filter_upwards [hx, ae_all_iff.mpr hud] with y hy uy
    intro hxy
    obtain ⟨s,t,he⟩ := hy hxy
    obtain ⟨i,hi⟩ := hw (c x s)
    obtain ⟨hx',r,hr'⟩ := tx i
    obtain ⟨hy',q,hq⟩ := uy i
    refine mem_iUnion.mpr ⟨i, ?_, ?_⟩
    · change ∃ u v, c (T i x) u = d (U i y) v ∧ c (T i x) u ∈ W
      exact ⟨s-r,t-q,by rw [hr',hq,sub_add_cancel,sub_add_cancel,he],
        by rw [hr',sub_add_cancel]; exact hi⟩
    · change (A i (a (T i x)), A i (b (U i y))) ∈ D
      rwa [hx',hy']
  · exact Eventually.of_forall fun _ hz ↦ mem_iUnion.mp hz

/-- Select countably indexed sheets from a finite subcover, with repetitions
allowed. Disjointification on the base removes the repetitions. -/
private theorem openSheets {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]
    [CompactSpace M] [Nonempty M] (p : X → M) (hp : IsLocalHomeomorph p)
    (hs : Function.Surjective p) :
    ∃ U : ℕ → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, InjOn p (U i)) ∧ ⋃ i, p '' U i = univ := by
  choose V ho hx hi using hp.isLocallyInjective
  have hc : (univ : Set M) ⊆ ⋃ x, p '' V x := by
    intro y _
    obtain ⟨x,rfl⟩ := hs y
    exact mem_iUnion.mpr ⟨x, x, hx x, rfl⟩
  obtain ⟨s,hs'⟩ := isCompact_univ.elim_finite_subcover _ (fun x ↦ hp.isOpenMap _ (ho x)) hc
  obtain ⟨y⟩ := ‹Nonempty M›
  obtain ⟨x,hx',_⟩ := mem_iUnion₂.mp (hs' (mem_univ y))
  obtain ⟨f,hf⟩ := s.countable_toSet.exists_eq_range ⟨x,hx'⟩
  refine ⟨fun n ↦ V (f n), fun n ↦ ho _, fun n ↦ hi _, eq_univ_of_forall fun z ↦ ?_⟩
  obtain ⟨w,hw,hw'⟩ := mem_iUnion₂.mp (hs' (mem_univ z))
  obtain ⟨n,rfl⟩ := (show w ∈ range f by rw [← hf]; exact hw)
  exact mem_iUnion.mpr ⟨n,hw'⟩

/-- The section is a countable union of closed sets, so compact time windows
suffice to detect its hits on pairs of continuous paths. -/
private theorem sectionPieces {X M : Type*} [MetricSpace X] [TopologicalSpace M]
    [MeasurableSpace M] [OpensMeasurableSpace M] (p : X → M) (hp : IsLocalHomeomorph p)
    (U : ℕ → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, p '' U i = univ) :
    ∃ S : ℕ → Set M, (∀ i, MeasurableSet (S i)) ∧ (∀ i, S i ⊆ p '' U i) ∧
      Pairwise (Function.onFun Disjoint S) ∧ (⋃ i, S i) = univ ∧
      ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ (⋃ i, U i ∩ p ⁻¹' S i) = ⋃ n, F n := by
  let V := fun i ↦ p '' U i
  have hv (i) : IsOpen (V i) := hp.isOpenMap _ (ho i)
  have he (i) : disjointed V i = V i \ ⋃ j < i, V j := by
    simp [disjointed_apply, Finset.sup_eq_iSup]
  have hu (i) : IsOpen (⋃ j < i, V j) := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hv j
  refine ⟨disjointed V, fun i ↦ ?_, disjointed_le V, disjoint_disjointed V,
    iUnion_disjointed.trans hc, ?_⟩
  · rw [he]
    exact (hv i).measurableSet.diff (hu i).measurableSet
  choose K hk _ hK _ using fun i ↦ (ho i).exists_iUnion_isClosed
  let G := fun i j ↦ K i j ∩ (p ⁻¹' ⋃ k < i, V k)ᶜ
  let e := Denumerable.eqv (ℕ × ℕ)
  refine ⟨fun n ↦ G (e.symm n).1 (e.symm n).2,
    fun n ↦ (hk _ _).inter ((hu _).preimage hp.continuous).isClosed_compl, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨i,hi,hs⟩ := mem_iUnion.mp hx
    rw [he] at hs
    rw [← hK i] at hi
    obtain ⟨j,hj⟩ := mem_iUnion.mp hi
    refine mem_iUnion.mpr ⟨e (i,j), ?_⟩
    rw [e.symm_apply_apply]
    exact ⟨hj,hs.2⟩
  · intro hx
    obtain ⟨n,hn⟩ := mem_iUnion.mp hx
    obtain ⟨⟨i,j⟩,rfl⟩ := e.surjective n
    rw [e.symm_apply_apply] at hn
    have hi : x ∈ U i := hK i ▸ mem_iUnion.mpr ⟨j,hn.1⟩
    refine mem_iUnion.mpr ⟨i,hi,?_⟩
    rw [he]
    exact ⟨⟨x,hi,rfl⟩,hn.2⟩

private abbrev Disk := Metric.ball (0 : ℂ) 1
private abbrev Paths := C(ℝ, Disk)

local instance pathsMeasurable : MeasurableSpace Paths := borel Paths
local instance pathsBorel : BorelSpace Paths := ⟨rfl⟩

/-- Assemble the measured sheet and apply the source lift formula. -/
private theorem sourceSheet
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g h : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (hsurj : Function.Surjective p) (m : FiniteMeasure (UnitSphere g))
    (μ ν : Measure Paths) [SFinite ν] (a : Paths → UnitSphere g) (ha : Measurable a)
    (hl : (endpointCurrent g p hp).1 m
      ((μ.prod (volume : Measure ℝ)).map (fun z ↦
        (z.1 z.2, geodesicFlow g z.2 (a z.1))))) :
    ∃ W : Set Disk, MeasurableSet W ∧ p '' W = univ ∧
      MeasurableSet {z : Paths × Paths | ∃ s t, z.1 s = z.2 t ∧ z.1 s ∈ W} ∧
      ((∀ᵐ c ∂μ, ν {d | ∃ s t, c s = d t ∧ c s ∈ W} ≤ ENNReal.ofReal (2 / Real.pi) *
        ∫⁻ t : ℝ, W.indicator (fun _ ↦ ENNReal.ofReal
          (Real.sqrt (h.inner (geodesicFlow g t (a c)).val.proj
            (geodesicFlow g t (a c)).val.snd (geodesicFlow g t (a c)).val.snd))) (c t)) →
      (μ.prod ν) {z | ∃ s t, z.1 s = z.2 t ∧ z.1 s ∈ W} ≤
        ENNReal.ofReal ((2 / Real.pi) * ∫ z : UnitSphere g,
          Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
            ∂(m : Measure (UnitSphere g)))) := by
  obtain ⟨U,ho,hi,hc⟩ := openSheets p hp.isLocalHomeomorph hsurj
  obtain ⟨S,hs,hsub,hd,hcov,hclosed⟩ := sectionPieces p hp.isLocalHomeomorph U ho hc
  let W := ⋃ i, U i ∩ p ⁻¹' S i
  have hw : MeasurableSet W := MeasurableSet.iUnion fun i ↦
    (ho i).measurableSet.inter ((hs i).preimage p.continuous.measurable)
  have hfull : p '' W = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨i,hy⟩ := mem_iUnion.mp (show y ∈ ⋃ i, S i by rw [hcov]; trivial)
    obtain ⟨x,hx,rfl⟩ := hsub i hy
    exact ⟨x,mem_iUnion.mpr ⟨i,hx,hy⟩,rfl⟩
  have hm := measurableMeet (Prod.fst : Paths × Paths → Paths) Prod.snd
    continuous_fst continuous_snd W hclosed
  refine ⟨W,hw,hfull,hm,?_⟩
  intro hbound
  let F := fun z : Paths × ℝ ↦ (z.1 z.2, geodesicFlow g z.2 (a z.1))
  have hF : Measurable F := by
    have he : Continuous (fun z : Paths × ℝ ↦ z.1 z.2) := by fun_prop
    exact he.measurable.prodMk
      (((geodesicFlow g).continuous continuous_fst continuous_snd).measurable.comp
      (measurable_snd.prodMk (ha.comp measurable_fst)))
  have hL := glueSheets _ _ p (baseProjection g) p.continuous.measurable
    g.base.continuous.measurable hl.1 U S (fun i ↦ (ho i).measurableSet)
    hs hsub hd hcov (fun i ↦ hl.2 _ (ho i) (hi i))
  obtain ⟨hcont,heq⟩ := targetSpeedIntegral g h m
  rw [← heq]
  refine sheetBound μ ν _ F hF W hw hL _ hcont.measurable.ennreal_ofReal _ _ hm ?_
  filter_upwards [hbound] with c hc'
  refine le_trans hc' (mul_le_mul_of_nonneg_left (lintegral_mono fun t ↦ ?_) bot_le)
  by_cases ht : c t ∈ W <;> simp [F, ht]

private abbrev Ends := {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

private abbrev Circle := Metric.sphere (0 : ℂ) 1
private abbrev ClosedDisk := Metric.closedBall (0 : ℂ) 1

private def hasEnds (c : Paths) (x : Ends) : Prop := ∃ a b : ℂ,
  Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
  Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val

private theorem endNorms (a b : ℂ) (x : Ends) (hx : (a + b, a * b) = x.val) :
    ‖a‖ = 1 ∧ ‖b‖ = 1 := by
  obtain ⟨u,v,hu,hv,_,he⟩ := x.property
  obtain ⟨hs,hp⟩ := Prod.mk.inj (hx.trans he.symm)
  have hz : (a-u)*(a-v) = 0 := by
    calc
      _ = a*a - a*(u+v) + u*v := by ring
      _ = 0 := by rw [← hs,← hp]; ring
  rcases mul_eq_zero.mp hz with h | h
  · obtain rfl := sub_eq_zero.mp h
    exact ⟨hu,(congrArg norm (add_left_cancel hs)).trans hv⟩
  · obtain rfl := sub_eq_zero.mp h
    rw [add_comm u] at hs
    exact ⟨hv,(congrArg norm (add_left_cancel hs)).trans hu⟩

/-- Deck transport preserves the genuine endpoint graph even when a different
recentering time is used on every line. -/
private theorem transportEnds
    (δ : Disk → Disk) (d : ClosedDisk ≃ₜ ClosedDisk) (b : Circle ≃ₜ Circle)
    (A : Ends ≃ₜ Ends)
    (hd : ∀ x : Disk, (d ⟨x.val, Metric.ball_subset_closedBall x.property⟩).val = (δ x).val)
    (hb : ∀ x : Circle, (d ⟨x.val, Metric.sphere_subset_closedBall x.property⟩).val = (b x).val)
    (ha : ∀ (u v : Circle) (q : Ends), q.val = (u.val + v.val, u.val * v.val) →
      (A q).val = ((b u).val + (b v).val, (b u).val * (b v).val))
    (c l : Paths) (x y : Ends) (hc : hasEnds c x) (hl : hasEnds l y)
    (r : ℝ) (hr : ∀ t, l t = δ (c (t+r))) : A x = y := by
  obtain ⟨u,v,hu,hv,hx⟩ := hc
  obtain ⟨u',v',hu',hv',hy⟩ := hl
  obtain ⟨nu,nv⟩ := endNorms u v x hx
  let U : Circle := ⟨u,by simpa [Metric.mem_sphere] using nu⟩
  let V : Circle := ⟨v,by simpa [Metric.mem_sphere] using nv⟩
  have lim (F : Filter ℝ) (z : Circle) (hz : Tendsto (fun t ↦ (c t).val) F (𝓝 z.val))
      (ht : Tendsto (fun t ↦ t+r) F F) :
      Tendsto (fun t ↦ (l t).val) F (𝓝 (b z).val) := by
    let f : ℝ → ClosedDisk := fun t ↦
      ⟨(c (t+r)).val, Metric.ball_subset_closedBall (c (t+r)).property⟩
    let w : ClosedDisk := ⟨z.val, Metric.sphere_subset_closedBall z.property⟩
    have hf : Tendsto f F (𝓝 w) := tendsto_subtype_rng.mpr (hz.comp ht)
    rw [← hb z]
    refine ((continuous_subtypeVal.comp d.continuous).continuousAt.tendsto.comp hf).congr ?_
    intro t; rw [hr]; exact hd (c (t+r))
  have eu := tendsto_nhds_unique (lim atBot U hu (tendsto_atBot_add_const_right _ _ tendsto_id)) hu'
  have ev := tendsto_nhds_unique (lim atTop V hv (tendsto_atTop_add_const_right _ _ tendsto_id)) hv'
  exact Subtype.ext ((ha U V x hx.symm).trans (by rw [eu,ev,hy]))

/-- A non-tangent crossing produces a polar angle in `(0, 2π) \ {π}` in the local `h`-frame. -/
private theorem crossing_angle_witness
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h : SmoothMetric B M) {x : M} {u n w : UnitSphere h}
    (hu : u.val.proj = x) (hn : n.val.proj = x) (hw : w.val.proj = x)
    (hun : h.inner x u.val.snd n.val.snd = 0)
    (hnt : u ≠ w ∧ u ≠ reversal h w) :
    ∃ θ ∈ Ioo (0 : ℝ) (2 * Real.pi), θ ≠ Real.pi ∧
      ∃ uvec nvec : TangentSpace 𝓘(ℝ, B) x,
        u.val = ⟨x, uvec⟩ ∧ n.val = ⟨x, nvec⟩ ∧
        w.val = ⟨x, Real.cos θ • uvec + Real.sin θ • nvec⟩ := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨h.toRiemannianMetric⟩
  let uvec : TangentSpace 𝓘(ℝ, B) x := u.val.snd
  let nvec : TangentSpace 𝓘(ℝ, B) x := n.val.snd
  let wvec : TangentSpace 𝓘(ℝ, B) x := w.val.snd
  have hne1 : wvec ≠ uvec := fun heq ↦
    hnt.1 (Subtype.ext (TotalSpace.ext (hu.trans hw.symm) (heq_of_eq heq.symm)))
  have hne2 : wvec ≠ -uvec := fun heq ↦ hnt.2 (Subtype.ext
    (TotalSpace.ext (hu.trans hw.symm) (heq_of_eq (by rw [heq, neg_neg] : uvec = -wvec))))
  have hu_in : inner ℝ uvec uvec = 1 := by have h1 := h.unit_inner u; rwa [hu] at h1
  have hn_in : inner ℝ nvec nvec = 1 := by have h1 := h.unit_inner n; rwa [hn] at h1
  have hw_in : inner ℝ wvec wvec = 1 := by have h1 := h.unit_inner w; rwa [hw] at h1
  obtain ⟨θ, hθ_Ioo, hθ_ne, hθ_eq⟩ := MixedIntersectionBound.exists_angle_of_not_collinear
    (V := TangentSpace 𝓘(ℝ, B) x) (Fact.out : finrank ℝ B = 2)
    hu_in hn_in hun hw_in hne1 hne2
  exact ⟨θ, hθ_Ioo, hθ_ne, uvec, nvec, TotalSpace.ext hu HEq.rfl, TotalSpace.ext hn HEq.rfl,
    TotalSpace.ext hw (heq_of_eq hθ_eq)⟩

/-- For a fixed lifted `g`-geodesic `c`, bound the target transverse mass of `h`-geodesics
meeting `c` inside `W` by `2/π` times the `h`-speed integral along `c ⁻¹' W`. -/
private theorem sectionwise_crossing_bound
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (p : C(Disk, M)) (τ_h : Measure Paths) (init_h : Paths → UnitSphere h)
    (hinit_h_ae : ∀ᵐ d ∂τ_h, ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (init_h d)))
    (hangle : ∀ (a b : ℝ) (arc : Paths) (tangent normal : ℝ → UnitSphere h),
      ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b) →
      ContinuousOn tangent (Ioo a b) → ContinuousOn normal (Ioo a b) →
      (∀ s ∈ Ioo a b, (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
        ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)), (tangent s).val = ⟨p (arc s), u⟩ ∧
          (normal s).val = ⟨p (arc s), n⟩ ∧ h.inner (p (arc s)) u n = 0) →
      ∀ S : Set (ℝ × ℝ), MeasurableSet S →
        let visits : Paths → Set (ℝ × ℝ) := fun line ↦ {q |
          q.1 ∈ Ioo a b ∧
          (∀ t : ℝ, p (line t) = baseProjection h (geodesicFlow h t (init_h line))) ∧
          arc q.1 = line q.2 ∧ ∃ θ ∈ Ioo (0 : ℝ) (2 * Real.pi), θ ≠ Real.pi ∧
            (q.1, if θ < Real.pi then θ else θ - Real.pi) ∈ S ∧
            ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)), (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧
              (normal q.1).val = ⟨p (arc q.1), n⟩ ∧ (geodesicFlow h q.2 (init_h line)).val =
                ⟨p (arc q.1), Real.cos θ • u + Real.sin θ • n⟩}
        Measurable (fun line ↦ Measure.count (visits line)) ∧
          (∫⁻ line, Measure.count (visits line) ∂τ_h) = ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 Real.pi),
            ENNReal.ofReal (|Real.sin z.2| / Real.pi) ∂(volume : Measure (ℝ × ℝ)))
    (W : Set Disk) (hW : MeasurableSet W) (c : Paths) (v : UnitSphere g)
    (hc_lift : ∀ s : ℝ, p (c s) = baseProjection g (geodesicFlow g s v))
    (htang : τ_h {d | (∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (init_h d))) ∧
      ∃ s t : ℝ, c s = d t ∧
        (radial g h (geodesicFlow g s v) = geodesicFlow h t (init_h d) ∨
          radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t (init_h d)))} = 0) :
    let speed : ℝ → ℝ := fun s ↦ Real.sqrt
      (h.inner (geodesicFlow g s v).val.proj (geodesicFlow g s v).val.snd
        (geodesicFlow g s v).val.snd)
    τ_h {d | ∃ s t : ℝ, c s = d t ∧ c s ∈ W} ≤
      ENNReal.ofReal (2 / Real.pi) *
        ∫⁻ s : ℝ, W.indicator (fun _ ↦ ENNReal.ofReal (speed s)) (c s) := by
  intro speed
  obtain ⟨eσ, arc, tangent, heσ, hσ_strict, hσ_deriv, harc, harc_sm, htan_cont,
    htan_eq, htan_map⟩ :=
    MixedIntersectionBound.exists_arclength_reparametrization g h p c v hc_lift
  have htan_proj (u : ℝ) : (tangent u).val.proj = p (arc u) := by
    rw [htan_eq u, harc u]; exact (hc_lift (eσ.symm u)).symm
  obtain ⟨a, b, normal, hcover, hnorm⟩ :=
    MixedIntersectionBound.exists_local_unit_normal_cover h (p ∘ arc) harc_sm.continuous
      tangent htan_cont htan_proj
  let J : ℕ → Set ℝ := disjointed fun n ↦ Ioo (a n) (b n)
  let S : ℕ → Set ℝ := fun n ↦ (c ⁻¹' W) ∩ (eσ ⁻¹' J n)
  have hS_meas (n : ℕ) : MeasurableSet (S n) :=
    (hW.preimage c.continuous.measurable).inter
      ((MeasurableSet.disjointed (fun _ ↦ measurableSet_Ioo) n).preimage eσ.continuous.measurable)
  have hIm_meas (n : ℕ) : MeasurableSet (eσ '' S n) := by
    have hEq : eσ '' S n = eσ.symm ⁻¹' S n := by
      ext u; exact ⟨by rintro ⟨s, hs, rfl⟩; simpa using hs,
        fun hu ↦ ⟨eσ.symm u, hu, eσ.apply_symm_apply u⟩⟩
    rw [hEq]; exact (hS_meas n).preimage eσ.symm.continuous.measurable
  have hlaw (n : ℕ) := hangle (a n) (b n) arc tangent (normal n) harc_sm.contMDiffOn
    htan_cont.continuousOn (hnorm n).1
    (fun u hu ↦ ⟨htan_map u, (tangent u).val.snd, (normal n u).val.snd,
      TotalSpace.ext (htan_proj u) HEq.rfl,
      TotalSpace.ext ((hnorm n).2 u hu).1 HEq.rfl, ((hnorm n).2 u hu).2⟩)
    ((eσ '' S n) ×ˢ univ) ((hIm_meas n).prod MeasurableSet.univ)
  refine sumArcCounts τ_h {d | ∃ s t : ℝ, c s = d t ∧ c s ∈ W} _ S hS_meas
    (fun i j hij ↦ ((disjoint_disjointed _ hij).preimage eσ).mono
      inter_subset_right inter_subset_right)
    (ENNReal.ofReal (2 / Real.pi)) (fun s ↦ W.indicator (fun _ ↦ ENNReal.ofReal (speed s)) (c s))
    (fun n ↦ (hlaw n).1) ?_ (fun n ↦ ?_)
  · filter_upwards [hinit_h_ae, ae_iff.mpr (by simpa only [not_not] using htang :
        τ_h {d | ¬¬((∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (init_h d))) ∧
          ∃ s t : ℝ, c s = d t ∧
            (radial g h (geodesicFlow g s v) = geodesicFlow h t (init_h d) ∨
              radial g h (geodesicFlow g s v) =
                reversal h (geodesicFlow h t (init_h d))))} = 0)] with d hd_lift hd_nt
    rintro ⟨s, t, hst, hsW⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((iUnion_disjointed.trans hcover).symm ▸ mem_univ (eσ s))
    have hu_mem : eσ s ∈ Ioo (a n) (b n) := disjointed_le (fun i ↦ Ioo (a i) (b i)) n hn
    have harc_hit : arc (eσ s) = d t := by rw [harc, eσ.symm_apply_apply, hst]
    have htan_s : tangent (eσ s) = radial g h (geodesicFlow g s v) := by
      rw [htan_eq, eσ.symm_apply_apply]
    obtain ⟨θ, hθ_Ioo, hθ_ne, uvec, nvec, hu_eq, hn_eq, hw_eq⟩ := crossing_angle_witness h
      (htan_proj (eσ s)) ((hnorm n).2 (eσ s) hu_mem).1
      (by rw [harc_hit]; exact (hd_lift t).symm) ((hnorm n).2 (eσ s) hu_mem).2
      ⟨fun h1 ↦ hd_nt ⟨hd_lift, s, t, hst, Or.inl (htan_s.symm.trans h1)⟩,
       fun h2 ↦ hd_nt ⟨hd_lift, s, t, hst, Or.inr (htan_s.symm.trans h2)⟩⟩
    exact ⟨n, (eσ s, t), hu_mem, hd_lift, harc_hit, θ, hθ_Ioo, hθ_ne,
      ⟨⟨s, ⟨hsW, hn⟩, rfl⟩, mem_univ _⟩, uvec, nvec, hu_eq, hn_eq, hw_eq⟩
  · rw [(hlaw n).2, reparametrizeDensity (S n) (hS_meas n) (fun s ↦ eσ s) speed
      (fun x _ y _ hxy ↦ by dsimp only; rw [heσ x, heσ y]; exact hσ_strict.monotone hxy)
      (fun s _ ↦ by simpa only [← heσ] using (hσ_deriv s).hasDerivWithinAt)
      (a n) (b n) (by rintro _ ⟨s, hs, rfl⟩; exact disjointed_le (fun i ↦ Ioo (a i) (b i)) n hs.2)]
    refine mul_le_mul_of_nonneg_left (lintegral_mono_ae ?_) bot_le
    filter_upwards [ae_restrict_mem (hS_meas n)] with s hs
    rw [indicator_of_mem (show c s ∈ W from hs.1)]

/-- Combine measure-preserving deck path transport with `transportEnds` to get a.e. endpoint
equivariance and shift witnesses. -/
private theorem transport_ae_shift {Γ : Type*} [Group Γ]
    (dDisk : Γ →* (Disk ≃ₜ Disk)) (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (Circle ≃ₜ Circle)) (action : Γ →* (Ends ≃ₜ Ends))
    (hdDisk_deck : ∀ δ (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (dDisk δ z).val)
    (hbdry : ∀ δ (z : Circle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (hact : ∀ δ (a b : Circle) (q : Ends), q.val = (a.val + b.val, a.val * b.val) →
      (action δ q).val =
        ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    {μ : Measure Paths} {ends : Paths → Ends} (hends : ∀ᵐ c ∂μ, hasEnds c (ends c))
    {Smap : Γ → Paths → Paths} (hSm : ∀ δ, Measurable (Smap δ))
    (hSmp : ∀ δ, μ.map (Smap δ) = μ)
    (hSae : ∀ δ, ∀ᵐ c ∂μ, (∃ r, ∀ t, Smap δ c t = dDisk δ (c (t + r))) ∧
      ∀ t, ‖(Smap δ c 0).val‖ ≤ ‖(Smap δ c t).val‖ ∧
        (‖(Smap δ c 0).val‖ = ‖(Smap δ c t).val‖ → 0 ≤ t))
    (δ : Γ) :
    ∀ᵐ c ∂μ, action δ⁻¹ (ends (Smap δ c)) = ends c ∧
      ∃ r, ∀ t, Smap δ c t = dDisk δ (c (t + r)) := by
  have hSe : ∀ᵐ c ∂μ, hasEnds (Smap δ c) (ends (Smap δ c)) :=
    (⟨hSm δ, hSmp δ⟩ : MeasurePreserving (Smap δ) μ μ).quasiMeasurePreserving.ae hends
  filter_upwards [hends, hSe, hSae δ] with c hc hSc ⟨⟨r, hr⟩, _⟩
  have hact_eq := transportEnds (dDisk δ) (deck δ) (boundary δ) (action δ) (hdDisk_deck δ)
    (hbdry δ) (hact δ) c (Smap δ c) (ends c) (ends (Smap δ c)) hc hSc r hr
  refine ⟨?_, r, hr⟩
  rw [← hact_eq, ← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel, map_one]; rfl

/-- Transport the endpoint-domain pairing to crossings inside a covering section `W`. -/
private theorem deck_transport_bound
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h k : SmoothMetric B M) (hg : NoConjugatePoints g) (hh : NoConjugatePoints h) (o : M)
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (hdist : letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(k.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o, Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal
        (2 * Real.arsinh (‖(e x).val - (e y).val‖ /
          Real.sqrt ((1 - ‖(e x).val‖ ^ 2) * (1 - ‖(e y).val‖ ^ 2)))))
    (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M o →* (Ends ≃ₜ Ends))
    (hdeck : ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
      (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val = (e (δ • x)).val)
    (hbdry : ∀ (δ : FundamentalGroup M o) (z : Circle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (hact : ∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Ends),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    (D : {S : Set (Ends × Ends) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
      ∀ q : Ends × Ends, q ∈ (currentIntersection action).1 → ∃! z : Ends × Ends, z ∈ S ∧
        ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
    (τ_g τ_h : Measure Paths) [SFinite τ_g] [SFinite τ_h]
    (ends_g ends_h : Paths → Ends) (hends_g_m : Measurable ends_g) (hends_h_m : Measurable ends_h)
    (hends_g_ae : ∀ᵐ c ∂τ_g, hasEnds c (ends_g c)) (hends_h_ae : ∀ᵐ d ∂τ_h, hasEnds d (ends_h d))
    (m : FiniteMeasure (UnitSphere g))
    (hrev_g : (m : Measure (UnitSphere g)).map (reversal g) =
      m)
    (hflow_g : ∀ t, (m : Measure (UnitSphere g)).map (geodesicFlow g t) =
      m)
    (hτ_g : (endpointCurrent g p hp).2.1 m τ_g)
    (hrev_h : (unnormalizedLiouville h : Measure (UnitSphere h)).map (reversal h) =
      unnormalizedLiouville h)
    (hflow_h : ∀ t, (unnormalizedLiouville h : Measure (UnitSphere h)).map (geodesicFlow h t) =
      unnormalizedLiouville h)
    (hτ_h : (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ_h)
    (W : Set Disk) (hW_surj : p '' W = univ)
    (hH_m : MeasurableSet {z : Paths × Paths | ∃ s t, z.1 s = z.2 t ∧ z.1 s ∈ W})
    (hmeet : ∀ᵐ c ∂τ_g, ∀ᵐ d ∂τ_h, (ends_g c, ends_h d) ∈ D.val → ∃ s t, c s = d t) :
    ((τ_g.map ends_g).prod (τ_h.map ends_h)) D.val ≤
      (τ_g.prod τ_h) {z | ∃ s t, z.1 s = z.2 t ∧ z.1 s ∈ W} := by
  let : SecondCountableTopology (UniversalCover o) := e.secondCountableTopology
  let : Countable (FundamentalGroup M o) :=
    MixedIntersectionBound.countable_deck_of_cover (UniversalCover.isCoveringMap o)
      UniversalCover.proj_smul (UniversalCover.basepointLift o)
  let dDisk := MixedIntersectionBound.deckDisk (B := B) o e
  have hdDisk_eq (δ : FundamentalGroup M o) (x : UniversalCover o) : dDisk δ (e x) = e (δ • x) := by
    simp [dDisk, MixedIntersectionBound.deckDisk]
  have hdDisk_deck (δ : FundamentalGroup M o) (z : Disk) :
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (dDisk δ z).val := by
    have h1 : dDisk δ z = e (δ • e.symm z) := rfl
    rw [h1]; simpa only [Homeomorph.apply_symm_apply] using hdeck δ (e.symm z)
  obtain ⟨_, _, htr_g⟩ := Grassmannian.Surfaces.transverseDisintegration g hg o e p hp dDisk
    hpe hdDisk_eq
  obtain ⟨_, τ_g', _, huniq_g, htrans_g⟩ := htr_g m hrev_g hflow_g
  choose T hT_m hT_mp hT_ae using fun δ ↦ (huniq_g τ_g hτ_g) ▸ htrans_g δ
  obtain ⟨_, _, htr_h⟩ := Grassmannian.Surfaces.transverseDisintegration h hh o e p hp dDisk
    hpe hdDisk_eq
  obtain ⟨_, τ_h', _, huniq_h, htrans_h⟩ := htr_h (unnormalizedLiouville h) hrev_h hflow_h
  choose U hU_m hU_mp hU_ae using fun δ ↦ (huniq_h τ_h hτ_h) ▸ htrans_h δ
  have hw_cover (z : Disk) : ∃ δ : FundamentalGroup M o, dDisk δ z ∈ W := by
    obtain ⟨w, hwW, hpw⟩ := hW_surj.symm ▸ mem_univ (p z)
    have hproj : UniversalCover.proj (e.symm w) = UniversalCover.proj (e.symm z) := by
      rw [← hpe (e.symm w), ← hpe (e.symm z), e.apply_symm_apply, e.apply_symm_apply, hpw]
    obtain ⟨δ, hδ⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp hproj
    refine ⟨δ, ?_⟩
    dsimp only at hδ
    have h1 : dDisk δ z = e (δ • e.symm z) := rfl
    rwa [h1, hδ, e.apply_symm_apply]
  have hsep (x y : Ends) (i j : FundamentalGroup M o)
      (hi : (action i⁻¹ x, action i⁻¹ y) ∈ D.val) (hj : (action j⁻¹ x, action j⁻¹ y) ∈ D.val) :
      i = j := by
    let q : Ends × Ends := (action i⁻¹ x, action i⁻¹ y)
    have huniq := D.property.2.2 q (D.property.2.1 hi)
    have hz1 : q ∈ D.val ∧ ∃ δ : FundamentalGroup M o, q = (action δ q.1, action δ q.2) :=
      ⟨hi, 1, by simp⟩
    have hz2 : (action j⁻¹ x, action j⁻¹ y) ∈ D.val ∧
        ∃ δ : FundamentalGroup M o, (action j⁻¹ x, action j⁻¹ y) = (action δ q.1, action δ q.2) :=
      ⟨hj, j⁻¹ * i, by simp [q, map_mul]⟩
    have heq : (action (j⁻¹ * i) q.1, action (j⁻¹ * i) q.2) = (action 1 q.1, action 1 q.2) := by
      simpa [q, map_mul] using huniq.unique hz2 hz1
    have h1 := MixedIntersectionBound.action_free_on_linked k o e hdist deck boundary action
      hdeck hbdry hact q (D.property.2.1 hi) (j⁻¹ * i) 1 heq
    exact (inv_mul_eq_one.mp h1).symm
  exact transportMeet τ_g τ_h ends_g ends_h hends_g_m hends_h_m
    (fun c t ↦ c t) (fun d t ↦ d t) D.val D.property.1 W (fun δ z ↦ dDisk δ z) hw_cover
    (fun δ x ↦ action δ⁻¹ x) (fun δ ↦ (action δ⁻¹).continuous.measurable) hsep T U
    (fun δ ↦ ⟨hT_m δ, hT_mp δ⟩) (fun δ ↦ ⟨hU_m δ, hU_mp δ⟩)
    (transport_ae_shift dDisk deck boundary action hdDisk_deck hbdry hact hends_g_ae hT_m hT_mp
      hT_ae)
    (transport_ae_shift dDisk deck boundary action hdDisk_deck hbdry hact hends_h_ae hU_m hU_mp
      hU_ae)
    hmeet hH_m

universe u v

/-- GE-S4-count. The ordered mixed Liouville intersection mass is bounded by the factor
`2 / π` times the integral of the target speed against the source Liouville measure. -/
public theorem mixedIntersectionBound_of_endpointCurrent
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h k : SmoothMetric B M) (hg : NoConjugatePoints g) (hh : NoConjugatePoints h) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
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
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (C K : (geodesicCurrents action).1) (m : FiniteMeasure (UnitSphere g)),
          (endpointCurrent g p hp).2.2 m C.val → liouvilleCurrent h p hp K.val →
          (currentIntersection action).2 D C K ≤
            ENNReal.ofReal ((2 / Real.pi) *
              ∫ z : UnitSphere g, Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
                ∂(m : Measure (UnitSphere g))) := by
  dsimp only
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(k.universalCover o).toRiemannianMetric⟩
  intro e p hp hpe hdist deck boundary action hdeck hbdry hact D C K m hC hK
  obtain ⟨_, hrev_g, hflow_g, τ_g, ends_g, hτ_g, hends_g_m, hends_g_ae, hmap_g⟩ := hC
  obtain ⟨hSig_g, init_g, hinit_g_m, hinit_g_ae, hlift_g⟩ := hτ_g
  have hK' : liouvilleCurrent h p hp K.val := hK
  obtain ⟨_, hrev_h, hflow_h, τ_h, ends_h, hτ_h, hends_h_m, hends_h_ae, hmap_h⟩ := hK
  obtain ⟨hSig_h, init_h, hinit_h_m, hinit_h_ae, hlift_h⟩ := hτ_h
  have hsurj : Function.Surjective p := fun y ↦ by
    obtain ⟨x, hx⟩ := UniversalCover.proj_surjective_of_preconnectedSpace o y
    exact ⟨e x, (hpe x).trans hx⟩
  obtain ⟨W, hW_m, hW_surj, hH_m, hsheet⟩ :=
    sourceSheet g h p hp hsurj m τ_g τ_h init_g hinit_g_m hlift_g
  have hmt := Grassmannian.Surfaces.mixedTangenciesNull g h k hg hh o e p hp hpe hdist
    deck boundary action hdeck hbdry hact
  have hmeet : ∀ᵐ c ∂τ_g, ∀ᵐ d ∂τ_h, (ends_g c, ends_h d) ∈ D.val → ∃ s t, c s = d t := by
    filter_upwards [hinit_g_ae, hends_g_ae] with c hc_lift hc_ends
    filter_upwards [hinit_h_ae, hends_h_ae] with d hd_lift hd_ends hD
    exact (hmt c (init_g c) (ends_g c) (fun t ↦ (hc_lift t).1) hc_ends).1 d (init_h d) (ends_h d)
      (fun t ↦ (hd_lift t).1) hd_ends (D.property.2.1 hD)
  have htrans_le : (currentIntersection action).2 D C K ≤
      (τ_g.prod τ_h) {z | ∃ s t, z.1 s = z.2 t ∧ z.1 s ∈ W} := by
    change (C.val.prod K.val) D.val ≤ _
    rw [← hmap_g, ← hmap_h]
    exact deck_transport_bound g h k hg hh o e p hp hpe hdist deck boundary action hdeck hbdry
      hact D τ_g τ_h ends_g ends_h hends_g_m hends_h_m hends_g_ae hends_h_ae m hrev_g hflow_g
      ⟨hSig_g, init_g, hinit_g_m, hinit_g_ae, hlift_g⟩ hrev_h hflow_h
      ⟨hSig_h, init_h, hinit_h_m, hinit_h_ae, hlift_h⟩ W hW_surj hH_m hmeet
  have hdens := (Grassmannian.Surfaces.liouvilleCrossingDensity h k hh o e p hp hpe hdist
    action K.val τ_h ends_h init_h hK' ⟨hSig_h, init_h, hinit_h_m, hinit_h_ae, hlift_h⟩
    hends_h_m hends_h_ae hmap_h hinit_h_m (hinit_h_ae.mono fun _ hd t ↦ (hd t).1) hlift_h).1
  refine htrans_le.trans (hsheet ?_)
  filter_upwards [hinit_g_ae, hends_g_ae] with c hc_lift hc_ends
  have htang := ((hmt c (init_g c) (ends_g c) (fun t ↦ (hc_lift t).1) hc_ends).2
    K.val τ_h ends_h init_h hK' ⟨hSig_h, init_h, hinit_h_m, hinit_h_ae, hlift_h⟩
    hends_h_m hends_h_ae hmap_h hinit_h_m (hinit_h_ae.mono fun _ hd t ↦ (hd t).1)).1
  exact sectionwise_crossing_bound g h p τ_h init_h (hinit_h_ae.mono fun _ hd t ↦ (hd t).1)
    (fun a b arc tan norm ha ht hn hfr S hS ↦ (hdens a b arc tan norm ha ht hn hfr).2 S hS)
    W hW_m c (init_g c) (fun t ↦ (hc_lift t).1) htang

public theorem mixedIntersectionBound
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h k : SmoothMetric B M) (hg : NoConjugatePoints g) (hh : NoConjugatePoints h) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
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
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (C K : (geodesicCurrents action).1),
          liouvilleCurrent g p hp C.val → liouvilleCurrent h p hp K.val →
          (currentIntersection action).2 D C K ≤
            ENNReal.ofReal ((2 / Real.pi) *
              ∫ z : UnitSphere g, Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
                ∂(unnormalizedLiouville g : Measure (UnitSphere g))) := by
  dsimp only
  intro e p hp hpe hdist deck boundary action hdeck hbdry hact D C K hC hK
  exact mixedIntersectionBound_of_endpointCurrent g h k hg hh o e p hp hpe hdist
    deck boundary action hdeck hbdry hact D C K (unnormalizedLiouville g) hC hK

end Grassmannian.Surfaces
