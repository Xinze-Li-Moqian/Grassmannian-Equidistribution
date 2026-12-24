module

public import Grassmannian.Geometry.GeodesicCurrents.KleinModel
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Data.Nat.Pairing
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Compact exhaustion and sequential vague extraction on `KleinLine`

Provides an explicit compact exhaustion `kleinCompact`, piecewise-linear compactly supported
cutoffs `kleinCutoff` and extensions `extendCutoff`, and `sequential_vague_extract` for extracting
a vaguely convergent sequence of regular measures on `KleinLine`.
-/

@[expose] public noncomputable section

open Complex Filter MeasureTheory Set Topology
open scoped Classical CompactlySupported ComplexConjugate ENNReal NNReal Topology

namespace Grassmannian.Surfaces.Measures

/-! ### Section 3: Sequential vague extraction on `KleinLine` -/

/-- The `m`-th compact exhaustion set `{l : KleinLine | ‖l.val.1‖ ≤ 1 - 1 / (m + 2)}`. -/
def kleinCompact (m : ℕ) : Set KleinLine :=
  {l : KleinLine | ‖l.val.1‖ ≤ 1 - 1 / ((m : ℝ) + 2)}

/-- Each exhaustion set `kleinCompact m` is compact in `KleinLine`. -/
lemma isCompact_kleinCompact (m : ℕ) : IsCompact (kleinCompact m) := by
  set r : ℝ := 1 - 1 / ((m : ℝ) + 2)
  have hr_lt : r < 1 := by
    have : (0 : ℝ) < 1 / ((m : ℝ) + 2) := by positivity
    linarith
  let S : Set (ℂ × ℂ) :=
    (Metric.closedBall (0 : ℂ) r ×ˢ Metric.sphere (0 : ℂ) 1) ∩
      {q : ℂ × ℂ | q.2 * conj q.1 = -q.1}
  have hS_comp : IsCompact S :=
    ((isCompact_closedBall (0 : ℂ) r).prod (isCompact_sphere (0 : ℂ) 1)).inter_right
      (isClosed_eq (continuous_snd.mul (Complex.continuous_conj.comp continuous_fst))
        continuous_fst.neg)
  have hS_sub : S ⊆ {q : ℂ × ℂ | ‖q.1‖ < 1 ∧ ‖q.2‖ = 1 ∧ q.2 * conj q.1 = -q.1} := by
    rintro q ⟨⟨hq1, hq2⟩, hq3⟩
    exact ⟨(by simpa [Metric.mem_closedBall, dist_zero_right] using hq1 : ‖q.1‖ ≤ r).trans_lt hr_lt,
      by simpa [Metric.mem_sphere, dist_zero_right] using hq2, hq3⟩
  have heq : kleinCompact m = (Subtype.val : KleinLine → ℂ × ℂ) ⁻¹' S := by
    ext l
    simp only [kleinCompact, S, mem_preimage, mem_inter_iff, mem_prod, Metric.mem_closedBall,
      Metric.mem_sphere, dist_zero_right, mem_ofPred_eq]
    exact ⟨fun h ↦ ⟨⟨h, l.property.2.1⟩, l.property.2.2⟩, fun h ↦ h.1.1⟩
  rw [heq]
  have hind : Topology.IsInducing (Subtype.val : KleinLine → ℂ × ℂ) := ⟨rfl⟩
  exact (hind.isCompact_preimage_iff fun q hq ↦ ⟨⟨q, hS_sub hq⟩, rfl⟩).mpr hS_comp

private lemma kleinCutoff_val_eq_zero {m : ℕ} {l : KleinLine}
    (hl : 1 - 1 / ((m : ℝ) + 3) < ‖l.val.1‖) :
    max 0 (min 1 (((1 - 1 / ((m : ℝ) + 3)) - ‖l.val.1‖) /
      ((1 - 1 / ((m : ℝ) + 3)) - (1 - 1 / ((m : ℝ) + 2))))) = 0 := by
  have hr12 : 0 < (1 - 1 / ((m : ℝ) + 3)) - (1 - 1 / ((m : ℝ) + 2)) := by
    have : (1 : ℝ) / ((m : ℝ) + 3) < 1 / ((m : ℝ) + 2) :=
      one_div_lt_one_div_of_lt (by positivity) (by linarith)
    linarith
  have hneg : ((1 - 1 / ((m : ℝ) + 3)) - ‖l.val.1‖) /
      ((1 - 1 / ((m : ℝ) + 3)) - (1 - 1 / ((m : ℝ) + 2))) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (by linarith) hr12.le
  exact max_eq_left ((min_le_right _ _).trans hneg)

/-- Piecewise-linear compactly supported cutoff `χ_m : KleinLine →C_c ℝ` equal to `1` on
`kleinCompact m` and `0` outside `kleinCompact (m + 1)`. -/
def kleinCutoff (m : ℕ) : KleinLine →C_c ℝ where
  toFun l :=
    let r₁ : ℝ := 1 - 1 / ((m : ℝ) + 2)
    let r₂ : ℝ := 1 - 1 / ((m : ℝ) + 3)
    max 0 (min 1 ((r₂ - ‖l.val.1‖) / (r₂ - r₁)))
  continuous_toFun :=
    continuous_const.max (continuous_const.min
      ((continuous_const.sub (continuous_fst.comp continuous_subtypeVal).norm).div_const _))
  hasCompactSupport' := by
    refine HasCompactSupport.of_support_subset_isCompact (isCompact_kleinCompact (m + 1)) ?_
    intro l hl
    rw [Function.mem_support] at hl
    show ‖l.val.1‖ ≤ 1 - 1 / (((m + 1 : ℕ) : ℝ) + 2)
    by_contra hgt
    have hgt' : 1 - 1 / ((m : ℝ) + 3) < ‖l.val.1‖ := by
      have : 1 - 1 / (((m + 1 : ℕ) : ℝ) + 2) < ‖l.val.1‖ := lt_of_not_ge hgt
      have hcast : (((m + 1 : ℕ) : ℝ) + 2) = (m : ℝ) + 3 := by push_cast; ring
      rwa [hcast] at this
    exact hl (kleinCutoff_val_eq_zero hgt')

/-- The cutoff `kleinCutoff m` is everywhere nonnegative. -/
lemma kleinCutoff_nonneg (m : ℕ) (l : KleinLine) : 0 ≤ kleinCutoff m l :=
  le_max_left _ _

/-- The cutoff `kleinCutoff m` is everywhere at most `1`. -/
lemma kleinCutoff_le_one (m : ℕ) (l : KleinLine) : kleinCutoff m l ≤ 1 :=
  max_le zero_le_one (min_le_left _ _)

/-- The cutoff `kleinCutoff m` equals `1` on `kleinCompact m`. -/
lemma kleinCutoff_eq_one (m : ℕ) {l : KleinLine} (hl : l ∈ kleinCompact m) :
    kleinCutoff m l = 1 := by
  have hr12 : 0 < (1 - 1 / ((m : ℝ) + 3)) - (1 - 1 / ((m : ℝ) + 2)) := by
    have : (1 : ℝ) / ((m : ℝ) + 3) < 1 / ((m : ℝ) + 2) :=
      one_div_lt_one_div_of_lt (by positivity) (by linarith)
    linarith
  have hge : 1 ≤ ((1 - 1 / ((m : ℝ) + 3)) - ‖l.val.1‖) /
      ((1 - 1 / ((m : ℝ) + 3)) - (1 - 1 / ((m : ℝ) + 2))) := by
    rw [one_le_div hr12]
    have : ‖l.val.1‖ ≤ 1 - 1 / ((m : ℝ) + 2) := hl
    linarith
  change max 0 (min 1 _) = 1
  rw [min_eq_left hge, max_eq_right zero_le_one]

/-- The cutoff `kleinCutoff m` vanishes outside `kleinCompact (m + 1)`. -/
lemma kleinCutoff_eq_zero (m : ℕ) {l : KleinLine} (hl : l ∉ kleinCompact (m + 1)) :
    kleinCutoff m l = 0 := by
  have hgt : 1 - 1 / ((m : ℝ) + 3) < ‖l.val.1‖ := by
    have : 1 - 1 / (((m + 1 : ℕ) : ℝ) + 2) < ‖l.val.1‖ := lt_of_not_ge hl
    have hcast : (((m + 1 : ℕ) : ℝ) + 2) = (m : ℝ) + 3 := by push_cast; ring
    rwa [hcast] at this
  exact kleinCutoff_val_eq_zero hgt

/-- Given a continuous function `g` on `kleinCompact (m + 2)`, multiply by `kleinCutoff m` and
extend by zero to obtain a compactly supported continuous function on `KleinLine`. -/
def extendCutoff (m : ℕ) (g : C(kleinCompact (m + 2), ℝ)) : KleinLine →C_c ℝ where
  toFun l := if hl : l ∈ kleinCompact (m + 2) then kleinCutoff m l * g ⟨l, hl⟩ else 0
  continuous_toFun := by
    let U₁ : Set KleinLine := {l : KleinLine | ‖l.val.1‖ < 1 - 1 / (((m + 2 : ℕ) : ℝ) + 2)}
    let U₂ : Set KleinLine := (kleinCompact (m + 1))ᶜ
    have hU₁_open : IsOpen U₁ :=
      isOpen_lt (continuous_fst.comp continuous_subtypeVal).norm continuous_const
    have hU₂_open : IsOpen U₂ := (isCompact_kleinCompact (m + 1)).isClosed.isOpen_compl
    rw [continuous_iff_continuousAt]
    intro l
    by_cases h1 : l ∈ kleinCompact (m + 1)
    · have hl₁ : l ∈ U₁ := by
        have h1' : ‖l.val.1‖ ≤ 1 - 1 / (((m + 1 : ℕ) : ℝ) + 2) := h1
        have h2 : (1 : ℝ) / (((m + 2 : ℕ) : ℝ) + 2) < 1 / (((m + 1 : ℕ) : ℝ) + 2) :=
          one_div_lt_one_div_of_lt (by positivity) (by push_cast; linarith)
        show ‖l.val.1‖ < 1 - 1 / (((m + 2 : ℕ) : ℝ) + 2)
        linarith
      have hsub : U₁ ⊆ kleinCompact (m + 2) := fun x hx ↦
        show ‖x.val.1‖ ≤ 1 - 1 / (((m + 2 : ℕ) : ℝ) + 2) from le_of_lt hx
      have hcont : ContinuousOn (fun x : KleinLine ↦
          if hx : x ∈ kleinCompact (m + 2) then kleinCutoff m x * g ⟨x, hx⟩ else 0) U₁ := by
        rw [continuousOn_iff_continuous_domRestrict]
        have hprod : Continuous (fun x : U₁ ↦ kleinCutoff m x.val * g ⟨x.val, hsub x.property⟩) :=
          ((kleinCutoff m).continuous.comp continuous_subtypeVal).mul
            (g.continuous.comp (Continuous.subtype_mk continuous_subtypeVal _))
        exact hprod.congr fun x ↦ by simp [hsub x.property]
      exact hcont.continuousAt (hU₁_open.mem_nhds hl₁)
    · have hev : (fun x : KleinLine ↦
          if hx : x ∈ kleinCompact (m + 2) then kleinCutoff m x * g ⟨x, hx⟩ else 0) =ᶠ[𝓝 l] 0 := by
        filter_upwards [hU₂_open.mem_nhds h1] with x hx
        by_cases hx2 : x ∈ kleinCompact (m + 2)
        · simp [hx2, kleinCutoff_eq_zero m hx]
        · simp [hx2]
      exact (continuousAt_const (y := (0 : ℝ))).congr hev.symm
  hasCompactSupport' := by
    refine HasCompactSupport.of_support_subset_isCompact (isCompact_kleinCompact (m + 1)) ?_
    intro l hl
    rw [Function.mem_support] at hl
    by_contra hnot
    apply hl
    by_cases h2 : l ∈ kleinCompact (m + 2)
    · simp [h2, kleinCutoff_eq_zero m hnot]
    · simp [h2]

private lemma kleinCompact_mono {m n : ℕ} (h : m ≤ n) : kleinCompact m ⊆ kleinCompact n := by
  intro l hl
  have h1 : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / ((m : ℝ) + 2) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right h 2)
  show ‖l.val.1‖ ≤ 1 - 1 / ((n : ℝ) + 2)
  have hl' : ‖l.val.1‖ ≤ 1 - 1 / ((m : ℝ) + 2) := hl
  linarith

private lemma exists_kleinCompact_tsupport (f : KleinLine →C_c ℝ) :
    ∃ m : ℕ, tsupport f ⊆ kleinCompact m := by
  have hcov : tsupport f ⊆ ⋃ m : ℕ, {l : KleinLine | ‖l.val.1‖ < 1 - 1 / ((m : ℝ) + 2)} := by
    intro l _
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr l.property.1)
    refine mem_iUnion.mpr ⟨m, ?_⟩
    show ‖l.val.1‖ < 1 - 1 / ((m : ℝ) + 2)
    have hle : (1 : ℝ) / ((m : ℝ) + 2) ≤ 1 / ((m : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    linarith
  obtain ⟨F, hF⟩ := f.hasCompactSupport.elim_finite_subcover
    (fun m : ℕ ↦ {l : KleinLine | ‖l.val.1‖ < 1 - 1 / ((m : ℝ) + 2)})
    (fun m ↦ isOpen_lt (continuous_fst.comp continuous_subtypeVal).norm continuous_const) hcov
  refine ⟨F.sup id, fun l hl ↦ ?_⟩
  obtain ⟨k, hkF, hkl⟩ := mem_iUnion₂.mp (hF hl)
  have hkl' : l ∈ kleinCompact k := show ‖l.val.1‖ ≤ 1 - 1 / ((k : ℝ) + 2) from le_of_lt hkl
  exact kleinCompact_mono (Finset.le_sup (f := id) hkF) hkl'

private lemma extendCutoff_pw_bound {m : ℕ} {f : KleinLine →C_c ℝ}
    (hsupp : tsupport f ⊆ kleinCompact m) {g : C(kleinCompact (m + 2), ℝ)} {δ : ℝ} (hδ : 0 < δ)
    (hclose : ∀ l (hl : l ∈ kleinCompact (m + 2)), |g ⟨l, hl⟩ - f l| < δ) (l : KleinLine) :
    |f l - extendCutoff m g l| ≤ δ * kleinCutoff (m + 1) l := by
  by_cases h1 : l ∈ kleinCompact m
  · have h2 : l ∈ kleinCompact (m + 2) := kleinCompact_mono (by omega) h1
    have h1' : l ∈ kleinCompact (m + 1) := kleinCompact_mono (by omega) h1
    change |f l - (if hl : l ∈ kleinCompact (m + 2) then kleinCutoff m l * g ⟨l, hl⟩ else 0)| ≤ _
    simp only [h2, ↓reduceDIte]
    rw [kleinCutoff_eq_one m h1, one_mul, kleinCutoff_eq_one (m + 1) h1', mul_one, abs_sub_comm]
    exact (hclose l h2).le
  · have hf0 : f l = 0 := image_eq_zero_of_notMem_tsupport fun hl ↦ h1 (hsupp hl)
    by_cases h1' : l ∈ kleinCompact (m + 1)
    · have h2 : l ∈ kleinCompact (m + 2) := kleinCompact_mono (by omega) h1'
      change |f l - (if hl : l ∈ kleinCompact (m + 2) then kleinCutoff m l * g ⟨l, hl⟩ else 0)| ≤ _
      simp only [h2, ↓reduceDIte]
      rw [hf0, zero_sub, abs_neg, abs_mul, abs_of_nonneg (kleinCutoff_nonneg m l),
        kleinCutoff_eq_one (m + 1) h1', mul_one]
      have hg_lt : |g ⟨l, h2⟩| < δ := by simpa [hf0] using hclose l h2
      exact (mul_le_mul (kleinCutoff_le_one m l) hg_lt.le (abs_nonneg _) zero_le_one).trans_eq (one_mul δ)
    · change |f l - (if hl : l ∈ kleinCompact (m + 2) then kleinCutoff m l * g ⟨l, hl⟩ else 0)| ≤ _
      have hzero : (if hl : l ∈ kleinCompact (m + 2) then kleinCutoff m l * g ⟨l, hl⟩ else 0) = 0 := by
        split_ifs with h2
        · rw [kleinCutoff_eq_zero m h1', zero_mul]
        · rfl
      rw [hf0, hzero, sub_self, abs_zero]
      exact mul_nonneg hδ.le (kleinCutoff_nonneg (m + 1) l)

private lemma vague_tendsto_of_dense_test_seq
    {α : Measure KleinLine} (hα : α.Regular)
    {μ : ℕ → Measure KleinLine} (hμ_reg : ∀ n, (μ n).Regular)
    {g : ∀ m, ℕ → C(kleinCompact (m + 2), ℝ)}
    (hg_dense : ∀ m, DenseRange (g m))
    (hlim_χ : ∀ m, Tendsto (fun n ↦ ∫ l, kleinCutoff m l ∂(μ n)) atTop
      (𝓝 (∫ l, kleinCutoff m l ∂α)))
    (hlim_g : ∀ m k, Tendsto (fun n ↦ ∫ l, extendCutoff m (g m k) l ∂(μ n)) atTop
      (𝓝 (∫ l, extendCutoff m (g m k) l ∂α))) :
    ∀ f : KleinLine →C_c ℝ,
      Tendsto (fun n ↦ ∫ l, f l ∂(μ n)) atTop (𝓝 (∫ l, f l ∂α)) := by
  intro f
  obtain ⟨m, hsupp_m⟩ := exists_kleinCompact_tsupport f
  have hcomp : CompactSpace (kleinCompact (m + 2)) :=
    isCompact_iff_compactSpace.mp (isCompact_kleinCompact (m + 2))
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hM_pos : 0 < ∫ l, kleinCutoff (m + 1) l ∂α + 1 := by
    have hnn : 0 ≤ ∫ l, kleinCutoff (m + 1) l ∂α :=
      integral_nonneg (f := kleinCutoff (m + 1)) (kleinCutoff_nonneg (m + 1))
    linarith
  set M : ℝ := ∫ l, kleinCutoff (m + 1) l ∂α + 1
  set δ : ℝ := ε / (4 * M)
  have hδ : 0 < δ := by positivity
  let f_res : C(kleinCompact (m + 2), ℝ) :=
    ⟨fun l ↦ f l.val, f.continuous.comp continuous_subtypeVal⟩
  obtain ⟨k, hk⟩ := (Metric.denseRange_iff.mp (hg_dense m)) f_res δ hδ
  have hpw := extendCutoff_pw_bound hsupp_m hδ (fun l hl ↦ by
    have h1 := ContinuousMap.dist_apply_le_dist (f := g m k) (g := f_res) ⟨l, hl⟩
    rw [Real.dist_eq] at h1
    exact h1.trans_lt (by rwa [dist_comm]))
  have hint_diff : ∀ (ν : Measure KleinLine), ν.Regular →
      |∫ l, f l ∂ν - ∫ l, extendCutoff m (g m k) l ∂ν| ≤ δ * ∫ l, kleinCutoff (m + 1) l ∂ν := by
    intro ν hν
    have : ν.Regular := hν
    have hf_int : Integrable f ν := f.continuous.integrable_of_hasCompactSupport f.hasCompactSupport
    have hh_int : Integrable (extendCutoff m (g m k)) ν :=
      (extendCutoff m (g m k)).continuous.integrable_of_hasCompactSupport
        (extendCutoff m (g m k)).hasCompactSupport
    have hχ_int : Integrable (kleinCutoff (m + 1)) ν :=
      (kleinCutoff (m + 1)).continuous.integrable_of_hasCompactSupport
        (kleinCutoff (m + 1)).hasCompactSupport
    rw [← integral_sub hf_int hh_int, ← integral_const_mul]
    calc |∫ l, (f l - extendCutoff m (g m k) l) ∂ν|
        ≤ ∫ l, |f l - extendCutoff m (g m k) l| ∂ν := by
          simpa only [Real.norm_eq_abs] using
            norm_integral_le_integral_norm (fun l ↦ f l - extendCutoff m (g m k) l)
      _ ≤ ∫ l, δ * kleinCutoff (m + 1) l ∂ν :=
          integral_mono (hf_int.sub hh_int).norm (hχ_int.const_mul δ) hpw
  filter_upwards [(Metric.tendsto_nhds.mp (hlim_g m k)) (ε / 4) (by positivity),
    (Metric.tendsto_nhds.mp (hlim_χ (m + 1))) 1 zero_lt_one] with n hn_h hn_χ
  rw [Real.dist_eq] at hn_h hn_χ ⊢
  have hχ_le : ∫ l, kleinCutoff (m + 1) l ∂(μ n) ≤ M := by linarith [(abs_lt.mp hn_χ).2]
  have hα_le : ∫ l, kleinCutoff (m + 1) l ∂α ≤ M := by simp only [M]; linarith
  have hd1 : |∫ l, f l ∂(μ n) - ∫ l, extendCutoff m (g m k) l ∂(μ n)| ≤ ε / 4 :=
    (hint_diff (μ n) (hμ_reg n)).trans
      ((mul_le_mul_of_nonneg_left hχ_le hδ.le).trans_eq (by simp only [δ]; field_simp [hM_pos.ne']))
  have hd2 : |∫ l, f l ∂α - ∫ l, extendCutoff m (g m k) l ∂α| ≤ ε / 4 :=
    (hint_diff α hα).trans
      ((mul_le_mul_of_nonneg_left hα_le hδ.le).trans_eq (by simp only [δ]; field_simp [hM_pos.ne']))
  have htri := abs_sub_le (∫ l, f l ∂(μ n)) (∫ l, extendCutoff m (g m k) l ∂(μ n)) (∫ l, f l ∂α)
  have htri2 := abs_sub_le (∫ l, extendCutoff m (g m k) l ∂(μ n))
    (∫ l, extendCutoff m (g m k) l ∂α) (∫ l, f l ∂α)
  rw [abs_sub_comm (∫ l, extendCutoff m (g m k) l ∂α) (∫ l, f l ∂α)] at htri2
  change |∫ l, f l ∂(μ n) - ∫ l, f l ∂α| < ε
  linarith

/-- Sequential extraction in the induced vague topology on `Measure KleinLine`: if every
vague neighborhood of a regular measure `α` contains an element of a family `S` of regular
measures, then some sequence in `S` converges vaguely to `α`. -/
theorem sequential_vague_extract
    {α : Measure KleinLine} (hα : α.Regular)
    {S : Set (Measure KleinLine)} (hS_reg : ∀ μ ∈ S, μ.Regular)
    (hdense : ∀ U ∈ @nhds (Measure KleinLine)
      (TopologicalSpace.induced (fun μ : Measure KleinLine ↦ fun f : KleinLine →C_c ℝ ↦ ∫ l, f l ∂μ)
        inferInstance) α, ∃ μ ∈ S, μ ∈ U) :
    letI : TopologicalSpace (Measure KleinLine) :=
      TopologicalSpace.induced (fun μ : Measure KleinLine ↦ fun f : KleinLine →C_c ℝ ↦ ∫ l, f l ∂μ)
        inferInstance
    ∃ μ : ℕ → Measure KleinLine, (∀ n, μ n ∈ S) ∧ Tendsto μ atTop (𝓝 α) := by
  let _ : TopologicalSpace (Measure KleinLine) :=
    TopologicalSpace.induced (fun μ : Measure KleinLine ↦ fun f : KleinLine →C_c ℝ ↦ ∫ l, f l ∂μ)
      inferInstance
  have hdense_seq : ∀ m : ℕ, ∃ g : ℕ → C(kleinCompact (m + 2), ℝ), DenseRange g := fun m ↦ by
    have : CompactSpace (kleinCompact (m + 2)) :=
      isCompact_iff_compactSpace.mp (isCompact_kleinCompact (m + 2))
    have : Nonempty C(kleinCompact (m + 2), ℝ) := ⟨0⟩
    exact TopologicalSpace.exists_dense_seq C(kleinCompact (m + 2), ℝ)
  choose g hg_dense using hdense_seq
  let T : ℕ → (KleinLine →C_c ℝ) := fun i ↦
    match i % 2 with
    | 0 => kleinCutoff (i / 2)
    | _ =>
      let p := Nat.unpair (i / 2)
      extendCutoff p.1 (g p.1 p.2)
  have hT_cutoff : ∀ m : ℕ, ∃ i : ℕ, T i = kleinCutoff m := fun m ↦ ⟨2 * m, by simp [T]⟩
  have hT_ext : ∀ m k : ℕ, ∃ i : ℕ, T i = extendCutoff m (g m k) := fun m k ↦
    ⟨2 * Nat.pair m k + 1, by
      have hmod : (2 * Nat.pair m k + 1) % 2 = 1 := by omega
      have hdiv : (2 * Nat.pair m k + 1) / 2 = Nat.pair m k := by omega
      dsimp only [T]
      rw [hmod, hdiv]
      generalize hp : Nat.unpair (Nat.pair m k) = p
      have hm : p.1 = m := by rw [← hp, Nat.unpair_pair]
      have hk : p.2 = k := by rw [← hp, Nat.unpair_pair]
      rcases p with ⟨p1, p2⟩
      dsimp only at hm hk
      subst hm; subst hk; rfl⟩
  have hstep : ∀ n : ℕ, ∃ μ ∈ S, ∀ i ≤ n, |∫ l, T i l ∂μ - ∫ l, T i l ∂α| < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set (Measure KleinLine) :=
      {μ | ∀ i ∈ Finset.range (n + 1), |∫ l, T i l ∂μ - ∫ l, T i l ∂α| < 1 / ((n : ℝ) + 1)}
    have hU_nhds : U ∈ 𝓝 α := by
      have hEq : U = (fun μ (f : KleinLine →C_c ℝ) ↦ ∫ l, f l ∂μ) ⁻¹'
          (⋂ i ∈ Finset.range (n + 1),
            (Function.eval (T i)) ⁻¹' Metric.ball (∫ l, T i l ∂α) (1 / ((n : ℝ) + 1))) := by
        ext μ; simp [U, Metric.mem_ball, Real.dist_eq]
      have hopen : IsOpen U := hEq ▸ isOpen_induced
        (isOpen_biInter_finset fun i _ ↦ Metric.isOpen_ball.preimage (continuous_apply (T i)))
      exact hopen.mem_nhds fun i _ ↦ by simp; positivity
    obtain ⟨μ, hμS, hμU⟩ := hdense U hU_nhds
    exact ⟨μ, hμS, fun i hi ↦ hμU i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩
  choose μ hμS hμ_approx using hstep
  have hT_lim : ∀ i : ℕ, Tendsto (fun n ↦ ∫ l, T i l ∂(μ n)) atTop (𝓝 (∫ l, T i l ∂α)) := by
    intro i
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine Filter.eventually_atTop.mpr ⟨max i N, fun n hn ↦ ?_⟩
    rw [Real.dist_eq]
    have h1 := hμ_approx n i ((le_max_left i N).trans hn)
    have h2 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.add_le_add_right ((le_max_right i N).trans hn) 1)
    exact h1.trans_le (h2.trans hN.le)
  refine ⟨μ, hμS, ?_⟩
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  exact vague_tendsto_of_dense_test_seq hα (fun n ↦ hS_reg _ (hμS n)) hg_dense
    (fun m ↦ by obtain ⟨i, hi⟩ := hT_cutoff m; simpa only [hi] using hT_lim i)
    (fun m k ↦ by obtain ⟨i, hi⟩ := hT_ext m k; simpa only [hi] using hT_lim i)

/-- Pushforward distributes over a finite sum of measures. -/
theorem map_measure_finset_sum {X Y ι : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    {f : X → Y} (hf : Measurable f) (s : Finset ι) (μ : ι → Measure X) :
    (∑ i ∈ s, μ i).map f = ∑ i ∈ s, (μ i).map f := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih => simp only [Finset.sum_insert hi, Measure.map_add _ _ hf, ih]

/-- Averaging a vaguely convergent sequence of measures `ENNReal.ofReal (w n) • up n → α` with its
pushforward under an `α`-preserving homeomorphism `action b` converges vaguely to `α`. -/
theorem symmetrized_vague_limit
    {Γ : Type*} [Group Γ] (action : Γ →* (EndpointPair ≃ₜ EndpointPair))
    {α : Measure EndpointPair} (hα_inv : ∀ δ : Γ, α.map (action δ) = α)
    (b : Γ) (w : ℕ → ℝ)
    {up down : ℕ → Measure EndpointPair}
    (hup_fin : ∀ n, IsFiniteMeasureOnCompacts (up n))
    (hdown_eq : ∀ n, down n = up n + (up n).map (action b))
    (hlim :
      letI : TopologicalSpace (Measure EndpointPair) :=
        TopologicalSpace.induced (fun μ : Measure EndpointPair ↦
          fun f : EndpointPair →C_c ℝ ↦ ∫ q, f q ∂μ) inferInstance
      Tendsto (fun n ↦ ENNReal.ofReal (w n) • up n) atTop (𝓝 α)) :
    letI : TopologicalSpace (Measure EndpointPair) :=
      TopologicalSpace.induced (fun μ : Measure EndpointPair ↦
        fun f : EndpointPair →C_c ℝ ↦ ∫ q, f q ∂μ) inferInstance
    Tendsto (fun n ↦ ENNReal.ofReal (w n / 2) • down n) atTop (𝓝 α) := by
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds] at hlim ⊢
  intro f
  let fb : EndpointPair →C_c ℝ :=
    { toFun := fun q ↦ f (action b q)
      continuous_toFun := f.continuous.comp (action b).continuous
      hasCompactSupport' := f.hasCompactSupport.comp_homeomorph (action b) }
  have h1 : Tendsto (fun n ↦ ∫ q, f q ∂(ENNReal.ofReal (w n) • up n)) atTop (𝓝 (∫ q, f q ∂α)) :=
    hlim f
  have h2 : Tendsto (fun n ↦ ∫ q, fb q ∂(ENNReal.ofReal (w n) • up n)) atTop (𝓝 (∫ q, fb q ∂α)) :=
    hlim fb
  have hfb_eq : ∫ q, fb q ∂α = ∫ q, f q ∂α := by
    have hm := integral_map (action b).continuous.measurable.aemeasurable
      f.continuous.aestronglyMeasurable (μ := α)
    rw [hα_inv b] at hm; exact hm.symm
  have havg : Tendsto (fun n ↦ (1 / 2 : ℝ) * (∫ q, f q ∂(ENNReal.ofReal (w n) • up n) +
        ∫ q, fb q ∂(ENNReal.ofReal (w n) • up n))) atTop (𝓝 (∫ q, f q ∂α)) := by
    have := (tendsto_const_nhds (x := (1 / 2 : ℝ))).mul (h1.add (hfb_eq ▸ h2))
    simpa [← two_mul] using this
  refine havg.congr fun n ↦ ?_
  have hhalf : ENNReal.ofReal (w n / 2) = ENNReal.ofReal (1 / 2) * ENNReal.ofReal (w n) := by
    rw [← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 1 / 2)]; congr 1; ring
  have hmeas : ENNReal.ofReal (w n / 2) • down n =
      ENNReal.ofReal (1 / 2) • (ENNReal.ofReal (w n) • up n +
        (ENNReal.ofReal (w n) • up n).map (action b)) := by
    rw [hdown_eq n, hhalf, mul_smul, smul_add,
      Measure.map_smul (ENNReal.ofReal (w n)) (action b).continuous.measurable.aemeasurable]
  have hfin_u : IsFiniteMeasureOnCompacts (ENNReal.ofReal (w n) • up n) := by
    have := hup_fin n
    exact ⟨fun K hK ↦ by
      rw [smul_apply, smul_eq_mul]; exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top hK.measure_lt_top⟩
  have hfin_ub : IsFiniteMeasureOnCompacts ((ENNReal.ofReal (w n) • up n).map (action b)) :=
    ⟨fun K hK ↦ by
      rw [Measure.map_apply (action b).continuous.measurable hK.isClosed.measurableSet]
      have hpre : (action b) ⁻¹' K = (action b).symm '' K := by
        ext q
        exact ⟨fun hq ↦ ⟨action b q, hq, (action b).symm_apply_apply q⟩,
          by rintro ⟨q', hq', rfl⟩; simpa using hq'⟩
      rw [hpre]; exact (hK.image (action b).symm.continuous).measure_lt_top⟩
  have hint1 : Integrable f (ENNReal.ofReal (w n) • up n) :=
    f.continuous.integrable_of_hasCompactSupport f.hasCompactSupport
  have hint2 : Integrable f ((ENNReal.ofReal (w n) • up n).map (action b)) :=
    f.continuous.integrable_of_hasCompactSupport f.hasCompactSupport
  have hmap_n : ∫ q, f q ∂((ENNReal.ofReal (w n) • up n).map (action b)) =
      ∫ q, fb q ∂(ENNReal.ofReal (w n) • up n) :=
    integral_map (action b).continuous.measurable.aemeasurable f.continuous.aestronglyMeasurable
  change _ = ∫ q, f q ∂(ENNReal.ofReal (w n / 2) • down n)
  symm
  rw [hmeas, integral_smul_measure, integral_add_measure hint1 hint2, hmap_n,
    ENNReal.toReal_ofReal (by norm_num), smul_eq_mul]

/-- Projective Klein disk actions preserve chord incidence `onLine` with respect to the
corresponding boundary-induced action on `KleinLine`. -/
theorem klein_onLine_equivariant {G : Type*} [Group G]
    (boundary : G →* (Circle ≃ₜ Circle)) (action : G →* (EndpointPair ≃ₜ EndpointPair))
    (d_act : G →* (Disk ≃ₜ Disk))
    (hact : ∀ (g : G) (a b : Circle) (q : EndpointPair), q.val = (a.val + b.val, a.val * b.val) →
      (action g q).val = ((boundary g a).val + (boundary g b).val, (boundary g a).val * (boundary g b).val))
    (hd_proj : ∀ g : G, ∃ (a : Disk) (u : Circle),
      (∀ z : Disk, (d_act g z).val = u.val * kleinProj a z.val) ∧
      (∀ w : Circle, (boundary g w).val = u.val * kleinProj a w.val)) :
    let a_act : G →* (KleinLine ≃ₜ KleinLine) :=
      { toFun := fun g ↦ (endpointLineHomeo.symm.trans (action g)).trans endpointLineHomeo
        map_one' := by apply Homeomorph.ext; intro l; simp
        map_mul' := fun _ _ ↦ by apply Homeomorph.ext; intro l; simp }
    ∀ (g : G) (l : KleinLine) (z : Disk), onLine (a_act g l) (d_act g z) ↔ onLine l z := by
  intro a_act
  have himp : ∀ (g : G) (l : KleinLine) (z : Disk), onLine l z → onLine (a_act g l) (d_act g z) := by
    intro g l z hlz
    rcases (endpointLineHomeo.symm l).property with ⟨a₁, b₁, ha₁, hb₁, hab₁, hq₁⟩
    let pa : Circle := ⟨a₁, by simpa [Circle, Metric.mem_sphere, dist_zero_right] using ha₁⟩
    let pb : Circle := ⟨b₁, by simpa [Circle, Metric.mem_sphere, dist_zero_right] using hb₁⟩
    have hpab : pa ≠ pb := fun h ↦ hab₁ (congrArg Subtype.val h)
    have hl_eq : l = endpointLineHomeo (mkE pa pb hpab) :=
      endpointLineHomeo.symm.injective (by rw [endpointLineHomeo.symm_apply_apply]; exact Subtype.ext hq₁.symm)
    have hact_eq : a_act g l = endpointLineHomeo (mkE (boundary g pa) (boundary g pb)
        (fun h ↦ hpab ((boundary g).injective h))) := by
      change endpointLineHomeo (action g (endpointLineHomeo.symm l)) = _
      congr 1; apply Subtype.ext; rw [hl_eq, endpointLineHomeo.symm_apply_apply]
      exact hact g pa pb (mkE pa pb hpab) rfl
    rw [hl_eq, onLine_endpointLineHomeo_iff] at hlz
    rcases hlz with ⟨t, ht, hzt⟩
    obtain ⟨c, u, hd_f, hb_f⟩ := hd_proj g
    obtain ⟨s, hs, hcomb⟩ := kleinProj_convex_comb c ha₁.le hb₁.le ht
    rw [hact_eq, onLine_endpointLineHomeo_iff]
    exact ⟨s, hs, by rw [hd_f z, hzt, hcomb, hb_f pa, hb_f pb]; ring⟩
  exact fun g l z ↦ ⟨fun h1 ↦ by
    have h2 := himp g⁻¹ (a_act g l) (d_act g z) h1
    have h3 : a_act g⁻¹ (a_act g l) = l := by
      change (a_act g⁻¹ * a_act g) l = l; rw [← map_mul, inv_mul_cancel, map_one]; rfl
    have h4 : d_act g⁻¹ (d_act g z) = z := by
      change (d_act g⁻¹ * d_act g) z = z; rw [← map_mul, inv_mul_cancel, map_one]; rfl
    rwa [h3, h4] at h2, himp g l z⟩

/-- Transporting a vaguely convergent sequence of measures on `KleinLine` back along
`endpointLineHomeo.symm` yields vague convergence on `EndpointPair`. -/
theorem vague_pullback_endpointLineHomeo {α : Measure EndpointPair}
    {μ_L : ℕ → Measure KleinLine} {ν : ℕ → Measure EndpointPair}
    (hmap : ∀ n, ν n = (μ_L n).map endpointLineHomeo.symm)
    (hlim :
      letI : TopologicalSpace (Measure KleinLine) :=
        TopologicalSpace.induced (fun μ (f : KleinLine →C_c ℝ) ↦ ∫ l, f l ∂μ) inferInstance
      Tendsto μ_L atTop (𝓝 (α.map endpointLineHomeo))) :
    letI : TopologicalSpace (Measure EndpointPair) :=
      TopologicalSpace.induced (fun μ (f : EndpointPair →C_c ℝ) ↦ ∫ q, f q ∂μ) inferInstance
    Tendsto ν atTop (𝓝 α) := by
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds] at hlim ⊢
  intro f
  let f_L : KleinLine →C_c ℝ :=
    { toFun := fun l ↦ f (endpointLineHomeo.symm l)
      continuous_toFun := f.continuous.comp endpointLineHomeo.symm.continuous
      hasCompactSupport' := f.hasCompactSupport.comp_homeomorph endpointLineHomeo.symm }
  have hα_eq : ∫ l, f_L l ∂(α.map endpointLineHomeo) = ∫ q, f q ∂α := by
    simpa [f_L] using integral_map endpointLineHomeo.continuous.measurable.aemeasurable
      f_L.continuous.aestronglyMeasurable (μ := α)
  refine (hα_eq ▸ hlim f_L).congr fun n ↦ ?_
  change ∫ l, f (endpointLineHomeo.symm l) ∂(μ_L n) = ∫ q, f q ∂(ν n)
  rw [hmap n]
  exact (integral_map endpointLineHomeo.symm.continuous.measurable.aemeasurable
    f.continuous.aestronglyMeasurable).symm

end Grassmannian.Surfaces.Measures
