module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ActualCrossingIntersection
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import GrassmannianYangyang.Frozen.Paper.LinkedCrossingCriterion
public import GrassmannianYangyang.Frozen.Paper.TransverseDisintegration
public import GrassmannianYangyang.Frozen.Paper.UniqueCrossing
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.AlgebraicTopology.UniversalCover.Covering
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private abbrev Disk : Set ℂ := Metric.ball (0 : ℂ) 1
private abbrev ClosedDisk : Set ℂ := Metric.closedBall (0 : ℂ) 1
private abbrev Circle : Set ℂ := Metric.sphere (0 : ℂ) 1
private abbrev EndPairs : Type :=
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

section Elementary

/-- Cauchy–Schwarz equality case for unit vectors in an inner product space. -/
private theorem pos_sqrt_one_sub_inner_sq_iff {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] {u v : E} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    0 < Real.sqrt (1 - inner ℝ u v ^ 2) ↔ u ≠ v ∧ u ≠ -v := by
  have hle : |inner ℝ u v| ≤ 1 := by
    simpa [hu, hv] using abs_real_inner_le_norm u v
  have h1 : inner ℝ u v = 1 ↔ u = v := by
    have hsq : ‖u - v‖ ^ 2 = 2 - 2 * inner ℝ u v := by
      rw [norm_sub_sq_real, hu, hv]; ring
    constructor
    · intro h; have : ‖u - v‖ = 0 := by nlinarith [norm_nonneg (u - v)]
      exact sub_eq_zero.mp (norm_eq_zero.mp this)
    · rintro rfl; rw [real_inner_self_eq_norm_sq, hu, one_pow]
  have h2 : inner ℝ u v = -1 ↔ u = -v := by
    have hsq : ‖u + v‖ ^ 2 = 2 + 2 * inner ℝ u v := by
      rw [norm_add_sq_real, hu, hv]; ring
    constructor
    · intro h; have : ‖u + v‖ = 0 := by nlinarith [norm_nonneg (u + v)]
      exact eq_neg_of_add_eq_zero_left (norm_eq_zero.mp this)
    · rintro rfl; rw [inner_neg_left, real_inner_self_eq_norm_sq, hv, one_pow]
  rw [Real.sqrt_pos, sub_pos, sq_lt_one_iff_abs_lt_one, lt_iff_le_and_ne]
  simp only [hle, true_and, ne_eq, abs_eq (zero_le_one' ℝ), h1, h2, not_or]

/-- No endpoint pair is linked with itself. -/
private theorem not_linked_self {Γ : Type*} [Group Γ] (action : Γ →* (EndPairs ≃ₜ EndPairs))
    (x : EndPairs) : (x, x) ∉ (currentIntersection action).1 := by
  rintro ⟨a, b, c, d, _, _, _, _, hab, hcd, hdet⟩
  have heq : (a + b, a * b) = (c + d, c * d) := hab.trans hcd.symm
  have hsum : a + b = c + d := congrArg Prod.fst heq
  have hmul : a * b = c * d := congrArg Prod.snd heq
  have hfact : (c - a) * (c - b) = 0 := by
    calc (c - a) * (c - b) = c * c - c * (a + b) + a * b := by ring
      _ = c * c - c * (c + d) + c * d := by rw [hsum, hmul]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hfact with hca | hcb
  · have hc : c = a := sub_eq_zero.mp hca
    subst hc; simp at hdet
  · have hc : c = b := sub_eq_zero.mp hcb
    rw [hc] at hdet
    dsimp only at hdet
    have h0 : (b - a).re * (b - a).im - (b - a).im * (b - a).re = 0 := by ring
    rw [h0, zero_mul] at hdet
    exact lt_irrefl 0 hdet

/-- Positive sine in a common fibre (polymorphic over `RiemannianBundle` to avoid diamonds). -/
private theorem pos_sqrt_one_sub_inner_sq_unitTangent
    {B : Type u} [NormedAddCommGroup B] [NormedSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    {x : M} {u v : TangentSpace 𝓘(ℝ, B) x} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    0 < Real.sqrt (1 - inner ℝ u v ^ 2) ↔ u ≠ v ∧ u ≠ -v :=
  pos_sqrt_one_sub_inner_sq_iff hu hv

end Elementary

section GeometryHelpers

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- Fibrewise inner product on `UnitSphere g` matching `shortIdentity`. -/
private def dotVal (g : SmoothMetric B M) (z w : UnitSphere g) : ℝ :=
  if hEq : z.val.proj = w.val.proj then
    g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0

/-- Fibrewise absolute sine on `UnitSphere g` matching `shortIdentity`. -/
private def sineVal (g : SmoothMetric B M) (z w : UnitSphere g) : ℝ :=
  Real.sqrt (1 - dotVal g z w ^ 2)

/-- Short-segment predicate matching `shortIdentity` and `uniqueCrossing`. -/
private def ShortProp (g : SmoothMetric B M) (s : ℝ) : Prop :=
  0 < s ∧ ∃ r : ℝ, r > 3 * s ∧
    ∀ z w : UnitSphere g, baseProjection g z = baseProjection g w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r →
        baseProjection g (geodesicFlow g a z) = baseProjection g (geodesicFlow g b w) →
        z = w ∧ a = b

/-- Interior transverse crossing times matching `shortIdentity` and `uniqueCrossing`. -/
private def hitsSet (g : SmoothMetric B M) (s : ℝ) (z w : UnitSphere g) : Set (ℝ × ℝ) :=
  {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
    baseProjection g (geodesicFlow g t.1 z) = baseProjection g (geodesicFlow g t.2 w) ∧
    0 < sineVal g (geodesicFlow g t.1 z) (geodesicFlow g t.2 w)}

omit [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Joint Borel measurability of `dotVal g` on `UnitSphere g × UnitSphere g`. -/
private theorem measurable_dotVal (g : SmoothMetric B M) :
    Measurable (Function.uncurry (dotVal g)) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    g.continuous_metric
  let : SecondCountableTopology (UnitSphere g) := g.sphereSecondCountable
  let diag : Set (UnitSphere g × UnitSphere g) := {q | q.1.val.proj = q.2.val.proj}
  have hdiag : MeasurableSet diag :=
    (isClosed_eq ((baseProjection g).continuous.comp continuous_fst)
      ((baseProjection g).continuous.comp continuous_snd)).measurableSet
  apply measurable_of_restrict_of_restrict_compl hdiag
  · let w' (q : diag) : TangentSpace 𝓘(ℝ, B) q.val.1.val.proj :=
      (show q.val.1.val.proj = q.val.2.val.proj from q.property).symm ▸ q.val.2.val.snd
    have hv : Continuous (fun q : diag ↦ TotalSpace.mk' B q.val.1.val.proj q.val.1.val.snd) :=
      continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
    have hw : Continuous (fun q : diag ↦ TotalSpace.mk' B q.val.1.val.proj (w' q)) :=
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).congr fun q ↦ by
        obtain ⟨⟨⟨⟨x, a⟩, ha⟩, ⟨⟨y, b⟩, hb⟩⟩, h⟩ := q; change x = y at h; subst y; rfl
    exact ((hv.inner_bundle hw).congr fun q ↦ by
      dsimp only [Set.domRestrict_apply, Function.uncurry, dotVal]
      rw [dite_eq_left (show q.val.1.val.proj = q.val.2.val.proj from q.property)]
      rfl).measurable
  · exact ((continuous_const (y := (0 : ℝ))).congr fun q ↦ by
      dsimp only [Set.domRestrict_apply, Function.uncurry, dotVal]
      rw [dite_eq_right (show q.val.1.val.proj ≠ q.val.2.val.proj from q.property)]).measurable

omit [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Joint Borel measurability of `sineVal g` on `UnitSphere g × UnitSphere g`. -/
private theorem measurable_sineVal (g : SmoothMetric B M) :
    Measurable (Function.uncurry (sineVal g)) :=
  (measurable_const.sub ((measurable_dotVal g).pow_const 2)).sqrt

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Positive sine in a common fibre characterizes non-collinear unit tangent vectors. -/
private theorem pos_sineVal_iff {g : SmoothMetric B M} {z w : UnitSphere g}
    (hproj : baseProjection g z = baseProjection g w) :
    0 < sineVal g z w ↔ z ≠ w ∧ z ≠ reversal g w := by
  obtain ⟨⟨x, u⟩, hu⟩ := z
  obtain ⟨⟨y, v⟩, hv⟩ := w
  change x = y at hproj
  subst hproj
  unfold sineVal dotVal
  simp only [↓reduceDIte]
  let : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hiff := pos_sqrt_one_sub_inner_sq_unitTangent (B := B) (M := M) hu hv
  refine hiff.trans ⟨fun ⟨h1, h2⟩ ↦ ⟨fun h ↦ h1 ?_, fun h ↦ h2 ?_⟩,
    fun ⟨h1, h2⟩ ↦ ⟨fun h ↦ h1 ?_, fun h ↦ h2 ?_⟩⟩
  · exact congrArg (fun a : UnitSphere g ↦ a.val.snd) h
  · exact congrArg (fun a : UnitSphere g ↦ a.val.snd) h
  · exact Subtype.ext (congrArg (TotalSpace.mk' B x) h)
  · exact Subtype.ext (congrArg (TotalSpace.mk' B x) h)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Restricting a closed-disk deck action to the open disk `Disk`. -/
private def restrictDeck (o : M)
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (e : UniversalCover o ≃ₜ Disk)
    (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
    (hdeck : ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
      (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
        (e (δ • x)).val) :
    {d : FundamentalGroup M o →* (Disk ≃ₜ Disk) //
      ∀ (δ : FundamentalGroup M o) (x : UniversalCover o), d δ (e x) = e (δ • x)} := by
  have hmem : ∀ (δ : FundamentalGroup M o) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val ∈ Disk := fun δ z ↦ by
    have h := hdeck δ (e.symm z)
    simp only [Homeomorph.apply_symm_apply] at h
    rw [h]; exact (e (δ • e.symm z)).property
  let f (δ : FundamentalGroup M o) : Disk ≃ₜ Disk :=
    { toFun := fun z ↦ ⟨(deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val, hmem δ z⟩
      invFun := fun z ↦
        ⟨(deck δ⁻¹ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val, hmem δ⁻¹ z⟩
      left_inv := fun z ↦ Subtype.ext <| by
        change (deck δ⁻¹ (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩)).val = z.val
        have h : deck δ⁻¹ (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩) =
            (deck (δ⁻¹ * δ)) ⟨z.val, Metric.ball_subset_closedBall z.property⟩ := by
          rw [map_mul]; rfl
        rw [h, inv_mul_cancel, map_one]; rfl
      right_inv := fun z ↦ Subtype.ext <| by
        change (deck δ (deck δ⁻¹ ⟨z.val, Metric.ball_subset_closedBall z.property⟩)).val = z.val
        have h : deck δ (deck δ⁻¹ ⟨z.val, Metric.ball_subset_closedBall z.property⟩) =
            (deck (δ * δ⁻¹)) ⟨z.val, Metric.ball_subset_closedBall z.property⟩ := by
          rw [map_mul]; rfl
        rw [h, mul_inv_cancel, map_one]; rfl
      continuous_toFun := ((continuous_subtypeVal.comp (deck δ).continuous).comp
        (continuous_subtypeVal.subtype_mk _)).subtype_mk _
      continuous_invFun := ((continuous_subtypeVal.comp (deck δ⁻¹).continuous).comp
        (continuous_subtypeVal.subtype_mk _)).subtype_mk _ }
  refine ⟨⟨⟨f, ?_⟩, ?_⟩, fun δ x ↦ Subtype.ext (hdeck δ x)⟩
  · ext z; simp [f]
  · intro δ₁ δ₂; ext z; simp [f, map_mul]

/-- Extract a countable cover of `Disk` by open injective sheets of a covering map `p`. -/
private theorem exists_countable_open_sheets
    {X : Type*} [TopologicalSpace X] (p : C(Disk, X)) (hp : IsCoveringMap p) :
    ∃ V : ℕ → Set Disk, (∀ k, IsOpen (V k) ∧ InjOn p (V k)) ∧ (⋃ k, V k) = univ := by
  have hloc : ∀ y : Disk, ∃ U : Set Disk, IsOpen U ∧ y ∈ U ∧ InjOn p U := fun y ↦ by
    have : Nonempty (p ⁻¹' {p y}) := ⟨⟨y, rfl⟩⟩
    have : DiscreteTopology (p ⁻¹' {p y}) := (hp (p y)).discreteTopology_fiber
    let t := (hp (p y)).toTrivialization
    have hy_src : y ∈ t.source :=
      t.mem_source.mpr (hp (p y)).mem_toTrivialization_baseSet
    let i₀ : p ⁻¹' {p y} := (t y).2
    let U : Set Disk := t.source ∩ (fun z ↦ (t z).2) ⁻¹' {i₀}
    have hU_open : IsOpen U := by
      have hc : ContinuousOn (fun z ↦ (t z).2) t.source :=
        continuous_snd.comp_continuousOn t.toOpenPartialHomeomorph.continuousOn
      have his : IsOpen ({i₀} : Set (p ⁻¹' {p y})) := isOpen_discrete _
      exact hc.isOpen_inter_preimage t.toOpenPartialHomeomorph.open_source his
    refine ⟨U, hU_open, ⟨hy_src, rfl⟩, fun a ha b hb hab ↦ ?_⟩
    have hta : t a = (p a, i₀) := Prod.ext (t.proj_toFun a ha.1) ha.2
    have htb : t b = (p b, i₀) := Prod.ext (t.proj_toFun b hb.1) hb.2
    have heq : t a = t b := by rw [hta, htb, hab]
    exact t.toOpenPartialHomeomorph.injOn ha.1 hb.1 heq
  choose U hU_open hU_mem hU_inj using hloc
  obtain ⟨S, hS_cnt, hS_cov⟩ :=
    TopologicalSpace.isOpen_iUnion_countable U hU_open
  have huniv : (⋃ y, U y) = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hU_mem y⟩
  have hS_ne : S.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    rw [hne, biUnion_empty] at hS_cov
    have h0 : (⟨0, by simp [Disk]⟩ : Disk) ∈ (univ : Set Disk) := mem_univ _
    rw [← huniv, ← hS_cov] at h0; exact h0
  obtain ⟨f, hf⟩ := hS_cnt.exists_eq_range hS_ne
  refine ⟨fun k ↦ U (f k), fun k ↦ ⟨hU_open (f k), hU_inj (f k)⟩, ?_⟩
  rw [← huniv, ← hS_cov, hf, biUnion_range]

/-- Construct a Borel section `W ⊆ Disk` of a surjective covering map `p` from open sheets. -/
private theorem exists_borel_section_of_sheets
    {X : Type*} [TopologicalSpace X] (p : C(Disk, X)) (hp : IsCoveringMap p)
    (hsurj : Function.Surjective p) {V : ℕ → Set Disk}
    (hV : ∀ k, IsOpen (V k) ∧ InjOn p (V k)) (hcov : (⋃ k, V k) = univ) :
    ∃ W : Set Disk, MeasurableSet W ∧ ∀ x : X, ∃! z : Disk, z ∈ W ∧ p z = x := by
  let Wk (k : ℕ) : Set Disk := V k \ ⋃ j < k, p ⁻¹' (p '' V j)
  let W : Set Disk := ⋃ k, Wk k
  have hWk_meas : ∀ k, MeasurableSet (Wk k) := fun k ↦
    (hV k).1.measurableSet.diff <| MeasurableSet.iUnion fun j ↦ MeasurableSet.iUnion fun _ ↦
      ((hp.isOpenMap _ (hV j).1).preimage p.continuous).measurableSet
  refine ⟨W, MeasurableSet.iUnion hWk_meas, fun x ↦ ?_⟩
  have hex : ∃ k, x ∈ p '' V k := by
    obtain ⟨y, rfl⟩ := hsurj x
    have hy : y ∈ ⋃ k, V k := by rw [hcov]; exact mem_univ y
    obtain ⟨k, hk⟩ := mem_iUnion.mp hy
    exact ⟨k, y, hk, rfl⟩
  let k := Nat.find hex
  obtain ⟨z, hzV, hzx⟩ := Nat.find_spec hex
  have hzW : z ∈ Wk k := by
    refine ⟨hzV, ?_⟩
    simp only [mem_iUnion, mem_preimage, hzx, not_exists]
    intro j hjk hjx
    exact Nat.find_min hex hjk hjx
  refine ⟨z, ⟨mem_iUnion.mpr ⟨k, hzW⟩, hzx⟩, fun z' ⟨hz'W, hz'x⟩ ↦ ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp hz'W
  have hmk : m = k := by
    rcases lt_trichotomy m k with hlt | rfl | hgt
    · exact (Nat.find_min hex hlt ⟨z', hm.1, hz'x⟩).elim
    · rfl
    · exfalso; apply hm.2
      exact mem_iUnion₂.mpr ⟨k, hgt, by rw [mem_preimage, hz'x]; exact ⟨z, hzV, hzx⟩⟩
  subst hmk
  exact (hV k).2 hm.1 hzV (hz'x.trans hzx.symm)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Injectivity of any lifted geodesic `isLine` from zero-return injectivity (`GE-S4-lift`). -/
private theorem injective_of_isLine {g : SmoothMetric B M} {p : C(Disk, M)}
    (hinj0 : ∀ c : C(ℝ, Disk), (∃ z : UnitSphere g, ∀ t,
      p (c t) = baseProjection g (geodesicFlow g t z)) → ∀ t, c t = c 0 → t = 0)
    {c : C(ℝ, Disk)} {z : UnitSphere g}
    (hc : ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t z)) :
    Function.Injective c := by
  intro t₁ t₂ h
  let c' : C(ℝ, Disk) :=
    ⟨fun t ↦ c (t₁ + t), c.continuous.comp (continuous_const.add continuous_id)⟩
  have hc' : ∃ v : UnitSphere g, ∀ t, p (c' t) = baseProjection g (geodesicFlow g t v) := by
    refine ⟨geodesicFlow g t₁ z, fun t ↦ ?_⟩
    change p (c (t₁ + t)) = _
    rw [hc, add_comm, (geodesicFlow g).map_add]
  have h0 : c' (t₂ - t₁) = c' 0 := by simp [c', h]
  linarith [hinj0 c' hc' (t₂ - t₁) h0]

/-- Any unit-circle limit of `c₂` lies in `{a₁, b₁}` when `range c₁ = range c₂`. -/
private theorem limit_mem_pair_of_range_eq {c₁ c₂ : C(ℝ, Disk)} {a₁ b₁ L : ℂ}
    (ha₁ : Tendsto (fun t ↦ (c₁ t).val) atBot (𝓝 a₁))
    (hb₁ : Tendsto (fun t ↦ (c₁ t).val) atTop (𝓝 b₁))
    (hrange : range c₁ = range c₂) (hL : ‖L‖ = 1)
    {u : ℕ → ℝ} (hu : Tendsto (fun n ↦ (c₂ (u n)).val) atTop (𝓝 L)) :
    L = a₁ ∨ L = b₁ := by
  have hex : ∀ n, ∃ s : ℝ, c₁ s = c₂ (u n) := fun n ↦ by
    have : c₂ (u n) ∈ range c₁ := by rw [hrange]; exact mem_range_self _
    exact this
  choose s hs using hex
  have hlim_s : Tendsto (fun n ↦ (c₁ (s n)).val) atTop (𝓝 L) := by simpa [hs] using hu
  have hunb : ∀ B : ℝ, ∃ N : ℕ, ∀ n ≥ N, B < |s n| := by
    intro B; by_contra h; push Not at h
    choose g hg using h
    let φ : ℕ → ℕ := Nat.rec (g 0) (fun _ prev ↦ g (prev + 1))
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      Nat.lt_of_succ_le (hg (φ k + 1)).1
    have hφ_bd : ∀ k, s (φ k) ∈ Icc (-B) B := fun k ↦ abs_le.mp <| by
      cases k with
      | zero => exact (hg 0).2
      | succ k => exact (hg (φ k + 1)).2
    obtain ⟨s₀, _, ψ, hψ_mono, hψ_tend⟩ := isCompact_Icc.tendsto_subseq hφ_bd
    have h1' : Tendsto (fun k ↦ (c₁ (s (φ (ψ k)))).val) atTop (𝓝 (c₁ s₀).val) :=
      ((continuous_subtypeVal.comp c₁.continuous).continuousAt.tendsto).comp hψ_tend
    have h2' : Tendsto (fun k ↦ (c₁ (s (φ (ψ k)))).val) atTop (𝓝 L) :=
      hlim_s.comp (hφ_mono.comp hψ_mono).tendsto_atTop
    have hEq : (c₁ s₀).val = L := tendsto_nhds_unique h1' h2'
    have hlt : ‖(c₁ s₀).val‖ < 1 := by
      simpa [dist_zero_right] using Metric.mem_ball.mp (c₁ s₀).property
    rw [hEq, hL] at hlt; exact lt_irrefl 1 hlt
  by_cases hpos : ∀ B : ℝ, ∃ N : ℕ, ∃ n ≥ N, B < s n
  · right
    have hstep : ∀ k m : ℕ, ∃ m' > m, (k : ℝ) < s m' := fun k m ↦ by
      by_contra hno; push Not at hno
      let B₀ : ℝ := max (k : ℝ) (Finset.sup' (Finset.range (m + 1)) ⟨0, by simp⟩ s)
      obtain ⟨_, r, _, hr⟩ := hpos B₀
      have hrm : m < r := by
        by_contra hle; push Not at hle
        have : s r ≤ B₀ := (Finset.le_sup' s (Finset.mem_range.mpr (by omega))).trans
          (le_max_right _ _)
        linarith
      exact not_le.mpr (lt_of_le_of_lt (le_max_left _ _) hr) (hno r hrm)
    let ψ : ℕ → ℕ := Nat.rec (hstep 0 0).choose (fun k prev ↦ (hstep (k + 1) prev).choose)
    have hψ_mono : StrictMono ψ := strictMono_nat_of_lt_succ fun k ↦
      (hstep (k + 1) (ψ k)).choose_spec.1
    have hψ_top : Tendsto (s ∘ ψ) atTop atTop := tendsto_atTop.mpr fun B ↦ by
      obtain ⟨K, hK⟩ := exists_nat_gt B
      refine eventually_atTop.mpr ⟨K, fun k hk ↦ ?_⟩
      have hgt : (k : ℝ) < s (ψ k) := by
        cases k with
        | zero => exact (hstep 0 0).choose_spec.2
        | succ k => exact (hstep (k + 1) (ψ k)).choose_spec.2
      exact le_of_lt (lt_of_lt_of_le hK (le_trans (Nat.cast_le.mpr hk) hgt.le))
    exact tendsto_nhds_unique (hlim_s.comp hψ_mono.tendsto_atTop) (hb₁.comp hψ_top)
  · left
    push Not at hpos; obtain ⟨B₀, hB₀⟩ := hpos
    have hneg : Tendsto s atTop atBot := tendsto_atBot.mpr fun B ↦ by
      obtain ⟨N₁, hN₁⟩ := hunb (max (-B) (max B₀ 0))
      refine eventually_atTop.mpr ⟨N₁, fun n hn ↦ ?_⟩
      have h1' : max (-B) (max B₀ 0) < |s n| := hN₁ n hn
      have h2' : s n ≤ B₀ := hB₀ 0 n (Nat.zero_le n)
      have hsn : s n < 0 := by
        by_contra hge; push Not at hge
        rw [abs_of_nonneg hge] at h1'
        linarith [le_max_right (-B) (max B₀ 0), le_max_left B₀ 0]
      rw [abs_of_neg hsn] at h1'; linarith [le_max_left (-B) (max B₀ 0)]
    exact tendsto_nhds_unique hlim_s (ha₁.comp hneg)

/-- Two lifted geodesics with the same range have the same unordered ideal endpoints. -/
private theorem ends_eq_of_range_eq {c₁ c₂ : C(ℝ, Disk)} {e₁ e₂ : EndPairs}
    (h1 : ∃ a₁ b₁ : ℂ, Tendsto (fun t ↦ (c₁ t).val) atBot (𝓝 a₁) ∧
      Tendsto (fun t ↦ (c₁ t).val) atTop (𝓝 b₁) ∧ (a₁ + b₁, a₁ * b₁) = e₁.val)
    (h2 : ∃ a₂ b₂ : ℂ, Tendsto (fun t ↦ (c₂ t).val) atBot (𝓝 a₂) ∧
      Tendsto (fun t ↦ (c₂ t).val) atTop (𝓝 b₂) ∧ (a₂ + b₂, a₂ * b₂) = e₂.val)
    (hrange : range c₁ = range c₂) : e₁ = e₂ := by
  obtain ⟨a₁, b₁, ha₁, hb₁, he₁⟩ := h1
  obtain ⟨a₂, b₂, ha₂, hb₂, he₂⟩ := h2
  have hnorm_ab : ‖a₂‖ = 1 ∧ ‖b₂‖ = 1 ∧ a₂ ≠ b₂ := by
    obtain ⟨x, y, hx, hy, hxy, hEq⟩ := e₂.property
    have hsum : a₂ + b₂ = x + y := congrArg Prod.fst (he₂.trans hEq.symm)
    have hmul : a₂ * b₂ = x * y := congrArg Prod.snd (he₂.trans hEq.symm)
    have hfact : (a₂ - x) * (a₂ - y) = 0 := by
      calc (a₂ - x) * (a₂ - y) = a₂ * a₂ - a₂ * (x + y) + x * y := by ring
        _ = a₂ * a₂ - a₂ * (a₂ + b₂) + a₂ * b₂ := by rw [← hsum, ← hmul]
        _ = 0 := by ring
    rcases mul_eq_zero.mp hfact with hax | hay
    · have ha : a₂ = x := sub_eq_zero.mp hax
      have hb : b₂ = y := by linear_combination hsum - ha
      exact ⟨ha ▸ hx, hb ▸ hy, by rw [ha, hb]; exact hxy⟩
    · have ha : a₂ = y := sub_eq_zero.mp hay
      have hb : b₂ = x := by linear_combination hsum - ha
      exact ⟨ha ▸ hy, hb ▸ hx, by rw [ha, hb]; exact hxy.symm⟩
  have ha₂_in : a₂ = a₁ ∨ a₂ = b₁ := limit_mem_pair_of_range_eq ha₁ hb₁ hrange hnorm_ab.1
    (ha₂.comp (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop))
  have hb₂_in : b₂ = a₁ ∨ b₂ = b₁ := limit_mem_pair_of_range_eq ha₁ hb₁ hrange hnorm_ab.2.1
    (hb₂.comp tendsto_natCast_atTop_atTop)
  apply Subtype.ext; rw [← he₁, ← he₂]
  rcases ha₂_in with rfl | rfl <;> rcases hb₂_in with rfl | rfl
  · exact (hnorm_ab.2.2 rfl).elim
  · rfl
  · exact Prod.ext (add_comm _ _) (mul_comm _ _)
  · exact (hnorm_ab.2.2 rfl).elim

end GeometryHelpers

section LiftedFlow

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]

/-- Incidence subspace `{(y, z) ∈ Disk × UnitSphere g | p y = baseProjection g z}`. -/
private def Inc (g : SmoothMetric B M) (p : C(Disk, M)) : Set (Disk × UnitSphere g) :=
  {q | p q.1 = baseProjection g q.2}

omit [FiniteDimensional ℝ B] [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] in
private theorem isClosed_Inc (g : SmoothMetric B M) (p : C(Disk, M)) : IsClosed (Inc g p) :=
  isClosed_eq (p.continuous.comp continuous_fst) ((baseProjection g).continuous.comp continuous_snd)

omit [MeasurableSpace M] [BorelSpace M] in
private theorem polishSpace_UnitSphere (g : SmoothMetric B M) : PolishSpace (UnitSphere g) := by
  let : CompactSpace (UnitSphere g) := g.sphere_compact
  let : TopologicalSpace.MetrizableSpace (UnitSphere g) := g.sphereMetrizable
  let : SecondCountableTopology (UnitSphere g) := g.sphereSecondCountable
  let := TopologicalSpace.metrizableSpaceMetric (UnitSphere g)
  exact inferInstance

omit [MeasurableSpace M] [BorelSpace M] in
private theorem polishSpace_Inc (g : SmoothMetric B M) (p : C(Disk, M)) :
    PolishSpace (Inc g p) := by
  have : PolishSpace Disk := Metric.isOpen_ball.polishSpace
  have : PolishSpace (UnitSphere g) := polishSpace_UnitSphere g
  exact (isClosed_Inc g p).polishSpace

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- Unique continuous lifted geodesic starting at `q ∈ Inc g p`. -/
private def liftGeo (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (q : Inc g p) : C(ℝ, Disk) :=
  (hp.existsUnique_continuousMap_lifts
    ⟨fun t ↦ baseProjection g (geodesicFlow g t q.val.2),
      (baseProjection g).continuous.comp
        ((geodesicFlow g).continuous continuous_id continuous_const)⟩
    0 q.val.1 (by
      change p q.val.1 = baseProjection g (geodesicFlow g 0 q.val.2)
      rw [Flow.map_zero]; exact q.property)).choose

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
private theorem liftGeo_zero (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (q : Inc g p) : liftGeo g p hp q 0 = q.val.1 :=
  (hp.existsUnique_continuousMap_lifts
    ⟨fun t ↦ baseProjection g (geodesicFlow g t q.val.2),
      (baseProjection g).continuous.comp
        ((geodesicFlow g).continuous continuous_id continuous_const)⟩
    0 q.val.1 (by
      change p q.val.1 = baseProjection g (geodesicFlow g 0 q.val.2)
      rw [Flow.map_zero]; exact q.property)).choose_spec.1.1

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
private theorem p_liftGeo (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (q : Inc g p) (t : ℝ) :
    p (liftGeo g p hp q t) = baseProjection g (geodesicFlow g t q.val.2) :=
  congrFun (hp.existsUnique_continuousMap_lifts
    ⟨fun t ↦ baseProjection g (geodesicFlow g t q.val.2),
      (baseProjection g).continuous.comp
        ((geodesicFlow g).continuous continuous_id continuous_const)⟩
    0 q.val.1 (by
      change p q.val.1 = baseProjection g (geodesicFlow g 0 q.val.2)
      rw [Flow.map_zero]; exact q.property)).choose_spec.1.2 t

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- Lifted flow step on `Inc g p`. -/
private def liftStep (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (t : ℝ) (q : Inc g p) : Inc g p :=
  ⟨(liftGeo g p hp q t, geodesicFlow g t q.val.2), p_liftGeo g p hp q t⟩

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- Semigroup law for `liftGeo`. -/
private theorem liftGeo_add (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (q : Inc g p) (t₁ t₂ : ℝ) :
    liftGeo g p hp q (t₁ + t₂) = liftGeo g p hp (liftStep g p hp t₁ q) t₂ := by
  have heq : (fun u ↦ liftGeo g p hp q (t₁ + u)) =
      (fun u ↦ liftGeo g p hp (liftStep g p hp t₁ q) u) :=
    hp.eq_of_comp_eq
      ((liftGeo g p hp q).continuous.comp (continuous_const.add continuous_id))
      (liftGeo g p hp (liftStep g p hp t₁ q)).continuous
      (funext fun u ↦ by
        simp only [Function.comp_apply, p_liftGeo, liftStep]
        rw [add_comm t₁ u, (geodesicFlow g).map_add])
      0 (by simp [liftGeo_zero, liftStep])
  exact congrFun heq t₂

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- Local joint continuity of `liftGeo` near `t = 0` via an evenly covered sheet. -/
private theorem exists_local_continuous_liftGeo (g : SmoothMetric B M) (p : C(Disk, M))
    (hp : IsCoveringMap p) (q₀ : Inc g p) :
    ∃ (W : Set (Inc g p)) (δ : ℝ), IsOpen W ∧ q₀ ∈ W ∧ 0 < δ ∧
      ContinuousOn (fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2) (W ×ˢ Ioo (-δ) δ) := by
  let y₀ := q₀.val.1
  let z₀ := q₀.val.2
  have : Nonempty (p ⁻¹' {p y₀}) := ⟨⟨y₀, rfl⟩⟩
  have : DiscreteTopology (p ⁻¹' {p y₀}) := (hp (p y₀)).discreteTopology_fiber
  let t := (hp (p y₀)).toTrivialization
  have hy₀_src : y₀ ∈ t.source :=
    t.mem_source.mpr (hp (p y₀)).mem_toTrivialization_baseSet
  let i₀ : p ⁻¹' {p y₀} := (t y₀).2
  let U : Set Disk := t.source ∩ (fun y ↦ (t y).2) ⁻¹' {i₀}
  have hU_open : IsOpen U :=
    (continuous_snd.comp_continuousOn t.toOpenPartialHomeomorph.continuousOn).isOpen_inter_preimage
      t.toOpenPartialHomeomorph.open_source (isOpen_discrete _)
  have hbase_cont : Continuous (fun x : UnitSphere g × ℝ ↦
      baseProjection g (geodesicFlow g x.2 x.1)) :=
    (baseProjection g).continuous.comp ((geodesicFlow g).continuous continuous_snd continuous_fst)
  have hmem0 : (z₀, (0 : ℝ)) ∈ (fun x : UnitSphere g × ℝ ↦
      baseProjection g (geodesicFlow g x.2 x.1)) ⁻¹' t.baseSet := by
    change baseProjection g (geodesicFlow g 0 z₀) ∈ t.baseSet
    rw [Flow.map_zero, id_eq, show baseProjection g z₀ = p y₀ from q₀.property.symm]
    exact (hp (p y₀)).mem_toTrivialization_baseSet
  obtain ⟨Nz, Nt, hNz_open, hNt_open, hz₀_Nz, h0_Nt, hprod⟩ :=
    isOpen_prod_iff.mp (t.open_baseSet.preimage hbase_cont) z₀ 0 hmem0
  obtain ⟨δ, hδ_pos, hball⟩ := Metric.isOpen_iff.mp hNt_open 0 h0_Nt
  have hIoo_Nt : Ioo (-δ) δ ⊆ Nt := fun u hu ↦
    hball (by simpa [Real.dist_eq, abs_lt] using hu)
  let W : Set (Inc g p) := {q | q.val.1 ∈ U ∧ q.val.2 ∈ Nz}
  have hW_open : IsOpen W :=
    (hU_open.preimage (continuous_fst.comp continuous_subtypeVal)).inter
      (hNz_open.preimage (continuous_snd.comp continuous_subtypeVal))
  refine ⟨W, δ, hW_open, ⟨⟨hy₀_src, rfl⟩, hz₀_Nz⟩, hδ_pos, ?_⟩
  let s : Inc g p × ℝ → Disk := fun x ↦
    t.toOpenPartialHomeomorph.symm (baseProjection g (geodesicFlow g x.2 x.1.val.2), i₀)
  have hs_eq : ∀ x ∈ W ×ˢ Ioo (-δ) δ, liftGeo g p hp x.1 x.2 = s x := by
    intro ⟨q, u⟩ ⟨hqW, hu⟩
    have : PreconnectedSpace (Ioo (-δ) δ) :=
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioo
    let g₁ : Ioo (-δ) δ → Disk := fun r ↦ liftGeo g p hp q r.val
    let g₂ : Ioo (-δ) δ → Disk := fun r ↦ s (q, r.val)
    have hmap_base : ∀ r : Ioo (-δ) δ,
        baseProjection g (geodesicFlow g r.val q.val.2) ∈ t.baseSet := fun r ↦
      hprod (mk_mem_prod hqW.2 (hIoo_Nt r.property))
    have hg₂_cont : Continuous g₂ := by
      change Continuous (fun r : Ioo (-δ) δ ↦
        t.toOpenPartialHomeomorph.symm (baseProjection g (geodesicFlow g r.val q.val.2), i₀))
      refine t.toOpenPartialHomeomorph.continuousOn_symm.comp_continuous
        (((baseProjection g).continuous.comp
          ((geodesicFlow g).continuous continuous_subtypeVal continuous_const)).prodMk
          continuous_const) fun r ↦ ?_
      rw [t.target_eq]; exact ⟨hmap_base r, mem_univ _⟩
    have hcomp : p ∘ g₁ = p ∘ g₂ := funext fun r ↦ by
      simp only [Function.comp_apply, g₁, g₂, s, p_liftGeo]
      have htgt : (baseProjection g (geodesicFlow g r.val q.val.2), i₀) ∈ t.target := by
        rw [t.target_eq]; exact ⟨hmap_base r, mem_univ _⟩
      have hsrc := t.toOpenPartialHomeomorph.map_target htgt
      have h1 := t.proj_toFun _ hsrc
      have h2 := t.toOpenPartialHomeomorph.right_inv htgt
      rw [h2] at h1; exact h1
    have h0_mem : (0 : ℝ) ∈ Ioo (-δ) δ := ⟨neg_lt_zero.mpr hδ_pos, hδ_pos⟩
    have h0_eq : g₁ ⟨0, h0_mem⟩ = g₂ ⟨0, h0_mem⟩ := by
      simp only [g₁, g₂, s, liftGeo_zero, Flow.map_zero, id_eq]
      rw [show baseProjection g q.val.2 = p q.val.1 from q.property.symm]
      have hteq : t q.val.1 = (p q.val.1, i₀) :=
        Prod.ext (t.proj_toFun q.val.1 hqW.1.1) hqW.1.2
      rw [← hteq]
      exact (t.toOpenPartialHomeomorph.left_inv hqW.1.1).symm
    exact congrFun (hp.eq_of_comp_eq
      ((liftGeo g p hp q).continuous.comp continuous_subtypeVal) hg₂_cont hcomp ⟨0, h0_mem⟩ h0_eq)
      ⟨u, hu⟩
  have hs_cont : ContinuousOn s (W ×ˢ Ioo (-δ) δ) := by
    refine t.toOpenPartialHomeomorph.continuousOn_symm.comp
      ((hbase_cont.comp (((continuous_snd.comp continuous_subtypeVal).comp continuous_fst).prodMk
        continuous_snd)).continuousOn.prodMk continuousOn_const) fun x hx ↦ ?_
    rw [t.target_eq]; exact ⟨hprod (mk_mem_prod hx.1.2 (hIoo_Nt hx.2)), mem_univ _⟩
  exact hs_cont.congr hs_eq

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- Joint continuity of `liftGeo` on `Inc g p × ℝ` by a clopen argument on `ℝ`. -/
private theorem continuous_liftGeo (g : SmoothMetric B M) (p : C(Disk, M))
    (hp : IsCoveringMap p) :
    Continuous (fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2) := by
  rw [continuous_iff_continuousAt]
  intro ⟨q₀, t_target⟩
  let T : Set ℝ := {t | ContinuousAt (fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2) (q₀, t)}
  have hstep_cont : ∀ t₀ ∈ T, ContinuousAt (liftStep g p hp t₀) q₀ := fun t₀ ht₀ ↦ by
    have ht₀' : ContinuousAt (fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2) (q₀, t₀) := ht₀
    have h1 : ContinuousAt (fun q : Inc g p ↦ liftGeo g p hp q t₀) q₀ :=
      ContinuousAt.comp (g := fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2)
        (f := fun q : Inc g p ↦ (q, t₀)) ht₀' (continuousAt_id.prodMk continuousAt_const)
    have h2 : ContinuousAt (fun q : Inc g p ↦ geodesicFlow g t₀ q.val.2) q₀ :=
      ((geodesicFlow g).continuous continuous_const
        (continuous_snd.comp continuous_subtypeVal)).continuousAt
    exact Topology.IsInducing.subtypeVal.continuousAt_iff.mpr (h1.prodMk h2)
  have hT_zero : (0 : ℝ) ∈ T := by
    obtain ⟨W, δ, hW_open, hq₀W, hδ_pos, hcont⟩ := exists_local_continuous_liftGeo g p hp q₀
    exact hcont.continuousAt
      ((hW_open.prod isOpen_Ioo).mem_nhds ⟨hq₀W, neg_lt_zero.mpr hδ_pos, hδ_pos⟩)
  have hT_open : IsOpen T := by
    rw [isOpen_iff_mem_nhds]
    intro t₀ ht₀
    obtain ⟨W, δ, hW_open, hq₁W, hδ_pos, hcont⟩ :=
      exists_local_continuous_liftGeo g p hp (liftStep g p hp t₀ q₀)
    refine Filter.mem_of_superset (isOpen_Ioo.mem_nhds
      (show t₀ ∈ Ioo (t₀ - δ) (t₀ + δ) by constructor <;> linarith)) fun t ht ↦ ?_
    have hshift : ContinuousAt (fun x : Inc g p × ℝ ↦ (liftStep g p hp t₀ x.1, x.2 - t₀)) (q₀, t) :=
      (ContinuousAt.comp (g := liftStep g p hp t₀) (f := Prod.fst) (hstep_cont t₀ ht₀)
        continuousAt_fst).prodMk (continuousAt_snd.sub continuousAt_const)
    have hloc : ContinuousAt (fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2)
        (liftStep g p hp t₀ q₀, t - t₀) :=
      hcont.continuousAt ((hW_open.prod isOpen_Ioo).mem_nhds
        ⟨hq₁W, by constructor <;> linarith [ht.1, ht.2]⟩)
    exact (ContinuousAt.comp (g := fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2)
      (f := fun x : Inc g p × ℝ ↦ (liftStep g p hp t₀ x.1, x.2 - t₀)) hloc hshift).congr
      (Filter.Eventually.of_forall fun x ↦ by
        change liftGeo g p hp (liftStep g p hp t₀ x.1) (x.2 - t₀) = liftGeo g p hp x.1 x.2
        rw [← liftGeo_add, add_sub_cancel])
  have hT_closed : IsClosed T := by
    rw [← closure_subset_iff_isClosed]
    intro t_lim ht_lim
    obtain ⟨W, δ, hW_open, hq_limW, hδ_pos, hcont⟩ :=
      exists_local_continuous_liftGeo g p hp (liftStep g p hp t_lim q₀)
    have hcurve : Continuous (fun t : ℝ ↦ liftStep g p hp t q₀) :=
      ((liftGeo g p hp q₀).continuous.prodMk
        ((geodesicFlow g).continuous continuous_id continuous_const)).subtype_mk _
    have hnhds : {t : ℝ | liftStep g p hp t q₀ ∈ W ∧ t ∈ Ioo (t_lim - δ) (t_lim + δ)} ∈ 𝓝 t_lim :=
      ((hW_open.preimage hcurve).inter isOpen_Ioo).mem_nhds
        ⟨hq_limW, by constructor <;> linarith⟩
    obtain ⟨t₀, ⟨ht₀W, ht₀_Ioo⟩, ht₀T⟩ := mem_closure_iff_nhds.mp ht_lim _ hnhds
    have hshift : ContinuousAt (fun x : Inc g p × ℝ ↦ (liftStep g p hp t₀ x.1, x.2 - t₀))
        (q₀, t_lim) :=
      (ContinuousAt.comp (g := liftStep g p hp t₀) (f := Prod.fst) (hstep_cont t₀ ht₀T)
        continuousAt_fst).prodMk (continuousAt_snd.sub continuousAt_const)
    have hloc : ContinuousAt (fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2)
        (liftStep g p hp t₀ q₀, t_lim - t₀) :=
      hcont.continuousAt ((hW_open.prod isOpen_Ioo).mem_nhds
        ⟨ht₀W, by constructor <;> linarith [ht₀_Ioo.1, ht₀_Ioo.2]⟩)
    exact (ContinuousAt.comp (g := fun x : Inc g p × ℝ ↦ liftGeo g p hp x.1 x.2)
      (f := fun x : Inc g p × ℝ ↦ (liftStep g p hp t₀ x.1, x.2 - t₀)) hloc hshift).congr
      (Filter.Eventually.of_forall fun x ↦ by
        change liftGeo g p hp (liftStep g p hp t₀ x.1) (x.2 - t₀) = liftGeo g p hp x.1 x.2
        rw [← liftGeo_add, add_sub_cancel])
  have hTuniv : T = univ := IsClopen.eq_univ ⟨hT_closed, hT_open⟩ ⟨0, hT_zero⟩
  have : t_target ∈ T := by rw [hTuniv]; exact mem_univ _
  exact this

end LiftedFlow

section ShortCrossingSteps

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- The lifted short-crossing set `L_W ⊆ (Disk × UnitSphere g) × (Disk × UnitSphere g)`. -/
private def LWSet (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (W : Set Disk) (s : ℝ) : Set ((Disk × UnitSphere g) × (Disk × UnitSphere g)) :=
  {q | ∃ (hq1 : q.1 ∈ Inc g p) (hq2 : q.2 ∈ Inc g p),
    ∃ u ∈ Ioo 0 s ×ˢ Ioo 0 s,
      liftGeo g p hp ⟨q.1, hq1⟩ u.1 = liftGeo g p hp ⟨q.2, hq2⟩ u.2 ∧
      liftGeo g p hp ⟨q.1, hq1⟩ u.1 ∈ W ∧
      0 < sineVal g (geodesicFlow g u.1 q.1.2) (geodesicFlow g u.2 q.2.2)}

/-- Step 2 (measurability): `LWSet` is Borel via Lusin–Suslin and `GE-S4-bigon`. -/
private theorem measurableSet_LW (g : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (p : C(Disk, M)) (hp : IsCoveringMap p)
    {W : Set Disk} (hW : MeasurableSet W) {s : ℝ} (hs : ShortProp g s) :
    MeasurableSet (LWSet g p hp W s) := by
  let : SecondCountableTopology (UnitSphere g) := g.sphereSecondCountable
  have : PolishSpace (Inc g p) := polishSpace_Inc g p
  have : PolishSpace (Ioo (0 : ℝ) s) := isOpen_Ioo.polishSpace
  let X := (Inc g p × Inc g p) × (Ioo (0 : ℝ) s × Ioo (0 : ℝ) s)
  let Y := (Disk × UnitSphere g) × (Disk × UnitSphere g)
  let f₁ : X → Disk := fun x ↦ liftGeo g p hp x.1.1 x.2.1.val
  let f₂ : X → Disk := fun x ↦ liftGeo g p hp x.1.2 x.2.2.val
  have hf₁_cont : Continuous f₁ :=
    (continuous_liftGeo g p hp).comp ((continuous_fst.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)))
  have hf₂_cont : Continuous f₂ :=
    (continuous_liftGeo g p hp).comp ((continuous_snd.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)))
  have hfl₁ : Continuous (fun x : X ↦ geodesicFlow g x.2.1.val x.1.1.val.2) :=
    (geodesicFlow g).continuous (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))
      (continuous_snd.comp (continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)))
  have hfl₂ : Continuous (fun x : X ↦ geodesicFlow g x.2.2.val x.1.2.val.2) :=
    (geodesicFlow g).continuous (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))
      (continuous_snd.comp (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst)))
  have hsine_meas : Measurable (fun x : X ↦
      sineVal g (geodesicFlow g x.2.1.val x.1.1.val.2)
        (geodesicFlow g x.2.2.val x.1.2.val.2)) :=
    (measurable_sineVal g).comp (hfl₁.measurable.prodMk hfl₂.measurable)
  let G : Set X := {x | f₁ x = f₂ x ∧ f₁ x ∈ W ∧
    0 < sineVal g (geodesicFlow g x.2.1.val x.1.1.val.2)
      (geodesicFlow g x.2.2.val x.1.2.val.2)}
  have hG_meas : MeasurableSet G := by
    have hG_eq : G = ({x : X | f₁ x = f₂ x} ∩ f₁ ⁻¹' W) ∩
        (fun x : X ↦ sineVal g (geodesicFlow g x.2.1.val x.1.1.val.2)
          (geodesicFlow g x.2.2.val x.1.2.val.2)) ⁻¹' Ioi 0 := by
      ext x; simp [G, and_assoc]
    rw [hG_eq]
    exact ((isClosed_eq hf₁_cont hf₂_cont).measurableSet.inter
      (hW.preimage hf₁_cont.measurable)).inter (isOpen_Ioi.measurableSet.preimage hsine_meas)
  let proj : X → Y := fun x ↦ (x.1.1.val, x.1.2.val)
  have hproj_cont : Continuous proj :=
    (continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)).prodMk
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
  have hproj_inj : InjOn proj G := by
    intro x hx y hy hxy
    have hx1 : x.1.1 = y.1.1 := Subtype.ext (congrArg Prod.fst hxy)
    have hx2 : x.1.2 = y.1.2 := Subtype.ext (congrArg Prod.snd hxy)
    have hsub := (uniqueCrossing.{u, v, 0} g χ hg s x.1.1.val.2 x.1.2.val.2 hs).2.2.1
    have hux : (x.2.1.val, x.2.2.val) ∈ hitsSet g s x.1.1.val.2 x.1.2.val.2 := by
      refine ⟨⟨x.2.1.property, x.2.2.property⟩, ?_, hx.2.2⟩
      dsimp only
      rw [← p_liftGeo g p hp x.1.1, ← p_liftGeo g p hp x.1.2]
      exact congrArg p hx.1
    have huy : (y.2.1.val, y.2.2.val) ∈ hitsSet g s x.1.1.val.2 x.1.2.val.2 := by
      refine ⟨⟨y.2.1.property, y.2.2.property⟩, ?_, ?_⟩
      · dsimp only
        rw [hx1, hx2, ← p_liftGeo g p hp y.1.1, ← p_liftGeo g p hp y.1.2]
        exact congrArg p hy.1
      · rw [hx1, hx2]; exact hy.2.2
    have hu_eq : (x.2.1.val, x.2.2.val) = (y.2.1.val, y.2.2.val) := hsub hux huy
    exact Prod.ext (Prod.ext hx1 hx2)
      (Prod.ext (Subtype.ext (congrArg Prod.fst hu_eq)) (Subtype.ext (congrArg Prod.snd hu_eq)))
  have himg : proj '' G = LWSet g p hp W s := by
    ext q; constructor
    · rintro ⟨⟨⟨q₁, q₂⟩, ⟨u₁, u₂⟩⟩, hG, rfl⟩
      exact ⟨q₁.property, q₂.property, (u₁.val, u₂.val), ⟨u₁.property, u₂.property⟩, hG⟩
    · rintro ⟨hq1, hq2, ⟨u₁, u₂⟩, ⟨hu₁, hu₂⟩, hG⟩
      exact ⟨((⟨q.1, hq1⟩, ⟨q.2, hq2⟩), (⟨u₁, hu₁⟩, ⟨u₂, hu₂⟩)), hG, rfl⟩
  rw [← himg]
  exact hG_meas.image_of_continuousOn_injOn hproj_cont.continuousOn hproj_inj

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- A transverse crossing between two lifted geodesics forces their ranges to be distinct. -/
private theorem range_ne_of_transverse_crossing {g : SmoothMetric B M} {p : C(Disk, M)}
    {s : ℝ} (hs : ShortProp g s)
    (hinj0 : ∀ c : C(ℝ, Disk), (∃ z : UnitSphere g, ∀ t,
      p (c t) = baseProjection g (geodesicFlow g t z)) → ∀ t, c t = c 0 → t = 0)
    (hbd : ∀ K : Set Disk, IsCompact K → ∃ bound : ℝ, ∀ c : C(ℝ, Disk),
      (∃ z : UnitSphere g, ∀ t, p (c t) = baseProjection g (geodesicFlow g t z)) →
      c 0 ∈ K → ∀ t, c t ∈ K → |t| ≤ bound)
    {c₁ c₂ : C(ℝ, Disk)} {z₁ z₂ : UnitSphere g} {s₁ s₂ : ℝ}
    (hc₁ : ∀ t, p (c₁ t) = baseProjection g (geodesicFlow g t z₁))
    (hc₂ : ∀ t, p (c₂ t) = baseProjection g (geodesicFlow g t z₂))
    (hcross : c₁ s₁ = c₂ s₂)
    (hsine : 0 < sineVal g (geodesicFlow g s₁ z₁) (geodesicFlow g s₂ z₂)) :
    range c₁ ≠ range c₂ := by
  intro hrange; obtain ⟨hs_pos, r, hr_gt, hr_short⟩ := hs; have hr_pos : 0 < r := by linarith
  let v₁ := geodesicFlow g s₁ z₁; let v₂ := geodesicFlow g s₂ z₂
  let d₁ : C(ℝ, Disk) :=
    ⟨fun t ↦ c₁ (s₁ + t), c₁.continuous.comp (continuous_const.add continuous_id)⟩
  let d₂ : C(ℝ, Disk) :=
    ⟨fun t ↦ c₂ (s₂ + t), c₂.continuous.comp (continuous_const.add continuous_id)⟩
  have hd₁ : ∀ t, p (d₁ t) = baseProjection g (geodesicFlow g t v₁) := fun t ↦ by
    change p (c₁ (s₁ + t)) = _; rw [hc₁, add_comm, (geodesicFlow g).map_add]
  have hd₂ : ∀ t, p (d₂ t) = baseProjection g (geodesicFlow g t v₂) := fun t ↦ by
    change p (c₂ (s₂ + t)) = _; rw [hc₂, add_comm, (geodesicFlow g).map_add]
  have hd_range : range d₁ = range d₂ := by
    ext y; simp only [mem_range, d₁, d₂, ContinuousMap.coe_mk]
    constructor
    · rintro ⟨t, rfl⟩
      have : c₁ (s₁ + t) ∈ range c₂ := by rw [← hrange]; exact mem_range_self _
      obtain ⟨u, hu⟩ := this; exact ⟨u - s₂, by simpa using hu⟩
    · rintro ⟨t, rfl⟩
      have : c₂ (s₂ + t) ∈ range c₁ := by rw [hrange]; exact mem_range_self _
      obtain ⟨u, hu⟩ := this; exact ⟨u - s₁, by simpa using hu⟩
  let K : Set Disk := d₂ '' Icc 0 1
  have hK_comp : IsCompact K := isCompact_Icc.image d₂.continuous
  have hd₁0_K : d₁ 0 ∈ K := ⟨0, ⟨le_rfl, zero_le_one⟩, by simp [d₁, d₂, hcross]⟩
  obtain ⟨B₀, hB₀⟩ := hbd K hK_comp
  let u (n : ℕ) : ℝ := min (r / 2) (1 / ((n : ℝ) + 1))
  have hu_pos : ∀ n, 0 < u n := fun n ↦ lt_min (half_pos hr_pos) (by positivity)
  have hu_le1 : ∀ n, u n ≤ 1 := fun n ↦
    (min_le_right _ _).trans (div_le_one_of_le₀ (by linarith) (by positivity))
  have hu_lt_r : ∀ n, u n < r := fun n ↦ lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hu_tend : Tendsto u atTop (𝓝 0) := by
    have h1 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat
    exact squeeze_zero (fun n ↦ (hu_pos n).le) (fun n ↦ min_le_right _ _) h1
  have hex_t : ∀ n, ∃ t : ℝ, d₁ t = d₂ (u n) ∧ |t| ≤ B₀ := fun n ↦ by
    have hmem : d₂ (u n) ∈ range d₁ := by rw [hd_range]; exact mem_range_self _
    obtain ⟨t, ht⟩ := hmem
    have htK : d₁ t ∈ K := by rw [ht]; exact ⟨u n, ⟨(hu_pos n).le, hu_le1 n⟩, rfl⟩
    exact ⟨t, ht, hB₀ d₁ ⟨v₁, hd₁⟩ hd₁0_K t htK⟩
  choose t ht_eq ht_bd using hex_t
  obtain ⟨t_lim, _, φ, hφ_mono, hφ_tend⟩ :=
    isCompact_Icc.tendsto_subseq (fun n ↦ abs_le.mp (ht_bd n))
  have ht_lim_zero : t_lim = 0 := by
    have h1 : Tendsto (fun k ↦ d₁ (t (φ k))) atTop (𝓝 (d₁ t_lim)) :=
      d₁.continuous.continuousAt.tendsto.comp hφ_tend
    have h2 : Tendsto (fun k ↦ d₂ (u (φ k))) atTop (𝓝 (d₂ 0)) :=
      d₂.continuous.continuousAt.tendsto.comp (hu_tend.comp hφ_mono.tendsto_atTop)
    have heq : d₁ t_lim = d₂ 0 := tendsto_nhds_unique h1 (by simpa [ht_eq] using h2)
    have hd0 : d₁ 0 = d₂ 0 := by simp [d₁, d₂, hcross]
    exact injective_of_isLine hinj0 hd₁ (heq.trans hd0.symm)
  rw [ht_lim_zero] at hφ_tend
  have hsmall : ∀ᶠ k in atTop, |t (φ k)| < r := by
    have : Tendsto (fun k ↦ |t (φ k)|) atTop (𝓝 0) := by
      simpa using hφ_tend.abs
    exact (tendsto_order.mp this).2 r hr_pos
  obtain ⟨k, hk⟩ := hsmall.exists
  have htk_ne : t (φ k) ≠ 0 := by
    intro h0
    have hEq : d₂ (u (φ k)) = d₂ 0 := by
      rw [← ht_eq, h0]; simp [d₁, d₂, hcross]
    exact (hu_pos (φ k)).ne' (injective_of_isLine hinj0 hd₂ hEq)
  have hp_eq : baseProjection g (geodesicFlow g (t (φ k)) v₁) =
      baseProjection g (geodesicFlow g (u (φ k)) v₂) := by
    rw [← hd₁, ← hd₂, ht_eq]
  have hbase_eq : baseProjection g v₁ = baseProjection g v₂ := by
    have h1 := hd₁ 0; have h2 := hd₂ 0
    simp only [Flow.map_zero, id_eq] at h1 h2
    rw [← h1, ← h2]; simp [d₁, d₂, hcross]
  have hne := (pos_sineVal_iff hbase_eq).mp hsine
  rcases lt_or_gt_of_ne htk_ne with hneg | hpos
  · have hpos' : 0 < -t (φ k) := neg_pos.mpr hneg
    have hlt' : -t (φ k) < r := by rwa [abs_of_neg hneg] at hk
    have hp_rev : baseProjection g (geodesicFlow g (-t (φ k)) (reversal g v₁)) =
        baseProjection g (geodesicFlow g (u (φ k)) v₂) := by
      change g.base (g.flow (-t (φ k)) (g.reverse v₁)) = _
      rw [g.flow_reverse, g.base_reverse, neg_neg]; exact hp_eq
    have hrev_eq := (hr_short (reversal g v₁) v₂
      (by change g.base (g.reverse v₁) = _; rw [g.base_reverse]; exact hbase_eq)
      (-t (φ k)) ⟨hpos', hlt'⟩ (u (φ k)) ⟨hu_pos _, hu_lt_r _⟩ hp_rev).1
    have hv1 : v₁ = reversal g v₂ := by
      have := congrArg (reversal g) hrev_eq
      simpa [reversal, g.reverse_involutive v₁] using this
    exact hne.2 hv1
  · have hlt' : t (φ k) < r := by rwa [abs_of_pos hpos] at hk
    have hv_eq := (hr_short v₁ v₂ hbase_eq (t (φ k)) ⟨hpos, hlt'⟩
      (u (φ k)) ⟨hu_pos _, hu_lt_r _⟩ hp_eq).1
    exact hne.1 hv_eq

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Unique-lifting shift identity for `liftGeo` along a lifted geodesic `c`. -/
private theorem liftGeo_eq_shift {g : SmoothMetric B M} {p : C(Disk, M)} (hp : IsCoveringMap p)
    {c : C(ℝ, Disk)} {z : UnitSphere g}
    (hc : ∀ t, p (c t) = baseProjection g (geodesicFlow g t z)) (t₀ u : ℝ) :
    liftGeo g p hp ⟨(c t₀, geodesicFlow g t₀ z), hc t₀⟩ u = c (t₀ + u) := by
  have heq : (fun r ↦ liftGeo g p hp ⟨(c t₀, geodesicFlow g t₀ z), hc t₀⟩ r) =
      (fun r ↦ c (t₀ + r)) :=
    hp.eq_of_comp_eq (liftGeo g p hp _).continuous
      (c.continuous.comp (continuous_const.add continuous_id))
      (funext fun r ↦ by
        simp only [Function.comp_apply, p_liftGeo, hc, add_comm t₀ r, (geodesicFlow g).map_add])
      0 (by simp [liftGeo_zero])
  exact congrFun heq u

/-- Step 2 (fibre evaluation): for `(c₁, c₂)` in `good ×ˢ good`, compute the `(ℝ × ℝ)`-fibre
measure of `L_W`. -/
private theorem fibre_measure_eq_of_good
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M)
    (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))))
    (action : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      FundamentalGroup M o →* (EndPairs ≃ₜ EndPairs))
    {W : Set Disk} {s : ℝ} (hs : ShortProp g s)
    (hinj0 : ∀ c : C(ℝ, Disk), (∃ z : UnitSphere g, ∀ t,
      p (c t) = baseProjection g (geodesicFlow g t z)) → ∀ t, c t = c 0 → t = 0)
    (hbd : ∀ K : Set Disk, IsCompact K → ∃ bound : ℝ, ∀ c : C(ℝ, Disk),
      (∃ z : UnitSphere g, ∀ t, p (c t) = baseProjection g (geodesicFlow g t z)) →
      c 0 ∈ K → ∀ t, c t ∈ K → |t| ≤ bound)
    (initial : C(ℝ, Disk) → UnitSphere g) (ends : C(ℝ, Disk) → EndPairs)
    {c₁ c₂ : C(ℝ, Disk)}
    (hc₁ : ∀ t, p (c₁ t) = baseProjection g (geodesicFlow g t (initial c₁)))
    (hc₂ : ∀ t, p (c₂ t) = baseProjection g (geodesicFlow g t (initial c₂)))
    (he₁ : ∃ a b : ℂ, Tendsto (fun t ↦ (c₁ t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₁ t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c₁).val)
    (he₂ : ∃ a b : ℂ, Tendsto (fun t ↦ (c₂ t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₂ t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c₂).val) :
    let Ψ (q : C(ℝ, Disk) × ℝ) : Disk × UnitSphere g :=
      (q.1 q.2, geodesicFlow g q.2 (initial q.1))
    let isCross : Prop :=
      (ends c₁, ends c₂) ∈ (currentIntersection action).1 ∧
      ∃ s₁ s₂ : ℝ, c₁ s₁ = c₂ s₂ ∧ c₁ s₁ ∈ W
    (volume.prod volume) {t : ℝ × ℝ | (Ψ (c₁, t.1), Ψ (c₂, t.2)) ∈ LWSet g p hp W s} =
      if isCross then ENNReal.ofReal (s ^ 2) else 0 := by
  let := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro Ψ isCross
  have hisLift : ∀ (c : C(ℝ, Disk)) (z : UnitSphere g),
      (∀ t, p (c t) = baseProjection g (geodesicFlow g t z)) →
      ∀ t, UniversalCover.proj (e.symm (c t)) = baseProjection g (geodesicFlow g t z) :=
    fun c z hc t ↦ by rw [← hpe (e.symm (c t)), Homeomorph.apply_symm_apply, hc]
  have hmem_iff : ∀ t : ℝ × ℝ, (Ψ (c₁, t.1), Ψ (c₂, t.2)) ∈ LWSet g p hp W s ↔
      ∃ u₁ ∈ Ioo 0 s, ∃ u₂ ∈ Ioo 0 s, c₁ (t.1 + u₁) = c₂ (t.2 + u₂) ∧ c₁ (t.1 + u₁) ∈ W ∧
        0 < sineVal g (geodesicFlow g (t.1 + u₁) (initial c₁))
          (geodesicFlow g (t.2 + u₂) (initial c₂)) := fun t ↦ by
    constructor
    · rintro ⟨_, _, ⟨u₁, u₂⟩, ⟨hu₁, hu₂⟩, heq, hWmem, hsine⟩
      rw [liftGeo_eq_shift hp hc₁, liftGeo_eq_shift hp hc₂] at heq
      rw [liftGeo_eq_shift hp hc₁] at hWmem
      rw [← (geodesicFlow g).map_add, ← (geodesicFlow g).map_add, add_comm u₁, add_comm u₂] at hsine
      exact ⟨u₁, hu₁, u₂, hu₂, heq, hWmem, hsine⟩
    · rintro ⟨u₁, hu₁, u₂, hu₂, heq, hWmem, hsine⟩
      refine ⟨hc₁ t.1, hc₂ t.2, (u₁, u₂), ⟨hu₁, hu₂⟩, ?_, ?_, ?_⟩
      · rw [liftGeo_eq_shift hp hc₁, liftGeo_eq_shift hp hc₂]; exact heq
      · rw [liftGeo_eq_shift hp hc₁]; exact hWmem
      · rw [← (geodesicFlow g).map_add, ← (geodesicFlow g).map_add, add_comm u₁, add_comm u₂]
        exact hsine
  by_cases hC : isCross
  · rw [ite_eq_left hC]
    obtain ⟨hlink, s₁, s₂, hcross, hWmem⟩ := hC
    have hrange_ne : range c₁ ≠ range c₂ := fun hreq ↦
      not_linked_self action (ends c₁) (ends_eq_of_range_eq he₁ he₂ hreq ▸ hlink)
    have hcrit := linkedCrossingCriterion o g h hg e hdist action c₁ c₂
      (initial c₁) (initial c₂) (hisLift c₁ _ hc₁) (hisLift c₂ _ hc₂) hrange_ne
      (ends c₁) (ends c₂) he₁ he₂
    have hsine_pos : 0 < sineVal g (geodesicFlow g s₁ (initial c₁))
        (geodesicFlow g s₂ (initial c₂)) := by
      have hne := hcrit.2.2 s₁ s₂ hcross
      exact (pos_sineVal_iff (by rw [← hc₁, ← hc₂, hcross])).mpr hne
    have hset : {t : ℝ × ℝ | (Ψ (c₁, t.1), Ψ (c₂, t.2)) ∈ LWSet g p hp W s} =
        Ioo (s₁ - s) s₁ ×ˢ Ioo (s₂ - s) s₂ := by
      ext ⟨t₁, t₂⟩; simp only [mem_ofPred_eq, hmem_iff, mem_prod, mem_Ioo]
      constructor
      · rintro ⟨u₁, hu₁, u₂, hu₂, heq, _, _⟩
        have hpair : (t₁ + u₁, t₂ + u₂) = (s₁, s₂) := hcrit.2.1 heq hcross
        have h1 : t₁ + u₁ = s₁ := congrArg Prod.fst hpair
        have h2 : t₂ + u₂ = s₂ := congrArg Prod.snd hpair
        exact ⟨⟨by linarith [hu₁.2], by linarith [hu₁.1]⟩,
          ⟨by linarith [hu₂.2], by linarith [hu₂.1]⟩⟩
      · rintro ⟨⟨ht₁l, ht₁u⟩, ⟨ht₂l, ht₂u⟩⟩
        refine ⟨s₁ - t₁, ⟨by linarith, by linarith⟩, s₂ - t₂, ⟨by linarith, by linarith⟩, ?_⟩
        simpa [add_sub_cancel] using ⟨hcross, hWmem, hsine_pos⟩
    rw [hset, Measure.prod_prod, Real.volume_Ioo, Real.volume_Ioo]
    simp only [sub_sub_cancel, ← ENNReal.ofReal_mul hs.1.le, sq]
  · rw [ite_eq_right hC]
    have hempty : {t : ℝ × ℝ | (Ψ (c₁, t.1), Ψ (c₂, t.2)) ∈ LWSet g p hp W s} = ∅ := by
      ext ⟨t₁, t₂⟩; simp only [mem_ofPred_eq, hmem_iff, mem_empty_iff_false, iff_false]
      rintro ⟨u₁, _, u₂, _, heq, hWmem, hsine⟩
      have hrange_ne := range_ne_of_transverse_crossing hs hinj0 hbd hc₁ hc₂ heq hsine
      have hcrit := linkedCrossingCriterion o g h hg e hdist action c₁ c₂
        (initial c₁) (initial c₂) (hisLift c₁ _ hc₁) (hisLift c₂ _ hc₂) hrange_ne
        (ends c₁) (ends c₂) he₁ he₂
      have hlink : (ends c₁, ends c₂) ∈ (currentIntersection action).1 :=
        hcrit.1.mp ⟨t₁ + u₁, t₂ + u₂, heq⟩
      exact hC ⟨hlink, t₁ + u₁, t₂ + u₂, heq, hWmem⟩
    rw [hempty, measure_empty]

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
/-- Any measure `lift` satisfying `(endpointCurrent g p hp).1 ν lift` is `SigmaFinite`. -/
private theorem sigmaFinite_of_lifted {g : SmoothMetric B M} {ν : FiniteMeasure (UnitSphere g)}
    {p : C(Disk, M)} {hp : IsCoveringMap p} {V : ℕ → Set Disk}
    (hV : ∀ k, IsOpen (V k) ∧ InjOn p (V k)) (hV_cov : (⋃ k, V k) = univ)
    {lift : Measure (Disk × UnitSphere g)} (hlifted : (endpointCurrent g p hp).1 ν lift) :
    SigmaFinite lift := by
  refine ⟨⟨⟨fun k ↦ V k ×ˢ univ, fun _ ↦ mem_univ _, fun k ↦ ?_, ?_⟩⟩⟩
  · have hsheet := hlifted.2 (V k) (hV k).1 (hV k).2
    have h1 : lift (V k ×ˢ univ) = ((lift.restrict (V k ×ˢ univ)).map Prod.snd) univ := by
      rw [Measure.map_apply measurable_snd MeasurableSet.univ, preimage_univ,
        Measure.restrict_apply MeasurableSet.univ, univ_inter]
    rw [h1, hsheet, Measure.restrict_apply MeasurableSet.univ, univ_inter]
    exact (measure_mono (subset_univ _)).trans_lt (measure_lt_top _ _)
  · rw [← iUnion_prod_const, hV_cov, univ_prod_univ]

/-- Tonelli coordinate swap for `((τ × volume).map Ψ).prod ((τ × volume).map Ψ)`. -/
private theorem tonelli_prod_swap {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {τ : Measure α} [SigmaFinite τ] {Ψ : α × ℝ → β} (hΨ : Measurable Ψ)
    {L : Set (β × β)} (hL : MeasurableSet L) :
    (((τ.prod (volume : Measure ℝ)).map Ψ).prod ((τ.prod (volume : Measure ℝ)).map Ψ)) L =
      ∫⁻ q : α × α, ((volume : Measure ℝ).prod volume)
        {t : ℝ × ℝ | (Ψ (q.1, t.1), Ψ (q.2, t.2)) ∈ L} ∂(τ.prod τ) := by
  let Sset := Prod.map Ψ Ψ ⁻¹' L
  have hSset : MeasurableSet Sset := (hΨ.prodMap hΨ) hL
  let f : (α × ℝ) × (α × ℝ) → ℝ≥0∞ := Sset.indicator 1
  have hf_meas : Measurable f := measurable_const.indicator hSset
  rw [Measure.map_prod_map (τ.prod volume) (τ.prod volume) hΨ hΨ,
    Measure.map_apply (hΨ.prodMap hΨ) hL, ← lintegral_indicator_one hSset,
    lintegral_prod f hf_meas.aemeasurable,
    lintegral_prod _ (hf_meas.lintegral_prod_right').aemeasurable]
  have hswap : ∀ c₁ : α,
      (∫⁻ t₁, ∫⁻ y, f ((c₁, t₁), y) ∂(τ.prod volume) ∂volume) =
      ∫⁻ c₂, ∫⁻ t₁, ∫⁻ t₂, f ((c₁, t₁), (c₂, t₂)) ∂volume ∂volume ∂τ := fun c₁ ↦ by
    have h1 : ∀ t₁ : ℝ, ∫⁻ y, f ((c₁, t₁), y) ∂(τ.prod volume) =
        ∫⁻ c₂, ∫⁻ t₂, f ((c₁, t₁), (c₂, t₂)) ∂volume ∂τ := fun t₁ ↦
      lintegral_prod _ (hf_meas.comp (measurable_const.prodMk measurable_id)).aemeasurable
    simp_rw [h1]
    have hg_meas : Measurable (fun p : ℝ × α ↦ ∫⁻ t₂, f ((c₁, p.1), (p.2, t₂)) ∂volume) :=
      (hf_meas.comp ((measurable_const.prodMk (measurable_fst.comp measurable_fst)).prodMk
        ((measurable_snd.comp measurable_fst).prodMk measurable_snd))).lintegral_prod_right'
    exact lintegral_lintegral_swap hg_meas.aemeasurable
  simp_rw [hswap]
  have hstep : Measurable (fun x : (α × α) × ℝ ↦
      ∫⁻ t₂, f ((x.1.1, x.2), (x.1.2, t₂)) ∂volume) :=
    (hf_meas.comp (((measurable_fst.comp (measurable_fst.comp measurable_fst)).prodMk
      (measurable_snd.comp measurable_fst)).prodMk
      ((measurable_snd.comp (measurable_fst.comp measurable_fst)).prodMk
        measurable_snd))).lintegral_prod_right'
  rw [← lintegral_prod (fun q : α × α ↦
      ∫⁻ t₁, ∫⁻ t₂, f ((q.1, t₁), (q.2, t₂)) ∂volume ∂volume)
    hstep.lintegral_prod_right'.aemeasurable]
  congr 1; ext ⟨c₁, c₂⟩
  have hfib_meas : Measurable (fun t : ℝ × ℝ ↦ f ((c₁, t.1), (c₂, t.2))) :=
    hf_meas.comp ((measurable_const.prodMk measurable_fst).prodMk
      (measurable_const.prodMk measurable_snd))
  rw [← lintegral_prod _ hfib_meas.aemeasurable]
  have hset_meas : MeasurableSet {t : ℝ × ℝ | (Ψ (c₁, t.1), Ψ (c₂, t.2)) ∈ L} :=
    hSset.preimage ((measurable_const.prodMk measurable_fst).prodMk
      (measurable_const.prodMk measurable_snd))
  rw [← lintegral_indicator_one hset_meas]; congr 1

/-- Actual-crossing set matching `GE-S4-actual` (`actualCrossingIntersection`). -/
private abbrev CrossingsSet {Γ : Type*} [Group Γ] (g : SmoothMetric B M) (p : C(Disk, M))
    (action : Γ →* (EndPairs ≃ₜ EndPairs)) (ends : C(ℝ, Disk) → EndPairs) (W : Set Disk) :
    Set (C(ℝ, Disk) × C(ℝ, Disk)) :=
  {q | (∃ v : UnitSphere g, ∀ t, p (q.1 t) = baseProjection g (geodesicFlow g t v)) ∧
    (∃ v : UnitSphere g, ∀ t, p (q.2 t) = baseProjection g (geodesicFlow g t v)) ∧
    (∃ a b : ℂ, Tendsto (fun t ↦ (q.1 t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (q.1 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends q.1).val) ∧
    (∃ a b : ℂ, Tendsto (fun t ↦ (q.2 t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (q.2 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends q.2).val) ∧
    (ends q.1, ends q.2) ∈ (currentIntersection action).1 ∧
    ∃ s₁ s₂ : ℝ, q.1 s₁ = q.2 s₂ ∧ q.1 s₁ ∈ W}

/-- Step 2 (Tonelli): evaluate `(lift.prod lift) (LWSet g p hp W s)`. -/
private theorem lift_prod_lift_LW
    (g h : SmoothMetric B M) (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g) (o : M)
    (ν : FiniteMeasure (UnitSphere g))
    (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))))
    (action : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      FundamentalGroup M o →* (EndPairs ≃ₜ EndPairs))
    {V : ℕ → Set Disk} (hV : ∀ k, IsOpen (V k) ∧ InjOn p (V k)) (hV_cov : (⋃ k, V k) = univ)
    {W : Set Disk} (hW : MeasurableSet W) {s : ℝ} (hs : ShortProp g s)
    (hinj0 : ∀ c : C(ℝ, Disk), (∃ z : UnitSphere g, ∀ t,
      p (c t) = baseProjection g (geodesicFlow g t z)) → ∀ t, c t = c 0 → t = 0)
    (hbd : ∀ K : Set Disk, IsCompact K → ∃ bound : ℝ, ∀ c : C(ℝ, Disk),
      (∃ z : UnitSphere g, ∀ t, p (c t) = baseProjection g (geodesicFlow g t z)) →
      c 0 ∈ K → ∀ t, c t ∈ K → |t| ≤ bound)
    {τ : @Measure C(ℝ, Disk) (borel C(ℝ, Disk))}
    (hτ_sf : @SigmaFinite C(ℝ, Disk) (borel C(ℝ, Disk)) τ)
    (initial : C(ℝ, Disk) → UnitSphere g)
    (hinit_meas : @Measurable C(ℝ, Disk) (UnitSphere g) (borel C(ℝ, Disk)) _ initial)
    (hτ_good : ∀ᵐ c ∂τ, ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t (initial c)))
    (ends : C(ℝ, Disk) → EndPairs)
    (hτ_ends : ∀ᵐ c ∂τ, ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val)
    (hlifted : (endpointCurrent g p hp).1 ν
      (@Measure.map (C(ℝ, Disk) × ℝ) (Disk × UnitSphere g)
        (@Prod.instMeasurableSpace C(ℝ, Disk) ℝ (borel C(ℝ, Disk)) _) _
        (fun z ↦ (z.1 z.2, geodesicFlow g z.2 (initial z.1)))
        (@Measure.prod C(ℝ, Disk) ℝ (borel C(ℝ, Disk)) _ τ volume)))
    (hcross_meas : @MeasurableSet (C(ℝ, Disk) × C(ℝ, Disk))
      (@Prod.instMeasurableSpace C(ℝ, Disk) C(ℝ, Disk) (borel C(ℝ, Disk)) (borel C(ℝ, Disk)))
      (CrossingsSet g p action ends W)) :
    letI : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
    let lift := (τ.prod (volume : Measure ℝ)).map
      (fun z : C(ℝ, Disk) × ℝ ↦ (z.1 z.2, geodesicFlow g z.2 (initial z.1)))
    (lift.prod lift) (LWSet g p hp W s) =
      ENNReal.ofReal (s ^ 2) * (τ.prod τ) (CrossingsSet g p action ends W) := by
  let : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  have : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  let : SecondCountableTopology (UnitSphere g) := g.sphereSecondCountable
  dsimp only
  let Ψ : C(ℝ, Disk) × ℝ → Disk × UnitSphere g :=
    fun z ↦ (z.1 z.2, geodesicFlow g z.2 (initial z.1))
  let lift := (τ.prod (volume : Measure ℝ)).map Ψ
  have hΨ_meas : Measurable Ψ := by
    have heval_cont : Continuous (fun z : C(ℝ, Disk) × ℝ ↦ z.1 z.2) :=
      ContinuousMap.continuous_uncurry_of_continuous (ContinuousMap.id C(ℝ, Disk))
    have hflow_cont : Continuous (fun x : ℝ × UnitSphere g ↦ geodesicFlow g x.1 x.2) :=
      (geodesicFlow g).continuous continuous_fst continuous_snd
    exact heval_cont.measurable.prodMk
      (hflow_cont.measurable.comp (measurable_snd.prodMk (hinit_meas.comp measurable_fst)))
  have hlift_sf : SigmaFinite lift := sigmaFinite_of_lifted hV hV_cov hlifted
  have hLW_meas : MeasurableSet (LWSet g p hp W s) := measurableSet_LW g χ hg p hp hW hs
  have htonelli : (lift.prod lift) (LWSet g p hp W s) =
      ∫⁻ q : C(ℝ, Disk) × C(ℝ, Disk), ((volume : Measure ℝ).prod volume)
        {t : ℝ × ℝ | (Ψ (q.1, t.1), Ψ (q.2, t.2)) ∈ LWSet g p hp W s} ∂(τ.prod τ) :=
    tonelli_prod_swap hΨ_meas hLW_meas
  have hae : ∀ᵐ q ∂(τ.prod τ), ((volume : Measure ℝ).prod volume)
      {t : ℝ × ℝ | (Ψ (q.1, t.1), Ψ (q.2, t.2)) ∈ LWSet g p hp W s} =
      (CrossingsSet g p action ends W).indicator (fun _ ↦ ENNReal.ofReal (s ^ 2)) q := by
    have hgood_ae := hτ_good.and hτ_ends
    filter_upwards [(Measure.quasiMeasurePreserving_fst.ae hgood_ae).and
      (Measure.quasiMeasurePreserving_snd.ae hgood_ae)] with ⟨c₁, c₂⟩ ⟨⟨hc₁, he₁⟩, ⟨hc₂, he₂⟩⟩
    have hfib := fibre_measure_eq_of_good g h hg o e p hp hpe hdist action (W := W) hs hinj0 hbd
      initial ends hc₁ hc₂ he₁ he₂
    change (volume.prod volume) {t : ℝ × ℝ | (Ψ (c₁, t.1), Ψ (c₂, t.2)) ∈ LWSet g p hp W s} = _
    rw [hfib, Set.indicator_apply]
    by_cases hC : (ends c₁, ends c₂) ∈ (currentIntersection action).1 ∧
        ∃ s₁ s₂ : ℝ, c₁ s₁ = c₂ s₂ ∧ c₁ s₁ ∈ W
    · rw [ite_eq_left hC, ite_eq_left ⟨⟨initial c₁, hc₁⟩, ⟨initial c₂, hc₂⟩, he₁, he₂, hC⟩]
    · rw [ite_eq_right hC, ite_eq_right (fun hmem ↦ hC ⟨hmem.2.2.2.2.1, hmem.2.2.2.2.2⟩)]
  change (lift.prod lift) (LWSet g p hp W s) =
    ENNReal.ofReal (s ^ 2) * (τ.prod τ) (CrossingsSet g p action ends W)
  rw [htonelli, lintegral_congr_ae hae, lintegral_indicator hcross_meas, lintegral_const,
    Measure.restrict_apply MeasurableSet.univ, univ_inter]

/-- Step 3a: Projection maps `LWSet` bijectively onto `{q | (hitsSet g s q.1 q.2).Nonempty}`. -/
private theorem proj_bijOn_LW (g : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (p : C(Disk, M)) (hp : IsCoveringMap p)
    {W : Set Disk} (hW_sec : ∀ x : M, ∃! z : Disk, z ∈ W ∧ p z = x)
    {s : ℝ} (hs : ShortProp g s) :
    Set.BijOn (fun q : (Disk × UnitSphere g) × (Disk × UnitSphere g) ↦ (q.1.2, q.2.2))
      (LWSet g p hp W s) {q : UnitSphere g × UnitSphere g | (hitsSet g s q.1 q.2).Nonempty} := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨⟨y₁, z₁⟩, ⟨y₂, z₂⟩⟩ ⟨hq1, hq2, u, hu, heq, _, hsine⟩
    exact ⟨u, hu,
      by rw [← p_liftGeo g p hp ⟨(y₁, z₁), hq1⟩, ← p_liftGeo g p hp ⟨(y₂, z₂), hq2⟩, heq], hsine⟩
  · rintro ⟨⟨y₁, z₁⟩, ⟨y₂, z₂⟩⟩ ⟨hq1, hq2, u, hu, heq, hWmem, hsine⟩
      ⟨⟨y₁', z₁'⟩, ⟨y₂', z₂'⟩⟩ ⟨hq1', hq2', u', hu', heq', hWmem', hsine'⟩ hproj
    have hz1 : z₁ = z₁' := congrArg Prod.fst hproj
    have hz2 : z₂ = z₂' := congrArg Prod.snd hproj
    subst hz1; subst hz2
    have hsub := (uniqueCrossing.{u, v, 0} g χ hg s z₁ z₂ hs).2.2.1
    have hu_hit : u ∈ hitsSet g s z₁ z₂ :=
      ⟨hu,
        by rw [← p_liftGeo g p hp ⟨(y₁, z₁), hq1⟩, ← p_liftGeo g p hp ⟨(y₂, z₂), hq2⟩, heq], hsine⟩
    have hu'_hit : u' ∈ hitsSet g s z₁ z₂ :=
      ⟨hu',
        by rw [← p_liftGeo g p hp ⟨(y₁', z₁), hq1'⟩, ← p_liftGeo g p hp ⟨(y₂', z₂), hq2'⟩, heq'],
        hsine'⟩
    have hu_eq : u = u' := hsub hu_hit hu'_hit
    subst hu_eq
    have hpt1 : liftGeo g p hp ⟨(y₁, z₁), hq1⟩ u.1 = liftGeo g p hp ⟨(y₁', z₁), hq1'⟩ u.1 :=
      (hW_sec (baseProjection g (geodesicFlow g u.1 z₁))).unique
        ⟨hWmem, p_liftGeo g p hp ⟨(y₁, z₁), hq1⟩ u.1⟩
        ⟨hWmem', p_liftGeo g p hp ⟨(y₁', z₁), hq1'⟩ u.1⟩
    have hpt2 : liftGeo g p hp ⟨(y₂, z₂), hq2⟩ u.2 = liftGeo g p hp ⟨(y₂', z₂), hq2'⟩ u.2 := by
      rw [← heq, ← heq']; exact hpt1
    have hc1 : (liftGeo g p hp ⟨(y₁, z₁), hq1⟩ : ℝ → Disk) = liftGeo g p hp ⟨(y₁', z₁), hq1'⟩ :=
      hp.eq_of_comp_eq (liftGeo g p hp _).continuous (liftGeo g p hp _).continuous
        (funext fun t ↦ by simp only [Function.comp_apply, p_liftGeo]) u.1 hpt1
    have hc2 : (liftGeo g p hp ⟨(y₂, z₂), hq2⟩ : ℝ → Disk) = liftGeo g p hp ⟨(y₂', z₂), hq2'⟩ :=
      hp.eq_of_comp_eq (liftGeo g p hp _).continuous (liftGeo g p hp _).continuous
        (funext fun t ↦ by simp only [Function.comp_apply, p_liftGeo]) u.2 hpt2
    have hy1 : y₁ = y₁' := by
      simpa [liftGeo_zero] using congrFun hc1 0
    have hy2 : y₂ = y₂' := by
      simpa [liftGeo_zero] using congrFun hc2 0
    simp [hy1, hy2]
  · rintro ⟨z₁, z₂⟩ ⟨u, hu, hbase, hsine⟩
    obtain ⟨w, ⟨hwW, hpw⟩, _⟩ := hW_sec (baseProjection g (geodesicFlow g u.1 z₁))
    let q₁_mid : Inc g p := ⟨(w, geodesicFlow g u.1 z₁), hpw⟩
    let q₂_mid : Inc g p := ⟨(w, geodesicFlow g u.2 z₂), hpw.trans hbase⟩
    let y₁ := liftGeo g p hp q₁_mid (-u.1)
    let y₂ := liftGeo g p hp q₂_mid (-u.2)
    have hq1 : (y₁, z₁) ∈ Inc g p := by
      change p (liftGeo g p hp q₁_mid (-u.1)) = baseProjection g z₁
      rw [p_liftGeo, ← (geodesicFlow g).map_add]; simp
    have hq2 : (y₂, z₂) ∈ Inc g p := by
      change p (liftGeo g p hp q₂_mid (-u.2)) = baseProjection g z₂
      rw [p_liftGeo, ← (geodesicFlow g).map_add]; simp
    have hγ1 : liftGeo g p hp ⟨(y₁, z₁), hq1⟩ u.1 = w := by
      have heq : (fun t ↦ liftGeo g p hp ⟨(y₁, z₁), hq1⟩ t) =
          (fun t ↦ liftGeo g p hp q₁_mid (t - u.1)) :=
        hp.eq_of_comp_eq (liftGeo g p hp _).continuous
          ((liftGeo g p hp q₁_mid).continuous.comp (continuous_id.sub continuous_const))
          (funext fun t ↦ by
            simp only [Function.comp_apply, p_liftGeo, q₁_mid, ← (geodesicFlow g).map_add]
            ring_nf)
          0 (by simp [liftGeo_zero, y₁])
      simpa [liftGeo_zero] using congrFun heq u.1
    have hγ2 : liftGeo g p hp ⟨(y₂, z₂), hq2⟩ u.2 = w := by
      have heq : (fun t ↦ liftGeo g p hp ⟨(y₂, z₂), hq2⟩ t) =
          (fun t ↦ liftGeo g p hp q₂_mid (t - u.2)) :=
        hp.eq_of_comp_eq (liftGeo g p hp _).continuous
          ((liftGeo g p hp q₂_mid).continuous.comp (continuous_id.sub continuous_const))
          (funext fun t ↦ by
            simp only [Function.comp_apply, p_liftGeo, q₂_mid, ← (geodesicFlow g).map_add]
            ring_nf)
          0 (by simp [liftGeo_zero, y₂])
      simpa [liftGeo_zero] using congrFun heq u.2
    exact ⟨((y₁, z₁), (y₂, z₂)), ⟨hq1, hq2, u, hu, hγ1.trans hγ2.symm, hγ1.symm ▸ hwW, hsine⟩, rfl⟩

/-- Disjointify a countable measurable cover `(V k)` of `α` into pairwise disjoint pieces. -/
private theorem disjointify_cover {α : Type*} [MeasurableSpace α] {V : ℕ → Set α}
    (hV_meas : ∀ k, MeasurableSet (V k)) (hV_cov : (⋃ k, V k) = univ) :
    let Bk (k : ℕ) : Set α := V k \ ⋃ j < k, V j
    (∀ k, MeasurableSet (Bk k)) ∧ (Pairwise fun i j ↦ Disjoint (Bk i) (Bk j)) ∧
      (⋃ k, Bk k) = univ := by
  intro Bk
  refine ⟨fun k ↦ (hV_meas k).diff <| MeasurableSet.iUnion fun j ↦
      MeasurableSet.iUnion fun _ ↦ hV_meas j, fun i j hij ↦ ?_, eq_univ_of_forall fun y ↦ ?_⟩
  · dsimp only; rw [disjoint_left]; intro x hi hj
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · exact hj.2 (mem_iUnion₂.mpr ⟨i, hlt, hi.1⟩)
    · exact hi.2 (mem_iUnion₂.mpr ⟨j, hgt, hj.1⟩)
  · have hex : ∃ k, y ∈ V k := mem_iUnion.mp (by rw [hV_cov]; exact mem_univ y)
    let k := Nat.find hex
    exact mem_iUnion.mpr ⟨k, Nat.find_spec hex, by
      simp only [mem_iUnion, not_exists]
      exact fun j hjk hj ↦ Nat.find_min hex hjk hj⟩

/-- Step 3b: Transfer `(lift.prod lift) (LWSet ...)` to `(ν.prod ν) H` via countable open sheets. -/
private theorem lift_prod_lift_eq_crossing
    (g : SmoothMetric B M) (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (ν : FiniteMeasure (UnitSphere g)) (p : C(Disk, M)) (hp : IsCoveringMap p)
    {V : ℕ → Set Disk} (hV : ∀ k, IsOpen (V k) ∧ InjOn p (V k)) (hV_cov : (⋃ k, V k) = univ)
    {W : Set Disk} (hW : MeasurableSet W)
    (hW_sec : ∀ x : M, ∃! z : Disk, z ∈ W ∧ p z = x)
    {s : ℝ} (hs : ShortProp g s)
    {lift : Measure (Disk × UnitSphere g)} (hlifted : (endpointCurrent g p hp).1 ν lift) :
    (lift.prod lift) (LWSet g p hp W s) =
      ((ν : Measure (UnitSphere g)).prod (ν : Measure (UnitSphere g)))
        {q : UnitSphere g × UnitSphere g | (hitsSet g s q.1 q.2).Nonempty} := by
  let : SecondCountableTopology (UnitSphere g) := g.sphereSecondCountable
  have : PolishSpace Disk := Metric.isOpen_ball.polishSpace
  have : PolishSpace (UnitSphere g) := polishSpace_UnitSphere g
  let πS : (Disk × UnitSphere g) × (Disk × UnitSphere g) → UnitSphere g × UnitSphere g :=
    fun q ↦ (q.1.2, q.2.2)
  have hπS_cont : Continuous πS :=
    (continuous_snd.comp continuous_fst).prodMk (continuous_snd.comp continuous_snd)
  have hlift_sf : SigmaFinite lift := sigmaFinite_of_lifted hV hV_cov hlifted
  have hbij := proj_bijOn_LW g χ hg p hp hW_sec hs
  have hLW_meas : MeasurableSet (LWSet g p hp W s) := measurableSet_LW g χ hg p hp hW hs
  let Bk (k : ℕ) : Set Disk := V k \ ⋃ j < k, V j
  obtain ⟨hBk_meas, hBk_disj, hBk_cov⟩ :=
    disjointify_cover (fun k ↦ (hV k).1.measurableSet) hV_cov
  let A (jk : ℕ × ℕ) : Set ((Disk × UnitSphere g) × (Disk × UnitSphere g)) :=
    LWSet g p hp W s ∩ ((Bk jk.1 ×ˢ univ) ×ˢ (Bk jk.2 ×ˢ univ))
  have hA_meas : ∀ jk, MeasurableSet (A jk) := fun jk ↦
    hLW_meas.inter (((hBk_meas jk.1).prod MeasurableSet.univ).prod
      ((hBk_meas jk.2).prod MeasurableSet.univ))
  have hA_disj : Pairwise fun jk₁ jk₂ ↦ Disjoint (A jk₁) (A jk₂) := fun jk₁ jk₂ hne ↦ by
    dsimp only; rw [disjoint_left]
    intro q h1 h2
    by_cases h1eq : jk₁.1 = jk₂.1
    · have h2ne : jk₁.2 ≠ jk₂.2 := fun h2eq ↦ hne (Prod.ext h1eq h2eq)
      exact disjoint_left.mp (hBk_disj h2ne) h1.2.2.1 h2.2.2.1
    · exact disjoint_left.mp (hBk_disj h1eq) h1.2.1.1 h2.2.1.1
  have hA_union : (⋃ jk : ℕ × ℕ, A jk) = LWSet g p hp W s := by
    ext q; simp only [mem_iUnion, A, mem_inter_iff, mem_prod, mem_univ, and_true]
    constructor
    · rintro ⟨_, hq, _⟩; exact hq
    · intro hq
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hBk_cov.symm ▸ mem_univ q.1.1)
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hBk_cov.symm ▸ mem_univ q.2.1)
      exact ⟨(j, k), hq, hj, hk⟩
  have hImg_meas : ∀ jk, MeasurableSet (πS '' A jk) := fun jk ↦
    (hA_meas jk).image_of_continuousOn_injOn hπS_cont.continuousOn
      (hbij.injOn.mono inter_subset_left)
  have hImg_disj : Pairwise fun jk₁ jk₂ ↦ Disjoint (πS '' A jk₁) (πS '' A jk₂) :=
    fun jk₁ jk₂ hne ↦ by
    dsimp only; rw [disjoint_left]; rintro _ ⟨q₁, hq₁, rfl⟩ ⟨q₂, hq₂, hEq⟩
    exact disjoint_left.mp (hA_disj hne) hq₁ (hbij.injOn hq₁.1 hq₂.1 hEq.symm ▸ hq₂)
  have hpiece : ∀ jk : ℕ × ℕ, (lift.prod lift) (A jk) =
      ((ν : Measure (UnitSphere g)).prod (ν : Measure (UnitSphere g))) (πS '' A jk) := by
    intro ⟨j, k⟩
    let Uj := V j ×ˢ (univ : Set (UnitSphere g)); let Uk := V k ×ˢ (univ : Set (UnitSphere g))
    have hmap_prod : ((lift.prod lift).restrict (Uj ×ˢ Uk)).map πS =
        ((ν : Measure (UnitSphere g)).prod (ν : Measure (UnitSphere g))).restrict
          ((baseProjection g ⁻¹' (p '' V j)) ×ˢ (baseProjection g ⁻¹' (p '' V k))) := by
      have hπSeq : πS = Prod.map Prod.snd Prod.snd := rfl
      rw [← Measure.prod_restrict, hπSeq,
        ← Measure.map_prod_map _ _ measurable_snd measurable_snd,
        hlifted.2 (V j) (hV j).1 (hV j).2, hlifted.2 (V k) (hV k).1 (hV k).2,
        Measure.prod_restrict]
    have hImg_sub : πS '' A (j, k) ⊆
        (baseProjection g ⁻¹' (p '' V j)) ×ˢ (baseProjection g ⁻¹' (p '' V k)) := by
      rintro _ ⟨q, ⟨⟨hq1, hq2, _⟩, ⟨hj, _⟩, ⟨hk, _⟩⟩, rfl⟩
      exact ⟨⟨q.1.1, hj.1, hq1⟩, ⟨q.2.1, hk.1, hq2⟩⟩
    have hpre_ae : (lift.prod lift) (πS ⁻¹' (πS '' A (j, k)) ∩ (Uj ×ˢ Uk)) =
        (lift.prod lift) (A (j, k)) := by
      refine measure_congr ?_
      filter_upwards [(Measure.quasiMeasurePreserving_fst.ae hlifted.1).and
        (Measure.quasiMeasurePreserving_snd.ae hlifted.1)] with q hqInc
      exact ⟨fun ⟨⟨q', hq'A, hπSeq⟩, ⟨hq1V, _⟩, ⟨hq2V, _⟩⟩ ↦ by
        obtain ⟨hz1, hz2⟩ := Prod.ext_iff.mp hπSeq
        have hy1 : q'.1.1 = q.1.1 := (hV j).2 hq'A.2.1.1.1 hq1V
          (hq'A.1.1.trans ((congrArg (baseProjection g) hz1).trans hqInc.1.symm))
        have hy2 : q'.2.1 = q.2.1 := (hV k).2 hq'A.2.2.1.1 hq2V
          (hq'A.1.2.1.trans ((congrArg (baseProjection g) hz2).trans hqInc.2.symm))
        have hqeq : q' = q := Prod.ext (Prod.ext hy1 hz1) (Prod.ext hy2 hz2)
        rwa [← hqeq],
        fun hqA ↦ ⟨⟨q, hqA, rfl⟩, ⟨hqA.2.1.1.1, mem_univ _⟩, ⟨hqA.2.2.1.1, mem_univ _⟩⟩⟩
    have heval := congrArg (fun μ : Measure (UnitSphere g × UnitSphere g) ↦ μ (πS '' A (j, k)))
      hmap_prod
    rw [Measure.map_apply hπS_cont.measurable (hImg_meas (j, k)),
      Measure.restrict_apply ((hImg_meas (j, k)).preimage hπS_cont.measurable),
      Measure.restrict_apply (hImg_meas (j, k)), inter_eq_left.mpr hImg_sub] at heval
    rw [← hpre_ae, heval]
  calc (lift.prod lift) (LWSet g p hp W s)
      = (lift.prod lift) (⋃ jk, A jk) := by rw [hA_union]
    _ = ∑' jk, (lift.prod lift) (A jk) := measure_iUnion hA_disj hA_meas
    _ = ∑' jk, ((ν : Measure (UnitSphere g)).prod (ν : Measure (UnitSphere g))) (πS '' A jk) :=
        tsum_congr hpiece
    _ = ((ν : Measure (UnitSphere g)).prod (ν : Measure (UnitSphere g))) (⋃ jk, πS '' A jk) :=
        (measure_iUnion hImg_disj hImg_meas).symm
    _ = ((ν : Measure (UnitSphere g)).prod (ν : Measure (UnitSphere g)))
          {q : UnitSphere g × UnitSphere g | (hitsSet g s q.1 q.2).Nonempty} := by
        rw [← image_iUnion, hA_union, hbij.image_eq]

end ShortCrossingSteps

/-- Provider theorem for `GE-S4-short` (`GrassmannianYangyang.shortIdentity`). -/
theorem shortIdentity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (o : M)
    (ν : FiniteMeasure (UnitSphere g))
    (hr : (ν : Measure (UnitSphere g)).map (reversal g) = (ν : Measure (UnitSphere g)))
    (hi : ∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) =
      (ν : Measure (UnitSphere g)))
    (hm : (ν : Measure (UnitSphere g)).map (baseProjection g) = (area g : Measure M))
    (s : ℝ) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let S : Type _ := UnitSphere g
    let pBase : S → M := baseProjection g
    let Φ : ℝ → S → S := geodesicFlow g
    let dot : S → S → ℝ := fun z w ↦
      if hEq : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0
    let sine : S → S → ℝ := fun z w ↦ Real.sqrt (1 - dot z w ^ 2)
    let Short : ℝ → Prop := fun s ↦ 0 < s ∧ ∃ r : ℝ, r > 3 * s ∧
      ∀ z w : S, pBase z = pBase w → ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r →
        pBase (Φ a z) = pBase (Φ b w) → z = w ∧ a = b
    let hits : ℝ → S → S → Set (ℝ × ℝ) := fun s z w ↦
      {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
        pBase (Φ t.1 z) = pBase (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}
    let crossing : ℝ≥0∞ :=
      ((ν : Measure S).prod (ν : Measure S)) {q : S × S | (hits s q.1 q.2).Nonempty}
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    Short s →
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
                ((boundary δ a).val + (boundary δ b).val,
                  (boundary δ a).val * (boundary δ b).val)) →
          ∀ (α : (geodesicCurrents action).1), (endpointCurrent g p hp).2.2 ν α.val →
            ∀ D : {U : Set (E × E) // MeasurableSet U ∧ U ⊆ (currentIntersection action).1 ∧
              ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ U ∧
                ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)},
              crossing = ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α := by
  let := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro S pBase Φ dot sine Short hits crossing disk closedDisk circle E
    hs e p hp hpe hdist deck boundary action hdeck hbdry hact α hα D
  have _ := hm
  obtain ⟨_, _, _, τ, ends, htrans, hends_meas, hτ_ends, hτ_map⟩ := hα
  obtain ⟨hτ_sf, initial, hinit_meas, hτ_prop, hlifted⟩ := htrans
  have hτ_good : ∀ᵐ c ∂τ, ∀ t : ℝ,
      p (c t) = baseProjection g (geodesicFlow g t (initial c)) := by
    filter_upwards [hτ_prop] with c hc t using (hc t).1
  obtain ⟨deck_disk, hdeck_disk⟩ := restrictDeck o e deck hdeck
  obtain ⟨hinj0, hbd, _⟩ := transverseDisintegration g hg o e p hp deck_disk hpe hdeck_disk
  have hsurj : Function.Surjective p := fun x ↦ by
    have : PathConnectedSpace M := pathConnectedSpace_iff_univ.mpr
      (isOpen_univ.isConnected_iff_isPathConnected.mp isConnected_univ)
    obtain ⟨u, hu⟩ := UniversalCover.proj_surjective (x₀ := o) x
    exact ⟨e u, (hpe u).trans hu⟩
  obtain ⟨V, hV, hV_cov⟩ := exists_countable_open_sheets p hp
  obtain ⟨W, hW_meas, hW_sec⟩ := exists_borel_section_of_sheets p hp hsurj hV hV_cov
  let : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  obtain ⟨hcross_meas, hactual⟩ := actualCrossingIntersection g h hg o e p hp hpe hdist
    deck boundary action hdeck hbdry hact D W hW_meas hW_sec α α ν ν τ τ ends ends
    ⟨hr, hi, ⟨hτ_sf, initial, hinit_meas, hτ_prop, hlifted⟩, hends_meas, hτ_ends, hτ_map⟩
    ⟨hr, hi, ⟨hτ_sf, initial, hinit_meas, hτ_prop, hlifted⟩, hends_meas, hτ_ends, hτ_map⟩
  have hstep2 := lift_prod_lift_LW g h χ hg o ν e p hp hpe hdist action hV hV_cov hW_meas hs
    hinj0 hbd hτ_sf initial hinit_meas hτ_good ends hτ_ends hlifted hcross_meas
  have hstep3 := lift_prod_lift_eq_crossing g χ hg ν p hp hV hV_cov hW_meas hW_sec hs hlifted
  rw [hactual]; exact hstep3.symm.trans hstep2

end GrassmannianYangyang.Provider
