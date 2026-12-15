module

public import Grassmannian.Geometry.GeodesicCurrents.KleinDisk
public import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Klein disk model, line-space homeomorphism, projective action, and Cayley isometry

Provides the Klein disk bridge for geodesic currents on hyperbolic surfaces:
- the radial Poincaré-to-Klein homeomorphisms `kleinHomeo : ClosedDisk ≃ₜ ClosedDisk` and
  `kleinDiskHomeo : Disk ≃ₜ Disk`, with the exact `kleinCoshSq_kleinDiskHomeo` identity;
- the linear homeomorphism `endpointLineHomeo : EndpointPair ≃ₜ KleinLine` sending
  `(a + b, a * b)` to `((a + b) / 2, -(a * b))` with chord-incidence characterization;
- the projective Klein formula `kleinProj` preserving signed triangle area (`kleinArea`) and
  chord incidence (`onLine`) for holomorphic Möbius maps;
- the Cayley isometry `cayleyHomeo : Disk ≃ₜ UpperHalfPlane` and its complex derivatives.
-/

@[expose] public noncomputable section

open Complex MeasureTheory Set
open scoped ComplexConjugate ENNReal Topology UpperHalfPlane

namespace Grassmannian.Surfaces.Measures

/-! ### Section 1: Klein disk model and line space -/

/-- The Klein-model geodesic line space `L` used by `externalBonahon`. -/
abbrev KleinLine : Type :=
  {l : ℂ × ℂ // ‖l.1‖ < 1 ∧ ‖l.2‖ = 1 ∧ l.2 * conj l.1 = -l.1}

/-- Incidence of a Klein disk point `z` on a Klein chord `l`. -/
def onLine (l : KleinLine) (z : Disk) : Prop :=
  l.val.2 * conj (z.val - l.val.1) = z.val - l.val.1

/-- Signed twice-area of two complex vectors. -/
def kleinArea (z w : ℂ) : ℝ :=
  z.re * w.im - z.im * w.re

/-- Squared hyperbolic cosine of distance in the Klein disk. -/
def kleinCoshSq (x y : Disk) : ℝ :=
  (1 - (x.val * conj y.val).re) ^ 2 / ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))

/-- Poincaré-to-Klein radial map `z ↦ 2z / (1 + ‖z‖²)`. -/
def kleinFun (z : ℂ) : ℂ :=
  ((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * z

/-- Klein-to-Poincaré radial inverse `x ↦ x / (1 + √(1 - ‖x‖²))`. -/
def kleinInvFun (x : ℂ) : ℂ :=
  ((1 / (1 + Real.sqrt (1 - ‖x‖ ^ 2)) : ℝ) : ℂ) * x

/-- The Klein radial map has Euclidean norm `2 ‖z‖ / (1 + ‖z‖²)`. -/
lemma norm_kleinFun (z : ℂ) : ‖kleinFun z‖ = 2 * ‖z‖ / (1 + ‖z‖ ^ 2) := by
  have hpos : 0 < 1 + ‖z‖ ^ 2 := by positivity
  rw [kleinFun, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  ring

/-- The Klein radial map sends the closed unit disk into itself. -/
lemma kleinFun_mem_closedDisk {z : ℂ} (_hz : z ∈ ClosedDisk) : kleinFun z ∈ ClosedDisk := by
  rw [Metric.mem_closedBall, dist_zero_right, norm_kleinFun]
  have hpos : 0 < 1 + ‖z‖ ^ 2 := by positivity
  rw [div_le_one hpos]
  nlinarith [sq_nonneg (1 - ‖z‖)]

/-- The Klein radial map sends the open unit disk into itself. -/
lemma kleinFun_mem_disk {z : ℂ} (hz : z ∈ Disk) : kleinFun z ∈ Disk := by
  have hz' : ‖z‖ < 1 := by simpa [Metric.mem_ball, dist_zero_right] using hz
  rw [Metric.mem_ball, dist_zero_right, norm_kleinFun]
  have hpos : 0 < 1 + ‖z‖ ^ 2 := by positivity
  rw [div_lt_one hpos]
  nlinarith [sq_pos_of_pos (sub_pos.mpr hz')]

/-- The Klein radial map fixes every point on the unit circle. -/
lemma kleinFun_eq_self_of_norm_eq_one {z : ℂ} (hz : ‖z‖ = 1) : kleinFun z = z := by
  rw [kleinFun, hz]; norm_num

/-- The inverse Klein radial map has norm `‖x‖ / (1 + √(1 - ‖x‖²))`. -/
lemma norm_kleinInvFun (x : ℂ) :
    ‖kleinInvFun x‖ = ‖x‖ / (1 + Real.sqrt (1 - ‖x‖ ^ 2)) := by
  have hpos : 0 < 1 + Real.sqrt (1 - ‖x‖ ^ 2) := by positivity
  rw [kleinInvFun, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  ring

/-- The inverse Klein radial map sends the closed unit disk into itself. -/
lemma kleinInvFun_mem_closedDisk {x : ℂ} (hx : x ∈ ClosedDisk) : kleinInvFun x ∈ ClosedDisk := by
  have hx' : ‖x‖ ≤ 1 := norm_le_one_of_mem_closedDisk hx
  rw [Metric.mem_closedBall, dist_zero_right, norm_kleinInvFun]
  have hpos : 0 < 1 + Real.sqrt (1 - ‖x‖ ^ 2) := by positivity
  rw [div_le_one hpos]
  linarith [Real.sqrt_nonneg (1 - ‖x‖ ^ 2)]

/-- The inverse Klein radial map sends the open unit disk into itself. -/
lemma kleinInvFun_mem_disk {x : ℂ} (hx : x ∈ Disk) : kleinInvFun x ∈ Disk := by
  have hx' : ‖x‖ < 1 := by simpa [Metric.mem_ball, dist_zero_right] using hx
  rw [Metric.mem_ball, dist_zero_right, norm_kleinInvFun]
  have hpos : 0 < 1 + Real.sqrt (1 - ‖x‖ ^ 2) := by positivity
  rw [div_lt_one hpos]
  linarith [Real.sqrt_nonneg (1 - ‖x‖ ^ 2)]

/-- `kleinInvFun` is left inverse to `kleinFun` on the closed unit disk. -/
lemma kleinInvFun_kleinFun {z : ℂ} (hz : ‖z‖ ≤ 1) : kleinInvFun (kleinFun z) = z := by
  have hpos : 0 < 1 + ‖z‖ ^ 2 := by positivity
  have h1 : 1 - ‖kleinFun z‖ ^ 2 = ((1 - ‖z‖ ^ 2) / (1 + ‖z‖ ^ 2)) ^ 2 := by
    rw [norm_kleinFun]; field_simp [hpos.ne']; ring
  have hnn : 0 ≤ (1 - ‖z‖ ^ 2) / (1 + ‖z‖ ^ 2) :=
    div_nonneg (by nlinarith [norm_nonneg z]) hpos.le
  have hsqrt : Real.sqrt (1 - ‖kleinFun z‖ ^ 2) = (1 - ‖z‖ ^ 2) / (1 + ‖z‖ ^ 2) := by
    rw [h1, Real.sqrt_sq hnn]
  have hden : 1 + Real.sqrt (1 - ‖kleinFun z‖ ^ 2) = 2 / (1 + ‖z‖ ^ 2) := by
    rw [hsqrt]; field_simp [hpos.ne']; ring
  rw [kleinInvFun, hden, kleinFun, ← mul_assoc, ← Complex.ofReal_mul]
  have hmul : 1 / (2 / (1 + ‖z‖ ^ 2)) * (2 / (1 + ‖z‖ ^ 2)) = 1 := by
    field_simp [hpos.ne']
  rw [hmul, Complex.ofReal_one, one_mul]

/-- `kleinFun` is left inverse to `kleinInvFun` on the closed unit disk. -/
lemma kleinFun_kleinInvFun {x : ℂ} (hx : ‖x‖ ≤ 1) : kleinFun (kleinInvFun x) = x := by
  set s := Real.sqrt (1 - ‖x‖ ^ 2)
  have hsq : s ^ 2 = 1 - ‖x‖ ^ 2 := Real.sq_sqrt (by nlinarith [norm_nonneg x])
  have hden : 0 < 1 + s := by positivity
  have hnorm : ‖kleinInvFun x‖ = ‖x‖ / (1 + s) := norm_kleinInvFun x
  have h1 : 1 + ‖kleinInvFun x‖ ^ 2 = 2 / (1 + s) := by
    rw [hnorm]; field_simp [hden.ne']; nlinarith
  rw [kleinFun, h1, kleinInvFun, ← mul_assoc, ← Complex.ofReal_mul]
  have hmul : 2 / (2 / (1 + s)) * (1 / (1 + s)) = 1 := by
    field_simp [hden.ne']
  rw [hmul, Complex.ofReal_one, one_mul]

/-- The Poincaré-to-Klein radial homeomorphism on the closed unit disk. -/
def kleinHomeo : ClosedDisk ≃ₜ ClosedDisk where
  toFun z := ⟨kleinFun z.val, kleinFun_mem_closedDisk z.property⟩
  invFun x := ⟨kleinInvFun x.val, kleinInvFun_mem_closedDisk x.property⟩
  left_inv z := Subtype.ext (kleinInvFun_kleinFun (norm_le_one_of_mem_closedDisk z.property))
  right_inv x := Subtype.ext (kleinFun_kleinInvFun (norm_le_one_of_mem_closedDisk x.property))
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine (Complex.continuous_ofReal.comp ?_).mul continuous_subtypeVal
    exact continuous_const.div (continuous_const.add (continuous_subtypeVal.norm.pow 2))
      fun z ↦ by positivity
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    refine (Complex.continuous_ofReal.comp ?_).mul continuous_subtypeVal
    exact continuous_const.div
      (continuous_const.add (Real.continuous_sqrt.comp
        (continuous_const.sub (continuous_subtypeVal.norm.pow 2))))
      fun x ↦ by positivity

/-- The Poincaré-to-Klein radial homeomorphism on the open unit disk. -/
def kleinDiskHomeo : Disk ≃ₜ Disk where
  toFun z := ⟨kleinFun z.val, kleinFun_mem_disk z.property⟩
  invFun x := ⟨kleinInvFun x.val, kleinInvFun_mem_disk x.property⟩
  left_inv z := Subtype.ext (kleinInvFun_kleinFun (norm_lt_one_of_mem_disk z).le)
  right_inv x := Subtype.ext (kleinFun_kleinInvFun (norm_lt_one_of_mem_disk x).le)
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine (Complex.continuous_ofReal.comp ?_).mul continuous_subtypeVal
    exact continuous_const.div (continuous_const.add (continuous_subtypeVal.norm.pow 2))
      fun z ↦ by positivity
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    refine (Complex.continuous_ofReal.comp ?_).mul continuous_subtypeVal
    exact continuous_const.div
      (continuous_const.add (Real.continuous_sqrt.comp
        (continuous_const.sub (continuous_subtypeVal.norm.pow 2))))
      fun x ↦ by positivity

/-- Hyperbolic cosine formula for the Poincaré disk distance `diskDist`. -/
lemma cosh_diskDist (z w : Disk) :
    Real.cosh (diskDist z w) =
      ((1 + ‖z.val‖ ^ 2) * (1 + ‖w.val‖ ^ 2) - 4 * (z.val * conj w.val).re) /
        ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) := by
  have hz : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk z, norm_nonneg z.val]
  have hw : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk w, norm_nonneg w.val]
  have hprod : 0 < (1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2) := mul_pos hz hw
  rw [diskDist, Real.cosh_two_mul, Real.cosh_sq', Real.sinh_arsinh, div_pow,
    Real.sq_sqrt hprod.le]
  have hnorm : ‖z.val - w.val‖ ^ 2 =
      ‖z.val‖ ^ 2 + ‖w.val‖ ^ 2 - 2 * (z.val * conj w.val).re := by
    simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, mul_re, conj_re, conj_im]
    ring
  rw [hnorm]
  field_simp [hprod.ne']
  ring

/-- The Klein `kleinCoshSq` equals `cosh² (diskDist z w)` under `kleinDiskHomeo`. -/
lemma kleinCoshSq_kleinDiskHomeo (z w : Disk) :
    kleinCoshSq (kleinDiskHomeo z) (kleinDiskHomeo w) = (Real.cosh (diskDist z w)) ^ 2 := by
  have hz : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk z, norm_nonneg z.val]
  have hw : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk w, norm_nonneg w.val]
  have hz1 : 0 < 1 + ‖z.val‖ ^ 2 := by positivity
  have hw1 : 0 < 1 + ‖w.val‖ ^ 2 := by positivity
  rw [kleinCoshSq, cosh_diskDist]
  change (1 - (kleinFun z.val * conj (kleinFun w.val)).re) ^ 2 /
      ((1 - ‖kleinFun z.val‖ ^ 2) * (1 - ‖kleinFun w.val‖ ^ 2)) = _
  have hre : (kleinFun z.val * conj (kleinFun w.val)).re =
      4 * (z.val * conj w.val).re / ((1 + ‖z.val‖ ^ 2) * (1 + ‖w.val‖ ^ 2)) := by
    rw [kleinFun, kleinFun, map_mul, Complex.conj_ofReal]
    have hmul : (2 / (1 + ‖z.val‖ ^ 2)) * (2 / (1 + ‖w.val‖ ^ 2)) =
        4 / ((1 + ‖z.val‖ ^ 2) * (1 + ‖w.val‖ ^ 2)) := by
      field_simp [hz1.ne', hw1.ne']; ring
    have hprod : (((2 / (1 + ‖z.val‖ ^ 2) : ℝ) : ℂ) * z.val) *
        (((2 / (1 + ‖w.val‖ ^ 2) : ℝ) : ℂ) * conj w.val) =
        (((4 / ((1 + ‖z.val‖ ^ 2) * (1 + ‖w.val‖ ^ 2)) : ℝ) : ℂ) * (z.val * conj w.val)) := by
      rw [← hmul, Complex.ofReal_mul]; ring
    rw [hprod, Complex.re_ofReal_mul]; ring
  have hk1 : 1 - ‖kleinFun z.val‖ ^ 2 = (1 - ‖z.val‖ ^ 2) ^ 2 / (1 + ‖z.val‖ ^ 2) ^ 2 := by
    rw [norm_kleinFun]; field_simp [hz1.ne']; ring
  have hk2 : 1 - ‖kleinFun w.val‖ ^ 2 = (1 - ‖w.val‖ ^ 2) ^ 2 / (1 + ‖w.val‖ ^ 2) ^ 2 := by
    rw [norm_kleinFun]; field_simp [hw1.ne']; ring
  rw [hre, hk1, hk2]
  field_simp [hz.ne', hw.ne', hz1.ne', hw1.ne']

private lemma mul_conj_eq_one_of_norm_eq_one {a : ℂ} (ha : ‖a‖ = 1) : a * conj a = 1 := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, ha]; norm_num

/-- Half-sum and negated product of distinct unit-circle points lie in `KleinLine`. -/
lemma endpoint_to_kleinLine_prop (q : EndpointPair) :
    ‖q.val.1 / 2‖ < 1 ∧ ‖-q.val.2‖ = 1 ∧ (-q.val.2) * conj (q.val.1 / 2) = -(q.val.1 / 2) := by
  rcases q.property with ⟨a, b, ha, hb, hab, hq⟩
  have h1 : q.val.1 = a + b := (congrArg Prod.fst hq).symm
  have h2 : q.val.2 = a * b := (congrArg Prod.snd hq).symm
  have hconj_a : a * conj a = 1 := mul_conj_eq_one_of_norm_eq_one ha
  have hconj_b : b * conj b = 1 := mul_conj_eq_one_of_norm_eq_one hb
  refine ⟨?_, ?_, ?_⟩
  · rw [h1, norm_div, Complex.norm_ofNat]
    have hpar : ‖a + b‖ ^ 2 + ‖a - b‖ ^ 2 = 2 * (‖a‖ ^ 2 + ‖b‖ ^ 2) := by
      simp only [Complex.sq_norm, Complex.normSq_apply, add_re, add_im, sub_re, sub_im]; ring
    have hdiff : 0 < ‖a - b‖ ^ 2 := sq_pos_of_pos (norm_pos_iff.mpr (sub_ne_zero.mpr hab))
    have hlt : ‖a + b‖ < 2 := by nlinarith [ha, hb, norm_nonneg (a + b)]
    linarith
  · rw [h2, norm_neg, norm_mul, ha, hb, mul_one]
  · rw [h1, h2, map_div₀, map_add, map_ofNat]
    calc -(a * b) * ((conj a + conj b) / 2)
        = -((a * conj a) * b + a * (b * conj b)) / 2 := by ring
      _ = -(1 * b + a * 1) / 2 := by rw [hconj_a, hconj_b]
      _ = -((a + b) / 2) := by ring

/-- Doubling and negating a `KleinLine` point recovers an `EndpointPair`. -/
lemma kleinLine_to_endpoint_prop (l : KleinLine) :
    ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = (2 * l.val.1, -l.val.2) := by
  rcases l.property with ⟨hp, hu, horth⟩
  set p := l.val.1
  set u := l.val.2
  obtain ⟨v, hv⟩ := IsAlgClosed.exists_pow_nat_eq u (by norm_num : 0 < 2)
  have hv1 : ‖v‖ = 1 := by
    have hsq : ‖v‖ ^ 2 = 1 := by rw [← norm_pow, hv, hu]
    nlinarith [norm_nonneg v]
  have hvconj : v * conj v = 1 := mul_conj_eq_one_of_norm_eq_one hv1
  have hre : (p * conj v).re = 0 := by
    have hmul : v * (conj v * p + v * conj p) = 0 := by
      calc v * (conj v * p + v * conj p)
          = (v * conj v) * p + v ^ 2 * conj p := by ring
        _ = 1 * p + u * conj p := by rw [hvconj, hv]
        _ = p + (-p) := by rw [one_mul, horth]
        _ = 0 := add_neg_cancel p
    have hv0 : v ≠ 0 := by intro h; simp [h] at hv1
    have hsum : conj v * p + v * conj p = 0 := (mul_eq_zero.mp hmul).resolve_left hv0
    have hre' := congrArg Complex.re hsum
    simp only [add_re, mul_re, conj_re, conj_im, zero_re] at hre'
    linarith [show (p * conj v).re = p.re * v.re + p.im * v.im by
      simp [mul_re, conj_re, conj_im]]
  set t : ℝ := Real.sqrt (1 - ‖p‖ ^ 2)
  have htpos : 0 < t := Real.sqrt_pos.mpr (by nlinarith [norm_nonneg p])
  have htsq : t ^ 2 = 1 - ‖p‖ ^ 2 := Real.sq_sqrt (by nlinarith [norm_nonneg p])
  refine ⟨p + (t : ℂ) * v, p - (t : ℂ) * v, ?_, ?_, ?_, ?_⟩
  · have hns : ‖p + (t : ℂ) * v‖ ^ 2 = 1 := by
      have h1 : ‖p + (t : ℂ) * v‖ ^ 2 =
          ‖p‖ ^ 2 + 2 * t * (p * conj v).re + t ^ 2 * ‖v‖ ^ 2 := by
        simp only [Complex.sq_norm, Complex.normSq_apply, add_re, add_im, mul_re, mul_im,
          Complex.ofReal_re, Complex.ofReal_im, conj_re, conj_im]
        ring
      rw [h1, hre, hv1, htsq]; ring
    nlinarith [norm_nonneg (p + (t : ℂ) * v)]
  · have hns : ‖p - (t : ℂ) * v‖ ^ 2 = 1 := by
      have h1 : ‖p - (t : ℂ) * v‖ ^ 2 =
          ‖p‖ ^ 2 - 2 * t * (p * conj v).re + t ^ 2 * ‖v‖ ^ 2 := by
        simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, mul_re, mul_im,
          Complex.ofReal_re, Complex.ofReal_im, conj_re, conj_im]
        ring
      rw [h1, hre, hv1, htsq]; ring
    nlinarith [norm_nonneg (p - (t : ℂ) * v)]
  · intro heq
    have h2 : (2 : ℂ) * ((t : ℂ) * v) = 0 := by linear_combination heq
    have hv0 : v ≠ 0 := by intro h; simp [h] at hv1
    have ht0 : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr htpos.ne'
    exact mul_ne_zero (by norm_num) (mul_ne_zero ht0 hv0) h2
  · refine Prod.ext (by ring) ?_
    have hpconj : ((‖p‖ ^ 2 : ℝ) : ℂ) = p * conj p := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    calc (p + (t : ℂ) * v) * (p - (t : ℂ) * v)
        = p ^ 2 - ((t ^ 2 : ℝ) : ℂ) * v ^ 2 := by push_cast; ring
      _ = p ^ 2 - ((1 - ‖p‖ ^ 2 : ℝ) : ℂ) * u := by rw [htsq, hv]
      _ = p ^ 2 - u + ((‖p‖ ^ 2 : ℝ) : ℂ) * u := by push_cast; ring
      _ = p ^ 2 - u + p * (u * conj p) := by rw [hpconj]; ring
      _ = p ^ 2 - u + p * (-p) := by rw [horth]
      _ = -u := by ring

/-- Explicit linear homeomorphism `E ≃ₜ L` sending `(a + b, a * b)` to `((a + b)/2, -(a * b))`. -/
def endpointLineHomeo : EndpointPair ≃ₜ KleinLine where
  toFun q := ⟨(q.val.1 / 2, -q.val.2), endpoint_to_kleinLine_prop q⟩
  invFun l := ⟨(2 * l.val.1, -l.val.2), kleinLine_to_endpoint_prop l⟩
  left_inv q := Subtype.ext (Prod.ext (by ring) (by ring))
  right_inv l := Subtype.ext (Prod.ext (by ring) (by ring))
  continuous_toFun := Continuous.subtype_mk
    (((continuous_fst.comp continuous_subtypeVal).div_const 2).prodMk
      (continuous_snd.comp continuous_subtypeVal).neg) _
  continuous_invFun := Continuous.subtype_mk
    ((continuous_const.mul (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_snd.comp continuous_subtypeVal).neg) _

/-- Chord incidence in the Klein model is equivalent to lying on the open segment between endpoints. -/
lemma onLine_endpointLineHomeo_iff (a b : Circle) (hab : a ≠ b) (x : Disk) :
    onLine (endpointLineHomeo (mkE a b hab)) x ↔
      ∃ t ∈ Ioo (0 : ℝ) 1, x.val = ((1 - t : ℝ) : ℂ) * a.val + (t : ℂ) * b.val := by
  have ha : ‖a.val‖ = 1 := norm_eq_one_of_mem_circle a
  have hb : ‖b.val‖ = 1 := norm_eq_one_of_mem_circle b
  have hca : a.val * conj a.val = 1 := mul_conj_eq_one_of_norm_eq_one ha
  have hcb : b.val * conj b.val = 1 := mul_conj_eq_one_of_norm_eq_one hb
  have hab' : a.val ≠ b.val := fun h ↦ hab (Subtype.ext h)
  have hmid : -(a.val * b.val) * conj ((a.val + b.val) / 2) = -((a.val + b.val) / 2) := by
    rw [map_div₀, map_add, map_ofNat]
    calc -(a.val * b.val) * ((conj a.val + conj b.val) / 2)
        = -((a.val * conj a.val) * b.val + a.val * (b.val * conj b.val)) / 2 := by ring
      _ = -(1 * b.val + a.val * 1) / 2 := by rw [hca, hcb]
      _ = -((a.val + b.val) / 2) := by ring
  have hiff : onLine (endpointLineHomeo (mkE a b hab)) x ↔
      x.val + a.val * b.val * conj x.val = a.val + b.val := by
    change -(a.val * b.val) * conj (x.val - (a.val + b.val) / 2) =
        x.val - (a.val + b.val) / 2 ↔ _
    rw [map_sub, mul_sub, hmid]
    constructor <;> intro h <;> linear_combination -h
  rw [hiff]
  constructor
  · intro hlin
    set w : ℂ := (x.val - a.val) / (b.val - a.val)
    have hba : b.val - a.val ≠ 0 := sub_ne_zero.mpr hab'.symm
    have hconj_w : conj w = w := by
      have ha0 : a.val ≠ 0 := by intro h; simp [h] at ha
      have hb0 : b.val ≠ 0 := by intro h; simp [h] at hb
      have hba_c : conj (b.val - a.val) = -(b.val - a.val) / (a.val * b.val) := by
        rw [map_sub]
        apply (eq_div_iff (mul_ne_zero ha0 hb0)).mpr
        calc (conj b.val - conj a.val) * (a.val * b.val)
            = a.val * (b.val * conj b.val) - (a.val * conj a.val) * b.val := by ring
          _ = a.val - b.val := by rw [hca, hcb]; ring
          _ = -(b.val - a.val) := by ring
      have hnum : (conj x.val - conj a.val) * (a.val * b.val) = -(x.val - a.val) := by
        calc (conj x.val - conj a.val) * (a.val * b.val)
            = a.val * b.val * conj x.val - (a.val * conj a.val) * b.val := by ring
          _ = a.val * b.val * conj x.val - b.val := by rw [hca]; ring
          _ = -(x.val - a.val) := by linear_combination hlin
      rw [map_div₀, map_sub, hba_c]
      change (conj x.val - conj a.val) / (-(b.val - a.val) / (a.val * b.val)) =
          (x.val - a.val) / (b.val - a.val)
      rw [div_div_eq_mul_div, hnum, neg_div_neg_eq]
    have hw_real : w = (w.re : ℂ) := by
      apply Complex.ext
      · rfl
      · have := congrArg Complex.im hconj_w
        simp only [conj_im] at this
        simp only [Complex.ofReal_im]
        linarith
    have hx_eq : x.val = ((1 - w.re : ℝ) : ℂ) * a.val + (w.re : ℂ) * b.val := by
      have h1 : x.val - a.val = (w.re : ℂ) * (b.val - a.val) := by
        rw [← hw_real]; exact (div_mul_cancel₀ _ hba).symm
      push_cast; linear_combination h1
    have hnorm_lt : ‖x.val‖ ^ 2 < 1 := by
      nlinarith [norm_lt_one_of_mem_disk x, norm_nonneg x.val]
    have hnorm_eq : ‖x.val‖ ^ 2 = 1 - w.re * (1 - w.re) * ‖b.val - a.val‖ ^ 2 := by
      rw [hx_eq]
      have hre_ab : 2 * (a.val * conj b.val).re = 2 - ‖b.val - a.val‖ ^ 2 := by
        have hba_sq : ‖b.val - a.val‖ ^ 2 =
            ‖b.val‖ ^ 2 + ‖a.val‖ ^ 2 - 2 * (a.val * conj b.val).re := by
          simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, mul_re, conj_re, conj_im]
          ring
        rw [ha, hb] at hba_sq; linarith
      have hexp : ‖((1 - w.re : ℝ) : ℂ) * a.val + (w.re : ℂ) * b.val‖ ^ 2 =
          (1 - w.re) ^ 2 * ‖a.val‖ ^ 2 + w.re ^ 2 * ‖b.val‖ ^ 2 +
            2 * (1 - w.re) * w.re * (a.val * conj b.val).re := by
        simp only [Complex.sq_norm, Complex.normSq_apply, add_re, add_im, mul_re, mul_im,
          Complex.ofReal_re, Complex.ofReal_im, conj_re, conj_im]
        ring
      rw [hexp, ha, hb]
      nlinarith
    have hba_pos : 0 < ‖b.val - a.val‖ ^ 2 := sq_pos_of_pos (norm_pos_iff.mpr hba)
    have hprod_pos : 0 < w.re * (1 - w.re) := by nlinarith
    have hw_mem : w.re ∈ Ioo (0 : ℝ) 1 := by
      constructor <;> nlinarith
    exact ⟨w.re, hw_mem, hx_eq⟩
  · rintro ⟨t, _, hx⟩
    rw [hx, map_add, map_mul, map_mul, Complex.conj_ofReal, Complex.conj_ofReal]
    calc ((1 - t : ℝ) : ℂ) * a.val + (t : ℂ) * b.val +
          a.val * b.val * (((1 - t : ℝ) : ℂ) * conj a.val + (t : ℂ) * conj b.val)
        = ((1 - t : ℝ) : ℂ) * a.val + (t : ℂ) * b.val +
          ((1 - t : ℝ) : ℂ) * ((a.val * conj a.val) * b.val) +
          (t : ℂ) * (a.val * (b.val * conj b.val)) := by ring
      _ = ((1 - t : ℝ) : ℂ) * a.val + (t : ℂ) * b.val +
          ((1 - t : ℝ) : ℂ) * b.val + (t : ℂ) * a.val := by rw [hca, hcb]; ring
      _ = a.val + b.val := by push_cast; ring

/-- The real-projective Klein denominator `1 + ‖a‖² - 2 Re(conj a * x)`. -/
def kleinProjDenom (a : Disk) (x : ℂ) : ℝ :=
  1 + ‖a.val‖ ^ 2 - 2 * (conj a.val * x).re

/-- The projective Klein denominator `kleinProjDenom a x` is strictly positive for `‖x‖ ≤ 1`. -/
lemma kleinProjDenom_pos (a : Disk) {x : ℂ} (hx : ‖x‖ ≤ 1) : 0 < kleinProjDenom a x := by
  have ha : ‖a.val‖ < 1 := norm_lt_one_of_mem_disk a
  have hre : (conj a.val * x).re ≤ ‖a.val‖ := by
    calc (conj a.val * x).re ≤ ‖conj a.val * x‖ := Complex.re_le_norm _
      _ = ‖a.val‖ * ‖x‖ := by rw [norm_mul, Complex.norm_conj]
      _ ≤ ‖a.val‖ * 1 := mul_le_mul_of_nonneg_left hx (norm_nonneg _)
      _ = ‖a.val‖ := mul_one _
  unfold kleinProjDenom
  nlinarith [sq_pos_of_pos (sub_pos.mpr ha)]

/-- The Klein projective transform `x ↦ (x - 2a + a² conj x) / (1 + ‖a‖² - 2 Re(conj a * x))`. -/
def kleinProj (a : Disk) (x : ℂ) : ℂ :=
  (x - 2 * a.val + a.val ^ 2 * conj x) / (kleinProjDenom a x : ℂ)

/-- Poincaré-to-Klein equivariance: `kleinFun (mobMove a z) = kleinProj a (kleinFun z)`. -/
lemma kleinFun_mobMove (a : Disk) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    kleinFun (mobMove a z) = kleinProj a (kleinFun z) := by
  have hden1 : 1 - conj a.val * z ≠ 0 := by simpa [star_def] using one_sub_star_mul_ne_zero a hz
  have hden2 : 0 < 1 + ‖z‖ ^ 2 := by positivity
  have hkz : ‖kleinFun z‖ ≤ 1 := norm_le_one_of_mem_closedDisk (kleinFun_mem_closedDisk (by
    simpa [ClosedDisk, Metric.mem_closedBall, dist_zero_right] using hz))
  have hden3 : (kleinProjDenom a (kleinFun z) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (kleinProjDenom_pos a hkz).ne'
  have hsum : ‖1 - conj a.val * z‖ ^ 2 + ‖z - a.val‖ ^ 2 =
      (1 + ‖z‖ ^ 2) * kleinProjDenom a (kleinFun z) := by
    have hre : (conj a.val * kleinFun z).re = 2 / (1 + ‖z‖ ^ 2) * (conj a.val * z).re := by
      rw [kleinFun]
      have : conj a.val * (((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * z) =
          ((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * (conj a.val * z) := by ring
      rw [this, Complex.re_ofReal_mul]
    rw [kleinProjDenom, hre]
    field_simp [hden2.ne']
    simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, one_re, one_im,
      mul_re, mul_im, conj_re, conj_im]
    ring
  have hnum : (2 : ℂ) * (z - a.val) * (1 - a.val * conj z) =
      ((1 + ‖z‖ ^ 2 : ℝ) : ℂ) * (kleinFun z - 2 * a.val + a.val ^ 2 * conj (kleinFun z)) := by
    rw [kleinFun, map_mul, Complex.conj_ofReal]
    have h1 : ((1 + ‖z‖ ^ 2 : ℝ) : ℂ) * (((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * z) = 2 * z := by
      rw [← mul_assoc, ← Complex.ofReal_mul]
      have : (1 + ‖z‖ ^ 2) * (2 / (1 + ‖z‖ ^ 2)) = 2 := by field_simp [hden2.ne']
      rw [this]; norm_num
    have h2 : ((1 + ‖z‖ ^ 2 : ℝ) : ℂ) * (((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * conj z) =
        2 * conj z := by
      rw [← mul_assoc, ← Complex.ofReal_mul]
      have : (1 + ‖z‖ ^ 2) * (2 / (1 + ‖z‖ ^ 2)) = 2 := by field_simp [hden2.ne']
      rw [this]; norm_num
    have hzsq : ((‖z‖ ^ 2 : ℝ) : ℂ) = z * conj z := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    calc (2 : ℂ) * (z - a.val) * (1 - a.val * conj z)
        = 2 * z - 2 * a.val * (1 + z * conj z) + a.val ^ 2 * (2 * conj z) := by ring
      _ = ((1 + ‖z‖ ^ 2 : ℝ) : ℂ) * (((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * z) -
          2 * a.val * ((1 + ‖z‖ ^ 2 : ℝ) : ℂ) +
          a.val ^ 2 * (((1 + ‖z‖ ^ 2 : ℝ) : ℂ) * (((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * conj z)) := by
        rw [h1, h2, ← hzsq]; push_cast; ring
      _ = ((1 + ‖z‖ ^ 2 : ℝ) : ℂ) *
          (((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * z - 2 * a.val +
            a.val ^ 2 * (((2 / (1 + ‖z‖ ^ 2) : ℝ) : ℂ) * conj z)) := by ring
  have hnorm_mob : 1 + ‖mobMove a z‖ ^ 2 =
      ((1 + ‖z‖ ^ 2) * kleinProjDenom a (kleinFun z)) / ‖1 - conj a.val * z‖ ^ 2 := by
    rw [← hsum, mobMove, norm_div, div_pow]
    have hn : ‖1 - conj a.val * z‖ ≠ 0 := norm_ne_zero_iff.mpr hden1
    have hn' : ‖1 - z * conj a.val‖ ≠ 0 := by rwa [mul_comm]
    change 1 + ‖z - a.val‖ ^ 2 / ‖1 - conj a.val * z‖ ^ 2 = _
    rw [mul_comm (conj a.val) z]
    field_simp [hn']
  rw [kleinFun, kleinProj, hnorm_mob, mobMove]
  have hns : ((‖1 - conj a.val * z‖ : ℂ) ^ 2) = (1 - conj a.val * z) * (1 - a.val * conj z) := by
    rw [← Complex.ofReal_pow, ← Complex.normSq_eq_norm_sq, ← Complex.mul_conj, map_sub, map_one,
      map_mul, Complex.conj_conj]
  have hden2' : ((1 + ‖z‖ ^ 2 : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hden2.ne'
  rw [show (star a.val : ℂ) = conj a.val from rfl]
  have hcast : ((2 / ((1 + ‖z‖ ^ 2) * kleinProjDenom a (kleinFun z) /
        ‖1 - conj a.val * z‖ ^ 2) : ℝ) : ℂ) =
      2 * ((1 - conj a.val * z) * (1 - a.val * conj z)) /
        (((1 + ‖z‖ ^ 2 : ℝ) : ℂ) * (kleinProjDenom a (kleinFun z) : ℂ)) := by
    push_cast; rw [hns]; field_simp [hden2', hden3, hden1]
  rw [hcast]
  field_simp [hden1, hden2', hden3]
  linear_combination hnum

/-- Multiplication by a unit complex number preserves `kleinArea`. -/
lemma kleinArea_mul_unit (u : Circle) (z w : ℂ) :
    kleinArea (u.val * z) (u.val * w) = kleinArea z w := by
  have hu : u.val.re ^ 2 + u.val.im ^ 2 = 1 := by
    have := Complex.sq_norm u.val
    rw [Complex.normSq_apply, norm_eq_one_of_mem_circle u] at this; nlinarith
  have halg : kleinArea (u.val * z) (u.val * w) =
      (u.val.re ^ 2 + u.val.im ^ 2) * kleinArea z w := by
    simp only [kleinArea, mul_re, mul_im]; ring
  rw [halg, hu, one_mul]

/-- Recentering the source at a and the target at −a leaves just a radial rescaling. -/
lemma kleinProj_center (a : Disk) {x : ℂ} (hx : ‖x‖ ≤ 1) :
    kleinProj a x + a.val = ((1 - ‖a.val‖ ^ 2 : ℝ) : ℂ) * (x - a.val) /
      (kleinProjDenom a x : ℂ) := by
  rw [kleinProj, div_add' _ _ _ (Complex.ofReal_ne_zero.mpr (kleinProjDenom_pos a hx).ne')]
  congr 1
  simp only [kleinProjDenom, Complex.sq_norm, Complex.normSq_apply]
  apply Complex.ext <;> simp [pow_two] <;> ring

/-- A radial map with affine reciprocal scale acts on triangle area by
one factor per vertex. The formula allows arbitrary signs. -/
private lemma area_radial (x y z : ℂ) (k b c : ℝ) {d : ℂ → ℝ}
    (hd : ∀ w, d w = k + b * w.re + c * w.im)
    (hx : d x ≠ 0) (hy : d y ≠ 0) (hz : d z ≠ 0) :
    let f := fun w ↦ (k : ℂ) * w / (d w : ℂ)
    kleinArea (f y - f x) (f z - f x) =
      k ^ 3 / (d x * d y * d z) * kleinArea (y - x) (z - x) := by
  intro f
  have cyclic (u v w : ℂ) : kleinArea (v - u) (w - u) =
      kleinArea u v + kleinArea v w + kleinArea w u := by
    simp only [kleinArea, sub_re, sub_im]
    ring
  rw [cyclic, cyclic x]
  simp only [f, kleinArea, Complex.div_ofReal_re, Complex.div_ofReal_im,
    Complex.re_ofReal_mul, Complex.im_ofReal_mul]
  field_simp
  simp only [hd]
  ring

/-- Explicit positive Jacobian formula for `kleinArea` under `kleinProj a`. -/
lemma kleinArea_kleinProj (a : Disk) {x y z : ℂ} (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1) (hz : ‖z‖ ≤ 1) :
    kleinArea (kleinProj a y - kleinProj a x) (kleinProj a z - kleinProj a x) =
      ((1 - ‖a.val‖ ^ 2) ^ 3 /
        (kleinProjDenom a x * kleinProjDenom a y * kleinProjDenom a z)) *
        kleinArea (y - x) (z - x) := by
  let d := fun w : ℂ ↦ kleinProjDenom a (w + a.val)
  have hd (w : ℂ) : d w = (1 - ‖a.val‖ ^ 2) + (-2 * a.val.re) * w.re +
      (-2 * a.val.im) * w.im := by
    simp only [d, kleinProjDenom, Complex.sq_norm, Complex.normSq_apply,
      mul_re, conj_re, conj_im, add_re, add_im]
    ring
  have he (w : ℂ) : d (w - a.val) = kleinProjDenom a w := by simp [d]
  have hn (w : ℂ) (hw : ‖w‖ ≤ 1) : d (w - a.val) ≠ 0 :=
    (he w).trans_ne (kleinProjDenom_pos a hw).ne'
  have h := area_radial _ _ _ _ _ _ hd (hn x hx) (hn y hy) (hn z hz)
  simpa only [he, ← kleinProj_center a hx, ← kleinProj_center a hy, ← kleinProj_center a hz,
    add_sub_add_right_eq_sub, sub_sub_sub_cancel_right] using h

/-- Holomorphic Möbius maps in the Klein model preserve positive triangle orientation. -/
lemma kleinArea_holomorphic_pos (a : Disk) (u : Circle) {x y z : ℂ}
    (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1) (hz : ‖z‖ ≤ 1)
    (hpos : 0 < kleinArea (y - x) (z - x)) :
    0 < kleinArea (u.val * kleinProj a y - u.val * kleinProj a x)
      (u.val * kleinProj a z - u.val * kleinProj a x) := by
  rw [← mul_sub, ← mul_sub, kleinArea_mul_unit, kleinArea_kleinProj a hx hy hz]
  have ha : 0 < 1 - ‖a.val‖ ^ 2 := by nlinarith [norm_lt_one_of_mem_disk a, norm_nonneg a.val]
  have hdx := kleinProjDenom_pos a hx
  have hdy := kleinProjDenom_pos a hy
  have hdz := kleinProjDenom_pos a hz
  positivity

/-- `kleinProj a` maps convex combinations of closed-disk points to convex combinations. -/
lemma kleinProj_convex_comb (a : Disk) {p q : ℂ} (hp : ‖p‖ ≤ 1) (hq : ‖q‖ ≤ 1)
    {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    ∃ s ∈ Ioo (0 : ℝ) 1,
      kleinProj a (((1 - t : ℝ) : ℂ) * p + (t : ℂ) * q) =
        ((1 - s : ℝ) : ℂ) * kleinProj a p + (s : ℂ) * kleinProj a q := by
  have hdp : 0 < kleinProjDenom a p := kleinProjDenom_pos a hp
  have hdq : 0 < kleinProjDenom a q := kleinProjDenom_pos a hq
  have hd_lin : kleinProjDenom a (((1 - t : ℝ) : ℂ) * p + (t : ℂ) * q) =
      (1 - t) * kleinProjDenom a p + t * kleinProjDenom a q := by
    simp only [kleinProjDenom, mul_add, add_re, mul_re, mul_im, Complex.ofReal_re,
      Complex.ofReal_im, conj_re, conj_im]
    ring
  have hd_pos : 0 < (1 - t) * kleinProjDenom a p + t * kleinProjDenom a q := by
    nlinarith [ht.1, ht.2]
  set s : ℝ := t * kleinProjDenom a q / ((1 - t) * kleinProjDenom a p + t * kleinProjDenom a q)
  refine ⟨s, ⟨div_pos (mul_pos ht.1 hdq) hd_pos, (div_lt_one hd_pos).mpr (by nlinarith [ht.2])⟩, ?_⟩
  have h1ms : 1 - s = (1 - t) * kleinProjDenom a p /
      ((1 - t) * kleinProjDenom a p + t * kleinProjDenom a q) := by
    simp only [s]; field_simp [hd_pos.ne']; ring
  rw [kleinProj, kleinProj, kleinProj, hd_lin, h1ms]
  have hdp' : (kleinProjDenom a p : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hdp.ne'
  have hdq' : (kleinProjDenom a q : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hdq.ne'
  have hd' : (((1 - t) * kleinProjDenom a p + t * kleinProjDenom a q : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr hd_pos.ne'
  simp only [s, map_add, map_mul, Complex.conj_ofReal]
  push_cast
  field_simp [hdp', hdq', hd']
  ring

/-! ### Section 3: Cayley isometry between the Poincaré disk and the upper half-plane -/

/-- Cayley map `z ↦ I * (1 + z) / (1 - z)` from the unit disk to the upper half-plane. -/
def cayleyFun (z : ℂ) : ℂ :=
  Complex.I * (1 + z) / (1 - z)

/-- Inverse Cayley map `w ↦ (w - I) / (w + I)` from the upper half-plane to the unit disk. -/
def cayleyInvFun (w : ℂ) : ℂ :=
  (w - Complex.I) / (w + Complex.I)

/-- Imaginary part of the Cayley transform `cayleyFun z`. -/
lemma cayleyFun_im {z : ℂ} (hz : ‖z‖ < 1) :
    (cayleyFun z).im = (1 - ‖z‖ ^ 2) / ‖1 - z‖ ^ 2 := by
  have h1z : 1 - z ≠ 0 := by
    intro h; have : z = 1 := (sub_eq_zero.mp h).symm; simp [this] at hz
  have hns : ‖1 - z‖ ^ 2 = (1 - z.re) ^ 2 + z.im ^ 2 := by
    simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, one_re, one_im]; ring
  have hpos : (1 - z.re) ^ 2 + z.im ^ 2 ≠ 0 := by
    rw [← hns]; exact pow_ne_zero 2 (norm_ne_zero_iff.mpr h1z)
  rw [cayleyFun, Complex.div_im, hns, Complex.sq_norm, Complex.normSq_apply]
  simp only [mul_re, mul_im, add_re, add_im, sub_re, sub_im, one_re, one_im,
    Complex.I_re, Complex.I_im, Complex.normSq_apply]
  field_simp [hpos]
  ring

/-- The Cayley transform maps the open unit disk into the open upper half-plane. -/
lemma cayleyFun_im_pos {z : ℂ} (hz : ‖z‖ < 1) : 0 < (cayleyFun z).im := by
  rw [cayleyFun_im hz]
  have h1z : 1 - z ≠ 0 := by
    intro h; have : z = 1 := (sub_eq_zero.mp h).symm; simp [this] at hz
  exact div_pos (by nlinarith [norm_nonneg z]) (sq_pos_of_pos (norm_pos_iff.mpr h1z))

/-- The inverse Cayley transform maps the upper half-plane into the open unit disk. -/
lemma cayleyInvFun_norm_lt_one {w : ℂ} (hw : 0 < w.im) : ‖cayleyInvFun w‖ < 1 := by
  have hden : w + Complex.I ≠ 0 := by
    intro h; have := congrArg Complex.im h; simp at this; linarith
  rw [cayleyInvFun, norm_div, div_lt_one (norm_pos_iff.mpr hden)]
  have hsq : ‖w - Complex.I‖ ^ 2 < ‖w + Complex.I‖ ^ 2 := by
    simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, add_re, add_im,
      Complex.I_re, Complex.I_im]
    nlinarith
  nlinarith [norm_nonneg (w - Complex.I), norm_nonneg (w + Complex.I)]

/-- `cayleyInvFun` is left inverse to `cayleyFun` on the open unit disk. -/
lemma cayleyInvFun_cayleyFun {z : ℂ} (hz : ‖z‖ < 1) : cayleyInvFun (cayleyFun z) = z := by
  have h1z : 1 - z ≠ 0 := by
    intro h; have : z = 1 := (sub_eq_zero.mp h).symm; simp [this] at hz
  have hden : cayleyFun z + Complex.I ≠ 0 := by
    intro h; have := congrArg Complex.im h; simp at this; linarith [cayleyFun_im_pos hz]
  rw [cayleyInvFun]
  rw [cayleyFun] at hden ⊢
  field_simp [h1z, hden]
  ring

/-- `cayleyFun` is left inverse to `cayleyInvFun` on the open upper half-plane. -/
lemma cayleyFun_cayleyInvFun {w : ℂ} (hw : 0 < w.im) : cayleyFun (cayleyInvFun w) = w := by
  have hwi : w + Complex.I ≠ 0 := by
    intro h; have := congrArg Complex.im h; simp at this; linarith
  have h1 : 1 - cayleyInvFun w ≠ 0 := by
    intro h; have : cayleyInvFun w = 1 := (sub_eq_zero.mp h).symm
    have hlt := cayleyInvFun_norm_lt_one hw; simp [this] at hlt
  rw [cayleyFun]
  rw [cayleyInvFun] at h1 ⊢
  field_simp [hwi, h1]
  ring

/-- Cayley homeomorphism `Disk ≃ₜ ℍ`. -/
def cayleyHomeo : Disk ≃ₜ ℍ where
  toFun z := ⟨cayleyFun z.val, cayleyFun_im_pos (norm_lt_one_of_mem_disk z)⟩
  invFun w := ⟨cayleyInvFun (w : ℂ), by
    simpa [Disk, Metric.mem_ball, dist_zero_right] using cayleyInvFun_norm_lt_one w.im_pos⟩
  left_inv z := Subtype.ext (cayleyInvFun_cayleyFun (norm_lt_one_of_mem_disk z))
  right_inv w := UpperHalfPlane.ext (cayleyFun_cayleyInvFun w.im_pos)
  continuous_toFun := by
    rw [UpperHalfPlane.isOpenEmbedding_coe.continuous_iff]
    exact (continuous_const.mul (continuous_const.add continuous_subtypeVal)).div
      (continuous_const.sub continuous_subtypeVal) fun z h ↦ by
        have h1 : z.val = 1 := (sub_eq_zero.mp h).symm
        have hz1 := norm_lt_one_of_mem_disk z
        rw [h1, norm_one] at hz1
        exact lt_irrefl 1 hz1
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    exact (UpperHalfPlane.continuous_coe.sub continuous_const).div
      (UpperHalfPlane.continuous_coe.add continuous_const) fun w h ↦ by
        have := congrArg Complex.im h; simp at this; linarith [w.im_pos]

/-- `cayleyHomeo` is an isometry from the Poincaré disk metric `diskDist` to Mathlib's
hyperbolic distance on `ℍ`. -/
theorem dist_cayleyHomeo (z w : Disk) :
    dist (cayleyHomeo z) (cayleyHomeo w) = diskDist z w := by
  rw [UpperHalfPlane.dist_eq, diskDist]
  congr 2
  have hz : ‖z.val‖ < 1 := norm_lt_one_of_mem_disk z
  have hw : ‖w.val‖ < 1 := norm_lt_one_of_mem_disk w
  have h1z : 1 - z.val ≠ 0 := by intro h; have : z.val = 1 := (sub_eq_zero.mp h).symm; simp [this] at hz
  have h1w : 1 - w.val ≠ 0 := by intro h; have : w.val = 1 := (sub_eq_zero.mp h).symm; simp [this] at hw
  have hdiff : cayleyFun z.val - cayleyFun w.val =
      2 * Complex.I * (z.val - w.val) / ((1 - z.val) * (1 - w.val)) := by
    rw [cayleyFun, cayleyFun]; field_simp [h1z, h1w]; ring
  rw [dist_eq_norm]
  have hcz : (cayleyHomeo z : ℂ) = cayleyFun z.val := rfl
  have hcw : (cayleyHomeo w : ℂ) = cayleyFun w.val := rfl
  have hiz : (cayleyHomeo z).im = (cayleyFun z.val).im := rfl
  have hiw : (cayleyHomeo w).im = (cayleyFun w.val).im := rfl
  rw [hcz, hcw, hiz, hiw]
  rw [hdiff, norm_div, norm_mul, norm_mul, norm_mul, Complex.norm_ofNat, Complex.norm_I, mul_one,
    cayleyFun_im hz, cayleyFun_im hw, div_mul_div_comm,
    Real.sqrt_div (mul_nonneg (by nlinarith [norm_nonneg z.val]) (by nlinarith [norm_nonneg w.val])),
    show ‖1 - z.val‖ ^ 2 * ‖1 - w.val‖ ^ 2 = (‖1 - z.val‖ * ‖1 - w.val‖) ^ 2 by ring,
    Real.sqrt_sq (mul_nonneg (norm_nonneg _) (norm_nonneg _))]
  have hnz : ‖1 - z.val‖ ≠ 0 := norm_ne_zero_iff.mpr h1z
  have hnw : ‖1 - w.val‖ ≠ 0 := norm_ne_zero_iff.mpr h1w
  field_simp [hnz, hnw]

/-- Complex derivative of the Cayley transform `cayleyFun`. -/
lemma cayleyFun_hasDerivAt {z : ℂ} (hz : ‖z‖ < 1) :
    HasDerivAt cayleyFun (2 * Complex.I / (1 - z) ^ 2) z := by
  have h1z : 1 - z ≠ 0 := by intro h; have : z = 1 := (sub_eq_zero.mp h).symm; simp [this] at hz
  have hnum : HasDerivAt (fun x : ℂ ↦ Complex.I * (1 + x)) Complex.I z := by
    simpa using ((hasDerivAt_id z).const_add (1 : ℂ)).const_mul Complex.I
  have hden : HasDerivAt (fun x : ℂ ↦ 1 - x) (-1) z := by
    simpa using (hasDerivAt_id z).const_sub (1 : ℂ)
  have hd := hnum.div hden h1z
  have heq : (Complex.I * (1 - z) - Complex.I * (1 + z) * (-1)) / (1 - z) ^ 2 =
      2 * Complex.I / (1 - z) ^ 2 := by ring
  rw [heq] at hd
  exact hd

/-- Complex derivative of the inverse Cayley transform `cayleyInvFun`. -/
lemma cayleyInvFun_hasDerivAt {w : ℂ} (hw : 0 < w.im) :
    HasDerivAt cayleyInvFun (2 * Complex.I / (w + Complex.I) ^ 2) w := by
  have hwi : w + Complex.I ≠ 0 := by
    intro h; have := congrArg Complex.im h; simp at this; linarith
  have hnum : HasDerivAt (fun x : ℂ ↦ x - Complex.I) 1 w :=
    (hasDerivAt_id w).sub_const Complex.I
  have hden : HasDerivAt (fun x : ℂ ↦ x + Complex.I) 1 w :=
    (hasDerivAt_id w).add_const Complex.I
  have hd := hnum.div hden hwi
  have heq : (1 * (w + Complex.I) - (w - Complex.I) * 1) / (w + Complex.I) ^ 2 =
      2 * Complex.I / (w + Complex.I) ^ 2 := by ring
  rw [heq] at hd
  exact hd

/-- A holomorphic Möbius deck action on `ClosedDisk` induces a projective Klein action on `Disk`
and `Circle` that preserves positive triangle orientation `kleinArea`. -/
theorem klein_proj_of_holomorphic_deck {G : Type*} [Group G]
    (deck : G →* (ClosedDisk ≃ₜ ClosedDisk)) (boundary : G →* (Circle ≃ₜ Circle))
    (f_act : G →* (Disk ≃ₜ Disk))
    (hf_deck : ∀ (g : G) (z : Disk), (deck g ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val =
      (f_act g z).val)
    (hdeck_bdy : ∀ (g : G) (z : Circle), (deck g ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
      (boundary g z).val)
    (hhol : ∀ g : G, ∃ (a : Disk) (u : Circle), ∀ z : ClosedDisk, (deck g z).val = u.val * mobMove a z.val) :
    let d_act : G →* (Disk ≃ₜ Disk) :=
      { toFun := fun g ↦ (kleinDiskHomeo.symm.trans (f_act g)).trans kleinDiskHomeo
        map_one' := by ext z; simp, map_mul' := fun _ _ ↦ by ext z; simp }
    (∀ g : G, ∃ (a : Disk) (u : Circle),
      (∀ z : Disk, (d_act g z).val = u.val * kleinProj a z.val) ∧
      (∀ w : Circle, (boundary g w).val = u.val * kleinProj a w.val)) ∧
    (∀ (g : G) (p q r : Disk), 0 < kleinArea (q.val - p.val) (r.val - p.val) →
      0 < kleinArea ((d_act g q).val - (d_act g p).val) ((d_act g r).val - (d_act g p).val)) := by
  intro d_act
  have hd_proj : ∀ g : G, ∃ (a : Disk) (u : Circle),
      (∀ z : Disk, (d_act g z).val = u.val * kleinProj a z.val) ∧
      (∀ w : Circle, (boundary g w).val = u.val * kleinProj a w.val) := fun g ↦ by
    obtain ⟨a, u, hau⟩ := hhol g
    refine ⟨a, u, fun z ↦ ?_, fun w ↦ ?_⟩
    · have hf_eq : (f_act g (kleinDiskHomeo.symm z)).val = u.val * mobMove a (kleinDiskHomeo.symm z).val :=
        (hf_deck g (kleinDiskHomeo.symm z)).symm.trans (hau _)
      change kleinFun (f_act g (kleinDiskHomeo.symm z)).val = u.val * kleinProj a z.val
      rw [hf_eq, kleinFun, norm_mul, norm_eq_one_of_mem_circle u, one_mul, ← mul_left_comm,
        ← kleinFun, kleinFun_mobMove a (norm_lt_one_of_mem_disk _).le]
      congr 2
      exact kleinFun_kleinInvFun (norm_lt_one_of_mem_disk z).le
    · have h1 := (hdeck_bdy g w).symm.trans (hau _)
      have hw1 : ‖w.val‖ = 1 := norm_eq_one_of_mem_circle w
      rw [← kleinFun_eq_self_of_norm_eq_one (norm_eq_one_of_mem_circle (boundary g w)), h1,
        kleinFun, norm_mul, norm_eq_one_of_mem_circle u, one_mul, ← mul_left_comm, ← kleinFun,
        kleinFun_mobMove a hw1.le, kleinFun_eq_self_of_norm_eq_one hw1]
  refine ⟨hd_proj, fun g p q r hpos ↦ ?_⟩
  obtain ⟨a, u, hd_f, _⟩ := hd_proj g
  rw [hd_f p, hd_f q, hd_f r]
  exact kleinArea_holomorphic_pos a u (norm_lt_one_of_mem_disk p).le
    (norm_lt_one_of_mem_disk q).le (norm_lt_one_of_mem_disk r).le hpos

end Grassmannian.Surfaces.Measures
