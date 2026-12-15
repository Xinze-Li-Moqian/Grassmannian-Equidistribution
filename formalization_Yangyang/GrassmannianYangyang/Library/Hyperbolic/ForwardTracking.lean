module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import GrassmannianYangyang.Frozen.Hyperbolic.FrameExists
import GrassmannianYangyang.Frozen.Hyperbolic.PotentialGain
import GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Forward tracking for continuous quasi-geodesics

The induction and explicit constant follow Morse_Gromov_theorem_aux1 in
Sébastien Gouëzel's AFP entry Morse_Gromov_Theorem for Gouëzel–Shchur,
arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- A rational certificate for the exponential coefficient in the Morse potential. -/
private lemma potentialCoefficient :
    3200 * Real.exp (-(459 / 50 : ℝ) * Real.log 2) / Real.log 2 ≤ 8 := by
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hr : (693 / 1000 : ℝ) ≤ Real.log 2 :=
    (by norm_num : (693 / 1000 : ℝ) ≤ 0.6931471803).trans Real.log_two_gt_d9.le
  let x : ℝ := 6237 / 50000
  have hx : 0 ≤ x := by norm_num [x]
  have hxle : x ≤ (9 / 50 : ℝ) * Real.log 2 := by
    dsimp [x]
    linarith only [hr]
  have hquad := (Real.quadratic_le_exp_of_nonneg hx).trans (Real.exp_le_exp.mpr hxle)
  have hfactor :
      Real.exp ((459 / 50 : ℝ) * Real.log 2) =
        512 * Real.exp ((9 / 50 : ℝ) * Real.log 2) := by
    have hsplit :
        (459 / 50 : ℝ) * Real.log 2 = (↑(9 : ℕ) : ℝ) * Real.log 2 + (9 / 50) * Real.log 2 := by
      push_cast
      ring
    rw [hsplit, Real.exp_add, Real.exp_natCast_mul, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
    norm_num
  have hcert : (400 : ℝ) ≤ (693 / 1000) * (512 * (1 + x + x ^ 2 / 2)) := by
    norm_num [x]
  have hprod : (400 : ℝ) ≤ Real.log 2 * Real.exp ((459 / 50 : ℝ) * Real.log 2) := by
    rw [hfactor]
    exact hcert.trans (mul_le_mul hr (mul_le_mul_of_nonneg_left hquad (by norm_num))
      (by positivity) hlog.le)
  apply (div_le_iff₀ hlog).mpr
  rw [neg_mul, Real.exp_neg, ← div_eq_mul_inv]
  apply (div_le_iff₀ (Real.exp_pos _)).mpr
  nlinarith only [hprod]

/-- The forward Hausdorff bound with the strict hyperbolicity parameter. -/
theorem continuousForwardTracking {X : Type*} [MetricSpace X] {δ η a b L C z : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) (hz : z ∈ Icc a b) :
    Metric.infDist (f z) (c '' Icc 0 (dist (f a) (f b))) ≤ L ^ 2 * (11 * C / 2 + 91 * η) := by
  have hηpos := hδ.1.trans_lt hη
  have hL := hf.2.1
  have hLpos := zero_lt_one.trans_le hL
  have hC := hf.2.2.1
  have hLsq : 1 ≤ L ^ 2 := by nlinarith only [hL, sq_nonneg (L - 1)]
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let q := η / (4 * L)
  let K := 11 * Real.log 2 / (2000 * η * L)
  let M := 3200 * L ^ 2 * η * Real.exp (-(459 / 50 : ℝ) * Real.log 2) / Real.log 2
  have hq : 0 < q := by dsimp [q]; positivity
  have hK : 0 < K := by dsimp [K]; positivity
  have hM : 0 ≤ M := by dsimp [M]; positivity
  have hpotential (t : ℝ) :
      morsePotential η L C t =
        L ^ 2 * (83 * η + 11 * C / 2) - 2 * η + M * (1 - Real.exp (-K * t)) := rfl
  have hsmall (t : ℝ) (ht : 0 ≤ t) : 18 * η ≤ morsePotential η L C t := by
    have hexp : Real.exp (-K * t) ≤ 1 :=
      Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hK.le) ht)
    have hconstant : 83 * η ≤ L ^ 2 * (83 * η + 11 * C / 2) := by
      exact (le_add_of_nonneg_right (by positivity : 0 ≤ 11 * C / 2)).trans
        (le_mul_of_one_le_left (by positivity) hLsq)
    rw [hpotential]
    linarith only [hηpos, hconstant, mul_nonneg hM (sub_nonneg.mpr hexp)]
  have hmain (n : ℕ) : ∀ u v : ℝ, u ∈ Icc a z → v ∈ Icc z b → v - u ≤ (n : ℝ) * q →
      Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v - u) := by
    induction n with
    | zero =>
      intro u v hu hv hspan
      simp only [Nat.cast_zero, zero_mul] at hspan
      have heu : u = z := by linarith only [hu.2, hv.1, hspan]
      have hev : v = z := by linarith only [hu.2, hv.1, hspan]
      subst u v
      rw [Metric.gromovProduct_self_left]
      exact (by positivity : 0 ≤ 18 * η).trans (hsmall _ (sub_self z).ge)
    | succ n ih =>
      intro u v hu hv hspan
      have huv : u ≤ v := hu.2.trans hv.1
      rcases le_or_gt (Metric.gromovProduct (f z) (f u) (f v)) (18 * η) with hsmall' | hlarge
      · exact hsmall'.trans (hsmall _ (sub_nonneg.mpr huv))
      have hsubset : Icc u v ⊆ Icc a b := fun _ ht => ⟨hu.1.trans ht.1, ht.2.trans hv.2⟩
      have hlocal : QuasiGeodesicOn u v L C f :=
        ⟨huv, hL, hC, fun s t hs ht => hf.2.2.2 s t (hsubset hs) (hsubset ht)⟩
      obtain ⟨l, r, p, H, m, hframe⟩ :=
        existsMorseFrame hδ hX hη ⟨hu.2, hv.1⟩ (hcont.mono hsubset) hlarge
      obtain hdone | ⟨s, t, hs, ht, hshort, hg, hp⟩ :=
        morsePotentialGain hδ hX hη hlocal (hcont.mono hsubset) hframe
      · exact hdone
      · change t - s + q ≤ v - u at hshort
        rw [Nat.cast_succ, add_mul, one_mul] at hspan
        have hnew := ih s t ⟨hu.1.trans hs.1, hs.2⟩ ⟨ht.1, ht.2.trans hv.2⟩
          (by linarith only [hshort, hspan])
        linarith only [hnew, hg, hp]
  obtain ⟨n, hn⟩ := exists_nat_ge ((b - a) / q)
  have hp := hmain n a b ⟨le_rfl, hz.1⟩ ⟨hz.2, le_rfl⟩ ((div_le_iff₀ hq).mp hn)
  have hMupper : M ≤ 8 * L ^ 2 * η := by
    calc
      M = (L ^ 2 * η) * (3200 * Real.exp (-(459 / 50 : ℝ) * Real.log 2) / Real.log 2) := by
        dsimp [M]
        rw [← mul_div_assoc]
        ring
      _ ≤ (L ^ 2 * η) * 8 := mul_le_mul_of_nonneg_left potentialCoefficient (by positivity)
      _ = _ := by ring
  have hterm : M * (1 - Real.exp (-K * (b - a))) ≤ M := by
    simpa only [mul_one] using mul_le_mul_of_nonneg_left
      (sub_le_self 1 (Real.exp_pos (-K * (b - a))).le) hM
  have hd := (triangleSideBounds (z := f z) hδ hc).2.1.2
  rw [hpotential] at hp
  nlinarith only [hp, hMupper, hterm, hd, hη]

end GrassmannianYangyang.Hyperbolic.Provider
