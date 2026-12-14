module

public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex
public import Mathlib.MeasureTheory.Measure.Count
import Mathlib.Analysis.SpecialFunctions.Artanh

/-!
# Poincaré disk algebra and unordered ideal boundary pairs

Provides self-contained Poincaré disk definitions (`Disk`, `ClosedDisk`, `Circle`, `EndpointPair`,
`diskDist`, `mobMove`, `mobBack`) and elementary Möbius-translation and counting-measure lemmas
for the Klein-model library layer.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set
open scoped ENNReal Topology

namespace GrassmannianYangyang.Library.Measures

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


end EndpointPairs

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


end DiskAlgebra

end GrassmannianYangyang.Library.Measures
