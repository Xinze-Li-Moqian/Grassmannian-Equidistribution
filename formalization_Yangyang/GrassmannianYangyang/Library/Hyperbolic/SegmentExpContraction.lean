module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import GrassmannianYangyang.Frozen.Hyperbolic.DyadicContraction
import GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Topology.MetricSpace.Pseudo.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential contraction onto a segment

The uniform partition and dyadic block bounds follow
geodesic_projection_exp_contracting in Sébastien Gouëzel's AFP entry
Morse_Gromov_Theorem for Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- Sample a uniform partition and preserve both specified endpoint projections. -/
private lemma sampleProjections {X : Type*} [MetricSpace X] {a b L C D η : ℝ}
    {G : Set X} (hG : IsCompact G) (hab : a ≤ b) {pa pb : X} {f : ℝ → X}
    (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s - t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G)
    {H : ℕ} (hH : 0 < H) (hlen : L * (b - a) ≤ 10 * η * (H : ℝ)) :
    ∃ g p : ℕ → X, p 0 = pa ∧ p H = pb ∧
      (∀ i : ℕ, i ≤ H → IsProjection G (g i) (p i)) ∧
      (∀ i : ℕ, i ≤ H → D ≤ dist (p i) (g i)) ∧
      (∀ i : ℕ, i < H → dist (g i) (g (i + 1)) ≤ 10 * η + C) := by
  let t (i : ℕ) := a + (b - a) * (i : ℝ) / (H : ℝ)
  let g (i : ℕ) := f (t i)
  have hHr : (0 : ℝ) < H := by exact_mod_cast hH
  have hspan := sub_nonneg.mpr hab
  have ht (i : ℕ) (hi : i ≤ H) : t i ∈ Icc a b := by
    have hir : (i : ℝ) ≤ H := by exact_mod_cast hi
    refine ⟨le_add_of_nonneg_right (by positivity), ?_⟩
    have hfrac : (b - a) * (i : ℝ) / (H : ℝ) ≤ b - a :=
      (div_le_iff₀ hHr).mpr (mul_le_mul_of_nonneg_left hir hspan)
    dsimp [t]
    linarith only [hfrac]
  have ht0 : t 0 = a := by simp [t]
  have htH : t H = b := by
    simp [t, hHr.ne']
  have hnearest (i : ℕ) : ∃ p : X, IsProjection G (g i) p := by
    obtain ⟨p, hp, he⟩ := hG.exists_infDist_eq_dist ⟨pa, hpa.1⟩ (g i)
    exact ⟨p, hp, he.symm⟩
  choose q hq using hnearest
  let p (i : ℕ) := if i = 0 then pa else if i = H then pb else q i
  have hp (i : ℕ) : IsProjection G (g i) (p i) := by
    by_cases hi : i = 0
    · subst i
      simpa [p, g, ht0] using hpa
    by_cases hiH : i = H
    · subst i
      simpa [p, g, hH.ne', htH] using hpb
    · simpa [p, hi, hiH] using hq i
  refine ⟨g, p, by simp [p], by simp [p, hH.ne'], fun i _ => hp i, ?_, ?_⟩
  · intro i hi
    rw [dist_comm, (hp i).2]
    exact hfar (t i) (ht i hi)
  · intro i hi
    have hstep : t (i + 1) - t i = (b - a) / (H : ℝ) := by
      dsimp [t]
      push_cast
      ring
    have habs : |t i - t (i + 1)| = (b - a) / (H : ℝ) := by
      rw [abs_sub_comm, hstep, abs_of_nonneg (div_nonneg hspan hHr.le)]
    have hscale : L * ((b - a) / (H : ℝ)) ≤ 10 * η := by
      rw [← mul_div_assoc]
      exact (div_le_iff₀ hHr).mpr hlen
    have hup := hf (t i) (t (i + 1)) (ht i hi.le) (ht (i + 1) hi)
    rw [habs] at hup
    exact hup.trans (add_le_add_left hscale C)

/-- Sum the bound on successive dyadic blocks. -/
private lemma contractBlocks {X : Type*} [MetricSpace X] {δ η C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁) (k B : ℕ)
    (hdepth : 5 * η * (k : ℝ) + 15 * η / 2 + C / 2 ≤ D) (g p : ℕ → X)
    (hp : ∀ i : ℕ, i ≤ 2 ^ k * B → IsProjection G (g i) (p i))
    (hfar : ∀ i : ℕ, i ≤ 2 ^ k * B → D ≤ dist (p i) (g i))
    (hstep : ∀ i : ℕ, i < 2 ^ k * B → dist (g i) (g (i + 1)) ≤ 10 * η + C) :
    dist (p 0) (p (2 ^ k * B)) ≤ (B : ℝ) * (5 * δ) := by
  let m : ℕ := 2 ^ k
  let q (i : ℕ) := p (m * i)
  have hblock {j : ℕ} (hj : j < B) : dist (q j) (q (j + 1)) ≤ 5 * δ := by
    have hindex : ∀ i : ℕ, i ≤ m → m * j + i ≤ m * B := by
      intro i hi
      calc
        m * j + i ≤ m * j + m := Nat.add_le_add_left hi _
        _ = m * (j + 1) := by rw [Nat.mul_succ]
        _ ≤ m * B := Nat.mul_le_mul_left _ hj
    have hindex' : ∀ i : ℕ, i < m → m * j + i < m * B := by
      intro i hi
      exact (Nat.add_lt_add_left hi _).trans_le (hindex m le_rfl)
    simpa only [q, m, Nat.add_zero, Nat.mul_succ] using
      dyadicContraction hδ hX hη hC hG k (fun i => g (m * j + i)) (fun i => p (m * j + i))
        (fun i hi => hp _ (hindex i hi))
        (fun i hi => hdepth.trans (hfar _ (hindex i hi)))
        (fun i hi => by simpa only [Nat.add_assoc] using hstep _ (hindex' i hi))
  simpa [q, m, nsmul_eq_mul] using
    dist_le_range_sum_of_dist_le (f := q) B (d := fun _ => 5 * δ) hblock

/-- Express the dyadic block cost in terms of the lower bound on depth. -/
private lemma inversePowerBound {η D C : ℝ} (k : ℕ)
    (hk : (D - C / 2) / (5 * η) - 5 / 2 ≤ (k : ℝ)) :
    1 / (2 : ℝ) ^ k ≤ 4 * Real.exp (Real.log 2 / 2) *
      Real.exp (-(D - C / 2) * Real.log 2 / (5 * η)) := by
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have ht := mul_le_mul_of_nonneg_right hk hlog.le
  have hr : -((k : ℝ) * Real.log 2) ≤
      (↑(2 : ℕ) : ℝ) * Real.log 2 + Real.log 2 / 2 - (D - C / 2) * Real.log 2 / (5 * η) := by
    push_cast
    rw [← div_mul_eq_mul_div]
    linarith only [ht]
  have he := Real.exp_le_exp.mpr hr
  rw [Real.exp_neg, Real.exp_natCast_mul, Real.exp_log (by norm_num : (0 : ℝ) < 2),
    sub_eq_add_neg, Real.exp_add, Real.exp_add, Real.exp_natCast_mul,
    Real.exp_log (by norm_num : (0 : ℝ) < 2)] at he
  simpa only [one_div, neg_div, neg_mul, show (2 : ℝ) ^ (2 : ℕ) = 4 by norm_num] using he

/-- A short partition gives the 5δ branch and a long partition gives the exponential branch. -/
theorem segmentExpContraction {X : Type*} [MetricSpace X] {δ η a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + C / 2 ≤ D)
    {G : Set X} {g₀ g₁ pa pb : X} (hG : SegmentBetween G g₀ g₁)
    {f : ℝ → X} (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - C / 2) * Real.log 2 / (5 * η))) := by
  have hηpos := hδ.1.trans_lt hη
  have hfive : 0 < 5 * η := by positivity
  have hten : 0 < 10 * η := by positivity
  let T := L * (b - a)
  let A := T / (10 * η)
  let R := (D - C / 2) / (5 * η)
  let k := ⌊R - 3 / 2⌋₊
  let m : ℕ := 2 ^ k
  have hm : 0 < m := by dsimp [m]; positivity
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hR : 3 / 2 ≤ R := (le_div_iff₀ hfive).mpr (by linarith only [hD])
  have hk : (k : ℝ) ≤ R - 3 / 2 := Nat.floor_le (sub_nonneg.mpr hR)
  have hk' : R - 3 / 2 < (k : ℝ) + 1 := Nat.lt_floor_add_one _
  have hdepth : 5 * η * (k : ℝ) + 15 * η / 2 + C / 2 ≤ D := by
    have hle : (k : ℝ) + 3 / 2 ≤ R := by linarith only [hk]
    have hm := (le_div_iff₀ hfive).mp hle
    linarith only [hm]
  have hcompact := (segmentGeometry hG).1
  rcases le_or_gt A (m : ℝ) with hshort | hlong
  · obtain ⟨g, p, hpa', hpb', hp, hfar', hstep⟩ :=
      sampleProjections (η := η) hcompact hab hpa hpb hf hfar hm (by
        rw [mul_comm (10 * η) (m : ℝ)]
        exact (div_le_iff₀ hten).mp hshort)
    have h := dyadicContraction hδ hX hη hC hG k g p hp
      (fun i hi => hdepth.trans (hfar' i hi)) hstep
    rw [show (2 : ℕ) ^ k = m from rfl, hpa', hpb'] at h
    exact h.trans (le_max_left _ _)
  have hA : 1 ≤ A :=
    (by exact_mod_cast (Nat.one_le_iff_ne_zero.mpr hm.ne') : (1 : ℝ) ≤ m).trans hlong.le
  obtain ⟨n, hn, hn'⟩ := exists_nat_pow_near hA (by norm_num : (1 : ℝ) < 2)
  let N := n + 1
  let B : ℕ := 2 ^ (N - k)
  have hpow : ((m : ℕ) : ℝ) = 2 ^ k := by simp [m]
  have hkN : k ≤ N := by
    by_contra! h
    exact (hlong.trans hn').not_ge (hpow ▸ pow_le_pow_right₀ (by norm_num) h.le)
  have hblocks : m * B = 2 ^ N := by
    rw [show m = 2 ^ k from rfl, show B = 2 ^ (N - k) from rfl,
      ← pow_add, Nat.add_sub_cancel' hkN]
  have hHpos : 0 < m * B := by rw [hblocks]; positivity
  have hH : ((m * B : ℕ) : ℝ) = 2 ^ N := by rw [hblocks]; norm_cast
  have hlarge : A ≤ ((m * B : ℕ) : ℝ) := by rw [hH]; exact hn'.le
  have hhalf : ((m * B : ℕ) : ℝ) ≤ 2 * A := by
    rw [hH, show N = n + 1 from rfl, pow_succ, mul_comm (2 ^ n : ℝ)]
    exact mul_le_mul_of_nonneg_left hn (by norm_num)
  obtain ⟨g, p, hpa', hpb', hp, hfar', hstep⟩ :=
    sampleProjections (η := η) hcompact hab hpa hpb hf hfar hHpos (by
      rw [mul_comm (10 * η) ((m * B : ℕ) : ℝ)]
      exact (div_le_iff₀ hten).mp hlarge)
  have hdist := contractBlocks hδ hX hη hC hG k B hdepth g p hp hfar' hstep
  change dist (p 0) (p (m * B)) ≤ _ at hdist
  rw [hpa', hpb'] at hdist
  have hscaled : (B : ℝ) * (5 * η) ≤ T / (m : ℝ) := by
    apply (le_div_iff₀ hmr).mpr
    have hscale := mul_le_mul_of_nonneg_right hhalf hfive.le
    rw [Nat.cast_mul] at hscale
    have hcancel : 2 * A * (5 * η) = T := by
      dsimp [A]
      field_simp
      ring
    rw [hcancel] at hscale
    nlinarith only [hscale]
  have hbound := inversePowerBound (η := η) (D := D) (C := C) k (by
    change R - 5 / 2 ≤ (k : ℝ)
    linarith only [hk'])
  have hT : 0 ≤ T := mul_nonneg hL (sub_nonneg.mpr hab)
  apply le_max_of_le_right
  calc
    dist pa pb ≤ (B : ℝ) * (5 * δ) := hdist
    _ ≤ (B : ℝ) * (5 * η) := mul_le_mul_of_nonneg_left (by linarith only [hη]) (by positivity)
    _ ≤ T / (m : ℝ) := hscaled
    _ = T * (1 / (2 : ℝ) ^ k) := by rw [hpow, mul_one_div]
    _ ≤ T * (4 * Real.exp (Real.log 2 / 2) *
        Real.exp (-(D - C / 2) * Real.log 2 / (5 * η))) := mul_le_mul_of_nonneg_left hbound hT
    _ = _ := by dsimp [T]; ring

end GrassmannianYangyang.Hyperbolic.Provider
