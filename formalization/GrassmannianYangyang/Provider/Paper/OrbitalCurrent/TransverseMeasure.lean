module

public import GrassmannianYangyang.Provider.Paper.OrbitalCurrent.Stabilizer
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent

/-!
# Transverse measure, coset disintegration, and fiber counting for `GE-S4-orbit`

Provides earliest-closest-approach centering, countable-support measure and measurability lemmas,
the full-period symmetrized orbital measure identity, the coset-sum local-sheet disintegration
identity, and endpoint fiber cardinality for `GrassmannianYangyang.Provider.orbitalCurrent`.
-/

@[expose] public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.OrbitalCurrent

universe u v

open GrassmannianYangyang.Provider.OrientationCoverAxisCounting

/-! ### Centering and countable-support measure helpers -/

/-- A continuous curve in the open disk tending to the boundary circle at both ends attains an
earliest closest approach to the origin. -/
lemma exists_earliest_closest (c : C(ℝ, Disk)) {a b : UnitCircle}
    (ha : Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val))
    (hb : Tendsto (fun t ↦ (c t).val) atTop (𝓝 b.val)) :
    ∃ s₀ : ℝ, ∀ t : ℝ, ‖(c s₀).val‖ ≤ ‖(c (t + s₀)).val‖ ∧
      (‖(c s₀).val‖ = ‖(c (t + s₀)).val‖ → 0 ≤ t) := by
  let r₀ : ℝ := ‖(c 0).val‖
  have hr₀ : r₀ < 1 := norm_lt_one_of_mem_disk (c 0)
  have hnb : Tendsto (fun t ↦ ‖(c t).val‖) atTop (𝓝 1) := by
    simpa [norm_eq_one_of_mem_circle b] using hb.norm
  have hna : Tendsto (fun t ↦ ‖(c t).val‖) atBot (𝓝 1) := by
    simpa [norm_eq_one_of_mem_circle a] using ha.norm
  obtain ⟨R₁, hR₁⟩ := Filter.eventually_atTop.mp (hnb.eventually (Ioi_mem_nhds hr₀))
  obtain ⟨R₂, hR₂⟩ := Filter.eventually_atBot.mp (hna.eventually (Ioi_mem_nhds hr₀))
  let R : ℝ := max (max R₁ (-R₂)) 0
  have hR0 : 0 ≤ R := le_max_right _ _
  have hout : ∀ t : ℝ, R < |t| → r₀ < ‖(c t).val‖ := fun t ht ↦ by
    rcases le_or_gt 0 t with h0 | h0
    · rw [abs_of_nonneg h0] at ht
      exact hR₁ t (le_trans (le_trans (le_max_left R₁ (-R₂)) (le_max_left _ 0)) ht.le)
    · rw [abs_of_neg h0] at ht
      have hle : t ≤ R₂ := by
        have := le_trans (le_max_right R₁ (-R₂)) (le_max_left _ 0); linarith
      exact hR₂ t hle
  have hcont : Continuous (fun t : ℝ ↦ ‖(c t).val‖) :=
    continuous_norm.comp (continuous_subtypeVal.comp c.continuous)
  obtain ⟨t₁, _, hmin⟩ := isCompact_Icc.exists_isMinOn
    (⟨0, by linarith, hR0⟩ : (Icc (-R) R).Nonempty) hcont.continuousOn
  have hglob : ∀ t : ℝ, ‖(c t₁).val‖ ≤ ‖(c t).val‖ := fun t ↦ by
    by_cases ht : |t| ≤ R
    · exact hmin (abs_le.mp ht)
    · have h1 : ‖(c t₁).val‖ ≤ r₀ := hmin ⟨by linarith, hR0⟩
      exact h1.trans (hout t (lt_of_not_ge ht)).le
  let M : Set ℝ := {t : ℝ | ‖(c t).val‖ = ‖(c t₁).val‖}
  have hM_ne : M.Nonempty := ⟨t₁, rfl⟩
  have hM_cl : IsClosed M := isClosed_eq hcont continuous_const
  have hM_bdd : BddBelow M := ⟨-R, fun t ht ↦ by
    by_contra hlt
    have hgt : R < |t| := by rw [abs_of_neg (by linarith)]; linarith
    have h1 : ‖(c t₁).val‖ ≤ r₀ := hmin ⟨by linarith, hR0⟩
    have h2 : r₀ < ‖(c t).val‖ := hout t hgt
    change ‖(c t).val‖ = ‖(c t₁).val‖ at ht
    linarith⟩
  have hs_mem : sInf M ∈ M := hM_cl.csInf_mem hM_ne hM_bdd
  refine ⟨sInf M, fun t ↦ ⟨?_, fun heq ↦ ?_⟩⟩
  · change ‖(c (sInf M)).val‖ = ‖(c t₁).val‖ at hs_mem
    rw [hs_mem]; exact hglob (t + sInf M)
  · have ht_mem : t + sInf M ∈ M := by
      change ‖(c (t + sInf M)).val‖ = ‖(c t₁).val‖
      rw [← heq]; exact hs_mem
    linarith [csInf_le hM_bdd ht_mem]

/-- Two curves that are both centered at their earliest closest approach and differ by a time
shift have zero shift. -/
lemma eq_of_centered_shift {c₁ c₂ : C(ℝ, Disk)}
    (h₁ : ∀ t : ℝ, ‖(c₁ 0).val‖ ≤ ‖(c₁ t).val‖ ∧ (‖(c₁ 0).val‖ = ‖(c₁ t).val‖ → 0 ≤ t))
    (h₂ : ∀ t : ℝ, ‖(c₂ 0).val‖ ≤ ‖(c₂ t).val‖ ∧ (‖(c₂ 0).val‖ = ‖(c₂ t).val‖ → 0 ≤ t))
    {s : ℝ} (hsh : ∀ t : ℝ, c₁ t = c₂ (t + s)) : s = 0 := by
  have hle₁ : ‖(c₂ 0).val‖ ≤ ‖(c₁ 0).val‖ := by
    have := (h₂ s).1; rwa [← zero_add s, ← hsh 0] at this
  have hle₂ : ‖(c₁ 0).val‖ ≤ ‖(c₂ 0).val‖ := by
    have := (h₁ (-s)).1; rw [hsh (-s), neg_add_cancel] at this; exact this
  have heq : ‖(c₁ 0).val‖ = ‖(c₂ 0).val‖ := le_antisymm hle₂ hle₁
  have hs_nonneg : 0 ≤ s := (h₂ s).2 (by rw [← zero_add s, ← hsh 0, heq])
  have hns_nonneg : 0 ≤ -s := (h₁ (-s)).2 (by rw [hsh (-s), neg_add_cancel, heq])
  linarith

/-- A finite multiple of counting measure restricted to a countable set is sigma-finite. -/
lemma sigmaFinite_smul_count_restrict_countable {α : Type*}
    [MeasurableSpace α] [MeasurableSingletonClass α]
    {S : Set α} (hS : S.Countable) {w : ℝ≥0∞} (hw : w ≠ ⊤) :
    SigmaFinite (w • Measure.count.restrict S) := by
  by_cases hne : S.Nonempty
  · obtain ⟨e, he⟩ := hS.exists_eq_range hne
    refine ⟨⟨{
      set := fun n ↦ if n = 0 then Sᶜ else {e (n - 1)}
      set_mem := fun _ ↦ trivial
      finite := fun n ↦ by
        split_ifs with hn
        · simp [Measure.restrict_apply hS.measurableSet.compl]
        · rw [smul_apply, smul_eq_mul, Measure.restrict_apply (measurableSet_singleton _)]
          exact ENNReal.mul_lt_top hw.lt_top (lt_of_le_of_lt (measure_mono inter_subset_left)
            (by simp))
      spanning := by
        ext x; simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hx : x ∈ S
        · rw [he] at hx; obtain ⟨k, rfl⟩ := hx; exact ⟨k + 1, by simp⟩
        · exact ⟨0, by simp [hx]⟩
    }⟩⟩
  · rw [Set.not_nonempty_iff_eq_empty.mp hne, Measure.restrict_empty, smul_zero]
    infer_instance

/-- Any function that is constant outside a countable set is measurable in a
`MeasurableSingletonClass`. -/
lemma measurable_of_eq_const_outside_countable {α β : Type*}
    [MeasurableSpace α] [MeasurableSingletonClass α] [MeasurableSpace β]
    {S : Set α} (hS : S.Countable) {f : α → β} {y₀ : β}
    (hout : ∀ x ∉ S, f x = y₀) : Measurable f := by
  intro U _
  by_cases hy : y₀ ∈ U
  · have hsub : (f ⁻¹' U)ᶜ ⊆ S := fun x hx ↦ by
      by_contra hxS; exact hx (by simp [hout x hxS, hy])
    exact (hS.mono hsub).measurableSet.of_compl
  · have hsub : f ⁻¹' U ⊆ S := fun x hx ↦ by
      by_contra hxS; exact hy (by simpa [hout x hxS] using hx)
    exact (hS.mono hsub).measurableSet

/-- Counting measure of a countable set equals the `tsum` of `1` over its elements. -/
lemma count_countable_eq_tsum_one {α : Type*}
    [MeasurableSpace α] [MeasurableSingletonClass α] {T : Set α} (hT : T.Countable) :
    Measure.count T = ∑' _ : T, (1 : ℝ≥0∞) := by
  have _ : Countable T := hT.to_subtype
  have hpart : T = ⋃ x : T, ({x.1} : Set α) := by
    ext a; simp only [mem_iUnion, mem_singleton_iff]
    exact ⟨fun ha ↦ ⟨⟨a, ha⟩, rfl⟩, fun ⟨⟨_, hx⟩, h⟩ ↦ h ▸ hx⟩
  have hdisj : Pairwise (Disjoint on fun x : T ↦ ({x.1} : Set α)) := fun x y hne ↦ by
    dsimp only [Function.onFun]; exact disjoint_singleton.mpr (fun h ↦ hne (Subtype.ext h))
  rw [hpart, measure_iUnion hdisj (fun _ ↦ measurableSet_singleton _)]
  simp

private lemma count_restrict_eq_sum_dirac {α : Type*}
    [MeasurableSpace α] [MeasurableSingletonClass α]
    {S : Set α} (hS : S.Countable) :
    Measure.count.restrict S = Measure.sum fun x : S ↦ Measure.dirac x.1 := by
  classical
  have _ : Countable S := hS.to_subtype
  ext A hA
  rw [Measure.restrict_apply hA, Measure.sum_apply _ hA]
  have htsum : (∑' x : S, (Measure.dirac x.1) A) =
      ∑' x : S, (if x.1 ∈ A then (1 : ℝ≥0∞) else 0) := by
    congr 1; ext x; rw [Measure.dirac_apply' _ hA]; simp [Set.indicator]
  rw [htsum, count_countable_eq_tsum_one (hS.mono inter_subset_right)]
  have h1 : (∑' x : S, if x.1 ∈ A then (1 : ℝ≥0∞) else 0) =
      ∑' _ : {x : S // x.1 ∈ A}, (1 : ℝ≥0∞) :=
    (tsum_subtype_eq_of_support_subset (s := {x : S | x.1 ∈ A}) (fun x hx ↦ by
      simp only [Function.mem_support, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false,
        Classical.not_not] at hx; exact hx)).symm.trans (by
      congr 1; ext ⟨x, hx⟩; have hx' : x.1 ∈ A := hx; simp only [hx', ↓reduceIte])
  rw [h1]
  let e : {x : S // x.1 ∈ A} ≃ (A ∩ S : Set α) :=
    { toFun := fun x ↦ ⟨x.1.1, x.2, x.1.2⟩
      invFun := fun y ↦ ⟨⟨y.1, y.2.2⟩, y.2.1⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  exact (e.tsum_eq fun _ ↦ (1 : ℝ≥0∞)).symm

/-- Lebesgue integral against counting measure restricted to a countable set is a `tsum`. -/
lemma lintegral_count_restrict_countable {α : Type*}
    [MeasurableSpace α] [MeasurableSingletonClass α]
    {S : Set α} (hS : S.Countable) (f : α → ℝ≥0∞) :
    ∫⁻ x, f x ∂(Measure.count.restrict S) = ∑' x : S, f x.1 := by
  rw [count_restrict_eq_sum_dirac hS, lintegral_sum_measure]
  congr 1; ext x; exact lintegral_dirac x.1 f

/-- A product-space map that is measurable on each vertical slice over a countable set `S` and
constant outside `S` is jointly measurable. -/
lemma measurable_prod_of_countable_fst {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSingletonClass α] [MeasurableSpace β] [MeasurableSpace γ]
    {S : Set α} (hS : S.Countable) {f : α × β → γ} {y₀ : γ}
    (hsec : ∀ a ∈ S, Measurable fun b ↦ f (a, b))
    (hout : ∀ a ∉ S, ∀ b, f (a, b) = y₀) : Measurable f := by
  classical
  have _ : Countable S := hS.to_subtype
  intro U hU
  have heq : f ⁻¹' U = (⋃ a : S, {a.1} ×ˢ {b : β | f (a.1, b) ∈ U}) ∪
      (if y₀ ∈ U then Sᶜ ×ˢ univ else ∅) := by
    ext ⟨a, b⟩
    by_cases ha : a ∈ S
    · simp only [mem_preimage, mem_union, mem_iUnion, mem_prod, mem_singleton_iff,
        mem_ofPred_eq, Subtype.exists]
      constructor
      · intro h; exact Or.inl ⟨a, ha, rfl, h⟩
      · rintro (⟨a', _, rfl, h⟩ | h)
        · exact h
        · by_cases hy : y₀ ∈ U
          · simp [hy, ha] at h
          · simp [hy] at h
    · simp only [mem_preimage, mem_union, mem_iUnion, mem_prod, mem_singleton_iff,
        mem_ofPred_eq, Subtype.exists, hout a ha b]
      constructor
      · intro hy; exact Or.inr (by simp [hy, ha])
      · rintro (⟨a', ha', rfl, _⟩ | h)
        · exact absurd ha' ha
        · by_cases hy : y₀ ∈ U
          · exact hy
          · simp [hy] at h
  rw [heq]
  refine (MeasurableSet.iUnion fun a : S ↦
    (measurableSet_singleton a.1).prod (hsec a.1 a.2 hU)).union ?_
  by_cases hy : y₀ ∈ U
  · simp only [hy, ↓reduceIte]; exact hS.measurableSet.compl.prod MeasurableSet.univ
  · simp only [hy, ↓reduceIte]; exact MeasurableSet.empty

/-! ### Orbital measure identity and coset-sum disintegration -/

/-- Twice the period-weighted symmetrized orbital measure of a measurable set equals the sum of
the forward and reversed occupation times over one full marked period `(0, T]`. -/
lemma period_mul_symmetrizedOrbit_apply
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (γ : MarkedOrbit g)
    {S : Set (UnitSphere g)} (hS : MeasurableSet S) :
    2 * ((Real.toNNReal γ.period •
        (symmetrizedOrbit (reversal g) γ).toFiniteMeasure : Measure (UnitSphere g)) S) =
      volume ({t : ℝ | geodesicFlow g t γ.point ∈ S} ∩ Ioc 0 γ.period) +
      volume ({t : ℝ | geodesicFlow g t (reversal g γ.point) ∈ S} ∩ Ioc 0 γ.period) := by
  have _ : Fact (0 < γ.period) := ⟨γ.period_pos⟩
  have hforw : ∀ {A : Set (UnitSphere g)}, MeasurableSet A →
      ENNReal.ofReal γ.period *
        (GrassmannianEquidistribution.orbitProbability γ : Measure (UnitSphere g)) A =
        volume ({t : ℝ | geodesicFlow g t γ.point ∈ A} ∩ Ioc 0 γ.period) := by
    intro A hA
    have hpre : MeasurableSet (γ.circleMap ⁻¹' A) := hA.preimage γ.continuous_circleMap.measurable
    have h1 : (GrassmannianEquidistribution.orbitProbability γ : Measure (UnitSphere g)) A =
        (@AddCircle.haarAddCircle γ.period _) (γ.circleMap ⁻¹' A) :=
      Measure.map_apply γ.continuous_circleMap.measurable hA
    rw [h1]
    have h2 : ENNReal.ofReal γ.period * (@AddCircle.haarAddCircle γ.period _) (γ.circleMap ⁻¹' A) =
        (volume : Measure (AddCircle γ.period)) (γ.circleMap ⁻¹' A) := by
      rw [AddCircle.volume_eq_smul_haarAddCircle, smul_apply, smul_eq_mul]
    rw [h2, AddCircle.add_projection_respects_measure γ.period 0 hpre, zero_add]
    congr 1; ext t; simp [Flow.PeriodicTrajectory.circleMap_coe]
  have hrev : ENNReal.ofReal γ.period *
      ((GrassmannianEquidistribution.orbitProbability γ).map (reversal g) :
        Measure (UnitSphere g)) S =
      volume ({t : ℝ | geodesicFlow g t (reversal g γ.point) ∈ S} ∩ Ioc 0 γ.period) := by
    have hmap : ((GrassmannianEquidistribution.orbitProbability γ).map (reversal g) :
        Measure (UnitSphere g)) S =
        (GrassmannianEquidistribution.orbitProbability γ : Measure (UnitSphere g))
          ((reversal g) ⁻¹' S) :=
      ProbabilityMeasure.map_apply' _ (reversal g).continuous.measurable.aemeasurable hS
    rw [hmap, hforw (hS.preimage (reversal g).continuous.measurable)]
    have hmp := Measure.measurePreserving_sub_left (volume : Measure ℝ) γ.period
    have hmeas : MeasurableSet ({t : ℝ | geodesicFlow g t γ.point ∈ (reversal g) ⁻¹' S} ∩
        Ioc 0 γ.period) :=
      ((hS.preimage (reversal g).continuous.measurable).preimage
        ((geodesicFlow g).continuous continuous_id continuous_const).measurable).inter
          measurableSet_Ioc
    rw [← hmp.measure_preimage hmeas.nullMeasurableSet]
    have hpre_eq : (fun u ↦ γ.period - u) ⁻¹'
        ({t : ℝ | geodesicFlow g t γ.point ∈ (reversal g) ⁻¹' S} ∩ Ioc 0 γ.period) =
        {u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ico 0 γ.period := by
      ext u
      simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq, mem_Ioc, mem_Ico]
      have hfl : reversal g (geodesicFlow g (γ.period - u) γ.point) =
          geodesicFlow g u (reversal g γ.point) := by
        rw [show γ.period - u = -u + γ.period by ring, (geodesicFlow g).map_add,
          γ.apply_period, ← g.flow_reverse u γ.point]
      rw [hfl]
      constructor
      · rintro ⟨h1, h2, h3⟩; exact ⟨h1, by linarith, by linarith⟩
      · rintro ⟨h1, h2, h3⟩; exact ⟨h1, by linarith, by linarith⟩
    rw [hpre_eq]
    refine le_antisymm ?_ ?_
    · calc volume ({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ico 0 γ.period)
          ≤ volume (({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ioc 0 γ.period) ∪
              {0}) := measure_mono fun u ⟨hu1, hu2, hu3⟩ ↦ by
            rcases eq_or_lt_of_le hu2 with rfl | hlt
            · exact Or.inr rfl
            · exact Or.inl ⟨hu1, hlt, hu3.le⟩
        _ ≤ volume ({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ioc 0 γ.period) +
              volume ({0} : Set ℝ) := measure_union_le _ _
        _ = volume ({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ioc 0 γ.period) := by
              simp
    · calc volume ({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ioc 0 γ.period)
          ≤ volume (({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ico 0 γ.period) ∪
              {γ.period}) := measure_mono fun u ⟨hu1, hu2, hu3⟩ ↦ by
            rcases eq_or_lt_of_le hu3 with rfl | hlt
            · exact Or.inr rfl
            · exact Or.inl ⟨hu1, hu2.le, hlt⟩
        _ ≤ volume ({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ico 0 γ.period) +
              volume ({γ.period} : Set ℝ) := measure_union_le _ _
        _ = volume ({u : ℝ | geodesicFlow g u (reversal g γ.point) ∈ S} ∩ Ico 0 γ.period) := by
              simp
  have hmid : (Real.toNNReal γ.period •
      (symmetrizedOrbit (reversal g) γ).toFiniteMeasure : Measure (UnitSphere g)) S =
      ENNReal.ofReal γ.period * ((2 : ℝ≥0∞)⁻¹ *
        ((GrassmannianEquidistribution.orbitProbability γ : Measure (UnitSphere g)) S +
         ((GrassmannianEquidistribution.orbitProbability γ).map (reversal g) :
           Measure (UnitSphere g)) S)) := rfl
  rw [hmid, ← mul_assoc, mul_comm (2 : ℝ≥0∞), mul_assoc, ENNReal.mul_inv_cancel_left
    (by norm_num) (by simp), mul_add, hforw hS, hrev]

/-- Occupation time of an `L`-periodic trajectory over `(0, q * L]` equals `q` times its
occupation time over `(0, L]`. -/
lemma period_multiple_volume
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (v : UnitSphere g) {L : ℝ} (hL : 0 < L)
    (hflow_L : ∀ t : ℝ, geodesicFlow g (t + L) v = geodesicFlow g t v)
    (q : ℕ) {S : Set (UnitSphere g)} (hS : MeasurableSet S) :
    (q : ℝ≥0∞) * volume ({r : ℝ | geodesicFlow g r v ∈ S} ∩ Ioc 0 L) =
      volume ({t : ℝ | geodesicFlow g t v ∈ S} ∩ Ioc 0 ((q : ℝ) * L)) := by
  have hflow_nat (j : ℕ) (r : ℝ) : geodesicFlow g (r + (j : ℝ) * L) v = geodesicFlow g r v := by
    induction j with
    | zero => simp
    | succ j ih => rw [Nat.cast_succ, add_mul, one_mul, ← add_assoc, hflow_L, ih]
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.cast_succ, add_mul, one_mul, ih]
    have hsplit : Ioc 0 (((q : ℝ) + 1) * L) =
        Ioc 0 ((q : ℝ) * L) ∪ Ioc ((q : ℝ) * L) (((q : ℝ) + 1) * L) := by
      rw [Ioc_union_Ioc_eq_Ioc (mul_nonneg (Nat.cast_nonneg q) hL.le) (by nlinarith)]
    rw [Nat.cast_succ, hsplit, inter_union_distrib_left, measure_union]
    · congr 1
      have hmp := measurePreserving_add_right (volume : Measure ℝ) ((q : ℝ) * L)
      have hmeas : MeasurableSet ({t : ℝ | geodesicFlow g t v ∈ S} ∩
          Ioc ((q : ℝ) * L) (((q : ℝ) + 1) * L)) :=
        (hS.preimage ((geodesicFlow g).continuous continuous_id continuous_const).measurable).inter
          measurableSet_Ioc
      rw [← hmp.measure_preimage hmeas.nullMeasurableSet]
      congr 1; ext r
      simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq, mem_Ioc, hflow_nat q r]
      constructor
      · rintro ⟨h1, h2, h3⟩; exact ⟨h1, by linarith, by linarith⟩
      · rintro ⟨h1, h2, h3⟩; exact ⟨h1, by linarith, by linarith⟩
    · exact Disjoint.mono inter_subset_right inter_subset_right
        (Ioc_disjoint_Ioc_of_le le_rfl)
    · exact (hS.preimage
        ((geodesicFlow g).continuous continuous_id continuous_const).measurable).inter
          measurableSet_Ioc

/-- Integer-multiple periodicity of an `L`-periodic geodesic flow trajectory. -/
lemma flow_zmul_L
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (v : UnitSphere g) {L : ℝ}
    (hflow_L : ∀ t : ℝ, geodesicFlow g (t + L) v = geodesicFlow g t v) (k : ℤ) (r : ℝ) :
    geodesicFlow g (r + (k : ℝ) * L) v = geodesicFlow g r v := by
  have hnat (n : ℕ) : ∀ s, geodesicFlow g (s + (n : ℝ) * L) v = geodesicFlow g s v := by
    induction n with
    | zero => intro s; simp
    | succ n ih => intro s; rw [Nat.cast_succ, add_mul, one_mul, ← add_assoc, hflow_L, ih]
  rcases Int.eq_nat_or_neg k with ⟨n, rfl | rfl⟩
  · simpa using hnat n r
  · rw [Int.cast_neg, Int.cast_natCast]
    have h1 := hnat n (r + -(n : ℝ) * L)
    rw [show r + -(n : ℝ) * L + (n : ℝ) * L = r by ring] at h1
    exact h1.symm

private lemma row_volume_eq_tsum
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ (e : UniversalCover o ≃ₜ Disk) (act : FundamentalGroup M o →* Equiv.Perm Disk),
      (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z)) →
      ∀ (v : UnitSphere g) (c : C(ℝ, Disk)) (L : ℝ) (g_act : FundamentalGroup M o),
        0 < L → (∀ t : ℝ, act g_act (c t) = c (t + L)) →
        (∀ t : ℝ, geodesicFlow g (t + L) v = geodesicFlow g t v) →
        ∀ (δ : FundamentalGroup M o) (s : ℝ) (W : Set Disk), IsOpen W →
          ∀ (A : Set (UnitSphere g)), MeasurableSet A →
            volume {t : ℝ | act δ (c (t + s)) ∈ W ∧
                geodesicFlow g t (geodesicFlow g s v) ∈ A} =
              ∑' k : ℤ, volume ({r : ℝ | act (δ * g_act ^ k) (c r) ∈ W ∧
                geodesicFlow g r v ∈ A} ∩ Ioc 0 L) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  intro e act hact v c L g_act hL hc_act hflow_L δ s W hW A hA
  have _ : ContinuousConstSMul (FundamentalGroup M o) (UniversalCover o) :=
    UniversalCover.isQuotientCoveringMap.toContinuousConstSMul
  have hmp := measurePreserving_add_right (volume : Measure ℝ) s
  have hset : {t : ℝ | act δ (c (t + s)) ∈ W ∧ geodesicFlow g t (geodesicFlow g s v) ∈ A} =
      (fun t ↦ t + s) ⁻¹' {u : ℝ | act δ (c u) ∈ W ∧ geodesicFlow g u v ∈ A} := by
    ext t; simp only [mem_ofPred_eq, mem_preimage, ← (geodesicFlow g).map_add]
  have hmeas_u : MeasurableSet {u : ℝ | act δ (c u) ∈ W ∧ geodesicFlow g u v ∈ A} := by
    have hc_cont : Continuous (fun u ↦ act δ (c u)) :=
      (e.continuous.comp ((e.symm.continuous.comp c.continuous).const_smul δ)).congr
        fun u ↦ (hact δ (c u)).symm
    exact (hW.measurableSet.preimage hc_cont.measurable).inter
      (hA.preimage ((geodesicFlow g).continuous continuous_id continuous_const).measurable)
  rw [hset, hmp.measure_preimage hmeas_u.nullMeasurableSet]
  have huniv : (univ : Set ℝ) = ⋃ k : ℤ, Ioc ((k : ℝ) * L) (((k : ℝ) + 1) * L) := by
    ext u; simp only [mem_univ, mem_iUnion, mem_Ioc, true_iff]
    refine ⟨⌈u / L⌉ - 1, ?_, ?_⟩
    · exact (lt_div_iff₀ hL).mp (by push_cast; linarith [Int.ceil_lt_add_one (u / L)])
    · exact (div_le_iff₀ hL).mp (by push_cast; linarith [Int.le_ceil (u / L)])
  have hdisj : Pairwise (Disjoint on fun k : ℤ ↦ Ioc ((k : ℝ) * L) (((k : ℝ) + 1) * L)) := by
    intro k₁ k₂ hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact Ioc_disjoint_Ioc_of_le (by
        have : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) := by exact_mod_cast Int.add_one_le_iff.mpr hlt
        nlinarith)
    · exact (Ioc_disjoint_Ioc_of_le (by
        have : (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by exact_mod_cast Int.add_one_le_iff.mpr hgt
        nlinarith)).symm
  have hpart : {u : ℝ | act δ (c u) ∈ W ∧ geodesicFlow g u v ∈ A} =
      ⋃ k : ℤ, ({u : ℝ | act δ (c u) ∈ W ∧ geodesicFlow g u v ∈ A} ∩
        Ioc ((k : ℝ) * L) (((k : ℝ) + 1) * L)) := by
    rw [← inter_iUnion, ← huniv, inter_univ]
  rw [hpart, measure_iUnion (fun k₁ k₂ hne ↦ Disjoint.mono inter_subset_right inter_subset_right
    (hdisj hne)) (fun k ↦ hmeas_u.inter measurableSet_Ioc)]
  congr 1; ext k
  have hmpk := measurePreserving_add_right (volume : Measure ℝ) ((k : ℝ) * L)
  rw [← hmpk.measure_preimage (hmeas_u.inter measurableSet_Ioc).nullMeasurableSet]
  congr 1; ext r
  simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq, mem_Ioc, map_mul, Equiv.Perm.mul_apply,
    zpow_translation act c hc_act k r, flow_zmul_L g v hflow_L k r]
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, by linarith, by linarith⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, by linarith, by linarith⟩

private lemma coset_bijection {Γ α : Type*} [Group Γ] (act : Γ →* Equiv.Perm Disk)
    (c : C(ℝ, Disk)) (hc_inj : Function.Injective c) {L : ℝ} (hL : 0 < L) {g_act : Γ}
    (hc_act : ∀ t : ℝ, act g_act (c t) = c (t + L)) (centered : Γ → α)
    (hcent_iff : ∀ δ₁ δ₂ : Γ, centered δ₁ = centered δ₂ ↔ ∃ k : ℤ, g_act ^ k = δ₂⁻¹ * δ₁)
    (rep : range centered → Γ) (hrep_eq : ∀ x : range centered, centered (rep x) = x.1) :
    Function.Bijective (fun q : range centered × ℤ ↦ rep q.1 * g_act ^ q.2) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨x₁, k₁⟩ ⟨x₂, k₂⟩ heq; dsimp only at heq
    have hsame : centered (rep x₁) = centered (rep x₂) :=
      (hcent_iff _ _).mpr ⟨k₂ - k₁, by
        rw [zpow_sub, eq_inv_mul_iff_mul_eq]
        calc rep x₂ * (g_act ^ k₂ * (g_act ^ k₁)⁻¹)
            = (rep x₂ * g_act ^ k₂) * (g_act ^ k₁)⁻¹ := by group
          _ = (rep x₁ * g_act ^ k₁) * (g_act ^ k₁)⁻¹ := by rw [heq]
          _ = rep x₁ := by group⟩
    have hx : x₁ = x₂ := Subtype.ext (by rw [← hrep_eq x₁, ← hrep_eq x₂, hsame])
    subst hx
    have hpow : g_act ^ k₁ = g_act ^ k₂ := mul_left_cancel heq
    have hc_eq : c (0 + (k₁ : ℝ) * L) = c (0 + (k₂ : ℝ) * L) := by
      rw [← zpow_translation act c hc_act k₁ 0, ← zpow_translation act c hc_act k₂ 0, hpow]
    have hk_r : (k₁ : ℝ) = (k₂ : ℝ) := mul_right_cancel₀ hL.ne' (by linarith [hc_inj hc_eq])
    exact Prod.ext rfl (Int.cast_injective hk_r)
  · intro δ
    let x : range centered := ⟨centered δ, δ, rfl⟩
    obtain ⟨k, hk⟩ := (hcent_iff δ (rep x)).mp (by rw [hrep_eq x])
    exact ⟨(x, k), by dsimp only; rw [hk, mul_inv_cancel_left]⟩

/-- Summing occupation time in an evenly covered open sheet `W` over all distinct deck translates
of a lifted periodic geodesic equals the single-period occupation time downstairs. -/
lemma coset_time_sum_eq_period_volume
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      ∀ (act : FundamentalGroup M o →* Equiv.Perm Disk),
        (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z)) →
        (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = z → δ = 1) →
        Countable (FundamentalGroup M o) →
        ∀ (v : UnitSphere g) (c : C(ℝ, Disk)), Function.Injective c →
          ∀ (L : ℝ) (g_act : FundamentalGroup M o),
            0 < L → (∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) →
            (∀ t : ℝ, act g_act (c t) = c (t + L)) →
            (∀ t : ℝ, geodesicFlow g (t + L) v = geodesicFlow g t v) →
            ∀ (centered : FundamentalGroup M o → C(ℝ, Disk)) (sh : FundamentalGroup M o → ℝ)
              (init : C(ℝ, Disk) → UnitSphere g),
              (∀ (δ : FundamentalGroup M o) (t : ℝ), centered δ t = act δ (c (t + sh δ))) →
              (∀ δ₁ δ₂ : FundamentalGroup M o,
                centered δ₁ = centered δ₂ ↔ ∃ k : ℤ, g_act ^ k = δ₂⁻¹ * δ₁) →
              (∀ δ : FundamentalGroup M o, init (centered δ) = geodesicFlow g (sh δ) v) →
              ∀ (W : Set Disk), IsOpen W → InjOn p W →
                ∀ (A : Set (UnitSphere g)), MeasurableSet A →
                  (∑' x : range centered, volume {t : ℝ | x.1 t ∈ W ∧
                      geodesicFlow g t (init x.1) ∈ A}) =
                    volume ({r : ℝ | geodesicFlow g r v ∈ A ∩ baseProjection g ⁻¹' (p '' W)} ∩
                      Ioc 0 L) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  intro e p hpe act hact hfree hcount v c hc_inj L g_act hL hc_proj hc_act hflow_L centered sh
    init hcent_eq hcent_iff hinit_eq W hW hW_inj A hA
  classical
  have _ : Countable (FundamentalGroup M o) := hcount
  let rep (x : range centered) : FundamentalGroup M o := x.2.choose
  have hrep_eq (x : range centered) : centered (rep x) = x.1 := x.2.choose_spec
  let term (δ : FundamentalGroup M o) : ℝ≥0∞ :=
    volume ({r : ℝ | act δ (c r) ∈ W ∧ geodesicFlow g r v ∈ A} ∩ Ioc 0 L)
  have hrow (x : range centered) :
      volume {t : ℝ | x.1 t ∈ W ∧ geodesicFlow g t (init x.1) ∈ A} =
        ∑' k : ℤ, term (rep x * g_act ^ k) := by
    have h1 := row_volume_eq_tsum g o e act hact v c L g_act hL hc_act hflow_L (rep x)
      (sh (rep x)) W hW A hA
    simpa only [← hrep_eq x, hcent_eq, hinit_eq] using h1
  let φ : range centered × ℤ ≃ FundamentalGroup M o := Equiv.ofBijective _
    (coset_bijection act c hc_inj hL hc_act centered hcent_iff rep hrep_eq)
  have hsum_eq : (∑' x : range centered, volume {t : ℝ | x.1 t ∈ W ∧
      geodesicFlow g t (init x.1) ∈ A}) = ∑' δ : FundamentalGroup M o, term δ := by
    simp_rw [hrow]
    rw [← tsum_prod' (f := fun q : range centered × ℤ ↦ term (rep q.1 * g_act ^ q.2))]
    exact φ.tsum_eq term
  rw [hsum_eq]
  have hdisj_δ : Pairwise (Disjoint on fun δ : FundamentalGroup M o ↦
      {r : ℝ | act δ (c r) ∈ W ∧ geodesicFlow g r v ∈ A} ∩ Ioc 0 L) := by
    intro δ₁ δ₂ hne; dsimp only [Function.onFun]; rw [Set.disjoint_left]
    rintro r ⟨⟨h1, _⟩, _⟩ ⟨⟨h2, _⟩, _⟩
    have hp_eq : p (act δ₁ (c r)) = p (act δ₂ (c r)) := by
      simp only [hact, hpe, UniversalCover.isQuotientCoveringMap.map_smul]
    have hact_eq := hW_inj h1 h2 hp_eq
    have h12 : δ₂⁻¹ * δ₁ = 1 := hfree (δ₂⁻¹ * δ₁) (c r) (by
      rw [map_mul, Equiv.Perm.mul_apply, hact_eq, ← Equiv.Perm.mul_apply, ← map_mul,
        inv_mul_cancel, map_one, Equiv.Perm.one_apply])
    exact hne (inv_mul_eq_one.mp h12).symm
  have hmeas_δ (δ : FundamentalGroup M o) :
      MeasurableSet ({r : ℝ | act δ (c r) ∈ W ∧ geodesicFlow g r v ∈ A} ∩ Ioc 0 L) := by
    have _ : ContinuousConstSMul (FundamentalGroup M o) (UniversalCover o) :=
      UniversalCover.isQuotientCoveringMap.toContinuousConstSMul
    have hc_cont : Continuous (fun r ↦ act δ (c r)) :=
      (e.continuous.comp ((e.symm.continuous.comp c.continuous).const_smul δ)).congr
        fun r ↦ (hact δ (c r)).symm
    exact ((hW.measurableSet.preimage hc_cont.measurable).inter
      (hA.preimage ((geodesicFlow g).continuous continuous_id continuous_const).measurable)).inter
        measurableSet_Ioc
  rw [← measure_iUnion hdisj_δ hmeas_δ]
  congr 1; ext r
  simp only [mem_iUnion, mem_inter_iff, mem_ofPred_eq, mem_preimage, mem_image]
  constructor
  · rintro ⟨δ, ⟨hWδ, hAδ⟩, hr⟩
    refine ⟨⟨hAδ, act δ (c r), hWδ, ?_⟩, hr⟩
    rw [hact, hpe, UniversalCover.isQuotientCoveringMap.map_smul, ← hpe,
      Homeomorph.apply_symm_apply, hc_proj]
  · rintro ⟨⟨hAr, w, hwW, hpw⟩, hr⟩
    have hproj : UniversalCover.proj (e.symm (c r)) = UniversalCover.proj (e.symm w) := by
      rw [← hpe, ← hpe, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply, hpw, hc_proj]
    obtain ⟨δ, hδ⟩ := UniversalCover.isQuotientCoveringMap.apply_eq_iff_mem_orbit.mp hproj
    dsimp only at hδ
    refine ⟨δ⁻¹, ⟨?_, hAr⟩, hr⟩
    rw [hact, inv_smul_eq_iff.mpr hδ.symm, Homeomorph.apply_symm_apply]; exact hwW

/-! ### Endpoint fiber cardinality -/

/-- Each ideal axis translate has exactly `n` distinct centered lifts of a given orientation, so
the preimage count scales by `n`. -/
lemma fiber_count_eq_mul {Γ : Type*} [Group Γ] [Countable Γ]
    (transE : Γ → EndpointPair) (centered : Γ → C(ℝ, Disk))
    (ends : C(ℝ, Disk) → EndpointPair)
    (hends_eq : ∀ δ : Γ, ends (centered δ) = transE δ)
    (b : Γ) {n : ℕ} (hn_pos : 0 < n)
    (htrans_iff : ∀ δ₁ δ₂ : Γ, transE δ₁ = transE δ₂ ↔ ∃ k : ℤ, b ^ k = δ₂⁻¹ * δ₁)
    (hcent_bk : ∀ (δ₀ : Γ) (k₁ k₂ : ℤ),
      centered (δ₀ * b ^ k₁) = centered (δ₀ * b ^ k₂) ↔ (n : ℤ) ∣ (k₁ - k₂))
    {U : Set EndpointPair} :
    letI : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
    Measure.count (range centered ∩ ends ⁻¹' U) =
      (n : ℝ≥0∞) * Measure.count (range transE ∩ U) := by
  let _ : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  have _ : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  have hpart : range centered ∩ ends ⁻¹' U =
      ⋃ y : (range transE ∩ U : Set EndpointPair), {x ∈ range centered | ends x = y.1} := by
    ext x; simp only [mem_inter_iff, mem_preimage, mem_iUnion, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨δ, rfl⟩, hxU⟩
      exact ⟨⟨transE δ, ⟨δ, rfl⟩, by rwa [hends_eq] at hxU⟩, ⟨δ, rfl⟩, hends_eq δ⟩
    · rintro ⟨⟨y, _, hyU⟩, hx, hxy⟩; exact ⟨hx, hxy ▸ hyU⟩
  have _ : Countable (range transE ∩ U : Set EndpointPair) :=
    ((Set.countable_range transE).mono inter_subset_left).to_subtype
  have hdisj : Pairwise (Disjoint on fun y : (range transE ∩ U : Set EndpointPair) ↦
      {x ∈ range centered | ends x = y.1}) := by
    intro y₁ y₂ hne; dsimp only [Function.onFun]; rw [Set.disjoint_left]
    rintro x ⟨_, h1⟩ ⟨_, h2⟩; exact hne (Subtype.ext (h1.symm.trans h2))
  have hmeas (y : (range transE ∩ U : Set EndpointPair)) :
      MeasurableSet {x ∈ range centered | ends x = y.1} :=
    ((Set.countable_range centered).mono
      (sep_subset (range centered) (fun x ↦ ends x = y.1))).measurableSet
  rw [hpart, measure_iUnion hdisj hmeas]
  have hfib (y : (range transE ∩ U : Set EndpointPair)) :
      Measure.count {x ∈ range centered | ends x = y.1} = (n : ℝ≥0∞) := by
    obtain ⟨δ₀, hδ₀⟩ := y.2.1
    let g_fib : Fin n → C(ℝ, Disk) := fun i ↦ centered (δ₀ * b ^ (i.1 : ℤ))
    have hfib_eq : {x ∈ range centered | ends x = y.1} =
        ⋃ i : Fin n, ({g_fib i} : Set C(ℝ, Disk)) := by
      ext x; simp only [mem_ofPred_eq, mem_iUnion, mem_singleton_iff]
      constructor
      · rintro ⟨⟨δ, rfl⟩, hx⟩
        rw [hends_eq, ← hδ₀] at hx
        obtain ⟨k, hk⟩ := (htrans_iff δ δ₀).mp hx
        have hδ_eq : δ = δ₀ * b ^ k := by rw [hk, mul_inv_cancel_left]
        let r : ℤ := k % (n : ℤ)
        have hr0 : 0 ≤ r := Int.emod_nonneg k (Int.natCast_ne_zero.mpr hn_pos.ne')
        have hr_lt : r < (n : ℤ) := Int.emod_lt_of_pos k (Int.natCast_pos.mpr hn_pos)
        refine ⟨⟨r.toNat, by omega⟩, ?_⟩
        change centered δ = centered (δ₀ * b ^ ((r.toNat : ℕ) : ℤ))
        rw [hδ_eq, Int.toNat_of_nonneg hr0]
        apply (hcent_bk δ₀ k r).mpr
        exact ⟨k / (n : ℤ), by have := Int.mul_ediv_add_emod k (n : ℤ); dsimp only [r]; linarith⟩
      · rintro ⟨i, rfl⟩
        exact ⟨⟨δ₀ * b ^ (i.1 : ℤ), rfl⟩, by
          rw [hends_eq, ← hδ₀]; exact (htrans_iff _ _).mpr ⟨(i.1 : ℤ), by group⟩⟩
    have hfib_inj : Function.Injective g_fib := fun i j hij ↦ by
      obtain ⟨t, ht⟩ := (hcent_bk δ₀ (i.1 : ℤ) (j.1 : ℤ)).mp hij
      have hlt₁ : (i.1 : ℤ) < (n : ℤ) := Int.ofNat_lt.mpr i.2
      have hlt₂ : (j.1 : ℤ) < (n : ℤ) := Int.ofNat_lt.mpr j.2
      have ht0 : t = 0 := by nlinarith
      have heq : (i.1 : ℤ) - (j.1 : ℤ) = 0 := by rw [ht, ht0, mul_zero]
      exact Fin.ext (by omega)
    have hfib_disj : Pairwise (Disjoint on fun i : Fin n ↦ ({g_fib i} : Set C(ℝ, Disk))) :=
      fun i j hne ↦ by
        dsimp only [Function.onFun]; exact disjoint_singleton.mpr (fun h ↦ hne (hfib_inj h))
    rw [hfib_eq, measure_iUnion hfib_disj (fun _ ↦ measurableSet_singleton _)]
    simp
  simp_rw [hfib]
  rw [count_countable_eq_tsum_one ((Set.countable_range transE).mono inter_subset_left),
    ← ENNReal.tsum_mul_left]; simp

end GrassmannianYangyang.Provider.OrbitalCurrent
