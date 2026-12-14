module

public import Mathlib.Dynamics.Flow
public import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
public import Mathlib.MeasureTheory.Measure.Count
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Counting hits of transverse flow slices

Compare a measured flow-box strip with the time spent in it by each
trajectory. Countable partitions then assemble local hit measures into the
global visit count and, for unique hits, into a marginal along the base.
The angle lemmas give the unoriented density and its arclength marginal.
-/

public noncomputable section

open Filter Function MeasureTheory Module Set
open scoped ENNReal Topology

namespace GrassmannianYangyang.Library.Measures.TransverseCounting

private def stripTimes {Q Z : Type*} [TopologicalSpace Z] (Φ : Flow ℝ Z)
    (σ : Q → Z) (A : Set Q) (J : Set ℝ) (line : ℝ → Z) : Set ℝ :=
  {t | ∃ q ∈ A, ∃ u ∈ J, line t = Φ u (σ q)}

/-- Subtracting the flow-box time from a point in a strip recovers a hit of its slice. -/
private theorem slice_hit_of_strip_time {Q Z : Type*} [TopologicalSpace Z]
    (Φ : Flow ℝ Z) (σ : Q → Z) (line : ℝ → Z)
    (hline : ∀ t u : ℝ, line (t + u) = Φ u (line t)) {q : Q} {t u : ℝ}
    (h : line t = Φ u (σ q)) : line (t - u) = σ q := by
  rw [sub_eq_add_neg, hline, h, ← Φ.map_add, neg_add_cancel, Flow.map_zero_apply]

/-- A lifted trajectory that hits an orbit-injective slice spends a translated copy
of the local time window in its corresponding flow-box strip. -/
private theorem strip_times_eq_translate {Q Z : Type*} [TopologicalSpace Z]
    (Φ : Flow ℝ Z) (σ : Q → Z) {A : Set Q} (J : Set ℝ) (line : ℝ → Z)
    (hline : ∀ t u : ℝ, line (t + u) = Φ u (line t))
    (hinj : ∀ q ∈ A, ∀ q' ∈ A, ∀ v : ℝ, Φ v (σ q) = σ q' → q = q' ∧ v = 0)
    {q₀ : Q} (hq₀ : q₀ ∈ A) {t₀ : ℝ} (ht₀ : line t₀ = σ q₀) :
    stripTimes Φ σ A J line = (fun u ↦ t₀ + u) '' J := by
  ext t
  constructor
  · rintro ⟨q, hq, u, hu, hhit⟩
    have hc : Φ (t - u - t₀) (σ q₀) = σ q := by
      rw [← ht₀, ← hline, add_sub_cancel, slice_hit_of_strip_time Φ σ line hline hhit]
    exact ⟨u, hu, by linarith [(hinj q₀ hq₀ q hq _ hc).2]⟩
  · rintro ⟨u, hu, rfl⟩
    exact ⟨q₀, hq₀, u, hu, by rw [hline, ht₀]⟩

/-- A trajectory that never hits the slice has an empty time section in its strip. -/
private theorem strip_times_eq_empty {Q Z : Type*} [TopologicalSpace Z]
    (Φ : Flow ℝ Z) (σ : Q → Z) (A : Set Q) (J : Set ℝ) (line : ℝ → Z)
    (hline : ∀ t u : ℝ, line (t + u) = Φ u (line t))
    (hmiss : ¬ ∃ q ∈ A, ∃ t : ℝ, line t = σ q) :
    stripTimes Φ σ A J line = ∅ := by
  refine Set.eq_empty_iff_forall_notMem.mpr fun t h ↦ ?_
  obtain ⟨q, hq, u, -, hhit⟩ := h
  exact hmiss ⟨q, hq, t - u, slice_hit_of_strip_time Φ σ line hline hhit⟩

/-- A measurable strip whose time sections all have the same positive length on the
hit set gives both measurability and the product-volume identity for that hit set. -/
private theorem crossing_strip_measure {P : Type*} [MeasurableSpace P] (τ : Measure P)
    {strip : Set (P × ℝ)} (hstrip : MeasurableSet strip) {hits : Set P}
    {length : ℝ≥0∞} (hpos : length ≠ 0)
    (hfiber : ∀ c : P, volume (Prod.mk c ⁻¹' strip) = hits.indicator (fun _ ↦ length) c) :
    MeasurableSet hits ∧ τ.prod (volume : Measure ℝ) strip = length * τ hits := by
  classical
  have hmeas := measurable_measure_prodMk_left (ν := (volume : Measure ℝ)) hstrip
  have heq : hits = (fun c ↦ volume (Prod.mk c ⁻¹' strip)) ⁻¹' ({length} : Set ℝ≥0∞) := by
    ext c
    rw [mem_preimage, mem_singleton_iff, hfiber c]
    by_cases hc : c ∈ hits
    · simp [hc]
    · simp [hc, Ne.symm hpos]
  have hhits : MeasurableSet hits := heq ▸ hmeas (measurableSet_singleton length)
  refine ⟨hhits, ?_⟩
  rw [Measure.prod_apply hstrip]
  simp_rw [hfiber]
  exact lintegral_indicator_const hhits length

/-- A measurable flow-box strip computes the mass of the paths that hit its
orbit-injective slice. Invalid lifts are excluded from the hits, even on null sets. -/
private theorem crossing_phase_hit_measure
    {P Q Z W : Type*} [MeasurableSpace P] [TopologicalSpace Z]
    [MeasurableSpace Z] [MeasurableSpace W]
    (τ : Measure P) (ρ : Measure Z) (Φ : Flow ℝ Z) (σ : Q → Z)
    (eval : P × ℝ → W) (heval : Measurable eval)
    (val : Z → W) (hval : MeasurableEmbedding val)
    (hmap : (τ.prod (volume : Measure ℝ)).map eval = ρ.map val)
    (valid : Set P) (hvalid : MeasurableSet valid) (hfull : ∀ᵐ c ∂τ, c ∈ valid)
    (horbit : ∀ c ∈ valid, ∃ z : Z, ∀ t : ℝ, eval (c, t) = val (Φ t z))
    (A : Set Q) (J : Set ℝ) (hJ : (volume : Measure ℝ) J ≠ 0)
    (hinj : ∀ q ∈ A, ∀ q' ∈ A, ∀ t : ℝ, Φ t (σ q) = σ q' → q = q' ∧ t = 0)
    (hbox : MeasurableSet ((fun z : Q × ℝ ↦ Φ z.2 (σ z.1)) '' (A ×ˢ J))) :
    let hits := {c ∈ valid | ∃ q ∈ A, ∃ t : ℝ, eval (c, t) = val (σ q)}
    MeasurableSet hits ∧ ρ ((fun z : Q × ℝ ↦ Φ z.2 (σ z.1)) '' (A ×ˢ J)) =
      (volume : Measure ℝ) J * τ hits := by
  classical
  let box := (fun z : Q × ℝ ↦ Φ z.2 (σ z.1)) '' (A ×ˢ J)
  let strip := (valid ×ˢ (univ : Set ℝ)) ∩ eval ⁻¹' (val '' box)
  have hboxImage := hval.measurableSet_image.mpr hbox
  have hstrip : MeasurableSet strip := (hvalid.prod MeasurableSet.univ).inter (heval hboxImage)
  intro hits
  have hfiber (c : P) : (volume : Measure ℝ) (Prod.mk c ⁻¹' strip) =
      hits.indicator (fun _ ↦ (volume : Measure ℝ) J) c := by
    by_cases hc : c ∈ valid
    · obtain ⟨z, hz⟩ := horbit c hc
      have hf : Prod.mk c ⁻¹' strip = stripTimes Φ σ A J (fun t ↦ Φ t z) := by
        ext t
        change ((c, t) ∈ valid ×ˢ (univ : Set ℝ) ∧ eval (c, t) ∈ val '' box) ↔ _
        rw [hz]
        constructor
        · rintro ⟨_, y, ⟨⟨q, u⟩, ⟨hq, hu⟩, rfl⟩, hy⟩
          exact ⟨q, hq, u, hu, (hval.injective hy).symm⟩
        · rintro ⟨q, hq, u, hu, huq⟩
          exact ⟨⟨hc, mem_univ _⟩, Φ u (σ q), ⟨(q, u), ⟨hq, hu⟩, rfl⟩,
            congrArg val huq.symm⟩
      have heq : c ∈ hits ↔ ∃ q ∈ A, ∃ t : ℝ, Φ t z = σ q := by
        constructor
        · rintro ⟨_, q, hq, t, h⟩
          exact ⟨q, hq, t, hval.injective ((hz t).symm.trans h)⟩
        · rintro ⟨q, hq, t, h⟩
          exact ⟨hc, q, hq, t, (hz t).trans (congrArg val h)⟩
      have hline (t u : ℝ) : Φ (t + u) z = Φ u (Φ t z) := by rw [add_comm, Φ.map_add]
      rw [hf]
      by_cases hh : c ∈ hits
      · obtain ⟨q, hq, t, ht⟩ := heq.mp hh
        rw [strip_times_eq_translate Φ σ J _ hline hinj hq ht, indicator_of_mem hh]
        let f := MeasurableEquiv.addLeft t
        have hpres : (volume : Measure ℝ).map f = volume :=
          (measurePreserving_add_left (volume : Measure ℝ) t).map_eq
        calc
          (volume : Measure ℝ) (f '' J) = ((volume : Measure ℝ).map f) (f '' J) := by
            rw [hpres]
          _ = volume J := by
            rw [f.measurableEmbedding.map_apply, Set.preimage_image_eq _ f.injective]
      · rw [strip_times_eq_empty Φ σ A J _ hline (mt heq.mpr hh), indicator_of_notMem hh,
          measure_empty]
    · have hh : c ∉ hits := fun h ↦ hc h.1
      have hf : Prod.mk c ⁻¹' strip = ∅ :=
        Set.eq_empty_iff_forall_notMem.mpr fun _ h ↦ hc h.1.1
      rw [hf, measure_empty, indicator_of_notMem hh]
  have hstripMass : ρ box = τ.prod (volume : Measure ℝ) strip := by
    calc
      ρ box = (ρ.map val) (val '' box) := by
        rw [hval.map_apply, Set.preimage_image_eq _ hval.injective]
      _ = (τ.prod (volume : Measure ℝ)) (eval ⁻¹' (val '' box)) := by
        rw [← hmap, Measure.map_apply heval hboxImage]
      _ = (τ.prod (volume : Measure ℝ)) strip := by
        apply measure_congr
        filter_upwards [Measure.quasiMeasurePreserving_fst.ae hfull] with c hc
        exact ⟨fun h ↦ ⟨⟨hc, mem_univ _⟩, h⟩, fun h ↦ h.2⟩
  obtain ⟨hhits, heq⟩ := crossing_strip_measure τ hstrip hJ hfiber
  exact ⟨hhits, hstripMass.trans heq⟩

/-- Integrating a count of disjoint, at-most-singleton visit pieces is summing
the measures of their measurable hit sets. -/
private theorem crossing_count_disjoint {P Z : Type*} [MeasurableSpace P] [MeasurableSpace Z]
    [MeasurableSingletonClass Z] (τ : Measure P) (visits : ℕ → P → Set Z)
    (hits : ℕ → Set P) (hmeas : ∀ n, MeasurableSet (hits n))
    (hdisj : ∀ c, Pairwise (fun i j ↦ Disjoint (visits i c) (visits j c)))
    (hfound : ∀ n c, c ∈ hits n → ∃ z, visits n c = {z})
    (hmissed : ∀ n c, c ∉ hits n → visits n c = ∅) :
    Measurable (fun c ↦ Measure.count (⋃ n, visits n c)) ∧
      (∫⁻ c, Measure.count (⋃ n, visits n c) ∂τ) = ∑' n, τ (hits n) := by
  classical
  have hcount (c : P) (n : ℕ) : Measure.count (visits n c) = (hits n).indicator 1 c := by
    by_cases hc : c ∈ hits n
    · obtain ⟨z, hz⟩ := hfound n c hc
      rw [hz, indicator_of_mem hc, Measure.count_singleton]
      rfl
    · simp [hmissed n c hc, hc]
  have heq (c : P) : Measure.count (⋃ n, visits n c) = ∑' n, (hits n).indicator 1 c := by
    have hsets (n : ℕ) : MeasurableSet (visits n c) := by
      by_cases hc : c ∈ hits n
      · obtain ⟨z, hz⟩ := hfound n c hc
        rw [hz]
        exact measurableSet_singleton z
      · simp [hmissed n c hc]
    rw [measure_iUnion (hdisj c) hsets]
    simp_rw [hcount]
  have hcomp (n : ℕ) : Measurable ((hits n).indicator (1 : P → ℝ≥0∞)) :=
    measurable_const.indicator (hmeas n)
  simp_rw [heq]
  refine ⟨Measurable.tsum hcomp, ?_⟩
  rw [lintegral_tsum (fun n ↦ (hcomp n).aemeasurable)]
  simp only [lintegral_indicator_one (hmeas _)]

/-- The transverse law on a countable partition follows from its laws on the
orbit-injective pieces. A visit may be recorded without its angle because the
phase and arclength coordinate determine that angle. -/
private theorem crossing_count_partition
    {P Q R W : Type*} [MeasurableSpace P] [MeasurableSpace Q]
    [MeasurableSpace R] [MeasurableSingletonClass R]
    (τ : Measure P) (μ : Measure Q) (valid : Set P)
    (eval : P × ℝ → W) (σ : Q → W) (base : Q → R)
    (A : ℕ → Set Q) (hm : ∀ i, MeasurableSet (A i))
    (hd : Pairwise fun i j ↦ Disjoint (A i) (A j))
    (hangle : ∀ q ∈ ⋃ i, A i, ∀ q' ∈ ⋃ i, A i,
      base q = base q' → σ q = σ q' → q = q')
    (huniq : ∀ i (c : P), c ∈ valid → ∀ (q : Q), q ∈ A i → ∀ (t : ℝ),
      eval (c, t) = σ q → ∀ (q' : Q), q' ∈ A i → ∀ (t' : ℝ),
        eval (c, t') = σ q' → q = q' ∧ t = t')
    (hlocal : ∀ i, let hits := {c ∈ valid | ∃ q ∈ A i, ∃ t : ℝ, eval (c, t) = σ q}
      MeasurableSet hits ∧ τ hits = μ (A i)) :
    let visits : P → Set (R × ℝ) := fun c ↦ {z | c ∈ valid ∧
      ∃ q ∈ ⋃ i, A i, base q = z.1 ∧ eval (c, z.2) = σ q}
    Measurable (fun c ↦ Measure.count (visits c)) ∧
      (∫⁻ c, Measure.count (visits c) ∂τ) = μ (⋃ i, A i) := by
  let visits (i : ℕ) (c : P) : Set (R × ℝ) := {z | c ∈ valid ∧
    ∃ q ∈ A i, base q = z.1 ∧ eval (c, z.2) = σ q}
  let hits (i : ℕ) : Set P := {c ∈ valid | ∃ q ∈ A i, ∃ t : ℝ, eval (c, t) = σ q}
  have hdisj (c : P) : Pairwise fun i j ↦ Disjoint (visits i c) (visits j c) := by
    intro i j hij
    refine Set.disjoint_left.mpr ?_
    rintro z ⟨_, q, hq, heq, ht⟩ ⟨_, q', hq', heq', ht'⟩
    have he : q = q' := hangle q (mem_iUnion_of_mem i hq) q' (mem_iUnion_of_mem j hq')
      (heq.trans heq'.symm) (ht.symm.trans ht')
    exact Set.disjoint_left.mp (hd hij) hq (he.symm ▸ hq')
  have hfound (i : ℕ) (c : P) (hc : c ∈ hits i) : ∃ z, visits i c = {z} := by
    obtain ⟨hvalid, q, hq, t, ht⟩ := hc
    refine ⟨(base q, t), Set.Subset.antisymm ?_ ?_⟩
    · rintro z ⟨_, q', hq', hbase, ht'⟩
      obtain ⟨rfl, ht₀⟩ := huniq i c hvalid q hq t ht q' hq' z.2 ht'
      exact Set.mem_singleton_iff.mpr (Prod.ext hbase.symm ht₀.symm)
    · rintro z (rfl : z = _)
      exact ⟨hvalid, q, hq, rfl, ht⟩
  have hmissed (i : ℕ) (c : P) (hc : c ∉ hits i) : visits i c = ∅ := by
    refine Set.eq_empty_iff_forall_notMem.mpr ?_
    rintro z ⟨hvalid, q, hq, _, ht⟩
    exact hc ⟨hvalid, q, hq, z.2, ht⟩
  intro allVisits
  have hVisits (c : P) : allVisits c = ⋃ i, visits i c := by
    ext z
    constructor
    · rintro ⟨hc, q, hq, hbase, ht⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hq
      exact mem_iUnion_of_mem i ⟨hc, q, hi, hbase, ht⟩
    · intro hz
      obtain ⟨i, hc, q, hq, hbase, ht⟩ := mem_iUnion.mp hz
      exact ⟨hc, q, mem_iUnion_of_mem i hq, hbase, ht⟩
  simp_rw [hVisits]
  obtain ⟨hmeas, heq⟩ := crossing_count_disjoint τ visits hits (fun i ↦ (hlocal i).1)
    hdisj hfound hmissed
  refine ⟨hmeas, heq.trans ?_⟩
  calc
    (∑' i, τ (hits i)) = ∑' i, μ (A i) := tsum_congr fun i ↦ (hlocal i).2
    _ = μ (⋃ i, A i) := (measure_iUnion hd hm).symm

/-- A local flow box around a free point can be shrunk to a slice with no second
orbit hit when the return times in the original box are uniformly bounded. -/
private theorem exists_orbit_injective_slice {P Z : Type*} [TopologicalSpace P]
    [TopologicalSpace Z] [T2Space Z] (Φ : Flow ℝ Z) (σ : P → Z) (hσ : Continuous σ)
    (x₀ : P) {ε R : ℝ} (hε : 0 < ε)
    (hbox : InjOn (fun q : P × ℝ ↦ Φ q.2 (σ q.1)) (univ ×ˢ Ioo (-ε) ε))
    (hfree : ∀ t : ℝ, Φ t (σ x₀) = σ x₀ → t = 0)
    (hbound : ∀ (x y : P) (t : ℝ), Φ t (σ x) = σ y → t ∈ Icc (-R) R) :
    ∃ U : Set P, IsOpen U ∧ x₀ ∈ U ∧
      ∀ x ∈ U, ∀ y ∈ U, ∀ t : ℝ, Φ t (σ x) = σ y → x = y ∧ t = 0 := by
  let K := Icc (-R) R \ Ioo (-ε) ε
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_Icc.diff isOpen_Ioo)
  let bad : Set ((P × P) × K) := {q | Φ q.2.val (σ q.1.1) = σ q.1.2}
  have hbad : IsClosed bad := isClosed_eq
    (Φ.cont'.comp ((continuous_subtypeVal.comp continuous_snd).prodMk
      (hσ.comp (continuous_fst.comp continuous_fst))))
    (hσ.comp (continuous_snd.comp continuous_fst))
  have hnot : (x₀, x₀) ∉ Prod.fst '' bad := by
    rintro ⟨⟨⟨x, y⟩, t⟩, h, hxy⟩
    have hx : x = x₀ := congrArg Prod.fst hxy
    have hy : y = x₀ := congrArg Prod.snd hxy
    subst x y
    have hzero := hfree t.val h
    exact t.property.2 (hzero.symm ▸ (show (0 : ℝ) ∈ Ioo (-ε) ε from ⟨neg_lt_zero.mpr hε, hε⟩))
  have hproj : IsClosed (Prod.fst '' bad) := isClosedMap_fst_of_compactSpace bad hbad
  obtain ⟨U, V, hU, hxU, hV, hxV, hUV⟩ :=
    mem_nhds_prod_iff'.mp (hproj.isOpen_compl.mem_nhds hnot)
  refine ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, ?_⟩
  intro x hx y hy t hhit
  have ht : t ∈ Ioo (-ε) ε := by
    by_contra htn
    have hbad' : (x, y) ∈ Prod.fst '' bad := ⟨((x, y), ⟨t, hbound x y t hhit, htn⟩), hhit, rfl⟩
    exact hUV (show (x, y) ∈ U ×ˢ V from ⟨hx.1, hy.2⟩) hbad'
  have hbox' : (x, t) = (y, 0) := hbox ⟨mem_univ _, ht⟩
    ⟨mem_univ _, neg_lt_zero.mpr hε, hε⟩ (by simpa using hhit)
  exact ⟨congrArg Prod.fst hbox', congrArg Prod.snd hbox'⟩

/-- An injective flow box over an open slice contains an open orbit-injective
subslice when return times over compact subsets of the base are bounded. -/
private theorem exists_orbit_injective_subslice {Q Z X : Type*}
    [TopologicalSpace Q] [LocallyCompactSpace Q] [TopologicalSpace Z] [T2Space Z]
    [TopologicalSpace X] (Φ : Flow ℝ Z) (σ : Q → Z) (proj : Z → X) (hproj : Continuous proj)
    {V : Set Q} (hV : IsOpen V) (q₀ : Q) (hq₀ : q₀ ∈ V) (hσ : ContinuousOn σ V)
    {ε : ℝ} (hε : 0 < ε)
    (hbox : InjOn (fun q : Q × ℝ ↦ Φ q.2 (σ q.1)) (V ×ˢ Ioo (-ε) ε))
    (hfree : ∀ t : ℝ, Φ t (σ q₀) = σ q₀ → t = 0)
    (hproper : ∀ K : Set X, IsCompact K → ∃ R : ℝ, ∀ (z : Z) (t : ℝ),
      proj z ∈ K → proj (Φ t z) ∈ K → |t| ≤ R) :
    ∃ U : Set Q, IsOpen U ∧ q₀ ∈ U ∧ U ⊆ V ∧
      ∀ x ∈ U, ∀ y ∈ U, ∀ t : ℝ, Φ t (σ x) = σ y → x = y ∧ t = 0 := by
  obtain ⟨K, hK, hKq, hKV⟩ := exists_compact_subset hV hq₀
  let baseK := (proj ∘ σ) '' K
  have hbaseK : IsCompact baseK :=
    hK.image_of_continuousOn (hproj.comp_continuousOn (hσ.mono hKV))
  obtain ⟨R, hR⟩ := hproper baseK hbaseK
  let σK : K → Z := fun q ↦ σ q
  let k₀ : K := ⟨q₀, interior_subset hKq⟩
  have hσK : Continuous σK := continuousOn_iff_continuous_domRestrict.mp (hσ.mono hKV)
  have hboxK : InjOn (fun q : K × ℝ ↦ Φ q.2 (σK q.1)) (univ ×ˢ Ioo (-ε) ε) := by
    intro x hx y hy he
    have heq := hbox (x₁ := (x.1.val, x.2)) (x₂ := (y.1.val, y.2))
      ⟨hKV x.1.property, hx.2⟩ ⟨hKV y.1.property, hy.2⟩ he
    exact Prod.ext (Subtype.ext (congrArg (fun q : Q × ℝ ↦ q.1) heq))
      (congrArg (fun q : Q × ℝ ↦ q.2) heq)
  have hbound (x y : K) (t : ℝ) (ht : Φ t (σK x) = σK y) : t ∈ Icc (-R) R := by
    apply abs_le.mp
    refine hR (σK x) t ⟨x.val, x.property, rfl⟩ ?_
    rw [ht]
    exact ⟨y.val, y.property, rfl⟩
  obtain ⟨W, hW, hWq, hu⟩ :=
    exists_orbit_injective_slice Φ σK hσK k₀ hε hboxK hfree hbound
  obtain ⟨W', hW', he⟩ := isOpen_induced_iff.mp hW
  refine ⟨W' ∩ interior K, hW'.inter isOpen_interior, ⟨?_, hKq⟩,
    fun _ h ↦ hKV (interior_subset h.2), ?_⟩
  · change k₀ ∈ Subtype.val ⁻¹' W'
    rwa [he]
  · intro x hx y hy t ht
    let xK : K := ⟨x, interior_subset hx.2⟩
    let yK : K := ⟨y, interior_subset hy.2⟩
    have hxK : xK ∈ W := he ▸ hx.1
    have hyK : yK ∈ W := he ▸ hy.1
    obtain ⟨hxy, hz⟩ := hu xK hxK yK hyK t ht
    exact ⟨congrArg Subtype.val hxy, hz⟩

/-- Pass from a measured flow box to a local transverse law by restricting
to a slice with unique orbit hits and cancelling the length of a time interval. -/
theorem measured_crossing_slice {P Q Z W X : Type*}
    [MeasurableSpace P] [TopologicalSpace Q] [LocallyCompactSpace Q] [MeasurableSpace Q]
    [TopologicalSpace Z] [T2Space Z] [MeasurableSpace Z] [MeasurableSpace W]
    [TopologicalSpace X]
    (τ : Measure P) (ρ : Measure Z) (μ : Measure Q) (Φ : Flow ℝ Z) (σ : Q → Z)
    (proj : Z → X) (hproj : Continuous proj)
    (eval : P × ℝ → W) (heval : Measurable eval)
    (val : Z → W) (hval : MeasurableEmbedding val)
    (hmap : (τ.prod (volume : Measure ℝ)).map eval = ρ.map val)
    (valid : Set P) (hvalid : MeasurableSet valid) (hfull : ∀ᵐ c ∂τ, c ∈ valid)
    (horbit : ∀ c ∈ valid, ∃ z : Z, ∀ t : ℝ, eval (c, t) = val (Φ t z))
    {V : Set Q} (hV : IsOpen V) (q₀ : Q) (hq₀ : q₀ ∈ V) {ε : ℝ} (hε : 0 < ε)
    (hfree : ∀ t : ℝ, Φ t (σ q₀) = σ q₀ → t = 0)
    (hproper : ∀ K : Set X, IsCompact K → ∃ R : ℝ, ∀ (z : Z) (t : ℝ),
      proj z ∈ K → proj (Φ t z) ∈ K → |t| ≤ R)
    (hcont : ContinuousOn (fun q : Q × ℝ ↦ Φ q.2 (σ q.1)) (V ×ˢ Ioo (-ε) ε))
    (hinj : InjOn (fun q : Q × ℝ ↦ Φ q.2 (σ q.1)) (V ×ˢ Ioo (-ε) ε))
    (hmass : ∀ (A : Set Q) (J : Set ℝ), MeasurableSet A → A ⊆ V →
      MeasurableSet J → J ⊆ Ioo (-ε) ε →
        let box := (fun q : Q × ℝ ↦ Φ q.2 (σ q.1)) '' (A ×ˢ J)
        MeasurableSet box ∧ ρ box = (volume : Measure ℝ) J * μ A) :
    ∃ U : Set Q, IsOpen U ∧ q₀ ∈ U ∧ U ⊆ V ∧
      (∀ x ∈ U, ∀ y ∈ U, ∀ t : ℝ, Φ t (σ x) = σ y → x = y ∧ t = 0) ∧
      ∀ A : Set Q, MeasurableSet A → A ⊆ U →
        let hits := {c ∈ valid | ∃ x ∈ A, ∃ t : ℝ, eval (c, t) = val (σ x)}
        MeasurableSet hits ∧ τ hits = μ A := by
  have hz : (0 : ℝ) ∈ Ioo (-ε) ε := ⟨neg_lt_zero.mpr hε, hε⟩
  have hσ : ContinuousOn σ V := by
    have hzero := hcont.comp (continuous_id.prodMk continuous_const).continuousOn
      (show MapsTo (fun q : Q ↦ (q, (0 : ℝ))) V (V ×ˢ Ioo (-ε) ε) from fun _ hq ↦ ⟨hq, hz⟩)
    refine hzero.congr (fun q _ ↦ ?_)
    change σ q = Φ 0 (σ q)
    rw [Flow.map_zero_apply]
  obtain ⟨U, ho, hq, hUV, hu⟩ :=
    exists_orbit_injective_subslice Φ σ proj hproj hV q₀ hq₀ hσ hε hinj hfree hproper
  refine ⟨U, ho, hq, hUV, hu, ?_⟩
  intro A hA hAU
  let J := Ioo (0 : ℝ) ε
  have hJ : J ⊆ Ioo (-ε) ε := Ioo_subset_Ioo_left (neg_nonpos.mpr hε.le)
  have hvol : (volume : Measure ℝ) J = ENNReal.ofReal ε := by simp [J, Real.volume_Ioo]
  have hvol₀ : (volume : Measure ℝ) J ≠ 0 := by rw [hvol]; exact ENNReal.ofReal_ne_zero_iff.mpr hε
  have hvol_top : (volume : Measure ℝ) J ≠ ⊤ := hvol ▸ ENNReal.ofReal_ne_top
  obtain ⟨hbox, hρ⟩ := hmass A J hA (hAU.trans hUV) measurableSet_Ioo hJ
  obtain ⟨hhit, heq⟩ := crossing_phase_hit_measure τ ρ Φ σ eval heval val hval hmap valid hvalid
    hfull horbit A J hvol₀ (fun x hx y hy ↦ hu x (hAU hx) y (hAU hy)) hbox
  refine ⟨hhit, ?_⟩
  have he : (volume : Measure ℝ) J * τ _ = (volume : Measure ℝ) J * μ A := heq.symm.trans hρ
  have hc := congrArg (fun z : ℝ≥0∞ ↦ ((volume : Measure ℝ) J)⁻¹ * z) he
  simpa only [← mul_assoc, ENNReal.inv_mul_cancel hvol₀ hvol_top, one_mul] using hc

/-- Local hit laws on open orbit-injective slices determine the global law on
any Borel restriction of the arclength and angle parameters. -/
theorem crossing_count_open_cover {P Q R W : Type*}
    [MeasurableSpace P] [TopologicalSpace Q] [SecondCountableTopology Q]
    [MeasurableSpace Q] [BorelSpace Q] [MeasurableSpace R] [MeasurableSingletonClass R]
    (τ : Measure P) (μ : Measure Q) (valid : Set P)
    (eval : P × ℝ → W) (σ : Q → W) (base : Q → R)
    (D S : Set Q) (hD : D.Nonempty) (hS : MeasurableSet S)
    (hangle : ∀ q ∈ D, ∀ q' ∈ D, base q = base q' → σ q = σ q' → q = q')
    (hloc : ∀ q ∈ D, ∃ U : Set Q, IsOpen U ∧ q ∈ U ∧ U ⊆ D ∧
      (∀ c ∈ valid, ∀ x ∈ U, ∀ t : ℝ, eval (c, t) = σ x →
        ∀ y ∈ U, ∀ t' : ℝ, eval (c, t') = σ y → x = y ∧ t = t') ∧
      ∀ A : Set Q, MeasurableSet A → A ⊆ U →
        let hits := {c ∈ valid | ∃ x ∈ A, ∃ t : ℝ, eval (c, t) = σ x}
        MeasurableSet hits ∧ τ hits = μ A) :
    let visits : P → Set (R × ℝ) := fun c ↦ {z | c ∈ valid ∧
      ∃ q ∈ S ∩ D, base q = z.1 ∧ eval (c, z.2) = σ q}
    Measurable (fun c ↦ Measure.count (visits c)) ∧
      (∫⁻ c, Measure.count (visits c) ∂τ) = μ (S ∩ D) := by
  classical
  choose U ho hmem hsub huniq hhit using fun q : D ↦ hloc q q.property
  have hcover : (⋃ q : D, U q) = D := by
    refine iUnion_subset hsub |>.antisymm ?_
    exact fun q hq ↦ mem_iUnion_of_mem ⟨q, hq⟩ (hmem ⟨q, hq⟩)
  obtain ⟨T, hT, heq⟩ := TopologicalSpace.isOpen_iUnion_countable U ho
  rw [hcover] at heq
  obtain ⟨q, hq⟩ := hD
  have hTne : T.Nonempty := by
    obtain ⟨x, hx⟩ := mem_iUnion.mp (heq.symm ▸ hq)
    exact ⟨x, (mem_iUnion.mp hx).choose⟩
  obtain ⟨f, hf⟩ := hT.exists_eq_range hTne
  have hfcover : (⋃ i, U (f i)) = D := by
    rw [← biUnion_range, ← hf, heq]
  let A (i : ℕ) := disjointed (fun j ↦ S ∩ U (f j)) i
  have hA (i : ℕ) : A i ⊆ S ∩ U (f i) := disjointed_le _ i
  have hAm (i : ℕ) : MeasurableSet (A i) :=
    MeasurableSet.disjointed (fun j ↦ hS.inter (ho (f j)).measurableSet) i
  have hUnion : ⋃ i, A i = S ∩ D := by
    rw [show (⋃ i, A i) = ⋃ i, S ∩ U (f i) from iUnion_disjointed, ← inter_iUnion, hfcover]
  have hAd : Pairwise fun i j ↦ Disjoint (A i) (A j) := disjoint_disjointed _
  have hU (i : ℕ) : A i ⊆ U (f i) := (hA i).trans inter_subset_right
  rw [← hUnion]
  refine crossing_count_partition τ μ valid eval σ base A hAm hAd ?_ ?_ ?_
  · rw [hUnion]
    exact fun q hq q' hq' ↦ hangle q hq.2 q' hq'.2
  · intro i c hc x hx t ht y hy t' ht'
    exact huniq (f i) c hc x (hU i hx) t ht y (hU i hy) t' ht'
  · exact fun i ↦ hhit (f i) (A i) (hAm i) (hU i)

/-- The local restriction of a hit law determines its mass on every Borel
arclength set when each path has at most one hit. -/
theorem crossing_arclength_glue {P : Type*} [MeasurableSpace P]
    (τ : Measure P) (hit : P → ℝ → Prop) (k : ℝ≥0∞)
    (huniq : ∀ c : P, {s | hit c s}.Subsingleton)
    (hloc : ∀ s : ℝ, ∃ U : Set ℝ, IsOpen U ∧ s ∈ U ∧
      ∀ A : Set ℝ, MeasurableSet A → A ⊆ U →
        NullMeasurableSet {c | ∃ t ∈ A, hit c t} τ ∧ τ {c | ∃ t ∈ A, hit c t} = k * volume A)
    (S : Set ℝ) (hS : MeasurableSet S) : τ {c | ∃ t ∈ S, hit c t} = k * volume S := by
  classical
  choose U ho hmem hlocal using hloc
  obtain ⟨T, hT, hcover⟩ := TopologicalSpace.countable_cover_nhds
    (fun s ↦ (ho s).mem_nhds (hmem s))
  have hTne : T.Nonempty := by
    obtain ⟨s, hs⟩ := mem_iUnion.mp (show (0 : ℝ) ∈ ⋃ s ∈ T, U s from hcover ▸ mem_univ 0)
    exact ⟨s, (mem_iUnion.mp hs).choose⟩
  obtain ⟨f, hf⟩ := hT.exists_eq_range hTne
  have hfc : (⋃ i, U (f i)) = univ := by rw [← biUnion_range, ← hf, hcover]
  let A (i : ℕ) := disjointed (fun j ↦ S ∩ U (f j)) i
  have hA (i : ℕ) : A i ⊆ S ∩ U (f i) := disjointed_le _ i
  have hAm (i : ℕ) : MeasurableSet (A i) :=
    MeasurableSet.disjointed (fun j ↦ hS.inter (ho (f j)).measurableSet) i
  have hAs : ⋃ i, A i = S := by
    rw [show (⋃ i, A i) = ⋃ i, S ∩ U (f i) from iUnion_disjointed, ← inter_iUnion, hfc, inter_univ]
  let H (i : ℕ) := {c | ∃ s ∈ A i, hit c s}
  have hH (i : ℕ) := hlocal (f i) (A i) (hAm i) ((hA i).trans inter_subset_right)
  have hHd : Pairwise fun i j ↦ Disjoint (H i) (H j) := by
    intro i j hij
    apply Set.disjoint_left.mpr
    rintro c ⟨s, hs, hcs⟩ ⟨s', hs', hcs'⟩
    have he : s = s' := huniq c hcs hcs'
    exact Set.disjoint_left.mp (disjoint_disjointed _ hij) hs (he.symm ▸ hs')
  have hHs : {c | ∃ s ∈ S, hit c s} = ⋃ i, H i := by
    ext c
    simp_rw [← hAs, mem_iUnion]
    constructor
    · rintro ⟨s, ⟨i, hs⟩, hh⟩
      exact ⟨i, s, hs, hh⟩
    · rintro ⟨i, s, hs, hh⟩
      exact ⟨s, ⟨i, hs⟩, hh⟩
  rw [hHs, measure_iUnion₀ (fun i j hij ↦ (hHd hij).aedisjoint) (fun i ↦ (hH i).1)]
  calc
    (∑' i, τ (H i)) = ∑' i, k * volume (A i) := tsum_congr fun i ↦ (hH i).2
    _ = k * volume S := by
      rw [ENNReal.tsum_mul_left, ← measure_iUnion (disjoint_disjointed _) hAm, hAs]

/-- If visit counts are almost everywhere singleton or empty according to a hit
set, that set is null measurable and its mass is the integrated count. -/
theorem measure_of_ae_single_visits {P V : Type*} [MeasurableSpace P]
    [MeasurableSpace V] [MeasurableSingletonClass V]
    (τ : Measure P) (H : Set P) (visits : P → Set V)
    (hm : Measurable (fun c ↦ Measure.count (visits c)))
    (h : ∀ᵐ c ∂τ, (c ∈ H → ∃ q, visits c = {q}) ∧ (c ∉ H → visits c = ∅)) :
    NullMeasurableSet H τ ∧ (∫⁻ c, Measure.count (visits c) ∂τ) = τ H := by
  classical
  have he : (fun c ↦ Measure.count (visits c)) =ᵐ[τ] H.indicator (fun _ ↦ (1 : ℝ≥0∞)) := by
    filter_upwards [h] with c hc
    by_cases hH : c ∈ H
    · obtain ⟨q, hq⟩ := hc.1 hH
      rw [hq, Measure.count_singleton, indicator_of_mem hH]
    · rw [hc.2 hH, measure_empty, indicator_of_notMem hH]
  let H' := {c | Measure.count (visits c) = 1}
  have hH'm : MeasurableSet H' := hm (measurableSet_singleton 1)
  have hH'e : H' =ᵐ[τ] H := by
    filter_upwards [he] with c hc
    change Measure.count (visits c) = 1 ↔ c ∈ H
    rw [hc]
    by_cases hH : c ∈ H <;> simp [hH]
  have hnull := hH'm.nullMeasurableSet.congr hH'e
  refine ⟨hnull, ?_⟩
  rw [lintegral_congr_ae he, lintegral_indicator_const₀ hnull 1, one_mul]

/-- Off the tangent directions, the two coordinates in an orthonormal frame
pick out a unique oriented angle in the open full-period interval. -/
private theorem transverse_angle_existsUnique {x y : ℝ} (hunit : x ^ 2 + y ^ 2 = 1)
    (hy : y ≠ 0) :
    ∃! θ : ℝ, θ ∈ Ioo 0 (2 * Real.pi) ∧ θ ≠ Real.pi ∧ Real.cos θ = x ∧ Real.sin θ = y := by
  let _ : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  let z : ℂ := ⟨x, y⟩
  have hzsq : ‖z‖ ^ 2 = (1 : ℝ) ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    change x * x + y * y = _
    nlinarith
  have hnorm : ‖z‖ = 1 := by
    have hfact : (‖z‖ - 1) * (‖z‖ + 1) = 0 := by nlinarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp hfact).resolve_right (by positivity))
  have hz0 : z ≠ 0 := norm_ne_zero_iff.mp (by rw [hnorm]; norm_num)
  have hcos : Real.cos z.arg = x := by
    simpa [z, hnorm] using Complex.cos_arg hz0
  have hsin : Real.sin z.arg = y := by
    simpa [z, hnorm] using Complex.sin_arg z
  have harg : z.arg ≠ 0 := by
    intro hzero
    rw [hzero, Real.sin_zero] at hsin
    exact hy hsin.symm
  let θ := if 0 < z.arg then z.arg else z.arg + 2 * Real.pi
  have hθ : θ ∈ Ioo 0 (2 * Real.pi) ∧ Real.cos θ = x ∧ Real.sin θ = y := by
    have hlo := Complex.neg_pi_lt_arg z
    have hhi := Complex.arg_le_pi z
    by_cases h : 0 < z.arg
    · simpa only [θ, ite_eq_left h] using And.intro
        (show z.arg ∈ Ioo 0 (2 * Real.pi) from ⟨h, by linarith [Real.pi_pos]⟩) ⟨hcos, hsin⟩
    · have hn := lt_of_le_of_ne (le_of_not_gt h) harg
      rw [show θ = z.arg + 2 * Real.pi from ite_eq_right h,
        Real.cos_add_two_pi, Real.sin_add_two_pi]
      exact ⟨⟨by linarith [Real.pi_pos], by linarith⟩, hcos, hsin⟩
  have hθπ : θ ≠ Real.pi := by
    intro h
    have hsinθ := hθ.2.2
    rw [h, Real.sin_pi] at hsinθ
    exact hy hsinθ.symm
  refine ⟨θ, ⟨hθ.1, hθπ, hθ.2⟩, ?_⟩
  rintro ψ ⟨hψ, -, hψcos, hψsin⟩
  have heq : (ψ : Real.Angle) = θ :=
    Real.Angle.cos_sin_inj (hψcos.trans hθ.2.1.symm) (hψsin.trans hθ.2.2.symm)
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ioc (a := (0 : ℝ))
    (by simpa only [zero_add] using Ioo_subset_Ioc_self hψ)
    (by simpa only [zero_add] using Ioo_subset_Ioc_self hθ.1)).mp heq

/-- A unit vector different from both tangential directions has a unique
crossing angle in an orthonormal frame. -/
theorem transverse_angle_of_frame {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hdim : finrank ℝ E = 2) {u n w : E} (hu : ‖u‖ = 1) (hn : ‖n‖ = 1)
    (hun : inner ℝ u n = 0) (hw : ‖w‖ = 1) (hwu : w ≠ u) (hwn : w ≠ -u) :
    ∃! θ : ℝ, θ ∈ Ioo 0 (2 * Real.pi) ∧ θ ≠ Real.pi ∧
      w = Real.cos θ • u + Real.sin θ • n := by
  have hnu : inner ℝ n u = 0 := (real_inner_comm _ _).trans hun
  let frame : Fin 2 → E := ![u, n]
  have hortho : Orthonormal ℝ frame := by
    rw [orthonormal_iff_ite]
    intro i j
    fin_cases i <;> fin_cases j <;> simp [frame, hu, hn, hun, hnu]
  let basis := basisOfOrthonormalOfCardEqFinrank hortho (Fintype.card_fin 2 |>.trans hdim.symm)
  have hb (i : Fin 2) : basis i = frame i :=
    congrFun (coe_basisOfOrthonormalOfCardEqFinrank hortho _) i
  let x := basis.repr w 0
  let y := basis.repr w 1
  have hwrepr : w = x • u + y • n := by
    have he := basis.sum_repr w
    rw [Fin.sum_univ_two, hb 0, hb 1] at he
    exact he.symm
  have hcoord (a b : ℝ) :
      inner ℝ u (a • u + b • n) = a ∧ inner ℝ n (a • u + b • n) = b := by
    simp [inner_add_right, real_inner_smul_right, hu, hn, hun, hnu]
  have hxy : x ^ 2 + y ^ 2 = 1 := by
    have hdot : inner ℝ u w = x ∧ inner ℝ n w = y := by
      rw [hwrepr]
      exact hcoord x y
    calc
      x ^ 2 + y ^ 2 = inner ℝ (x • u + y • n) w := by
        rw [inner_add_left, real_inner_smul_left, real_inner_smul_left,
          hdot.1, hdot.2, pow_two, pow_two]
      _ = inner ℝ w w := by rw [← hwrepr]
      _ = 1 := by rw [real_inner_self_eq_norm_sq, hw, one_pow]
  have hy : y ≠ 0 := by
    intro hz
    have hsign : (x - 1) * (x + 1) = 0 := by nlinarith [hxy]
    rcases mul_eq_zero.mp hsign with h | h
    · exact hwu (by simpa [sub_eq_zero.mp h, hz] using hwrepr)
    · have hx : x = -1 := by linarith
      exact hwn (by simpa [hx, hz] using hwrepr)
  obtain ⟨θ, ⟨hθ, hπ, hcos, hsin⟩, huniq⟩ := transverse_angle_existsUnique hxy hy
  refine ⟨θ, ⟨hθ, hπ, by rwa [hcos, hsin]⟩, ?_⟩
  rintro ψ ⟨hψ, hψπ, hψrepr⟩
  have hc := hcoord (Real.cos ψ) (Real.sin ψ)
  rw [← hψrepr, hwrepr] at hc
  exact huniq ψ ⟨hψ, hψπ, hc.1.symm.trans (hcoord x y).1, hc.2.symm.trans (hcoord x y).2⟩

/-- A fixed orthonormal frame distinguishes angles within one full period. -/
theorem crossing_angle_eq {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {u n : E} (hu : ‖u‖ = 1) (hn : ‖n‖ = 1) (hun : inner ℝ u n = 0)
    {θ ψ : ℝ} (hθ : θ ∈ Ioo 0 (2 * Real.pi)) (hψ : ψ ∈ Ioo 0 (2 * Real.pi))
    (heq : Real.cos θ • u + Real.sin θ • n = Real.cos ψ • u + Real.sin ψ • n) : θ = ψ := by
  have hnu : inner ℝ n u = 0 := (real_inner_comm _ _).trans hun
  have hc := congrArg (inner ℝ u) heq
  have hs := congrArg (inner ℝ n) heq
  have he : (θ : Real.Angle) = ψ := Real.Angle.cos_sin_inj
    (by simpa [inner_add_right, real_inner_smul_right, hu, hun] using hc)
    (by simpa [inner_add_right, real_inner_smul_right, hn, hnu] using hs)
  let _ : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ioc (a := (0 : ℝ))
    (by simpa only [zero_add] using Ioo_subset_Ioc_self hθ)
    (by simpa only [zero_add] using Ioo_subset_Ioc_self hψ)).mp he

/-- Removing π from the angle interval does not change the crossing integral. -/
theorem crossing_integral_without_pi {a b : ℝ} {S : Set (ℝ × ℝ)}
    (hS : MeasurableSet S) :
    (∫⁻ z in S ∩ (Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})),
      ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi))) =
    ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 (2 * Real.pi)),
      ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi)) := by
  classical
  have hD : MeasurableSet (Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})) :=
    measurableSet_Ioo.prod (measurableSet_Ioo.diff (measurableSet_singleton _))
  rw [← lintegral_indicator (hS.inter hD),
    ← lintegral_indicator (hS.inter (measurableSet_Ioo.prod measurableSet_Ioo))]
  apply lintegral_congr
  intro z
  rw [indicator_apply, indicator_apply]
  by_cases h : z.2 = Real.pi
  · simp [h]
  · have hmem : z ∈ S ∩ (Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})) ↔
        z ∈ S ∩ (Ioo a b ×ˢ Ioo 0 (2 * Real.pi)) :=
      ⟨fun hz ↦ ⟨hz.1, hz.2.1, hz.2.2.1⟩, fun hz ↦ ⟨hz.1, hz.2.1, hz.2.2, h⟩⟩
    by_cases hs : z ∈ S ∩ (Ioo a b ×ˢ Ioo 0 (2 * Real.pi))
    · rw [ite_eq_left (hmem.mpr hs), ite_eq_left hs]
    · rw [ite_eq_right (mt hmem.mp hs), ite_eq_right hs]

/-- Fold the two orientations of a crossing into the interval from zero to π. -/
abbrev foldAngle (θ : ℝ) : ℝ := if θ < Real.pi then θ else θ - Real.pi

private def foldCrossing (z : ℝ × ℝ) : ℝ × ℝ := (z.1, foldAngle z.2)

private theorem measurable_foldCrossing : Measurable foldCrossing := by
  exact measurable_fst.prodMk
    (measurable_snd.ite (measurableSet_lt measurable_snd measurable_const)
      (measurable_snd.sub_const Real.pi))

/-- Away from the cut, the fold has exactly the two branches separated by translation by π. -/
private theorem mem_fold_crossing_domain {a b : ℝ} {S : Set (ℝ × ℝ)}
    {z : ℝ × ℝ} (hz : z.2 ≠ Real.pi) :
    z ∈ foldCrossing ⁻¹' S ∩ (Ioo a b ×ˢ Ioo 0 (2 * Real.pi)) ↔
      z ∈ (S ∩ (Ioo a b ×ˢ Ioo 0 Real.pi)) ∪
        (fun w : ℝ × ℝ ↦ w + (0, Real.pi)) '' (S ∩ (Ioo a b ×ˢ Ioo 0 Real.pi)) := by
  constructor
  · rintro ⟨hS, hs, hlo, hhi⟩
    by_cases h : z.2 < Real.pi
    · left
      exact ⟨by simpa [foldCrossing, foldAngle, h] using hS, hs, hlo, h⟩
    · right
      have hπ : Real.pi < z.2 := lt_of_le_of_ne (le_of_not_gt h) hz.symm
      refine ⟨(z.1, z.2 - Real.pi), ⟨?_, hs, ⟨by linarith, by linarith⟩⟩, ?_⟩
      · simpa [foldCrossing, foldAngle, h] using hS
      · exact Prod.ext (add_zero _) (sub_add_cancel _ _)
  · rintro (⟨hS, hs, hlo, hhi⟩ | ⟨w, ⟨hS, hs, hlo, hhi⟩, rfl⟩)
    · exact ⟨by simpa [foldCrossing, foldAngle, hhi] using hS, hs,
        hlo, hhi.trans (by linarith [Real.pi_pos])⟩
    · have h : ¬ w.2 + Real.pi < Real.pi := by linarith
      exact ⟨by simpa [foldCrossing, foldAngle, h] using hS,
        by simpa using hs, by change 0 < w.2 + Real.pi; linarith [Real.pi_pos],
        by change w.2 + Real.pi < 2 * Real.pi; linarith⟩

/-- Folding the two oriented angle intervals adds their equal densities. The angle at the
cut has zero weight, so no assumption about boundary membership of the test set is needed. -/
private theorem fold_crossing_integral {a b : ℝ} {S : Set (ℝ × ℝ)} (hS : MeasurableSet S) :
    (∫⁻ z in foldCrossing ⁻¹' S ∩ (Ioo a b ×ˢ Ioo 0 (2 * Real.pi)),
        ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi)) ∂(volume : Measure (ℝ × ℝ))) =
      ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 Real.pi),
        ENNReal.ofReal (|Real.sin z.2| / Real.pi) ∂(volume : Measure (ℝ × ℝ)) := by
  classical
  let f (z : ℝ × ℝ) := ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi))
  let A := S ∩ (Ioo a b ×ˢ Ioo 0 Real.pi)
  let T := MeasurableEquiv.addRight ((0, Real.pi) : ℝ × ℝ)
  let D := foldCrossing ⁻¹' S ∩ (Ioo a b ×ˢ Ioo 0 (2 * Real.pi))
  change (∫⁻ z in D, f z) = _
  have hf : Measurable f := ENNReal.continuous_ofReal.measurable.comp
    ((Real.continuous_sin.comp continuous_snd).abs.div_const _).measurable
  have hA : MeasurableSet A := hS.inter (measurableSet_Ioo.prod measurableSet_Ioo)
  have hTA : MeasurableSet (T '' A) := T.measurableSet_image.mpr hA
  have hD : MeasurableSet D :=
    (measurable_foldCrossing hS).inter (measurableSet_Ioo.prod measurableSet_Ioo)
  have hsplit : (∫⁻ z in D, f z) = ∫⁻ z in A ∪ T '' A, f z := by
    rw [← lintegral_indicator hD, ← lintegral_indicator (hA.union hTA)]
    apply lintegral_congr
    intro z
    by_cases hπ : z.2 = Real.pi
    · have hz : f z = 0 := by simp [f, hπ, Real.sin_pi]
      rw [indicator_apply, indicator_apply, hz]
      simp
    · have hz : z ∈ D ↔ z ∈ A ∪ T '' A := mem_fold_crossing_domain hπ
      rw [indicator_apply, indicator_apply]
      simp only [hz]
  have hdisj : Disjoint A (T '' A) := by
    refine Set.disjoint_left.2 ?_
    rintro z hz ⟨w, hw, rfl⟩
    have hhigh : w.2 + Real.pi < Real.pi := hz.2.2.2
    have hlow : 0 < w.2 := hw.2.2.1
    linarith
  have htranslate : (∫⁻ z in T '' A, f z) = ∫⁻ z in A, f z := by
    let _ : (volume : Measure (ℝ × ℝ)).IsAddRightInvariant := by
      rw [Measure.volume_eq_prod]
      infer_instance
    have hmp : MeasurePreserving T (volume : Measure (ℝ × ℝ)) volume :=
      measurePreserving_add_right volume (0, Real.pi)
    rw [← hmp.setLIntegral_comp_emb T.measurableEmbedding f A]
    exact lintegral_congr fun z ↦ by simp [f, T, Real.sin_add_pi]
  rw [hsplit, lintegral_union hTA hdisj, htranslate, ← lintegral_add_left hf]
  apply lintegral_congr
  intro z
  have hn : 0 ≤ |Real.sin z.2| / (2 * Real.pi) := by positivity
  dsimp [f]
  rw [← ENNReal.ofReal_add hn hn]
  congr 1
  field_simp [Real.pi_ne_zero]
  ring

/-- The oriented count law gives the folded count law by pulling back the test
set under the angle fold. The underlying parameter pair is left unchanged. -/
theorem fold_crossing_law {P : Type*} [MeasurableSpace P] (τ : Measure P)
    (hit : P → (ℝ × ℝ) → ℝ → Prop) {a b : ℝ}
    (h : ∀ S : Set (ℝ × ℝ), MeasurableSet S →
      Measurable (fun c ↦ Measure.count {q | ∃ θ, hit c q θ ∧ (q.1, θ) ∈ S}) ∧
      (∫⁻ c, Measure.count {q | ∃ θ, hit c q θ ∧ (q.1, θ) ∈ S} ∂τ) =
        ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 (2 * Real.pi)),
          ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi)) ∂(volume : Measure (ℝ × ℝ))) :
    ∀ S : Set (ℝ × ℝ), MeasurableSet S →
      Measurable (fun c ↦ Measure.count {q | ∃ θ, hit c q θ ∧ (q.1, foldAngle θ) ∈ S}) ∧
      (∫⁻ c, Measure.count {q | ∃ θ, hit c q θ ∧ (q.1, foldAngle θ) ∈ S} ∂τ) =
        ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 Real.pi),
          ENNReal.ofReal (|Real.sin z.2| / Real.pi) ∂(volume : Measure (ℝ × ℝ)) := by
  intro S hS
  obtain ⟨hm, hI⟩ := h (foldCrossing ⁻¹' S) (measurable_foldCrossing hS)
  exact ⟨hm, hI.trans (fold_crossing_integral hS)⟩

/-- The unoriented angular density has total mass two over π. -/
private theorem crossing_angle_mass :
    (∫⁻ θ in Ioo (0 : ℝ) Real.pi, ENNReal.ofReal (|Real.sin θ| / Real.pi)) =
      ENNReal.ofReal (2 / Real.pi) := by
  let f (θ : ℝ) : ℝ := Real.sin θ / Real.pi
  have hcont : Continuous f := Real.continuous_sin.div_const _
  have hInt : IntegrableOn f (Ioo (0 : ℝ) Real.pi) :=
    (hcont.intervalIntegrable 0 Real.pi).1.mono_set Ioo_subset_Ioc_self
  have hnn : 0 ≤ᵐ[(volume : Measure ℝ).restrict (Ioo (0 : ℝ) Real.pi)] f := by
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with θ hθ
    exact div_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi hθ.1.le hθ.2.le) Real.pi_pos.le
  calc
    (∫⁻ θ in Ioo (0 : ℝ) Real.pi, ENNReal.ofReal (|Real.sin θ| / Real.pi)) =
        ∫⁻ θ in Ioo (0 : ℝ) Real.pi, ENNReal.ofReal (f θ) := by
          apply setLIntegral_congr_fun measurableSet_Ioo
          intro θ hθ
          simp [f, abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi hθ.1.le hθ.2.le)]
    _ = ENNReal.ofReal (∫ θ in Ioo (0 : ℝ) Real.pi, f θ) :=
      (ofReal_integral_eq_lintegral_ofReal hInt hnn).symm
    _ = ENNReal.ofReal (2 / Real.pi) := by
      rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le Real.pi_pos.le]
      norm_num [f, intervalIntegral.integral_div, integral_sin, Real.cos_pi]

/-- On a product restriction, integrating out the crossing angle leaves the constant
multiple of Lebesgue measure on the arclength restriction. -/
theorem crossing_angle_arclength (S : Set ℝ) :
    (∫⁻ z in S ×ˢ Ioo (0 : ℝ) Real.pi,
        ENNReal.ofReal (|Real.sin z.2| / Real.pi) ∂(volume : Measure (ℝ × ℝ))) =
      ENNReal.ofReal (2 / Real.pi) * volume S := by
  rw [Measure.volume_eq_prod, setLIntegral_prod]
  · simp [crossing_angle_mass]
  · exact (ENNReal.continuous_ofReal.measurable.comp
      ((Real.continuous_sin.comp continuous_snd).abs.div_const _).measurable).aemeasurable

end GrassmannianYangyang.Library.Measures.TransverseCounting
