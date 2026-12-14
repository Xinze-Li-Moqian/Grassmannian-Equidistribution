module

public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex
public import Mathlib.MeasureTheory.Measure.Count
public import Mathlib.Topology.Covering.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.SpecialFunctions.Artanh

/-!
# Poincaré disk Möbius algebra, ideal pairs, and index-two subgroup helpers for `GE-S4-axes`

Provides elementary Möbius-transformation identities on the open complex unit disk, counting
measure transport for unordered boundary pairs `E`, proper discontinuity on proper metric spaces,
and index-two subgroup normality lemmas used by
`GrassmannianYangyang.Provider.Paper.OrientationCoverAxisCounting`.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set
open scoped ENNReal Topology

namespace GrassmannianYangyang.Provider.OrientationCoverAxisCounting

/-! ### Section 1: Unordered ideal pairs and counting measures -/

section EndpointPairs

/-- The open complex unit disk. -/
abbrev Disk : Set ℂ := Metric.ball 0 1

/-- The closed complex unit disk. -/
abbrev ClosedDisk : Set ℂ := Metric.closedBall 0 1

/-- The complex unit circle. -/
abbrev Circle : Set ℂ := Metric.sphere 0 1

/-- Unordered pairs of distinct ideal boundary points encoded by `(a + b, a * b)`. -/
abbrev EndpointPair : Type :=
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

/-- Construct an `EndpointPair` from two distinct points of the unit circle. -/
def mkE (a b : Circle) (hab : a ≠ b) : EndpointPair :=
  ⟨(a.val + b.val, a.val * b.val), a.val, b.val,
    by simpa only [Metric.mem_sphere, dist_zero_right] using a.property,
    by simpa only [Metric.mem_sphere, dist_zero_right] using b.property,
    fun h ↦ hab (Subtype.ext h), rfl⟩

/-- Two `EndpointPair` encodings agree iff they represent the same unordered pair. -/
lemma mkE_eq_iff {a₁ b₁ a₂ b₂ : Circle} (h₁ : a₁ ≠ b₁) (h₂ : a₂ ≠ b₂) :
    mkE a₁ b₁ h₁ = mkE a₂ b₂ h₂ ↔ (a₁ = a₂ ∧ b₁ = b₂) ∨ (a₁ = b₂ ∧ b₁ = a₂) := by
  constructor
  · intro heq
    have hp := congrArg Subtype.val heq
    have hsum : a₁.val + b₁.val = a₂.val + b₂.val := congrArg Prod.fst hp
    have hmul : a₁.val * b₁.val = a₂.val * b₂.val := congrArg Prod.snd hp
    have hfac : (a₁.val - a₂.val) * (a₁.val - b₂.val) = 0 := by
      calc (a₁.val - a₂.val) * (a₁.val - b₂.val)
          = a₁.val * a₁.val - (a₂.val + b₂.val) * a₁.val + a₂.val * b₂.val := by ring
        _ = a₁.val * a₁.val - (a₁.val + b₁.val) * a₁.val + a₁.val * b₁.val := by
            rw [← hsum, ← hmul]
        _ = 0 := by ring
    rcases mul_eq_zero.mp hfac with ha | ha
    · have ha' : a₁ = a₂ := Subtype.ext (sub_eq_zero.mp ha)
      left
      refine ⟨ha', Subtype.ext ?_⟩
      rw [ha'] at hsum
      exact add_left_cancel hsum
    · have ha' : a₁ = b₂ := Subtype.ext (sub_eq_zero.mp ha)
      right
      refine ⟨ha', Subtype.ext ?_⟩
      rw [ha'] at hsum
      exact add_left_cancel (hsum.trans (add_comm _ _))
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact Subtype.ext (Prod.ext (add_comm _ _) (mul_comm _ _))

/-- On a `MeasurableSingletonClass`, `Measure.count s` equals `s.encard` for every set `s`. -/
lemma count_eq_encard {α : Type*} [MeasurableSpace α] [MeasurableSingletonClass α]
    (s : Set α) : Measure.count s = (s.encard : ℝ≥0∞) := by
  by_cases hs : s.Finite
  · rw [Measure.count_apply_finite s hs]
    exact_mod_cast (Set.encard_coe_eq_coe_finsetCard hs.toFinset).symm.trans
      (by rw [hs.coe_toFinset])
  · rw [Measure.count_apply_infinite hs, Set.Infinite.encard_eq hs]
    rfl

/-- Pushing restricted counting measure forward by a homeomorphism maps the support set. -/
lemma map_count_restrict_homeomorph (f : EndpointPair ≃ₜ EndpointPair)
    (s : Set EndpointPair) :
    (Measure.count.restrict s).map f = Measure.count.restrict (f '' s) := by
  ext A hA
  rw [Measure.map_apply f.continuous.measurable hA,
    Measure.restrict_apply (f.continuous.measurable hA), Measure.restrict_apply hA,
    count_eq_encard, count_eq_encard]
  have himg : f '' (f ⁻¹' A ∩ s) = A ∩ f '' s := by
    ext x
    constructor
    · rintro ⟨y, ⟨hyA, hys⟩, rfl⟩
      exact ⟨hyA, y, hys, rfl⟩
    · rintro ⟨hxA, y, hys, rfl⟩
      exact ⟨y, ⟨hxA, hys⟩, rfl⟩
  rw [← himg, f.injective.encard_image]

/-- Restricted counting measure splits additively across disjoint sets. -/
lemma count_restrict_union_disjoint {s t : Set EndpointPair} (hd : Disjoint s t) :
    Measure.count.restrict (s ∪ t) = Measure.count.restrict s + Measure.count.restrict t := by
  ext A hA
  rw [add_apply, Measure.restrict_apply hA, Measure.restrict_apply hA,
    Measure.restrict_apply hA, inter_union_distrib_left, count_eq_encard, count_eq_encard,
    count_eq_encard]
  exact_mod_cast Set.encard_union_eq (hd.mono inter_subset_right inter_subset_right)

end EndpointPairs

/-! ### Section 2: Elementary Poincaré disk Möbius algebra -/

section DiskAlgebra

/-- Poincaré distance on the open unit disk. -/
def diskDist (z w : Disk) : ℝ :=
  2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))

/-- Möbius translation sending `a ∈ Disk` to `0`. -/
def mobMove (a : Disk) (z : ℂ) : ℂ :=
  (z - a.val) / (1 - star a.val * z)

/-- Inverse Möbius translation sending `0` to `a ∈ Disk`. -/
def mobBack (a : Disk) (z : ℂ) : ℂ :=
  (z + a.val) / (1 + star a.val * z)

/-- Points of `Disk` have norm strictly less than `1`. -/
lemma norm_lt_one_of_mem_disk (a : Disk) : ‖a.val‖ < 1 := by
  simpa only [Metric.mem_ball, dist_zero_right] using a.property

/-- Points of `ClosedDisk` have norm at most `1`. -/
lemma norm_le_one_of_mem_closedDisk {z : ℂ} (hz : z ∈ ClosedDisk) : ‖z‖ ≤ 1 := by
  simpa only [Metric.mem_closedBall, dist_zero_right] using hz

/-- Points of `Circle` have norm equal to `1`. -/
lemma norm_eq_one_of_mem_circle (u : Circle) : ‖u.val‖ = 1 := by
  simpa only [Metric.mem_sphere, dist_zero_right] using u.property

/-- `diskDist` is nonnegative. -/
lemma diskDist_nonneg (z w : Disk) : 0 ≤ diskDist z w :=
  mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr (by positivity))

/-- The denominator `1 - star a * z` of `mobMove a` is nonzero on the closed unit disk. -/
lemma one_sub_star_mul_ne_zero (a : Disk) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    1 - star a.val * z ≠ 0 := by
  intro h
  have h1 : ‖star a.val * z‖ = 1 := by
    have : star a.val * z = 1 := (sub_eq_zero.mp h).symm
    rw [this, norm_one]
  have h2 : ‖star a.val * z‖ < 1 := by
    rw [norm_mul, norm_star]
    calc ‖a.val‖ * ‖z‖ ≤ ‖a.val‖ * 1 := mul_le_mul_of_nonneg_left hz (norm_nonneg _)
      _ = ‖a.val‖ := mul_one _
      _ < 1 := norm_lt_one_of_mem_disk a
  linarith

/-- The denominator `1 + star a * z` of `mobBack a` is nonzero on the closed unit disk. -/
lemma one_add_star_mul_ne_zero (a : Disk) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    1 + star a.val * z ≠ 0 := by
  have ha : (-a.val) ∈ Disk := by
    simpa only [Metric.mem_ball, dist_zero_right, norm_neg] using norm_lt_one_of_mem_disk a
  have h := one_sub_star_mul_ne_zero ⟨-a.val, ha⟩ hz
  simpa [sub_eq_add_neg] using h

private lemma mul_star_eq_norm_sq (w : ℂ) : w * star w = ((‖w‖ ^ 2 : ℝ) : ℂ) := by
  rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq]

private lemma star_mul_eq_norm_sq (w : ℂ) : star w * w = ((‖w‖ ^ 2 : ℝ) : ℂ) := by
  rw [mul_comm]
  exact mul_star_eq_norm_sq w

private lemma norm_sq_cast_eq_mul_star (w : ℂ) : ((‖w‖ : ℂ) ^ 2) = w * star w := by
  rw [← Complex.ofReal_pow, mul_star_eq_norm_sq]

/-- Norm identity `1 - ‖mobMove a z‖² = (1 - ‖a‖²)(1 - ‖z‖²) / ‖1 - ā z‖²`. -/
lemma one_sub_norm_sq_mobMove (a : Disk) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    1 - ‖mobMove a z‖ ^ 2 =
      (1 - ‖a.val‖ ^ 2) * (1 - ‖z‖ ^ 2) / ‖1 - star a.val * z‖ ^ 2 := by
  have hd : 1 - star a.val * z ≠ 0 := one_sub_star_mul_ne_zero a hz
  have hdn : ‖1 - star a.val * z‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.mpr hd)
  rw [mobMove, norm_div, div_pow, one_sub_div hdn]
  congr 1
  apply Complex.ofReal_injective
  push_cast
  simp only [norm_sq_cast_eq_mul_star, star_sub, star_one, star_mul', star_star]
  ring

/-- `mobMove a` maps `Disk` into `Disk`. -/
lemma mobMove_mem_disk (a z : Disk) : mobMove a z.val ∈ Disk := by
  have hz : ‖z.val‖ < 1 := norm_lt_one_of_mem_disk z
  have ha : ‖a.val‖ < 1 := norm_lt_one_of_mem_disk a
  have h1 : 0 < 1 - ‖mobMove a z.val‖ ^ 2 := by
    rw [one_sub_norm_sq_mobMove a hz.le]
    have hnum : 0 < (1 - ‖a.val‖ ^ 2) * (1 - ‖z.val‖ ^ 2) :=
      mul_pos (by nlinarith [norm_nonneg a.val]) (by nlinarith [norm_nonneg z.val])
    have hden : 0 < ‖1 - star a.val * z.val‖ ^ 2 :=
      pow_pos (norm_pos_iff.mpr (one_sub_star_mul_ne_zero a hz.le)) 2
    exact div_pos hnum hden
  rw [Metric.mem_ball, dist_zero_right]
  nlinarith [norm_nonneg (mobMove a z.val)]

/-- `mobMove a` maps `Circle` into `Circle`. -/
lemma mobMove_mem_circle (a : Disk) (u : Circle) : mobMove a u.val ∈ Circle := by
  have hu : ‖u.val‖ = 1 := norm_eq_one_of_mem_circle u
  have h1 : 1 - ‖mobMove a u.val‖ ^ 2 = 0 := by
    rw [one_sub_norm_sq_mobMove a hu.le, hu]
    simp
  rw [Metric.mem_sphere, dist_zero_right]
  nlinarith [norm_nonneg (mobMove a u.val)]

private lemma mobBack_eq_mobMove_neg (a : Disk) (z : ℂ) :
    mobBack a z = mobMove ⟨-a.val, by
      simpa only [Metric.mem_ball, dist_zero_right, norm_neg] using
        norm_lt_one_of_mem_disk a⟩ z := by
  simp [mobBack, mobMove, sub_eq_add_neg]

/-- `mobBack a` maps `Disk` into `Disk`. -/
lemma mobBack_mem_disk (a z : Disk) : mobBack a z.val ∈ Disk := by
  rw [mobBack_eq_mobMove_neg]
  exact mobMove_mem_disk _ z

/-- `mobMove a` is left inverse to `mobBack a` on the closed unit disk. -/
lemma mobMove_mobBack (a : Disk) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    mobMove a (mobBack a z) = z := by
  have hd1 : 1 + star a.val * z ≠ 0 := one_add_star_mul_ne_zero a hz
  have hd2 : 1 - ‖a.val‖ ^ 2 ≠ 0 := by
    have ha := norm_lt_one_of_mem_disk a
    nlinarith [norm_nonneg a.val]
  have hd2' : (1 : ℂ) - star a.val * a.val ≠ 0 := by
    rw [star_mul_eq_norm_sq]
    exact_mod_cast hd2
  have hnum : mobBack a z - a.val = z * (1 - star a.val * a.val) / (1 + star a.val * z) := by
    rw [mobBack, div_sub' hd1]
    congr 1
    ring
  have hden : 1 - star a.val * mobBack a z = (1 - star a.val * a.val) / (1 + star a.val * z) := by
    rw [mobBack]
    field_simp [hd1]
    ring
  rw [mobMove, hnum, hden, div_div_div_cancel_right₀ hd1, mul_div_cancel_right₀ _ hd2']

/-- `mobBack a` is left inverse to `mobMove a` on the closed unit disk. -/
lemma mobBack_mobMove (a : Disk) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    mobBack a (mobMove a z) = z := by
  rw [mobBack_eq_mobMove_neg]
  have h := mobMove_mobBack
    ⟨-a.val, by
      simpa only [Metric.mem_ball, dist_zero_right, norm_neg] using norm_lt_one_of_mem_disk a⟩ hz
  simpa [mobBack, mobMove, sub_eq_add_neg] using h

/-- `mobMove a` preserves the Poincaré distance `diskDist`. -/
lemma diskDist_mobMove (a z w : Disk) :
    diskDist ⟨mobMove a z.val, mobMove_mem_disk a z⟩
      ⟨mobMove a w.val, mobMove_mem_disk a w⟩ = diskDist z w := by
  have hz : ‖z.val‖ ≤ 1 := (norm_lt_one_of_mem_disk z).le
  have hw : ‖w.val‖ ≤ 1 := (norm_lt_one_of_mem_disk w).le
  have hdz : 1 - star a.val * z.val ≠ 0 := one_sub_star_mul_ne_zero a hz
  have hdw : 1 - star a.val * w.val ≠ 0 := one_sub_star_mul_ne_zero a hw
  have ha : 0 < 1 - ‖a.val‖ ^ 2 := by
    have := norm_lt_one_of_mem_disk a
    nlinarith [norm_nonneg a.val]
  have hsub : mobMove a z.val - mobMove a w.val =
      ((1 - ‖a.val‖ ^ 2 : ℝ) : ℂ) * (z.val - w.val) /
        ((1 - star a.val * z.val) * (1 - star a.val * w.val)) := by
    have hca : ((1 - ‖a.val‖ ^ 2 : ℝ) : ℂ) = 1 - star a.val * a.val := by
      rw [Complex.ofReal_sub, Complex.ofReal_one, star_mul_eq_norm_sq]
    rw [mobMove, mobMove, hca, div_sub_div _ _ hdz hdw]
    congr 1
    ring
  have hnsub : ‖mobMove a z.val - mobMove a w.val‖ =
      (1 - ‖a.val‖ ^ 2) * ‖z.val - w.val‖ /
        (‖1 - star a.val * z.val‖ * ‖1 - star a.val * w.val‖) := by
    rw [hsub, norm_div, norm_mul, norm_mul, Complex.norm_real, Real.norm_of_nonneg ha.le]
  have hden : Real.sqrt ((1 - ‖mobMove a z.val‖ ^ 2) * (1 - ‖mobMove a w.val‖ ^ 2)) =
      (1 - ‖a.val‖ ^ 2) * Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) /
        (‖1 - star a.val * z.val‖ * ‖1 - star a.val * w.val‖) := by
    rw [one_sub_norm_sq_mobMove a hz, one_sub_norm_sq_mobMove a hw]
    have h1 : (1 - ‖a.val‖ ^ 2) * (1 - ‖z.val‖ ^ 2) / ‖1 - star a.val * z.val‖ ^ 2 *
        ((1 - ‖a.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2) / ‖1 - star a.val * w.val‖ ^ 2) =
        ((1 - ‖a.val‖ ^ 2) / (‖1 - star a.val * z.val‖ * ‖1 - star a.val * w.val‖)) ^ 2 *
          ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) := by ring
    rw [h1, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (by positivity)]
    ring
  unfold diskDist
  congr 2
  rw [hnsub, hden]
  have hdz' : ‖1 - star a.val * z.val‖ ≠ 0 := norm_ne_zero_iff.mpr hdz
  have hdw' : ‖1 - star a.val * w.val‖ ≠ 0 := norm_ne_zero_iff.mpr hdw
  rw [div_div_div_cancel_right₀ (mul_ne_zero hdz' hdw'), mul_div_mul_left _ _ ha.ne']

/-- `mobBack a` preserves the Poincaré distance `diskDist`. -/
lemma diskDist_mobBack (a z w : Disk) :
    diskDist ⟨mobBack a z.val, mobBack_mem_disk a z⟩
      ⟨mobBack a w.val, mobBack_mem_disk a w⟩ = diskDist z w := by
  have := diskDist_mobMove
    ⟨-a.val, by
      simpa only [Metric.mem_ball, dist_zero_right, norm_neg] using norm_lt_one_of_mem_disk a⟩ z w
  simpa only [mobBack_eq_mobMove_neg] using this

/-- Every pair of distinct boundary points `a₀ ≠ b₀` can be moved to antipodal points `±u` by
a disk Möbius translation `mobMove c`. -/
lemma exists_center_antipodal {a₀ b₀ : Circle} (hab : a₀ ≠ b₀) :
    ∃ (c : Disk) (u : Circle), mobMove c b₀.val = u.val ∧ mobMove c a₀.val = -u.val := by
  have ha : ‖a₀.val‖ = 1 := norm_eq_one_of_mem_circle a₀
  have hb : ‖b₀.val‖ = 1 := norm_eq_one_of_mem_circle b₀
  let m : ℂ := (a₀.val + b₀.val) / 2
  have hm_lt : ‖m‖ < 1 := by
    have hpar : ‖a₀.val + b₀.val‖ ^ 2 + ‖a₀.val - b₀.val‖ ^ 2 =
        2 * (‖a₀.val‖ ^ 2 + ‖b₀.val‖ ^ 2) := by
      apply Complex.ofReal_injective
      push_cast
      simp only [norm_sq_cast_eq_mul_star, star_add, star_sub]
      ring
    have hdiff : 0 < ‖a₀.val - b₀.val‖ ^ 2 :=
      pow_pos (norm_pos_iff.mpr (sub_ne_zero.mpr fun h ↦ hab (Subtype.ext h))) 2
    have hsum : ‖a₀.val + b₀.val‖ ^ 2 < 4 := by rw [ha, hb] at hpar; linarith
    have hm2 : ‖m‖ = ‖a₀.val + b₀.val‖ / 2 := by simp [m]
    rw [hm2]
    nlinarith [norm_nonneg (a₀.val + b₀.val)]
  let r : ℝ := Real.sqrt (1 - ‖m‖ ^ 2)
  have hr_pos : 0 < r := Real.sqrt_pos.mpr (by nlinarith [norm_nonneg m])
  have hr_sq : r ^ 2 = 1 - ‖m‖ ^ 2 := Real.sq_sqrt (by nlinarith [norm_nonneg m])
  let cval : ℂ := m / ((1 + r : ℝ) : ℂ)
  have hc_disk : cval ∈ Disk := by
    rw [Metric.mem_ball, dist_zero_right, norm_div, Complex.norm_real,
      Real.norm_of_nonneg (by linarith), div_lt_one (by linarith)]
    linarith
  let c : Disk := ⟨cval, hc_disk⟩
  let u : Circle := ⟨mobMove c b₀.val, mobMove_mem_circle c b₀⟩
  refine ⟨c, u, rfl, ?_⟩
  have hda : 1 - star c.val * a₀.val ≠ 0 := one_sub_star_mul_ne_zero c ha.le
  have hdb : 1 - star c.val * b₀.val ≠ 0 := one_sub_star_mul_ne_zero c hb.le
  have hstar_m : a₀.val * b₀.val * star m = m := by
    have hca : a₀.val * star a₀.val = 1 := by rw [mul_star_eq_norm_sq, ha]; norm_num
    have hcb : b₀.val * star b₀.val = 1 := by rw [mul_star_eq_norm_sq, hb]; norm_num
    have hm' : star m = (star a₀.val + star b₀.val) / 2 := by simp [m]
    rw [hm']
    calc a₀.val * b₀.val * ((star a₀.val + star b₀.val) / 2)
        = (b₀.val * (a₀.val * star a₀.val) + a₀.val * (b₀.val * star b₀.val)) / 2 := by ring
      _ = (b₀.val * 1 + a₀.val * 1) / 2 := by rw [hca, hcb]
      _ = m := by simp [m, add_comm]
  have hsum_ab : a₀.val + b₀.val = 2 * m := by dsimp only [m]; ring
  have hmsq : m * star m = ((‖m‖ ^ 2 : ℝ) : ℂ) := mul_star_eq_norm_sq m
  have hcross : (a₀.val - c.val) * (1 - star c.val * b₀.val) +
      (b₀.val - c.val) * (1 - star c.val * a₀.val) = 0 := by
    have hstar_c : star c.val = star m / ((1 + r : ℝ) : ℂ) := by simp [c, cval]
    have hc_mul_star : c.val * star c.val = ((‖m‖ ^ 2 : ℝ) : ℂ) / ((1 + r : ℝ) : ℂ) ^ 2 := by
      rw [show c.val = m / ((1 + r : ℝ) : ℂ) from rfl, hstar_c, div_mul_div_comm, hmsq]
      ring
    have hcab : 2 * star c.val * (a₀.val * b₀.val) = 2 * c.val := by
      rw [hstar_c, show c.val = m / ((1 + r : ℝ) : ℂ) from rfl]
      calc 2 * (star m / ((1 + r : ℝ) : ℂ)) * (a₀.val * b₀.val)
          = 2 * (a₀.val * b₀.val * star m) / ((1 + r : ℝ) : ℂ) := by ring
        _ = 2 * (m / ((1 + r : ℝ) : ℂ)) := by rw [hstar_m]; ring
    have hexp : (a₀.val - c.val) * (1 - star c.val * b₀.val) +
        (b₀.val - c.val) * (1 - star c.val * a₀.val) =
        (a₀.val + b₀.val) * (1 + c.val * star c.val) -
          2 * c.val - 2 * star c.val * (a₀.val * b₀.val) := by ring
    rw [hexp, hcab, hsum_ab, hc_mul_star, show c.val = m / ((1 + r : ℝ) : ℂ) from rfl]
    have hcoef : ((1 : ℝ) + ‖m‖ ^ 2 / (1 + r) ^ 2 - 2 / (1 + r)) = 0 := by
      have h1r' : (1 + r) ≠ 0 := by linarith
      field_simp [h1r']
      nlinarith [hr_sq]
    have hcoefC : (1 : ℂ) + ((‖m‖ ^ 2 : ℝ) : ℂ) / ((1 + r : ℝ) : ℂ) ^ 2 -
        2 / ((1 + r : ℝ) : ℂ) = 0 := by exact_mod_cast hcoef
    calc 2 * m * (1 + ((‖m‖ ^ 2 : ℝ) : ℂ) / ((1 + r : ℝ) : ℂ) ^ 2) -
          2 * (m / ((1 + r : ℝ) : ℂ)) - 2 * (m / ((1 + r : ℝ) : ℂ))
        = 2 * m * (1 + ((‖m‖ ^ 2 : ℝ) : ℂ) / ((1 + r : ℝ) : ℂ) ^ 2 -
            2 / ((1 + r : ℝ) : ℂ)) := by ring
      _ = 0 := by rw [hcoefC, mul_zero]
  change mobMove c a₀.val = -mobMove c b₀.val
  rw [mobMove, mobMove, eq_neg_iff_add_eq_zero, div_add_div _ _ hda hdb, div_eq_zero_iff]
  exact Or.inl (by linear_combination hcross)

private lemma tanh_add_div_two (t τ : ℝ) :
    (Real.tanh (t / 2) + Real.tanh (τ / 2)) / (1 + Real.tanh (τ / 2) * Real.tanh (t / 2)) =
      Real.tanh ((t + τ) / 2) := by
  have h1 : Real.cosh (t / 2) ≠ 0 := (Real.cosh_pos _).ne'
  have h2 : Real.cosh (τ / 2) ≠ 0 := (Real.cosh_pos _).ne'
  have h3 : Real.cosh ((t + τ) / 2) ≠ 0 := (Real.cosh_pos _).ne'
  rw [Real.tanh_eq_sinh_div_cosh, Real.tanh_eq_sinh_div_cosh, Real.tanh_eq_sinh_div_cosh]
  have hsum : (t + τ) / 2 = t / 2 + τ / 2 := add_div t τ 2
  rw [hsum, Real.sinh_add, Real.cosh_add]
  have hden : 1 + Real.sinh (τ / 2) / Real.cosh (τ / 2) * (Real.sinh (t / 2) / Real.cosh (t / 2)) =
      (Real.cosh (t / 2) * Real.cosh (τ / 2) + Real.sinh (t / 2) * Real.sinh (τ / 2)) /
        (Real.cosh (t / 2) * Real.cosh (τ / 2)) := by
    field_simp [h1, h2]
  rw [hden]
  have h3' : Real.cosh (t / 2) * Real.cosh (τ / 2) + Real.sinh (t / 2) * Real.sinh (τ / 2) ≠ 0 := by
    rw [← Real.cosh_add, ← hsum]
    exact h3
  field_simp [h1, h2, h3']

/-- Möbius translation along a diameter adds the hyperbolic arc-length parameters. -/
lemma mobBack_tanh_mul_unit (u : Circle) (t τ : ℝ) :
    have hq : ((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val ∈ Disk := by
      rw [Metric.mem_ball, dist_zero_right, norm_mul, Complex.norm_real,
        norm_eq_one_of_mem_circle u, mul_one, Real.norm_eq_abs]
      exact abs_lt.mpr ⟨Real.neg_one_lt_tanh _, Real.tanh_lt_one _⟩
    mobBack ⟨((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val, hq⟩
        (((Real.tanh (t / 2) : ℝ) : ℂ) * u.val) =
      ((Real.tanh ((t + τ) / 2) : ℝ) : ℂ) * u.val := by
  have hu : star u.val * u.val = 1 := by
    rw [star_mul_eq_norm_sq, norm_eq_one_of_mem_circle u]
    norm_num
  have hden : (1 : ℂ) + star (((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val) *
      (((Real.tanh (t / 2) : ℝ) : ℂ) * u.val) =
      ((1 + Real.tanh (τ / 2) * Real.tanh (t / 2) : ℝ) : ℂ) := by
    have hst : star (((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val) =
        star u.val * ((Real.tanh (τ / 2) : ℝ) : ℂ) := by
      rw [star_mul', Complex.star_def, Complex.conj_ofReal, mul_comm]
    rw [hst]
    calc (1 : ℂ) + star u.val * (Real.tanh (τ / 2) : ℂ) * ((Real.tanh (t / 2) : ℂ) * u.val)
        = 1 + (Real.tanh (τ / 2) : ℂ) * (Real.tanh (t / 2) : ℂ) * (star u.val * u.val) := by ring
      _ = 1 + (Real.tanh (τ / 2) : ℂ) * (Real.tanh (t / 2) : ℂ) * 1 := by rw [hu]
      _ = ((1 + Real.tanh (τ / 2) * Real.tanh (t / 2) : ℝ) : ℂ) := by push_cast; ring
  simp only [mobBack, hden]
  rw [← add_mul, mul_div_right_comm]
  congr 1
  exact_mod_cast tanh_add_div_two t τ

/-- Two points at hyperbolic distance `1` from `0` at mutual distance `2` must be antipodal. -/
lemma eq_neg_of_diskDist_tanh_eq_two {w₁ w₂ : Circle}
    (h1 : ((Real.tanh (1 / 2) : ℝ) : ℂ) * w₁.val ∈ Disk)
    (h2 : ((Real.tanh (1 / 2) : ℝ) : ℂ) * w₂.val ∈ Disk)
    (hd : diskDist ⟨_, h1⟩ ⟨_, h2⟩ = 2) : w₂.val = -w₁.val := by
  set r : ℝ := Real.tanh (1 / 2)
  have hr_pos : 0 < r := by
    rw [show r = Real.sinh (1 / 2) / Real.cosh (1 / 2) from Real.tanh_eq_sinh_div_cosh _]
    exact div_pos (Real.sinh_pos_iff.mpr (by norm_num)) (Real.cosh_pos _)
  have hr_lt : r < 1 := Real.tanh_lt_one _
  have h1r2 : 0 < 1 - r ^ 2 := by nlinarith
  have hn1 : ‖((r : ℝ) : ℂ) * w₁.val‖ = r := by
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr_pos.le,
      norm_eq_one_of_mem_circle w₁, mul_one]
  have hn2 : ‖((r : ℝ) : ℂ) * w₂.val‖ = r := by
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr_pos.le,
      norm_eq_one_of_mem_circle w₂, mul_one]
  have hsinh : Real.sinh 1 = 2 * r / (1 - r ^ 2) := by
    have hch : Real.cosh (1 / 2) ≠ 0 := (Real.cosh_pos _).ne'
    have hch2 : Real.cosh (1 / 2) ^ 2 - Real.sinh (1 / 2) ^ 2 = 1 := Real.cosh_sq_sub_sinh_sq _
    have hsh : Real.sinh 1 = 2 * Real.sinh (1 / 2) * Real.cosh (1 / 2) := by
      have := Real.sinh_add (1 / 2 : ℝ) (1 / 2)
      norm_num at this
      linarith
    rw [hsh, show r = Real.sinh (1 / 2) / Real.cosh (1 / 2) from Real.tanh_eq_sinh_div_cosh _]
    field_simp [hch]
    nlinarith [hch2]
  have harg : ‖((r : ℝ) : ℂ) * w₁.val - ((r : ℝ) : ℂ) * w₂.val‖ / (1 - r ^ 2) = Real.sinh 1 := by
    have hars : Real.arsinh (‖((r : ℝ) : ℂ) * w₁.val - ((r : ℝ) : ℂ) * w₂.val‖ /
        Real.sqrt ((1 - ‖((r : ℝ) : ℂ) * w₁.val‖ ^ 2) *
          (1 - ‖((r : ℝ) : ℂ) * w₂.val‖ ^ 2))) = 1 := by
      unfold diskDist at hd
      linarith
    rw [hn1, hn2, ← sq, Real.sqrt_sq h1r2.le] at hars
    have hsh := congrArg Real.sinh hars
    rwa [Real.sinh_arsinh] at hsh
  rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg hr_pos.le, hsinh] at harg
  have hwn : ‖w₁.val - w₂.val‖ = 2 := by
    have hmul := congrArg (fun x ↦ x * (1 - r ^ 2)) harg
    rw [div_mul_cancel₀ _ h1r2.ne', div_mul_cancel₀ _ h1r2.ne'] at hmul
    nlinarith
  have hpar : ‖w₁.val + w₂.val‖ ^ 2 + ‖w₁.val - w₂.val‖ ^ 2 =
      2 * (‖w₁.val‖ ^ 2 + ‖w₂.val‖ ^ 2) := by
    apply Complex.ofReal_injective
    push_cast
    simp only [norm_sq_cast_eq_mul_star, star_add, star_sub]
    ring
  rw [hwn, norm_eq_one_of_mem_circle w₁, norm_eq_one_of_mem_circle w₂] at hpar
  have hzero : ‖w₁.val + w₂.val‖ = 0 := by nlinarith [norm_nonneg (w₁.val + w₂.val)]
  exact eq_neg_of_add_eq_zero_right (norm_eq_zero.mp hzero)

/-- If `mobMove q` sends `±u` to antipodal points, then `q` lies on the diameter `(-1, 1) * u`
and `mobMove q` fixes both `u` and `-u`. -/
lemma eq_real_mul_of_mobMove_neg_eq_neg (q : Disk) (u : Circle)
    (h : mobMove q (-u.val) = -mobMove q u.val) :
    ∃ s ∈ Ioo (-1 : ℝ) 1,
      q.val = (s : ℂ) * u.val ∧ mobMove q u.val = u.val ∧ mobMove q (-u.val) = -u.val := by
  have hu : ‖u.val‖ = 1 := norm_eq_one_of_mem_circle u
  have hdu1 : 1 - star q.val * u.val ≠ 0 := one_sub_star_mul_ne_zero q hu.le
  have hdu2 : 1 - star q.val * (-u.val) ≠ 0 :=
    one_sub_star_mul_ne_zero q (by rw [norm_neg]; exact hu.le)
  rw [mobMove, mobMove, eq_neg_iff_add_eq_zero] at h
  have hcross : (-u.val - q.val) * (1 - star q.val * u.val) +
      (u.val - q.val) * (1 - star q.val * (-u.val)) = 0 := by
    rw [div_add_div _ _ hdu2 hdu1, div_eq_zero_iff] at h
    linear_combination h.resolve_right (mul_ne_zero hdu2 hdu1)
  have hq_eq : q.val = star q.val * u.val ^ 2 := by
    have : 2 * (star q.val * u.val ^ 2 - q.val) = 0 := by
      calc 2 * (star q.val * u.val ^ 2 - q.val)
          = (-u.val - q.val) * (1 - star q.val * u.val) +
            (u.val - q.val) * (1 - star q.val * (-u.val)) := by ring
        _ = 0 := hcross
    have hsub : star q.val * u.val ^ 2 - q.val = 0 := by
      rcases mul_eq_zero.mp this with h2 | hsub
      · norm_num at h2
      · exact hsub
    exact (sub_eq_zero.mp hsub).symm
  have hus : star u.val * u.val = 1 := by rw [star_mul_eq_norm_sq, hu]; norm_num
  have hus' : u.val * star u.val = 1 := by rw [mul_comm]; exact hus
  let w : ℂ := q.val * star u.val
  have hw_star : star w = w := by
    rw [show w = q.val * star u.val from rfl, star_mul', star_star]
    calc star q.val * u.val = star q.val * u.val * (u.val * star u.val) := by rw [hus', mul_one]
      _ = (star q.val * u.val ^ 2) * star u.val := by ring
      _ = q.val * star u.val := by rw [← hq_eq]
  have hw_im : w.im = 0 := by
    have := congrArg Complex.im hw_star
    simp at this
    linarith
  let s : ℝ := w.re
  have hw_eq : w = (s : ℂ) := Complex.ext rfl (by simp [hw_im])
  have hq_su : q.val = (s : ℂ) * u.val := by
    calc q.val = q.val * (star u.val * u.val) := by rw [hus, mul_one]
      _ = w * u.val := by ring
      _ = (s : ℂ) * u.val := by rw [hw_eq]
  have hs_mem : s ∈ Ioo (-1 : ℝ) 1 := by
    have hn : ‖q.val‖ < 1 := norm_lt_one_of_mem_disk q
    rw [hq_su, norm_mul, Complex.norm_real, hu, mul_one, Real.norm_eq_abs] at hn
    exact abs_lt.mp hn
  have h1s : (1 - (s : ℂ)) ≠ 0 := by
    have : (1 - s : ℝ) ≠ 0 := by linarith [hs_mem.2]
    exact_mod_cast this
  have h1ps : (1 + (s : ℂ)) ≠ 0 := by
    have : (1 + s : ℝ) ≠ 0 := by linarith [hs_mem.1]
    exact_mod_cast this
  have hst_su : star ((s : ℂ) * u.val) = star u.val * (s : ℂ) := by
    rw [star_mul', Complex.star_def, Complex.conj_ofReal, mul_comm]
  have hmu : mobMove q u.val = u.val := by
    rw [mobMove, hq_su, hst_su]
    calc (u.val - (s : ℂ) * u.val) / (1 - star u.val * (s : ℂ) * u.val)
        = (1 - (s : ℂ)) * u.val / (1 - (s : ℂ) * (star u.val * u.val)) := by ring
      _ = (1 - (s : ℂ)) * u.val / (1 - (s : ℂ)) := by rw [hus, mul_one]
      _ = u.val := by field_simp [h1s]
  have hmneg : mobMove q (-u.val) = -u.val := by
    rw [mobMove, hq_su, hst_su]
    calc (-u.val - (s : ℂ) * u.val) / (1 - star u.val * (s : ℂ) * (-u.val))
        = (1 + (s : ℂ)) * (-u.val) / (1 + (s : ℂ) * (star u.val * u.val)) := by ring
      _ = (1 + (s : ℂ)) * (-u.val) / (1 + (s : ℂ)) := by rw [hus, mul_one]
      _ = -u.val := by field_simp [h1ps]
  exact ⟨s, hs_mem, hq_su, hmu, hmneg⟩

end DiskAlgebra

/-! ### Section 3: Proper discontinuity and index-two subgroup algebra -/

section ProperAndIndexTwo

/-- A free isometric deck action over a covering map of a `T1` space on a proper metric space
is properly discontinuous. -/
lemma finite_deck_translates_on_proper {X Y Γ : Type*}
    [MetricSpace X] [ProperSpace X] [TopologicalSpace Y] [T1Space Y]
    [Group Γ] (act : Γ →* Equiv.Perm X) (p : X → Y) (hp : IsCoveringMap p)
    (hproj : ∀ (a : Γ) (x : X), p (act a x) = p x)
    (hfree : ∀ (a : Γ) (x : X), act a x = x → a = 1)
    (hiso : ∀ a : Γ, Isometry (act a)) (o : X) {K : Set X} (hK : IsCompact K) :
    {a : Γ | ∃ x : X, x ∈ K ∧ act a x ∈ K}.Finite := by
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall o
  let fiber := p ⁻¹' {p o}
  have : DiscreteTopology fiber := (hp (p o)).discreteTopology_fiber
  have hfiber : IsDiscrete fiber := DiscreteTopology.isDiscrete
  have hclosed : IsClosed fiber := isClosed_singleton.preimage hp.continuous
  have hfinite : (Metric.closedBall o (R + R) ∩ fiber).Finite :=
    ((isCompact_closedBall _ _).inter_right hclosed).finite (hfiber.mono inter_subset_right)
  have hinj : Function.Injective (fun a : Γ ↦ act a o) := fun a₁ a₂ h ↦ by
    dsimp only at h
    have h1 : act (a₁⁻¹ * a₂) o = o := by
      rw [map_mul, Equiv.Perm.mul_apply, ← h, ← Equiv.Perm.mul_apply, ← map_mul,
        inv_mul_cancel, map_one, Equiv.Perm.one_apply]
    exact eq_of_inv_mul_eq_one (hfree _ _ h1)
  apply (hfinite.preimage hinj.injOn).subset
  rintro a ⟨x, hx, hax⟩
  refine ⟨?_, hproj a o⟩
  apply Metric.mem_closedBall.mpr
  calc dist (act a o) o
      ≤ dist (act a o) (act a x) + dist (act a x) o := dist_triangle _ _ _
    _ = dist o x + dist (act a x) o := by rw [(hiso a).dist_eq]
    _ ≤ R + R := add_le_add (dist_comm o x ▸ Metric.mem_closedBall.mp (hR hx))
      (Metric.mem_closedBall.mp (hR hax))

/-- In an index-two subgroup `range j` with coset `b * range j`, the square of any outside
element lies in `range j`. -/
lemma indexTwo_sq_mem {G H : Type*} [Group G] [Group H] {j : H →* G}
    {b : G} (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    {c : G} (hc : c ∉ range j) : c ^ 2 ∈ range j := by
  by_contra hc2
  rcases hcoset (c ^ 2) with h | ⟨γ₁, h1⟩
  · exact hc2 h
  · rcases hcoset c with h | ⟨γ₂, h2⟩
    · exact hc h
    · have h3 : b * j γ₂ * c = b * j γ₁ := by rw [← h2, ← sq, h1]
      have h4 : j γ₂ * c = j γ₁ := mul_left_cancel (by rwa [mul_assoc] at h3)
      have h5 : c = j (γ₂⁻¹ * γ₁) := by
        rw [map_mul, map_inv]
        exact eq_inv_mul_of_mul_eq h4
      exact hc ⟨γ₂⁻¹ * γ₁, h5.symm⟩

/-- An index-two subgroup `range j` is closed under conjugation by any element outside `range j`. -/
lemma indexTwo_conj_mem {G H : Type*} [Group G] [Group H] {j : H →* G}
    {b : G} (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    {c : G} (hc : c ∉ range j) (η : H) : c * j η * c⁻¹ ∈ range j := by
  by_contra hnot
  rcases hcoset (c * j η * c⁻¹) with h | ⟨γ₁, h1⟩
  · exact hnot h
  · rcases hcoset c with h | ⟨γ₂, h2⟩
    · exact hc h
    · have h3 : b * (j γ₂ * j η * c⁻¹) = b * j γ₁ := by
        rw [← mul_assoc, ← mul_assoc, ← h2, h1]
      have h4 : j γ₂ * j η * c⁻¹ = j γ₁ := mul_left_cancel h3
      have h5 : c = j (γ₁⁻¹ * (γ₂ * η)) := by
        have h6 : j (γ₂ * η) = j γ₁ * c := by
          rw [map_mul]
          exact eq_mul_of_mul_inv_eq h4
        rw [map_mul, map_inv, h6, inv_mul_cancel_left]
      exact hc ⟨γ₁⁻¹ * (γ₂ * η), h5.symm⟩

/-- For an index-two subgroup `range j` with coset `b * range j`, `b⁻¹ * a ∈ range j` whenever
`a ∉ range j`. -/
lemma indexTwo_left_mul_coset {G H : Type*} [Group G] [Group H] {j : H →* G}
    {b : G} (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    {a : G} (ha : a ∉ range j) : b⁻¹ * a ∈ range j := by
  rcases hcoset a with h | ⟨γ, rfl⟩
  · exact absurd h ha
  · exact ⟨γ, by simp⟩

end ProperAndIndexTwo

end GrassmannianYangyang.Provider.OrientationCoverAxisCounting
