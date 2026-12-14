module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.LinkedCrossingCriterion
import GrassmannianYangyang.Frozen.Paper.TransverseDisintegration
import GrassmannianYangyang.Library.Measures.LinkedDeckFreeness
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Pairing via actual crossing domains (`GE-S4-actual`)

Native provider for `GrassmannianYangyang.actualCrossingIntersection`: establishes Borel
measurability of actual lifted geodesics, ideal-endpoint correctness, and the unique crossing
point on good linked pairs (via `GE-S4-linked`), then builds a countable deck-invariant
full-measure recentered core (via `GE-S4-lift`) on which the endpoint-transversal pullback and
the base-section crossing transversal have identical product transverse mass.
-/

@[expose] public noncomputable section

open Bundle ContinuousMap Filter Function MeasureTheory Module Set TauCeti
open GrassmannianYangyang.Library.LinkedDeck
open scoped ContDiff ENNReal Manifold Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

section ActualHelpers

private lemma isClosed_isLine
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(ADisk, M)) :
    IsClosed {c : APaths | ∃ v : UnitSphere g, ∀ t : ℝ,
      p (c t) = baseProjection g (geodesicFlow g t v)} := by
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  let S : Set (APaths × UnitSphere g) :=
    ⋂ t : ℝ, {q | p (q.1 t) = baseProjection g (geodesicFlow g t q.2)}
  have hS : IsClosed S := isClosed_iInter fun t ↦ isClosed_eq
    (p.continuous.comp ((continuous_eval_const t).comp continuous_fst))
    ((baseProjection g).continuous.comp
      ((geodesicFlow g).continuous continuous_const continuous_snd))
  have heq : {c : APaths | ∃ v : UnitSphere g, ∀ t : ℝ,
      p (c t) = baseProjection g (geodesicFlow g t v)} = Prod.fst '' S := by
    ext c; simp [S]
  rw [heq]
  exact isClosedMap_fst_of_compactSpace S hS

private lemma measurableSet_hasLimitAtTop :
    letI : MeasurableSpace APaths := borel APaths
    MeasurableSet {c : APaths | ∃ a : ℂ, Tendsto (fun t ↦ (c t).val) atTop (𝓝 a)} := by
  let _ : MeasurableSpace APaths := borel APaths
  have _ : BorelSpace APaths := ⟨rfl⟩
  have heq : {c : APaths | ∃ a : ℂ, Tendsto (fun t ↦ (c t).val) atTop (𝓝 a)} =
      ⋂ n : ℕ, ⋃ N : ℕ, ⋂ q₁ : ℚ, ⋂ (_ : (N : ℝ) ≤ q₁), ⋂ q₂ : ℚ, ⋂ (_ : (N : ℝ) ≤ q₂),
        {c : APaths | ‖(c q₁).val - (c q₂).val‖ ≤ 1 / ((n : ℝ) + 1)} := by
    ext c
    simp only [mem_ofPred_eq, mem_iInter, mem_iUnion]
    constructor
    · rintro ⟨a, ha⟩ n
      have hpos : 0 < (1 : ℝ) / (2 * ((n : ℝ) + 1)) := by positivity
      obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp ha _ hpos
      obtain ⟨N, hN⟩ := exists_nat_ge M
      refine ⟨N, fun q₁ hq₁ q₂ hq₂ ↦ ?_⟩
      have h1 := hM q₁ (hN.trans hq₁)
      have h2 := hM q₂ (hN.trans hq₂)
      rw [dist_eq_norm] at h1 h2
      have htri : ‖(c q₁).val - (c q₂).val‖ ≤ ‖(c q₁).val - a‖ + ‖(c q₂).val - a‖ := by
        simpa [norm_sub_rev] using norm_sub_le_norm_sub_add_norm_sub (c q₁).val a (c q₂).val
      have hhalf : 1 / (2 * ((n : ℝ) + 1)) + 1 / (2 * ((n : ℝ) + 1)) = 1 / ((n : ℝ) + 1) := by
        field_simp; ring
      linarith
    · intro h
      have hcauchy : CauchySeq (fun t : ℝ ↦ (c t).val) := by
        rw [Metric.cauchySeq_iff']
        intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < ε / 2 by linarith)
        obtain ⟨N, hN⟩ := h n
        refine ⟨(N : ℝ), fun t ht ↦ ?_⟩
        have hle : ‖(c t).val - (c (N : ℝ)).val‖ ≤ 1 / ((n : ℝ) + 1) := by
          have hseq : ∀ k : ℕ, ∃ q : ℚ, t < q ∧ (q : ℝ) < t + 1 / ((k : ℝ) + 1) :=
            fun k ↦ exists_rat_btwn
              (by linarith [show (0 : ℝ) < 1 / ((k : ℝ) + 1) by positivity])
          choose q hq1 hq2 using hseq
          have hq_tend : Tendsto (fun k ↦ (q k : ℝ)) atTop (𝓝 t) := by
            have hadd := tendsto_const_nhds (x := t).add
              (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
            rw [add_zero] at hadd
            exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hadd
              (fun k ↦ (hq1 k).le) (fun k ↦ (hq2 k).le)
          have hnorm_tend : Tendsto (fun k ↦ ‖(c (q k)).val - (c (N : ℝ)).val‖) atTop
              (𝓝 ‖(c t).val - (c (N : ℝ)).val‖) :=
            (((continuous_subtypeVal.comp c.continuous).tendsto t).comp hq_tend |>.sub
              tendsto_const_nhds).norm
          refine le_of_tendsto hnorm_tend (Eventually.of_forall fun k ↦ ?_)
          simpa using hN (q k) (ht.trans (hq1 k).le) (N : ℚ) le_rfl
        rw [dist_eq_norm]; linarith
      exact cauchySeq_tendsto_of_complete hcauchy
  rw [heq]
  refine MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun N ↦
    MeasurableSet.iInter fun q₁ ↦ MeasurableSet.iInter fun _ ↦
    MeasurableSet.iInter fun q₂ ↦ MeasurableSet.iInter fun _ ↦ ?_
  have hcont : Continuous (fun c : APaths ↦ ‖(c q₁).val - (c q₂).val‖) :=
    ((continuous_subtypeVal.comp (continuous_eval_const (q₁ : ℝ))).sub
      (continuous_subtypeVal.comp (continuous_eval_const (q₂ : ℝ)))).norm
  exact (isClosed_Iic.preimage hcont).measurableSet

private lemma measurableSet_hasLimitAtBot :
    letI : MeasurableSpace APaths := borel APaths
    MeasurableSet {c : APaths | ∃ a : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a)} := by
  let _ : MeasurableSpace APaths := borel APaths
  have _ : BorelSpace APaths := ⟨rfl⟩
  let rev : APaths → APaths := fun c ↦ c.comp ⟨Neg.neg, continuous_neg⟩
  have hrev_cont : Continuous rev := ContinuousMap.continuous_precomp _
  have heq : {c : APaths | ∃ a : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a)} =
      rev ⁻¹' {c : APaths | ∃ a : ℂ, Tendsto (fun t ↦ (c t).val) atTop (𝓝 a)} := by
    ext c
    simp only [mem_ofPred_eq, mem_preimage, rev, ContinuousMap.comp_apply, ContinuousMap.coe_mk]
    constructor
    · rintro ⟨a, ha⟩; exact ⟨a, ha.comp tendsto_neg_atTop_atBot⟩
    · rintro ⟨a, ha⟩
      exact ⟨a, (ha.comp tendsto_neg_atBot_atTop).congr fun t ↦ by simp⟩
  rw [heq]
  exact hrev_cont.measurable measurableSet_hasLimitAtTop

private lemma measurableSet_hasEnds (ends : APaths → AEndPairs)
    (hends : letI : MeasurableSpace APaths := borel APaths; Measurable ends) :
    letI : MeasurableSpace APaths := borel APaths
    MeasurableSet {c : APaths | ∃ a b : ℂ,
      Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val} := by
  let _ : MeasurableSpace APaths := borel APaths
  have _ : BorelSpace APaths := ⟨rfl⟩
  let hasB := {c : APaths | ∃ a : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a)}
  let hasT := {c : APaths | ∃ b : ℂ, Tendsto (fun t ↦ (c t).val) atTop (𝓝 b)}
  let eqSum := ⋂ k : ℕ, ⋃ N : ℕ, ⋂ n : ℕ, ⋂ (_ : N ≤ n),
    {c : APaths | ‖(c (-(n : ℝ))).val + (c (n : ℝ)).val - (ends c).val.1‖ < 1 / ((k : ℝ) + 1)}
  let eqMul := ⋂ k : ℕ, ⋃ N : ℕ, ⋂ n : ℕ, ⋂ (_ : N ≤ n),
    {c : APaths | ‖(c (-(n : ℝ))).val * (c (n : ℝ)).val - (ends c).val.2‖ < 1 / ((k : ℝ) + 1)}
  have heq : {c : APaths | ∃ a b : ℂ,
      Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val} =
      hasB ∩ hasT ∩ eqSum ∩ eqMul := by
    ext c
    simp only [mem_inter_iff, mem_ofPred_eq, hasB, hasT, eqSum, eqMul, mem_iInter, mem_iUnion]
    constructor
    · rintro ⟨a, b, ha, hb, heq⟩
      have hna : Tendsto (fun n : ℕ ↦ (c (-(n : ℝ))).val) atTop (𝓝 a) :=
        ha.comp (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop)
      have hnb : Tendsto (fun n : ℕ ↦ (c (n : ℝ)).val) atTop (𝓝 b) :=
        hb.comp tendsto_natCast_atTop_atTop
      have hs : Tendsto (fun n : ℕ ↦ (c (-(n : ℝ))).val + (c (n : ℝ)).val) atTop
          (𝓝 (ends c).val.1) := by rw [← congrArg Prod.fst heq]; exact hna.add hnb
      have hm : Tendsto (fun n : ℕ ↦ (c (-(n : ℝ))).val * (c (n : ℝ)).val) atTop
          (𝓝 (ends c).val.2) := by rw [← congrArg Prod.snd heq]; exact hna.mul hnb
      refine ⟨⟨⟨⟨a, ha⟩, ⟨b, hb⟩⟩, fun k ↦ ?_⟩, fun k ↦ ?_⟩
      · obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hs _
          (show (0 : ℝ) < 1 / ((k : ℝ) + 1) by positivity)
        exact ⟨N, fun n hn ↦ by simpa [dist_eq_norm] using hN n hn⟩
      · obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hm _
          (show (0 : ℝ) < 1 / ((k : ℝ) + 1) by positivity)
        exact ⟨N, fun n hn ↦ by simpa [dist_eq_norm] using hN n hn⟩
    · rintro ⟨⟨⟨⟨a, ha⟩, ⟨b, hb⟩⟩, hs⟩, hm⟩
      have hna : Tendsto (fun n : ℕ ↦ (c (-(n : ℝ))).val) atTop (𝓝 a) :=
        ha.comp (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop)
      have hnb : Tendsto (fun n : ℕ ↦ (c (n : ℝ)).val) atTop (𝓝 b) :=
        hb.comp tendsto_natCast_atTop_atTop
      have hs' : Tendsto (fun n : ℕ ↦ (c (-(n : ℝ))).val + (c (n : ℝ)).val) atTop
          (𝓝 (ends c).val.1) := by
        rw [Metric.tendsto_atTop]
        intro ε hε; obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε; obtain ⟨N, hN⟩ := hs k
        exact ⟨N, fun n hn ↦ by rw [dist_eq_norm]; exact (hN n hn).trans hk⟩
      have hm' : Tendsto (fun n : ℕ ↦ (c (-(n : ℝ))).val * (c (n : ℝ)).val) atTop
          (𝓝 (ends c).val.2) := by
        rw [Metric.tendsto_atTop]
        intro ε hε; obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε; obtain ⟨N, hN⟩ := hm k
        exact ⟨N, fun n hn ↦ by rw [dist_eq_norm]; exact (hN n hn).trans hk⟩
      exact ⟨a, b, ha, hb, Prod.ext (tendsto_nhds_unique (hna.add hnb) hs')
        (tendsto_nhds_unique (hna.mul hnb) hm')⟩
  rw [heq]
  have hev (t : ℝ) : Measurable (fun c : APaths ↦ (c t).val) :=
    (continuous_subtypeVal.comp (continuous_eval_const t)).measurable
  have h1 : Measurable (fun c : APaths ↦ (ends c).val.1) :=
    measurable_fst.comp (measurable_subtypeVal.comp hends)
  have h2 : Measurable (fun c : APaths ↦ (ends c).val.2) :=
    measurable_snd.comp (measurable_subtypeVal.comp hends)
  refine ((measurableSet_hasLimitAtBot.inter measurableSet_hasLimitAtTop).inter ?_).inter ?_
  · refine MeasurableSet.iInter fun k ↦ MeasurableSet.iUnion fun N ↦
      MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun _ ↦ ?_
    exact measurableSet_lt (((hev (-(n : ℝ))).add (hev (n : ℝ))).sub h1).norm measurable_const
  · refine MeasurableSet.iInter fun k ↦ MeasurableSet.iUnion fun N ↦
      MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun _ ↦ ?_
    exact measurableSet_lt (((hev (-(n : ℝ))).mul (hev (n : ℝ))).sub h2).norm measurable_const

private lemma exists_subseq_atTop_of_unbounded (s : ℕ → ℝ)
    (h : ∀ M : ℝ, ∃ n : ℕ, M < s n) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop atTop := by
  have hstep : ∀ k : ℕ, ∃ n : ℕ, k ≤ n ∧ (k : ℝ) ≤ s n := fun k ↦ by
    by_contra hbad
    push Not at hbad
    let S := Finset.image s (Finset.range k)
    let M : ℝ := max (k : ℝ) (if hS : S.Nonempty then S.max' hS else 0)
    obtain ⟨n, hn⟩ := h M
    have hle : s n ≤ M := by
      by_cases hnk : n < k
      · have hmem : s n ∈ S := Finset.mem_image_of_mem s (Finset.mem_range.mpr hnk)
        have hne : S.Nonempty := ⟨s n, hmem⟩
        dsimp only [M]; rw [dite_eq_left hne]
        exact (Finset.le_max' S _ hmem).trans (le_max_right _ _)
      · exact (hbad n (not_lt.mp hnk)).le.trans (le_max_left _ _)
    exact hn.not_ge hle
  let φ : ℕ → ℕ := Nat.rec (Classical.choose (hstep 0))
    (fun k prev ↦ Classical.choose (hstep (max (k + 1) (prev + 1))))
  have hmono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
    have hge := (Classical.choose_spec (hstep (max (k + 1) (φ k + 1)))).1
    exact lt_of_lt_of_le (lt_of_lt_of_le (Nat.lt_succ_self (φ k)) (le_max_right _ _)) hge
  refine ⟨φ, hmono, tendsto_atTop_atTop.mpr fun M ↦ ?_⟩
  obtain ⟨k, hk⟩ := exists_nat_ge M
  refine ⟨k + 1, fun m hm ↦ ?_⟩
  cases m with
  | zero => omega
  | succ m' =>
    have hge := (Classical.choose_spec (hstep (max (m' + 1) (φ m' + 1)))).2
    have hkm : (k : ℝ) ≤ (max (m' + 1) (φ m' + 1) : ℕ) := by
      exact_mod_cast le_trans (by omega : k ≤ m' + 1) (le_max_left _ _)
    exact hk.trans (hkm.trans hge)

private lemma real_seq_trichotomy (s : ℕ → ℝ) :
    (∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop atTop) ∨
    (∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop atBot) ∨
    (∃ r : ℝ, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop (𝓝 r)) := by
  by_cases hub : ∀ M : ℝ, ∃ n : ℕ, M < s n
  · exact Or.inl (exists_subseq_atTop_of_unbounded s hub)
  · by_cases hlb : ∀ M : ℝ, ∃ n : ℕ, M < -s n
    · rcases exists_subseq_atTop_of_unbounded (fun n ↦ -s n) hlb with ⟨φ, hφ, ht⟩
      refine Or.inr (Or.inl ⟨φ, hφ, ?_⟩)
      exact (tendsto_neg_atTop_atBot.comp ht).congr fun n ↦ by simp
    · push Not at hub hlb
      rcases hub with ⟨M, hM⟩
      rcases hlb with ⟨L, hL⟩
      obtain ⟨r, _, φ, hφ, ht⟩ :=
        (isCompact_Icc (a := -L) (b := M)).tendsto_subseq (x := s)
          (fun n ↦ ⟨by linarith [hL n], hM n⟩)
      exact Or.inr (Or.inr ⟨r, φ, hφ, ht⟩)

private lemma range_ne_of_linked {Γ : Type u} [Group Γ]
    (action : Γ →* (AEndPairs ≃ₜ AEndPairs))
    {c₁ c₂ : APaths} {e₁ e₂ : AEndPairs}
    (h1 : ∃ a b : ℂ, Tendsto (fun t ↦ (c₁ t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₁ t).val) atTop (𝓝 b) ∧ (a + b, a * b) = e₁.val)
    (h2 : ∃ c d : ℂ, Tendsto (fun t ↦ (c₂ t).val) atBot (𝓝 c) ∧
      Tendsto (fun t ↦ (c₂ t).val) atTop (𝓝 d) ∧ (c + d, c * d) = e₂.val)
    (hlink : (e₁, e₂) ∈ (currentIntersection action).1) :
    range c₁ ≠ range c₂ := by
  intro hr
  rcases h1 with ⟨a₁, b₁, ha₁, hb₁, he₁⟩
  rcases h2 with ⟨a₂, b₂, ha₂, hb₂, he₂⟩
  have hmem_pair : ∀ x : ℂ, ‖x‖ = 1 →
      (∃ u : ℕ → ℝ, Tendsto (fun n ↦ (c₁ (u n)).val) atTop (𝓝 x)) → x = a₂ ∨ x = b₂ := by
    intro x hx ⟨u, hu⟩
    have hchoose : ∀ n : ℕ, ∃ s : ℝ, c₂ s = c₁ (u n) := fun n ↦ by
      have hm : c₁ (u n) ∈ range c₂ := hr ▸ mem_range_self (u n)
      exact hm
    choose s hs using hchoose
    have hnorm : ∀ n : ℕ, (c₂ (s n)).val = (c₁ (u n)).val := fun n ↦ congrArg Subtype.val (hs n)
    rcases real_seq_trichotomy s with ⟨φ, hφ, ht⟩ | ⟨φ, hφ, ht⟩ | ⟨r, φ, hφ, ht⟩
    · right
      have h1' : Tendsto (fun n ↦ (c₂ (s (φ n))).val) atTop (𝓝 b₂) := hb₂.comp ht
      have h2' : Tendsto (fun n ↦ (c₂ (s (φ n))).val) atTop (𝓝 x) :=
        (hu.comp hφ.tendsto_atTop).congr fun n ↦ (hnorm (φ n)).symm
      exact tendsto_nhds_unique h2' h1'
    · left
      have h1' : Tendsto (fun n ↦ (c₂ (s (φ n))).val) atTop (𝓝 a₂) := ha₂.comp ht
      have h2' : Tendsto (fun n ↦ (c₂ (s (φ n))).val) atTop (𝓝 x) :=
        (hu.comp hφ.tendsto_atTop).congr fun n ↦ (hnorm (φ n)).symm
      exact tendsto_nhds_unique h2' h1'
    · exfalso
      have h1' : Tendsto (fun n ↦ (c₂ (s (φ n))).val) atTop (𝓝 (c₂ r).val) :=
        ((continuous_subtypeVal.comp c₂.continuous).tendsto r).comp ht
      have h2' : Tendsto (fun n ↦ (c₂ (s (φ n))).val) atTop (𝓝 x) :=
        (hu.comp hφ.tendsto_atTop).congr fun n ↦ (hnorm (φ n)).symm
      have hEq : x = (c₂ r).val := tendsto_nhds_unique h2' h1'
      have hlt := adisk_norm_lt (c₂ r)
      rw [← hEq, hx] at hlt
      exact lt_irrefl 1 hlt
  rcases e₁.property with ⟨a', b', ha', hb', hab', heq1'⟩
  have hnorms : ‖a₁‖ = 1 ∧ ‖b₁‖ = 1 ∧ a₁ ≠ b₁ := by
    rcases unit_roots_eq_of_sum_mul (congrArg Prod.fst (he₁.trans heq1'.symm))
        (congrArg Prod.snd (he₁.trans heq1'.symm)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact ⟨ha', hb', hab'⟩
    · exact ⟨hb', ha', hab'.symm⟩
  have ha1_mem : a₁ = a₂ ∨ a₁ = b₂ :=
    hmem_pair a₁ hnorms.1 ⟨fun n ↦ -(n : ℝ),
      ha₁.comp (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop)⟩
  have hb1_mem : b₁ = a₂ ∨ b₁ = b₂ :=
    hmem_pair b₁ hnorms.2.1 ⟨fun n ↦ (n : ℝ), hb₁.comp tendsto_natCast_atTop_atTop⟩
  have heq : e₁ = e₂ := Subtype.ext <| by
    rw [← he₁, ← he₂]
    rcases ha1_mem with rfl | rfl <;> rcases hb1_mem with rfl | rfl
    · exact absurd rfl hnorms.2.2
    · rfl
    · simp [add_comm, mul_comm]
    · exact absurd rfl hnorms.2.2
  rw [heq] at hlink
  exact self_not_linked action e₂ hlink

private lemma isClosed_hit (n : ℕ) :
    IsClosed {q : APaths × APaths |
      ∃ s ∈ Icc (-(n : ℝ)) n, ∃ t ∈ Icc (-(n : ℝ)) n, q.1 s = q.2 t} := by
  let K : Set (ℝ × ℝ) := Icc (-(n : ℝ)) n ×ˢ Icc (-(n : ℝ)) n
  have _ : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_Icc.prod isCompact_Icc)
  let S : Set ((APaths × APaths) × K) := {x | x.1.1 x.2.val.1 = x.1.2 x.2.val.2}
  have hS : IsClosed S := isClosed_eq
    (continuous_eval.comp
      ((continuous_fst.comp continuous_fst).prodMk
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))))
    (continuous_eval.comp
      ((continuous_snd.comp continuous_fst).prodMk
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))
  have heq : {q : APaths × APaths |
      ∃ s ∈ Icc (-(n : ℝ)) n, ∃ t ∈ Icc (-(n : ℝ)) n, q.1 s = q.2 t} = Prod.fst '' S := by
    ext q
    simp only [mem_ofPred_eq, mem_image, Prod.exists, Subtype.exists, S, K, mem_prod]
    constructor
    · rintro ⟨s, hs, t, ht, hst⟩; exact ⟨q.1, q.2, s, t, ⟨hs, ht⟩, hst, rfl⟩
    · rintro ⟨c₁, c₂, s, t, ⟨hs, ht⟩, hst, hq⟩
      cases hq; exact ⟨s, hs, t, ht, hst⟩
  rw [heq]
  exact isClosedMap_fst_of_compactSpace S hS

private lemma measurableSet_crossing_slice
    {G : Set (APaths × APaths)} (W : Set ADisk) (hW : MeasurableSet W)
    (hG : letI : MeasurableSpace APaths := borel APaths; MeasurableSet G)
    (huniq : ∀ q ∈ G, {r : ℝ × ℝ | q.1 r.1 = q.2 r.2}.Subsingleton) (n : ℕ) :
    letI : MeasurableSpace APaths := borel APaths
    MeasurableSet {q : APaths × APaths |
      q ∈ G ∧ ∃ s ∈ Icc (-(n : ℝ)) n, ∃ t ∈ Icc (-(n : ℝ)) n,
        q.1 s = q.2 t ∧ q.1 s ∈ W} := by
  let _ : MeasurableSpace APaths := borel APaths
  have _ : BorelSpace APaths := ⟨rfl⟩
  let hit := {q : APaths × APaths |
    ∃ s ∈ Icc (-(n : ℝ)) n, ∃ t ∈ Icc (-(n : ℝ)) n, q.1 s = q.2 t}
  let H := G ∩ hit
  have hH : MeasurableSet H := hG.inter (isClosed_hit n).measurableSet
  have hex : ∀ q : H, ∃ r : ℝ × ℝ, r ∈ Icc (-(n : ℝ)) n ×ˢ Icc (-(n : ℝ)) n ∧
      q.val.1 r.1 = q.val.2 r.2 := by
    rintro ⟨q, ⟨_, s, hs, t, ht, hst⟩⟩; exact ⟨(s, t), ⟨hs, ht⟩, hst⟩
  choose param hparam_mem hparam_eq using hex
  have hparam_cont : Continuous param := by
    rw [continuous_iff_isClosed]
    intro F hF
    let K : Set (ℝ × ℝ) := (Icc (-(n : ℝ)) n ×ˢ Icc (-(n : ℝ)) n) ∩ F
    have _ : CompactSpace K :=
      isCompact_iff_compactSpace.mp ((isCompact_Icc.prod isCompact_Icc).inter_right hF)
    let S : Set ((APaths × APaths) × K) := {x | x.1.1 x.2.val.1 = x.1.2 x.2.val.2}
    have hS : IsClosed S := isClosed_eq
      (continuous_eval.comp
        ((continuous_fst.comp continuous_fst).prodMk
          (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))))
      (continuous_eval.comp
        ((continuous_snd.comp continuous_fst).prodMk
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))
    have hpre : param ⁻¹' F = (Subtype.val : H → APaths × APaths) ⁻¹' (Prod.fst '' S) := by
      ext q
      simp only [mem_preimage, mem_image, Prod.exists, Subtype.exists, S, K, mem_inter_iff]
      constructor
      · intro hqF
        exact ⟨q.val.1, q.val.2, (param q).1, (param q).2, ⟨hparam_mem q, hqF⟩, hparam_eq q, rfl⟩
      · rintro ⟨c₁, c₂, s, t, ⟨_, hrF⟩, hreq, hqq⟩
        have hreq' : q.val.1 s = q.val.2 t := by rw [← hqq]; exact hreq
        have hr_eq : (s, t) = param q := huniq q.val q.property.1 hreq' (hparam_eq q)
        rwa [← hr_eq]
    rw [hpre]
    exact (isClosedMap_fst_of_compactSpace S hS).preimage continuous_subtypeVal
  let crossPt : H → ADisk := fun q ↦ q.val.1 (param q).1
  have hpt_cont : Continuous crossPt :=
    continuous_eval.comp
      ((continuous_fst.comp continuous_subtypeVal).prodMk (continuous_fst.comp hparam_cont))
  have hpre_meas : MeasurableSet (crossPt ⁻¹' W) := hpt_cont.measurable hW
  have heq : {q : APaths × APaths |
      q ∈ G ∧ ∃ s ∈ Icc (-(n : ℝ)) n, ∃ t ∈ Icc (-(n : ℝ)) n, q.1 s = q.2 t ∧ q.1 s ∈ W} =
      (Subtype.val : H → APaths × APaths) '' (crossPt ⁻¹' W) := by
    ext q
    simp only [mem_ofPred_eq, mem_image, mem_preimage, Subtype.exists]
    constructor
    · rintro ⟨hqG, s, hs, t, ht, hst, hsW⟩
      have hqH : q ∈ H := ⟨hqG, s, hs, t, ht, hst⟩
      refine ⟨q, hqH, ?_, rfl⟩
      have hpeq : (s, t) = param ⟨q, hqH⟩ := huniq q hqG hst (hparam_eq ⟨q, hqH⟩)
      change q.1 (param ⟨q, hqH⟩).1 ∈ W
      rwa [← congrArg Prod.fst hpeq]
    · rintro ⟨_, hqH, hWpt, rfl⟩
      exact ⟨hqH.1, (param ⟨_, hqH⟩).1, (hparam_mem ⟨_, hqH⟩).1, (param ⟨_, hqH⟩).2,
        (hparam_mem ⟨_, hqH⟩).2, hparam_eq ⟨_, hqH⟩, hWpt⟩
  rw [heq]
  exact (MeasurableEmbedding.subtypeVal hH).measurableSet_image.mpr hpre_meas

private lemma measurableSet_crossings
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk)
    (p : C(ADisk, M))
    (he_proj : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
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
    (action : FundamentalGroup M o →* (AEndPairs ≃ₜ AEndPairs))
    (W : Set ADisk) (hW : MeasurableSet W)
    (ends₁ ends₂ : APaths → AEndPairs)
    (h1m : letI : MeasurableSpace APaths := borel APaths; Measurable ends₁)
    (h2m : letI : MeasurableSpace APaths := borel APaths; Measurable ends₂) :
    letI : MeasurableSpace APaths := borel APaths
    let isLine : APaths → Prop := fun c ↦ ∃ v : UnitSphere g, ∀ t : ℝ,
      p (c t) = baseProjection g (geodesicFlow g t v)
    let hasEnds : APaths → AEndPairs → Prop := fun c x ↦ ∃ a b : ℂ,
      Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
    MeasurableSet {q : APaths × APaths |
      isLine q.1 ∧ isLine q.2 ∧ hasEnds q.1 (ends₁ q.1) ∧ hasEnds q.2 (ends₂ q.2) ∧
      (ends₁ q.1, ends₂ q.2) ∈ (currentIntersection action).1 ∧
      ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W} := by
  dsimp only
  let _ : MeasurableSpace APaths := borel APaths
  have _ : BorelSpace APaths := ⟨rfl⟩
  let isLine : APaths → Prop := fun c ↦ ∃ v : UnitSphere g, ∀ t : ℝ,
    p (c t) = baseProjection g (geodesicFlow g t v)
  let hasEnds : APaths → AEndPairs → Prop := fun c x ↦ ∃ a b : ℂ,
    Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
    Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
  let G : Set (APaths × APaths) :=
    ({c | isLine c} ∩ {c | hasEnds c (ends₁ c)}) ×ˢ
      ({c | isLine c} ∩ {c | hasEnds c (ends₂ c)}) ∩
      (Prod.map ends₁ ends₂) ⁻¹' (currentIntersection action).1
  have hG : MeasurableSet G := by
    refine (((isClosed_isLine g p).measurableSet.inter (measurableSet_hasEnds ends₁ h1m)).prod
      ((isClosed_isLine g p).measurableSet.inter (measurableSet_hasEnds ends₂ h2m))).inter ?_
    exact (h1m.prodMap h2m) (isOpen_linked action).measurableSet
  have huniq : ∀ q ∈ G, {r : ℝ × ℝ | q.1 r.1 = q.2 r.2}.Subsingleton := by
    rintro ⟨c₁, c₂⟩ ⟨⟨⟨⟨v₁, hv₁⟩, he₁⟩, ⟨⟨v₂, hv₂⟩, he₂⟩⟩, hlink⟩
    have hl1 : ∀ t, UniversalCover.proj (e.symm (c₁ t)) =
        baseProjection g (geodesicFlow g t v₁) :=
      fun t ↦ by rw [← he_proj, e.apply_symm_apply, hv₁ t]
    have hl2 : ∀ t, UniversalCover.proj (e.symm (c₂ t)) =
        baseProjection g (geodesicFlow g t v₂) :=
      fun t ↦ by rw [← he_proj, e.apply_symm_apply, hv₂ t]
    exact (linkedCrossingCriterion o g h hg e hdist action c₁ c₂ v₁ v₂ hl1 hl2
      (range_ne_of_linked action he₁ he₂ hlink) (ends₁ c₁) (ends₂ c₂) he₁ he₂).2.1
  have hUnion : {q : APaths × APaths |
      isLine q.1 ∧ isLine q.2 ∧ hasEnds q.1 (ends₁ q.1) ∧ hasEnds q.2 (ends₂ q.2) ∧
      (ends₁ q.1, ends₂ q.2) ∈ (currentIntersection action).1 ∧
      ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W} =
      ⋃ n : ℕ, {q : APaths × APaths |
        q ∈ G ∧ ∃ s ∈ Icc (-(n : ℝ)) n, ∃ t ∈ Icc (-(n : ℝ)) n,
          q.1 s = q.2 t ∧ q.1 s ∈ W} := by
    ext q
    simp only [mem_ofPred_eq, mem_iUnion, G, mem_inter_iff, mem_prod, mem_preimage]
    constructor
    · rintro ⟨hl1, hl2, he1, he2, hlink, s, t, hst, hsW⟩
      obtain ⟨n, hn⟩ := exists_nat_ge (max |s| |t|)
      have hs : s ∈ Icc (-(n : ℝ)) n := abs_le.mp ((le_max_left _ _).trans hn)
      have ht : t ∈ Icc (-(n : ℝ)) n := abs_le.mp ((le_max_right _ _).trans hn)
      exact ⟨n, ⟨⟨⟨hl1, he1⟩, ⟨hl2, he2⟩⟩, hlink⟩, s, hs, t, ht, hst, hsW⟩
    · rintro ⟨n, ⟨⟨⟨hl1, he1⟩, ⟨hl2, he2⟩⟩, hlink⟩, s, _, t, _, hst, hsW⟩
      exact ⟨hl1, hl2, he1, he2, hlink, s, t, hst, hsW⟩
  rw [hUnion]
  exact MeasurableSet.iUnion fun n ↦ measurableSet_crossing_slice W hW hG huniq n

private lemma recenter_eq_of_shift {c₁ c₂ : APaths}
    (hr₁ : ∀ t : ℝ, ‖(c₁ 0).val‖ ≤ ‖(c₁ t).val‖ ∧ (‖(c₁ 0).val‖ = ‖(c₁ t).val‖ → 0 ≤ t))
    (hr₂ : ∀ t : ℝ, ‖(c₂ 0).val‖ ≤ ‖(c₂ t).val‖ ∧ (‖(c₂ 0).val‖ = ‖(c₂ t).val‖ → 0 ≤ t))
    {s : ℝ} (hs : ∀ t : ℝ, c₂ t = c₁ (t + s)) : c₂ = c₁ := by
  have hle1 : ‖(c₁ 0).val‖ ≤ ‖(c₂ 0).val‖ := by
    have := (hr₁ s).1; simpa [hs 0] using this
  have hle2 : ‖(c₂ 0).val‖ ≤ ‖(c₁ 0).val‖ := by
    have := (hr₂ (-s)).1; simpa [hs (-s)] using this
  have heq : ‖(c₁ 0).val‖ = ‖(c₂ 0).val‖ := le_antisymm hle1 hle2
  have hs0 : 0 ≤ s := (hr₁ s).2 (by simpa [hs 0] using heq)
  have hs1 : 0 ≤ -s := (hr₂ (-s)).2 (by simpa [hs (-s)] using heq.symm)
  have hsz : s = 0 := by linarith
  ext t
  simpa [hsz] using congrArg Subtype.val (hs t)

private lemma ends_equivariant_of_shift
    {Γ : Type u} [Group Γ]
    (deck : Γ →* (AClosedDisk ≃ₜ AClosedDisk))
    (boundary : Γ →* (ACircle ≃ₜ ACircle))
    (action : Γ →* (AEndPairs ≃ₜ AEndPairs))
    (hdeck_circle : ∀ (δ : Γ) (z : ACircle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (haction : ∀ (δ : Γ) (a b : ACircle) (q : AEndPairs),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    {δ : Γ} {c c' : APaths} {x x' : AEndPairs}
    (hc : ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val)
    (hc' : ∃ a' b' : ℂ, Tendsto (fun t ↦ (c' t).val) atBot (𝓝 a') ∧
      Tendsto (fun t ↦ (c' t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x'.val)
    {s : ℝ} (hshift : ∀ t : ℝ, (c' t).val =
      (deck δ ⟨(c (t + s)).val, Metric.ball_subset_closedBall (c (t + s)).property⟩).val) :
    x' = action δ x := by
  rcases hc with ⟨a, b, ha, hb, hab⟩
  rcases hc' with ⟨a', b', ha', hb', hab'⟩
  rcases x.property with ⟨a₀, b₀, ha₀, hb₀, _, heq₀⟩
  have hnorms : ‖a‖ = 1 ∧ ‖b‖ = 1 := by
    rcases unit_roots_eq_of_sum_mul (congrArg Prod.fst (hab.trans heq₀.symm))
        (congrArg Prod.snd (hab.trans heq₀.symm)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact ⟨ha₀, hb₀⟩
    · exact ⟨hb₀, ha₀⟩
  let ac : ACircle := ⟨a, mem_sphere_zero_iff_norm.mpr hnorms.1⟩
  let bc : ACircle := ⟨b, mem_sphere_zero_iff_norm.mpr hnorms.2⟩
  have ht_bot : Tendsto (fun t ↦ (c' t).val) atBot (𝓝 (boundary δ ac).val) := by
    have h1 : Tendsto (fun t ↦ (⟨(c (t + s)).val,
        Metric.ball_subset_closedBall (c (t + s)).property⟩ : AClosedDisk)) atBot
        (𝓝 ⟨ac.val, Metric.sphere_subset_closedBall ac.property⟩) := by
      rw [tendsto_subtype_rng]
      exact ha.comp (tendsto_id.atBot_add tendsto_const_nhds)
    have h2 := continuous_subtypeVal.continuousAt.tendsto.comp
      (((deck δ).continuous.tendsto _).comp h1)
    rw [hdeck_circle] at h2
    exact h2.congr fun t ↦ (hshift t).symm
  have ht_top : Tendsto (fun t ↦ (c' t).val) atTop (𝓝 (boundary δ bc).val) := by
    have h1 : Tendsto (fun t ↦ (⟨(c (t + s)).val,
        Metric.ball_subset_closedBall (c (t + s)).property⟩ : AClosedDisk)) atTop
        (𝓝 ⟨bc.val, Metric.sphere_subset_closedBall bc.property⟩) := by
      rw [tendsto_subtype_rng]
      exact hb.comp (tendsto_id.atTop_add tendsto_const_nhds)
    have h2 := continuous_subtypeVal.continuousAt.tendsto.comp
      (((deck δ).continuous.tendsto _).comp h1)
    rw [hdeck_circle] at h2
    exact h2.congr fun t ↦ (hshift t).symm
  have ha'eq : a' = (boundary δ ac).val := tendsto_nhds_unique ha' ht_bot
  have hb'eq : b' = (boundary δ bc).val := tendsto_nhds_unique hb' ht_top
  apply Subtype.ext
  rw [← hab', ha'eq, hb'eq, haction δ ac bc x hab.symm]

private lemma build_invariant_core
    {Γ : Type u} [Group Γ] [Countable Γ]
    {τ : @Measure APaths (borel APaths)}
    (deckDisk : Γ →* (ADisk ≃ₜ ADisk))
    (T : Γ → APaths → APaths)
    (hTm : letI : MeasurableSpace APaths := borel APaths; ∀ δ, Measurable (T δ))
    (hTmap : letI : MeasurableSpace APaths := borel APaths; ∀ δ, τ.map (T δ) = τ)
    (hTae : ∀ δ, ∀ᵐ c ∂τ, (∃ s : ℝ, ∀ t : ℝ, T δ c t = deckDisk δ (c (t + s))) ∧
      ∀ t : ℝ, ‖(T δ c 0).val‖ ≤ ‖(T δ c t).val‖ ∧
        (‖(T δ c 0).val‖ = ‖(T δ c t).val‖ → 0 ≤ t))
    (good : Set APaths)
    (hgood : ∀ᵐ c ∂τ, c ∈ good)
    (hrec : ∀ᵐ c ∂τ, ∀ t : ℝ, ‖(c 0).val‖ ≤ ‖(c t).val‖ ∧
      (‖(c 0).val‖ = ‖(c t).val‖ → 0 ≤ t)) :
    letI : MeasurableSpace APaths := borel APaths
    ∃ Core : Set APaths, MeasurableSet Core ∧ τ Coreᶜ = 0 ∧
      (∀ c ∈ Core, c ∈ good ∧
        ∀ δ : Γ, (∃ s : ℝ, ∀ t : ℝ, T δ c t = deckDisk δ (c (t + s))) ∧
          T δ c ∈ Core ∧ T 1 c = c ∧ ∀ γ : Γ, T γ (T δ c) = T (γ * δ) c) := by
  let _ : MeasurableSpace APaths := borel APaths
  let recSet : Set APaths := {c | ∀ t : ℝ, ‖(c 0).val‖ ≤ ‖(c t).val‖ ∧
    (‖(c 0).val‖ = ‖(c t).val‖ → 0 ≤ t)}
  let shiftSet (δ : Γ) : Set APaths :=
    {c | ∃ s : ℝ, ∀ t : ℝ, T δ c t = deckDisk δ (c (t + s))}
  have hbad_null : τ (goodᶜ ∪ recSetᶜ ∪ ⋃ δ : Γ, (shiftSet δ)ᶜ) = 0 :=
    measure_union_null (measure_union_null (ae_iff.mp hgood) (ae_iff.mp hrec))
      (measure_iUnion_null fun δ ↦ ae_iff.mp ((hTae δ).mono fun _ hc ↦ hc.1))
  obtain ⟨Bad, hBad_sub, hBad_meas, hBad_null⟩ := exists_measurable_superset_of_null hbad_null
  let Core : Set APaths :=
    Badᶜ ∩ (⋂ δ : Γ, T δ ⁻¹' Badᶜ) ∩ (⋂ δ : Γ, ⋂ γ : Γ, T δ ⁻¹' (T γ ⁻¹' Badᶜ))
  have hCore_meas : MeasurableSet Core :=
    (hBad_meas.compl.inter (MeasurableSet.iInter fun δ ↦ hTm δ hBad_meas.compl)).inter
      (MeasurableSet.iInter fun δ ↦ MeasurableSet.iInter fun γ ↦ hTm δ (hTm γ hBad_meas.compl))
  have hCore_null : τ Coreᶜ = 0 := by
    have hcompl : Coreᶜ =
        Bad ∪ (⋃ δ : Γ, T δ ⁻¹' Bad) ∪ (⋃ δ : Γ, ⋃ γ : Γ, T δ ⁻¹' (T γ ⁻¹' Bad)) := by
      ext c; simp [Core, or_assoc]
    rw [hcompl]
    refine measure_union_null (measure_union_null hBad_null ?_) ?_
    · refine measure_iUnion_null fun δ ↦ ?_
      rw [← Measure.map_apply (hTm δ) hBad_meas, hTmap δ]; exact hBad_null
    · refine measure_iUnion_null fun δ ↦ measure_iUnion_null fun γ ↦ ?_
      rw [← Measure.map_apply (hTm δ) (hTm γ hBad_meas), hTmap δ,
        ← Measure.map_apply (hTm γ) hBad_meas, hTmap γ]
      exact hBad_null
  have hnotBad : ∀ c, c ∈ Badᶜ → c ∈ good ∧ c ∈ recSet ∧ ∀ δ : Γ, c ∈ shiftSet δ := by
    intro c hc
    have hnot : c ∉ goodᶜ ∪ recSetᶜ ∪ ⋃ δ : Γ, (shiftSet δ)ᶜ := fun h ↦ hc (hBad_sub h)
    simp only [mem_union, mem_compl_iff, mem_iUnion, not_or, not_not, not_exists] at hnot
    exact ⟨hnot.1.1, hnot.1.2, hnot.2⟩
  have hmul_eq : ∀ {c : APaths} (δ γ : Γ),
      c ∈ Badᶜ → T δ c ∈ Badᶜ → T (γ * δ) c ∈ Badᶜ → T γ (T δ c) ∈ Badᶜ →
      T γ (T δ c) = T (γ * δ) c := by
    intro c δ γ hc hδ hγδ hcomp
    obtain ⟨s₁, hs₁⟩ := (hnotBad c hc).2.2 δ
    obtain ⟨s₂, hs₂⟩ := (hnotBad (T δ c) hδ).2.2 γ
    obtain ⟨s₃, hs₃⟩ := (hnotBad c hc).2.2 (γ * δ)
    refine recenter_eq_of_shift (hnotBad _ hγδ).2.1 (hnotBad _ hcomp).2.1
      (s := s₁ + s₂ - s₃) fun t ↦ ?_
    rw [hs₂, hs₁, hs₃, map_mul, Homeomorph.mul_apply]
    have htime : t + s₂ + s₁ = t + (s₁ + s₂ - s₃) + s₃ := by ring
    rw [htime]
  have hone_eq : ∀ {c : APaths}, c ∈ Badᶜ → T 1 c ∈ Badᶜ → T 1 c = c := by
    intro c hc h1
    obtain ⟨s, hs⟩ := (hnotBad c hc).2.2 1
    refine recenter_eq_of_shift (hnotBad c hc).2.1 (hnotBad _ h1).2.1 (s := s) fun t ↦ ?_
    simpa using hs t
  refine ⟨Core, hCore_meas, hCore_null, fun c hc ↦ ?_⟩
  rcases hc with ⟨⟨hc0, hc1⟩, hc2⟩
  simp only [mem_iInter, mem_preimage] at hc1 hc2
  refine ⟨(hnotBad c hc0).1, fun δ ↦ ⟨(hnotBad c hc0).2.2 δ, ?_, hone_eq hc0 (hc1 1),
    fun γ ↦ hmul_eq δ γ hc0 (hc1 δ) (hc1 (γ * δ)) (hc2 δ γ)⟩⟩
  refine ⟨⟨hc1 δ, ?_⟩, ?_⟩
  · simp only [mem_iInter, mem_preimage]; intro γ; exact hc2 δ γ
  · simp only [mem_iInter, mem_preimage]
    intro γ₁ γ₂
    rw [hmul_eq δ γ₁ hc0 (hc1 δ) (hc1 (γ₁ * δ)) (hc2 δ γ₁)]
    exact hc2 (γ₁ * δ) γ₂

private lemma measure_eq_of_transversals
    {Γ : Type u} [Group Γ] [Countable Γ] {X : Type*} [MeasurableSpace X]
    (μ : Measure X) (Φ : Γ → X → X)
    (hΦm : ∀ δ, Measurable (Φ δ)) (hΦmap : ∀ δ, μ.map (Φ δ) = μ)
    {Core A B : Set X} (hCore_null : μ Coreᶜ = 0)
    (hA : MeasurableSet A) (hB : MeasurableSet B)
    (hA_sub : A ⊆ Core)
    (hΦ_inv : ∀ δ, ∀ x ∈ Core, Φ δ⁻¹ (Φ δ x) = x)
    (hA_to_B : ∀ x ∈ A, ∃! δ : Γ, Φ δ x ∈ B)
    (hB_to_A : ∀ y ∈ B, ∃! δ : Γ, Φ δ y ∈ A) :
    μ A = μ B := by
  let A_s : Γ → Set X := fun δ ↦ A ∩ Φ δ ⁻¹' B
  let B_s : Γ → Set X := fun δ ↦ B ∩ Φ δ⁻¹ ⁻¹' A
  have hAm : ∀ δ, MeasurableSet (A_s δ) := fun δ ↦ hA.inter (hΦm δ hB)
  have hBm : ∀ δ, MeasurableSet (B_s δ) := fun δ ↦ hB.inter (hΦm δ⁻¹ hA)
  have hA_eq : A = ⋃ δ : Γ, A_s δ := by
    ext x
    simp only [mem_iUnion, A_s, mem_inter_iff, mem_preimage]
    constructor
    · intro hx; obtain ⟨δ, hδ, _⟩ := hA_to_B x hx; exact ⟨δ, hx, hδ⟩
    · rintro ⟨_, hx, _⟩; exact hx
  have hA_disj : Pairwise (Disjoint on A_s) := fun δ₁ δ₂ hne ↦
    Set.disjoint_left.mpr fun x ⟨hxA, hx1⟩ ⟨_, hx2⟩ ↦
      hne ((hA_to_B x hxA).unique hx1 hx2)
  have hB_eq : B = ⋃ δ : Γ, B_s δ := by
    ext y
    simp only [mem_iUnion, B_s, mem_inter_iff, mem_preimage]
    constructor
    · intro hy; obtain ⟨γ, hγ, _⟩ := hB_to_A y hy
      exact ⟨γ⁻¹, hy, by simpa using hγ⟩
    · rintro ⟨_, hy, _⟩; exact hy
  have hB_disj : Pairwise (Disjoint on B_s) := fun δ₁ δ₂ hne ↦
    Set.disjoint_left.mpr fun y ⟨hyB, hy1⟩ ⟨_, hy2⟩ ↦
      hne (inv_injective ((hB_to_A y hyB).unique hy1 hy2))
  have hslice_eq : ∀ δ : Γ, μ (A_s δ) = μ (B_s δ) := fun δ ↦ by
    have hpre : Core ∩ Φ δ ⁻¹' (B_s δ) = A_s δ := by
      ext x
      simp only [mem_inter_iff, mem_preimage, A_s, B_s]
      constructor
      · rintro ⟨hxC, hxB, hxA⟩
        rw [hΦ_inv δ x hxC] at hxA
        exact ⟨hxA, hxB⟩
      · rintro ⟨hxA, hxB⟩
        exact ⟨hA_sub hxA, hxB, by rwa [hΦ_inv δ x (hA_sub hxA)]⟩
    have hnull_eq : μ (Φ δ ⁻¹' (B_s δ)) = μ (Core ∩ Φ δ ⁻¹' (B_s δ)) := by
      refine measure_congr ?_
      filter_upwards [ae_iff.mpr hCore_null] with x hx
      simp [hx]
    calc μ (A_s δ) = μ (Core ∩ Φ δ ⁻¹' (B_s δ)) := by rw [hpre]
      _ = μ (Φ δ ⁻¹' (B_s δ)) := hnull_eq.symm
      _ = (μ.map (Φ δ)) (B_s δ) := (Measure.map_apply (hΦm δ) (hBm δ)).symm
      _ = μ (B_s δ) := by rw [hΦmap δ]
  rw [hA_eq, measure_iUnion hA_disj hAm, hB_eq, measure_iUnion hB_disj hBm]
  exact tsum_congr hslice_eq

private lemma linked_preserved_by_shift
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk)
    (p : C(ADisk, M))
    (he_proj : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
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
    (action : FundamentalGroup M o →* (AEndPairs ≃ₜ AEndPairs))
    (deckDisk : FundamentalGroup M o →* (ADisk ≃ₜ ADisk))
    {δ : FundamentalGroup M o} {c₁ c₂ c₁' c₂' : APaths} {e₁ e₂ e₁' e₂' : AEndPairs}
    (hl1' : ∃ v : UnitSphere g, ∀ t, p (c₁' t) = baseProjection g (geodesicFlow g t v))
    (hl2' : ∃ v : UnitSphere g, ∀ t, p (c₂' t) = baseProjection g (geodesicFlow g t v))
    (he₁ : ∃ a b : ℂ, Tendsto (fun t ↦ (c₁ t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₁ t).val) atTop (𝓝 b) ∧ (a + b, a * b) = e₁.val)
    (he₂ : ∃ a b : ℂ, Tendsto (fun t ↦ (c₂ t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₂ t).val) atTop (𝓝 b) ∧ (a + b, a * b) = e₂.val)
    (he₁' : ∃ a b : ℂ, Tendsto (fun t ↦ (c₁' t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₁' t).val) atTop (𝓝 b) ∧ (a + b, a * b) = e₁'.val)
    (he₂' : ∃ a b : ℂ, Tendsto (fun t ↦ (c₂' t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₂' t).val) atTop (𝓝 b) ∧ (a + b, a * b) = e₂'.val)
    (hlink : (e₁, e₂) ∈ (currentIntersection action).1)
    {s₁ s₂ s t : ℝ} (hs₁ : ∀ r, c₁' r = deckDisk δ (c₁ (r + s₁)))
    (hs₂ : ∀ r, c₂' r = deckDisk δ (c₂ (r + s₂))) (hst : c₁ s = c₂ t) :
    (e₁', e₂') ∈ (currentIntersection action).1 := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  rcases hl1' with ⟨v₁, hv₁⟩
  rcases hl2' with ⟨v₂, hv₂⟩
  have hne : range c₁' ≠ range c₂' := by
    intro hr
    apply range_ne_of_linked action he₁ he₂ hlink
    ext w
    constructor
    · rintro ⟨r, rfl⟩
      have hw : deckDisk δ (c₁ r) ∈ range c₁' := ⟨r - s₁, by rw [hs₁, sub_add_cancel]⟩
      rw [hr] at hw; rcases hw with ⟨r', hr'⟩; rw [hs₂] at hr'
      exact ⟨r' + s₂, (deckDisk δ).injective hr'⟩
    · rintro ⟨r, rfl⟩
      have hw : deckDisk δ (c₂ r) ∈ range c₂' := ⟨r - s₂, by rw [hs₂, sub_add_cancel]⟩
      rw [← hr] at hw; rcases hw with ⟨r', hr'⟩; rw [hs₁] at hr'
      exact ⟨r' + s₁, (deckDisk δ).injective hr'⟩
  have hl1 : ∀ r, UniversalCover.proj (e.symm (c₁' r)) =
      baseProjection g (geodesicFlow g r v₁) :=
    fun r ↦ by rw [← he_proj, e.apply_symm_apply, hv₁ r]
  have hl2 : ∀ r, UniversalCover.proj (e.symm (c₂' r)) =
      baseProjection g (geodesicFlow g r v₂) :=
    fun r ↦ by rw [← he_proj, e.apply_symm_apply, hv₂ r]
  have hmeet : c₁' (s - s₁) = c₂' (t - s₂) := by
    rw [hs₁, hs₂, sub_add_cancel, sub_add_cancel, hst]
  exact (linkedCrossingCriterion o g h hg e hdist action c₁' c₂' v₁ v₂ hl1 hl2 hne
    e₁' e₂' he₁' he₂').1.mp ⟨s - s₁, t - s₂, hmeet⟩

private lemma unique_crossing_point_of_linked
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk)
    (p : C(ADisk, M))
    (he_proj : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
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
    (action : FundamentalGroup M o →* (AEndPairs ≃ₜ AEndPairs))
    {c₁ c₂ : APaths} {e₁ e₂ : AEndPairs}
    (hl1 : ∃ v : UnitSphere g, ∀ t, p (c₁ t) = baseProjection g (geodesicFlow g t v))
    (hl2 : ∃ v : UnitSphere g, ∀ t, p (c₂ t) = baseProjection g (geodesicFlow g t v))
    (he₁ : ∃ a b : ℂ, Tendsto (fun t ↦ (c₁ t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₁ t).val) atTop (𝓝 b) ∧ (a + b, a * b) = e₁.val)
    (he₂ : ∃ a b : ℂ, Tendsto (fun t ↦ (c₂ t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c₂ t).val) atTop (𝓝 b) ∧ (a + b, a * b) = e₂.val)
    (hlink : (e₁, e₂) ∈ (currentIntersection action).1) :
    ∃! z : ADisk, ∃ s t : ℝ, c₁ s = c₂ t ∧ c₁ s = z := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  rcases hl1 with ⟨v₁, hv₁⟩
  rcases hl2 with ⟨v₂, hv₂⟩
  have hL1 : ∀ t, UniversalCover.proj (e.symm (c₁ t)) =
      baseProjection g (geodesicFlow g t v₁) :=
    fun t ↦ by rw [← he_proj, e.apply_symm_apply, hv₁ t]
  have hL2 : ∀ t, UniversalCover.proj (e.symm (c₂ t)) =
      baseProjection g (geodesicFlow g t v₂) :=
    fun t ↦ by rw [← he_proj, e.apply_symm_apply, hv₂ t]
  have hcrit := linkedCrossingCriterion o g h hg e hdist action c₁ c₂ v₁ v₂ hL1 hL2
    (range_ne_of_linked action he₁ he₂ hlink) e₁ e₂ he₁ he₂
  obtain ⟨s₀, t₀, hst₀⟩ := hcrit.1.mpr hlink
  refine ⟨c₁ s₀, ⟨s₀, t₀, hst₀, rfl⟩, fun z ⟨s, t, hst, hz⟩ ↦ ?_⟩
  have hpair : (s, t) = (s₀, t₀) := hcrit.2.1 hst hst₀
  have hs : s = s₀ := congrArg Prod.fst hpair
  rw [← hz, hs]

private structure ActualSetup
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) where
  e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk
  p : C(ADisk, M)
  hp : IsCoveringMap p
  he_proj : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x
  hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))
  deck : FundamentalGroup M o →* (AClosedDisk ≃ₜ AClosedDisk)
  boundary : FundamentalGroup M o →* (ACircle ≃ₜ ACircle)
  action : FundamentalGroup M o →* (AEndPairs ≃ₜ AEndPairs)
  hdeck_disk : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
        (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val = (e (δ • x)).val
  hdeck_circle : ∀ (δ : FundamentalGroup M o) (z : ACircle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val
  haction : ∀ (δ : FundamentalGroup M o) (a b : ACircle) (q : AEndPairs),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)

private structure CoreData
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {g h : SmoothMetric B M} {hg : NoConjugatePoints g} {o : M}
    (S : ActualSetup g h hg o) (deckDisk : FundamentalGroup M o →* (ADisk ≃ₜ ADisk))
    (τ : @Measure APaths (borel APaths)) (ends : APaths → AEndPairs) where
  T : FundamentalGroup M o → APaths → APaths
  hTm : letI : MeasurableSpace APaths := borel APaths; ∀ δ, Measurable (T δ)
  hTmap : letI : MeasurableSpace APaths := borel APaths; ∀ δ, τ.map (T δ) = τ
  Core : Set APaths
  hCoreM : letI : MeasurableSpace APaths := borel APaths; MeasurableSet Core
  hCoreN : τ Coreᶜ = 0
  hCore : ∀ c ∈ Core,
    ((∃ v : UnitSphere g, ∀ t, S.p (c t) = baseProjection g (geodesicFlow g t v)) ∧
      (∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val)) ∧
    ∀ δ : FundamentalGroup M o,
      (∃ s : ℝ, ∀ t : ℝ, T δ c t = deckDisk δ (c (t + s))) ∧
      T δ c ∈ Core ∧ T 1 c = c ∧ ∀ γ, T γ (T δ c) = T (γ * δ) c

section SetupLemmas

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {g h : SmoothMetric B M} {hg : NoConjugatePoints g} {o : M}

private def mkDeckDisk (S : ActualSetup g h hg o) :
    FundamentalGroup M o →* (ADisk ≃ₜ ADisk) :=
  letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  letI : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  letI := (UniversalCover.isQuotientCoveringMap (x₀ := o)).toContinuousConstSMul
  { toFun := fun δ ↦ (S.e.symm.trans (Homeomorph.smul δ)).trans S.e
    map_one' := by ext z; simp
    map_mul' := fun δ₁ δ₂ ↦ by ext z; simp [mul_smul] }

private lemma mkDeckDisk_props (S : ActualSetup g h hg o) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let dd := mkDeckDisk S
    (∀ δ (x : UniversalCover o), dd δ (S.e x) = S.e (δ • x)) ∧
    (∀ δ (z : ADisk), (dd δ z).val =
      (S.deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val) ∧
    (∀ δ (z : ADisk), S.p (dd δ z) = S.p z) ∧
    (∀ z w : ADisk, S.p z = S.p w → ∃! δ : FundamentalGroup M o, dd δ z = w) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  have hcov := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have _ := hcov.toContinuousConstSMul
  have _ := hcov.isCancelSMul
  refine ⟨fun δ x ↦ by simp [mkDeckDisk], fun δ z ↦ by
      simpa [mkDeckDisk] using (S.hdeck_disk δ (S.e.symm z)).symm,
    fun δ z ↦ by
      have h1 := S.he_proj (δ • S.e.symm z); rw [hcov.map_smul] at h1
      simpa [mkDeckDisk] using h1.trans (S.he_proj (S.e.symm z)).symm, fun z w hpzw ↦ ?_⟩
  have hproj : UniversalCover.proj (x₀ := o) (S.e.symm z) =
      UniversalCover.proj (S.e.symm w) := by
    simpa [← S.he_proj] using hpzw
  obtain ⟨δ, hδ⟩ := hcov.apply_eq_iff_mem_orbit.mp hproj.symm
  refine ⟨δ, by simpa [mkDeckDisk] using congrArg S.e hδ, fun γ hγ ↦ ?_⟩
  exact IsCancelSMul.right_cancel γ δ (S.e.symm z)
    ((S.e.injective (by simpa [mkDeckDisk] using hγ)).trans hδ.symm)

private lemma core_A_to_B (S : ActualSetup g h hg o)
    {τ₁ τ₂ : @Measure APaths (borel APaths)} {ends₁ ends₂ : APaths → AEndPairs}
    (C₁ : CoreData S (mkDeckDisk S) τ₁ ends₁) (C₂ : CoreData S (mkDeckDisk S) τ₂ ends₂)
    (W : Set ADisk) (hWsec : ∀ x : M, ∃! z : ADisk, z ∈ W ∧ S.p z = x)
    {c₁ c₂ : APaths} (hC : (c₁, c₂) ∈ C₁.Core ×ˢ C₂.Core)
    (hlink : (ends₁ c₁, ends₂ c₂) ∈ (currentIntersection S.action).1) :
    ∃! δ : FundamentalGroup M o,
      (C₁.T δ c₁, C₂.T δ c₂) ∈ (C₁.Core ×ˢ C₂.Core) ∩ {q |
        (∃ v : UnitSphere g, ∀ t, S.p (q.1 t) = baseProjection g (geodesicFlow g t v)) ∧
        (∃ v : UnitSphere g, ∀ t, S.p (q.2 t) = baseProjection g (geodesicFlow g t v)) ∧
        (∃ a b : ℂ, Tendsto (fun t ↦ (q.1 t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (q.1 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₁ q.1).val) ∧
        (∃ a b : ℂ, Tendsto (fun t ↦ (q.2 t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (q.2 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₂ q.2).val) ∧
        (ends₁ q.1, ends₂ q.2) ∈ (currentIntersection S.action).1 ∧
        ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W} := by
  have ⟨_, _, hdd_p, hdd_orbit⟩ := mkDeckDisk_props S
  obtain ⟨z₀, ⟨s₀, t₀, hst₀, hz₀⟩, _⟩ := unique_crossing_point_of_linked g h hg o S.e S.p S.he_proj
    S.hdist S.action (C₁.hCore c₁ hC.1).1.1 (C₂.hCore c₂ hC.2).1.1 (C₁.hCore c₁ hC.1).1.2
    (C₂.hCore c₂ hC.2).1.2 hlink
  obtain ⟨w₀, ⟨hw₀W, hw₀p⟩, hw₀_uniq⟩ := hWsec (S.p z₀)
  obtain ⟨δ₀, hδ₀, hδ₀_uniq⟩ := hdd_orbit z₀ w₀ hw₀p.symm
  refine ⟨δ₀, ?_, fun δ hδB ↦ ?_⟩
  · have hΦC : (C₁.T δ₀ c₁, C₂.T δ₀ c₂) ∈ C₁.Core ×ˢ C₂.Core :=
      ⟨((C₁.hCore c₁ hC.1).2 δ₀).2.1, ((C₂.hCore c₂ hC.2).2 δ₀).2.1⟩
    obtain ⟨⟨s₁, hs₁⟩, _, _, _⟩ := (C₁.hCore c₁ hC.1).2 δ₀
    obtain ⟨⟨s₂, hs₂⟩, _, _, _⟩ := (C₂.hCore c₂ hC.2).2 δ₀
    have hlink' := linked_preserved_by_shift g h hg o S.e S.p S.he_proj S.hdist S.action
      (mkDeckDisk S) (C₁.hCore _ hΦC.1).1.1 (C₂.hCore _ hΦC.2).1.1 (C₁.hCore c₁ hC.1).1.2
      (C₂.hCore c₂ hC.2).1.2 (C₁.hCore _ hΦC.1).1.2 (C₂.hCore _ hΦC.2).1.2 hlink hs₁ hs₂ hst₀
    refine ⟨hΦC, (C₁.hCore _ hΦC.1).1.1, (C₂.hCore _ hΦC.2).1.1, (C₁.hCore _ hΦC.1).1.2,
      (C₂.hCore _ hΦC.2).1.2, hlink', s₀ - s₁, t₀ - s₂, ?_, ?_⟩
    · dsimp only; rw [hs₁, hs₂, sub_add_cancel, sub_add_cancel, hst₀]
    · dsimp only; rw [hs₁, sub_add_cancel, hz₀, hδ₀]; exact hw₀W
  · rcases hδB with ⟨hΦC, _, _, _, _, hlink', s', t', hst', hw'W⟩
    obtain ⟨⟨s₁, hs₁⟩, _, _, _⟩ := (C₁.hCore c₁ hC.1).2 δ
    obtain ⟨⟨s₂, hs₂⟩, _, _, _⟩ := (C₂.hCore c₂ hC.2).2 δ
    obtain ⟨_, _, hz'_uniq⟩ := unique_crossing_point_of_linked g h hg o S.e S.p S.he_proj S.hdist
      S.action (C₁.hCore _ hΦC.1).1.1 (C₂.hCore _ hΦC.2).1.1 (C₁.hCore _ hΦC.1).1.2
      (C₂.hCore _ hΦC.2).1.2 hlink'
    have hz_eq : C₁.T δ c₁ s' = mkDeckDisk S δ z₀ := by
      have h1 := hz'_uniq (C₁.T δ c₁ s') ⟨s', t', hst', rfl⟩
      have h2 := hz'_uniq (mkDeckDisk S δ (c₁ s₀)) ⟨s₀ - s₁, t₀ - s₂,
        by rw [hs₁, hs₂, sub_add_cancel, sub_add_cancel, hst₀], by rw [hs₁, sub_add_cancel]⟩
      rw [h1, ← h2, hz₀]
    exact hδ₀_uniq δ (hw₀_uniq _ ⟨hz_eq ▸ hw'W, hdd_p δ z₀⟩)

private lemma core_B_to_A (S : ActualSetup g h hg o)
    {τ₁ τ₂ : @Measure APaths (borel APaths)} {ends₁ ends₂ : APaths → AEndPairs}
    (C₁ : CoreData S (mkDeckDisk S) τ₁ ends₁) (C₂ : CoreData S (mkDeckDisk S) τ₂ ends₂)
    (D : {T : Set (AEndPairs × AEndPairs) //
      MeasurableSet T ∧ T ⊆ (currentIntersection S.action).1 ∧
      ∀ q : AEndPairs × AEndPairs, q ∈ (currentIntersection S.action).1 →
        ∃! z : AEndPairs × AEndPairs, z ∈ T ∧
          ∃ δ : FundamentalGroup M o, z = (S.action δ q.1, S.action δ q.2)})
    {c₁ c₂ : APaths} (hC : (c₁, c₂) ∈ C₁.Core ×ˢ C₂.Core)
    (hlink : (ends₁ c₁, ends₂ c₂) ∈ (currentIntersection S.action).1) :
    ∃! δ : FundamentalGroup M o,
      (C₁.T δ c₁, C₂.T δ c₂) ∈ (C₁.Core ×ˢ C₂.Core) ∩ (Prod.map ends₁ ends₂) ⁻¹' D.val := by
  have ⟨_, hdd_val, _, _⟩ := mkDeckDisk_props S
  have hΦ_ends : ∀ δ, (ends₁ (C₁.T δ c₁), ends₂ (C₂.T δ c₂)) =
      (S.action δ (ends₁ c₁), S.action δ (ends₂ c₂)) := fun δ ↦ by
    obtain ⟨⟨_, he₁⟩, hP₁⟩ := C₁.hCore c₁ hC.1
    obtain ⟨⟨_, he₂⟩, hP₂⟩ := C₂.hCore c₂ hC.2
    obtain ⟨⟨s₁, hs₁⟩, hT₁c, _, _⟩ := hP₁ δ
    obtain ⟨⟨s₂, hs₂⟩, hT₂c, _, _⟩ := hP₂ δ
    exact Prod.ext
      (ends_equivariant_of_shift S.deck S.boundary S.action S.hdeck_circle S.haction he₁
        (C₁.hCore _ hT₁c).1.2 fun t ↦ by rw [hs₁ t, hdd_val])
      (ends_equivariant_of_shift S.deck S.boundary S.action S.hdeck_circle S.haction he₂
        (C₂.hCore _ hT₂c).1.2 fun t ↦ by rw [hs₂ t, hdd_val])
  obtain ⟨zD, ⟨hzD, δ₀, hδ₀⟩, hzD_uniq⟩ := D.property.2.2 (ends₁ c₁, ends₂ c₂) hlink
  refine ⟨δ₀, ?_, fun δ hδA ↦ ?_⟩
  · refine ⟨⟨((C₁.hCore c₁ hC.1).2 δ₀).2.1, ((C₂.hCore c₂ hC.2).2 δ₀).2.1⟩, ?_⟩
    change (ends₁ (C₁.T δ₀ c₁), ends₂ (C₂.T δ₀ c₂)) ∈ D.val
    rw [hΦ_ends δ₀, ← hδ₀]; exact hzD
  · rcases hδA with ⟨_, hmemD⟩
    change (ends₁ (C₁.T δ c₁), ends₂ (C₂.T δ c₂)) ∈ D.val at hmemD
    rw [hΦ_ends δ] at hmemD
    have hEqZ : (S.action δ (ends₁ c₁), S.action δ (ends₂ c₂)) = zD :=
      hzD_uniq _ ⟨hmemD, δ, rfl⟩
    rw [hδ₀] at hEqZ
    have hfix1 : S.action (δ₀⁻¹ * δ) (ends₁ c₁) = ends₁ c₁ := by
      have h1 : S.action δ (ends₁ c₁) = S.action δ₀ (ends₁ c₁) := congrArg Prod.fst hEqZ
      rw [map_mul, Homeomorph.mul_apply, h1]; simp
    have hfix2 : S.action (δ₀⁻¹ * δ) (ends₂ c₂) = ends₂ c₂ := by
      have h2 : S.action δ (ends₂ c₂) = S.action δ₀ (ends₂ c₂) := congrArg Prod.snd hEqZ
      rw [map_mul, Homeomorph.mul_apply, h2]; simp
    have htriv := action_free_on_linked h o S.e S.hdist S.deck S.boundary S.action S.hdeck_disk
      S.hdeck_circle S.haction hlink hfix1 hfix2
    exact (inv_mul_eq_one.mp htriv).symm

private lemma mkCoreData (S : ActualSetup g h hg o)
    {ν : FiniteMeasure (UnitSphere g)} {τ : @Measure APaths (borel APaths)}
    {ends : APaths → AEndPairs}
    (hrev : (ν : Measure (UnitSphere g)).map (reversal g) = ν)
    (hfl : ∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν)
    (htr : (endpointCurrent g S.p S.hp).2.1 ν τ)
    (hends_ae : ∀ᵐ c ∂τ, ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val) :
    Nonempty (CoreData S (mkDeckDisk S) τ ends) := by
  let _ : MeasurableSpace APaths := borel APaths
  have _ : Countable (FundamentalGroup M o) := countable_fundamentalGroup (B := B) o S.e
  rcases htr with ⟨hτ_sf, init, hinit_m, hinit_ae, hlift_m⟩
  have ⟨hdd_eq, _, _, _⟩ := mkDeckDisk_props S
  have hlift := transverseDisintegration g hg o S.e S.p S.hp (mkDeckDisk S) S.he_proj hdd_eq
  obtain ⟨_, τ', _, hτ'_uniq, hT_ex⟩ := hlift.2.2 ν hrev hfl
  rw [← hτ'_uniq τ ⟨hτ_sf, init, hinit_m, hinit_ae, hlift_m⟩] at hT_ex
  choose T hTm hTmap hTae using hT_ex
  obtain ⟨Core, hCoreM, hCoreN, hCore⟩ := build_invariant_core (mkDeckDisk S) T hTm hTmap hTae
    {c | (∃ v : UnitSphere g, ∀ t, S.p (c t) = baseProjection g (geodesicFlow g t v)) ∧
      (∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val)}
    ((hinit_ae.mono fun c hc ↦ ⟨init c, fun t ↦ (hc t).1⟩).and hends_ae)
    (hinit_ae.mono fun c hc t ↦ (hc t).2)
  exact ⟨⟨T, hTm, hTmap, Core, hCoreM, hCoreN, hCore⟩⟩

private lemma actualCrossing_mass_eq (S : ActualSetup g h hg o)
    (D : {T : Set (AEndPairs × AEndPairs) //
      MeasurableSet T ∧ T ⊆ (currentIntersection S.action).1 ∧
      ∀ q : AEndPairs × AEndPairs, q ∈ (currentIntersection S.action).1 →
        ∃! z : AEndPairs × AEndPairs, z ∈ T ∧
          ∃ δ : FundamentalGroup M o, z = (S.action δ q.1, S.action δ q.2)})
    (W : Set ADisk) (hW : MeasurableSet W) (hWsec : ∀ x : M, ∃! z : ADisk, z ∈ W ∧ S.p z = x)
    (α β : (geodesicCurrents S.action).1) (ν₁ ν₂ : FiniteMeasure (UnitSphere g))
    (τ₁ τ₂ : @Measure APaths (borel APaths)) (ends₁ ends₂ : APaths → AEndPairs)
    (hrev₁ : (ν₁ : Measure (UnitSphere g)).map (reversal g) = ν₁)
    (hfl₁ : ∀ t : ℝ, (ν₁ : Measure (UnitSphere g)).map (geodesicFlow g t) = ν₁)
    (htr₁ : (endpointCurrent g S.p S.hp).2.1 ν₁ τ₁)
    (hends₁_m : letI : MeasurableSpace APaths := borel APaths; Measurable ends₁)
    (hends₁_ae : ∀ᵐ c ∂τ₁, ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₁ c).val)
    (hmap₁ : letI : MeasurableSpace APaths := borel APaths; τ₁.map ends₁ = α.val)
    (hrev₂ : (ν₂ : Measure (UnitSphere g)).map (reversal g) = ν₂)
    (hfl₂ : ∀ t : ℝ, (ν₂ : Measure (UnitSphere g)).map (geodesicFlow g t) = ν₂)
    (htr₂ : (endpointCurrent g S.p S.hp).2.1 ν₂ τ₂)
    (hends₂_m : letI : MeasurableSpace APaths := borel APaths; Measurable ends₂)
    (hends₂_ae : ∀ᵐ c ∂τ₂, ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₂ c).val)
    (hmap₂ : letI : MeasurableSpace APaths := borel APaths; τ₂.map ends₂ = β.val) :
    letI : MeasurableSpace APaths := borel APaths
    (currentIntersection S.action).2 D α β = (τ₁.prod τ₂) {q |
      (∃ v : UnitSphere g, ∀ t, S.p (q.1 t) = baseProjection g (geodesicFlow g t v)) ∧
      (∃ v : UnitSphere g, ∀ t, S.p (q.2 t) = baseProjection g (geodesicFlow g t v)) ∧
      (∃ a b : ℂ, Tendsto (fun t ↦ (q.1 t).val) atBot (𝓝 a) ∧
        Tendsto (fun t ↦ (q.1 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₁ q.1).val) ∧
      (∃ a b : ℂ, Tendsto (fun t ↦ (q.2 t).val) atBot (𝓝 a) ∧
        Tendsto (fun t ↦ (q.2 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₂ q.2).val) ∧
      (ends₁ q.1, ends₂ q.2) ∈ (currentIntersection S.action).1 ∧
      ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W} := by
  let _ : MeasurableSpace APaths := borel APaths
  have _ : BorelSpace APaths := ⟨rfl⟩
  have _ : Countable (FundamentalGroup M o) := countable_fundamentalGroup (B := B) o S.e
  have _ : SigmaFinite τ₁ := htr₁.1
  have _ : SigmaFinite τ₂ := htr₂.1
  obtain ⟨C₁⟩ := mkCoreData S hrev₁ hfl₁ htr₁ hends₁_ae
  obtain ⟨C₂⟩ := mkCoreData S hrev₂ hfl₂ htr₂ hends₂_ae
  let Core := C₁.Core ×ˢ C₂.Core
  have hCore_null : (τ₁.prod τ₂) Coreᶜ = 0 := by
    have hsub : Coreᶜ ⊆ (C₁.Coreᶜ ×ˢ univ) ∪ (univ ×ˢ C₂.Coreᶜ) := fun ⟨c₁, c₂⟩ h ↦ by
      by_cases h1 : c₁ ∈ C₁.Core
      · right; exact ⟨mem_univ _, fun h2 ↦ h ⟨h1, h2⟩⟩
      · left; exact ⟨h1, mem_univ _⟩
    refine measure_mono_null hsub (measure_union_null ?_ ?_)
    · rw [Measure.prod_prod, C₁.hCoreN, zero_mul]
    · rw [Measure.prod_prod, C₂.hCoreN, mul_zero]
  have hAB : (τ₁.prod τ₂) (Core ∩ (Prod.map ends₁ ends₂) ⁻¹' D.val) =
      (τ₁.prod τ₂) (Core ∩ {q |
        (∃ v : UnitSphere g, ∀ t, S.p (q.1 t) = baseProjection g (geodesicFlow g t v)) ∧
        (∃ v : UnitSphere g, ∀ t, S.p (q.2 t) = baseProjection g (geodesicFlow g t v)) ∧
        (∃ a b : ℂ, Tendsto (fun t ↦ (q.1 t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (q.1 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₁ q.1).val) ∧
        (∃ a b : ℂ, Tendsto (fun t ↦ (q.2 t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (q.2 t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends₂ q.2).val) ∧
        (ends₁ q.1, ends₂ q.2) ∈ (currentIntersection S.action).1 ∧
        ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W}) := by
    refine measure_eq_of_transversals (τ₁.prod τ₂) (fun δ ↦ Prod.map (C₁.T δ) (C₂.T δ))
      (fun δ ↦ (C₁.hTm δ).prodMap (C₂.hTm δ))
      (fun δ ↦ by rw [← Measure.map_prod_map τ₁ τ₂ (C₁.hTm δ) (C₂.hTm δ), C₁.hTmap δ, C₂.hTmap δ])
      hCore_null ((C₁.hCoreM.prod C₂.hCoreM).inter ((hends₁_m.prodMap hends₂_m) D.property.1))
      ((C₁.hCoreM.prod C₂.hCoreM).inter (measurableSet_crossings g h hg o S.e S.p S.he_proj S.hdist
        S.action W hW ends₁ ends₂ hends₁_m hends₂_m))
      inter_subset_left
      (fun δ ⟨c₁, c₂⟩ ⟨hc₁, hc₂⟩ ↦ Prod.ext
        (by dsimp only [Prod.map]
            rw [((C₁.hCore c₁ hc₁).2 δ).2.2.2 δ⁻¹, inv_mul_cancel, ((C₁.hCore c₁ hc₁).2 δ).2.2.1])
        (by dsimp only [Prod.map]
            rw [((C₂.hCore c₂ hc₂).2 δ).2.2.2 δ⁻¹, inv_mul_cancel, ((C₂.hCore c₂ hc₂).2 δ).2.2.1]))
      (fun ⟨c₁, c₂⟩ ⟨hC, hD⟩ ↦ core_A_to_B S C₁ C₂ W hWsec hC (D.property.2.1 hD))
      (fun ⟨c₁, c₂⟩ ⟨hC, _, _, _, _, hlink, _⟩ ↦ core_B_to_A S C₁ C₂ D hC hlink)
  have hprod_map : (currentIntersection S.action).2 D α β =
      (τ₁.prod τ₂) ((Prod.map ends₁ ends₂) ⁻¹' D.val) := by
    change (α.val.prod β.val) D.val = _
    rw [← hmap₁, ← hmap₂, Measure.map_prod_map τ₁ τ₂ hends₁_m hends₂_m,
      Measure.map_apply (hends₁_m.prodMap hends₂_m) D.property.1]
  have hA_full : (τ₁.prod τ₂) ((Prod.map ends₁ ends₂) ⁻¹' D.val) =
      (τ₁.prod τ₂) (Core ∩ (Prod.map ends₁ ends₂) ⁻¹' D.val) := by
    refine measure_congr ?_; filter_upwards [ae_iff.mpr hCore_null] with q hq; simp [hq]
  rw [hprod_map, hA_full, hAB]
  refine measure_congr ?_
  filter_upwards [ae_iff.mpr hCore_null] with q hq
  simp [hq]

end SetupLemmas

end ActualHelpers

/-- In a common metric the ordered intersection of endpoint pushes is the product
transverse mass of actual linked crossings through a Borel section of the cover
(`GE-S4-actual`). -/
theorem actualCrossingIntersection
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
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
              ((boundary δ a).val + (boundary δ b).val,
                (boundary δ a).val * (boundary δ b).val)) →
        let paths := C(ℝ, disk)
        letI : MeasurableSpace paths := borel paths
        let isLine : paths → Prop := fun c ↦ ∃ v : UnitSphere g, ∀ t : ℝ,
          p (c t) = baseProjection g (geodesicFlow g t v)
        let hasEnds : paths → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        let linked := (currentIntersection action).1
        let Domain := {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
          ∀ q : E × E, q ∈ linked → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)}
        let represents : FiniteMeasure (UnitSphere g) → Measure paths →
            (paths → E) → Measure E → Prop := fun ν τ ends α ↦
          (ν : Measure (UnitSphere g)).map (reversal g) = ν ∧
          (∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν) ∧
          (endpointCurrent g p hp).2.1 ν τ ∧ Measurable ends ∧
          (∀ᵐ c ∂τ, hasEnds c (ends c)) ∧ τ.map ends = α
        ∀ (D : Domain) (W : Set disk), MeasurableSet W →
          (∀ x : M, ∃! z : disk, z ∈ W ∧ p z = x) →
          ∀ (α β : (geodesicCurrents action).1) (ν₁ ν₂ : FiniteMeasure (UnitSphere g))
            (τ₁ τ₂ : Measure paths) (ends₁ ends₂ : paths → E),
            represents ν₁ τ₁ ends₁ α.val → represents ν₂ τ₂ ends₂ β.val →
            let crossings : Set (paths × paths) := {q |
              isLine q.1 ∧ isLine q.2 ∧ hasEnds q.1 (ends₁ q.1) ∧ hasEnds q.2 (ends₂ q.2) ∧
              (ends₁ q.1, ends₂ q.2) ∈ linked ∧
              ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W}
            MeasurableSet crossings ∧
              (currentIntersection action).2 D α β = (τ₁.prod τ₂) crossings := by
  dsimp only
  intro e p hp he_proj hdist deck boundary action hdeck_disk hdeck_circle haction
    D W hW hWsec α β ν₁ ν₂ τ₁ τ₂ ends₁ ends₂ hrep₁ hrep₂
  rcases hrep₁ with ⟨hrev₁, hfl₁, htr₁, hends₁_m, hends₁_ae, hmap₁⟩
  rcases hrep₂ with ⟨hrev₂, hfl₂, htr₂, hends₂_m, hends₂_ae, hmap₂⟩
  let S : ActualSetup g h hg o :=
    ⟨e, p, hp, he_proj, hdist, deck, boundary, action, hdeck_disk, hdeck_circle, haction⟩
  exact ⟨measurableSet_crossings g h hg o e p he_proj hdist action W hW ends₁ ends₂ hends₁_m
    hends₂_m, actualCrossing_mass_eq S D W hW hWsec α β ν₁ ν₂ τ₁ τ₂ ends₁ ends₂ hrev₁ hfl₁ htr₁
    hends₁_m hends₁_ae hmap₁ hrev₂ hfl₂ htr₂ hends₂_m hends₂_ae hmap₂⟩

end GrassmannianYangyang.Provider
