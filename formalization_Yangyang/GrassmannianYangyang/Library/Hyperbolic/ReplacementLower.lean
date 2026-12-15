module

public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Order.Fin.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Lower bound for the piecewise-geodesic replacement

The two endpoint choices in `quasi_geodesic_made_lipschitz` (`Isometries.thy`)
give the lower bound used in Sébastien Gouëzel's AFP theory `Morse_Gromov_Theorem`
and the quantitative Morse lemma of Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (QuasiGeodesicOn)

namespace GrassmannianYangyang.Library.Hyperbolic

private theorem meshMonotone {n : ℕ} {p : ℕ → ℝ}
    (hstep : ∀ i < n, p i ≤ p (i + 1)) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ n) :
    p i ≤ p j := by
  have hm : Monotone (fun k : Fin (n + 1) => p k) :=
    Fin.monotone_iff_le_succ.mpr fun k => hstep k k.isLt
  exact hm (a := ⟨i, Nat.lt_succ_of_le (hij.trans hj)⟩) (b := ⟨j, Nat.lt_succ_of_le hj⟩) hij

private theorem existsMeshCell {p : ℕ → ℝ} {n : ℕ} (hn : 0 < n) {x : ℝ}
    (hx : x ∈ Icc (p 0) (p n)) : ∃ i < n, x ∈ Icc (p i) (p (i + 1)) := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨0, Nat.zero_lt_one, hx⟩
  | succ n _ ih =>
    rcases le_total (p n) x with hl | hr
    · exact ⟨n, Nat.lt_succ_self n, hl, hx.2⟩
    · obtain ⟨i, hi, hxi⟩ := ih ⟨hx.1, hr⟩
      exact ⟨i, Nat.lt_succ_of_lt hi, hxi⟩

private theorem separatedCellLower {X : Type*} [MetricSpace X] {g : ℝ → X}
    {C L : ℝ} (hL : 1 ≤ L) {p : ℕ → ℝ} {i j : ℕ} (hij : i + 1 ≤ j) {x y : ℝ}
    (hx : x ∈ Icc (p i) (p (i + 1))) (hy : y ∈ Icc (p j) (p (j + 1)))
    (hi : p (i + 1) - p i = C / L) (hj : p (j + 1) - p j ≤ 3 * (C / L) / 2)
    (hC : 0 ≤ C)
    (travel : ∀ k ≤ j + 1, ∀ q : ℝ, ∀ z ∈ ({x, y} : Set ℝ),
      |p k - z| ≤ q * (C / L) → dist (g (p k)) (g z) ≤ 2 * q * C)
    (compareKnots : ∀ k l : ℕ, k ≤ l → l ≤ j + 1 →
      (p l - p k) / L - C ≤ dist (g (p k)) (g (p l))) :
    (y - x) / L - 4 * C ≤ dist (g x) (g y) := by
  have hLpos : 0 < L := lt_of_lt_of_le zero_lt_one hL
  have hh := div_le_self hC hL
  have hx_set : x ∈ ({x, y} : Set ℝ) := mem_insert _ _
  have hy_set : y ∈ ({x, y} : Set ℝ) := mem_insert_of_mem _ rfl
  obtain ⟨k, hk, hleft⟩ : ∃ k ≤ i + 1, dist (g (p k)) (g x) + (p k - x) / L ≤ 6 * C / 5 := by
    by_cases hnear : x - p i ≤ 3 * (C / L) / 5
    · refine ⟨i, Nat.le_succ i, ?_⟩
      have hd := travel i (by omega) (3 / 5) x hx_set (by
        rw [abs_of_nonpos (sub_nonpos.mpr hx.1)]
        linarith only [hnear])
      have hoff := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hx.1) hLpos.le
      linarith only [hd, hoff]
    · refine ⟨i + 1, le_rfl, ?_⟩
      have hgap := sub_nonneg.mpr hx.2
      have hnear' : p (i + 1) - x ≤ 2 / 5 * (C / L) := by linarith only [hi, hnear]
      have hd := travel (i + 1) (by omega) (2 / 5) x hx_set (by rwa [abs_of_nonneg hgap])
      have hoff := div_le_self hgap hL
      linarith only [hd, hoff, hnear', hh]
  obtain ⟨l, hjl, hl, hright⟩ : ∃ l, j ≤ l ∧ l ≤ j + 1 ∧
      dist (g (p l)) (g y) + (y - p l) / L ≤ 9 * C / 5 := by
    by_cases hnear : y - p j ≤ 3 * (C / L) / 5
    · refine ⟨j, le_rfl, Nat.le_succ j, ?_⟩
      have hd := travel j (Nat.le_succ j) (3 / 5) y hy_set (by
        rw [abs_of_nonpos (sub_nonpos.mpr hy.1)]
        linarith only [hnear])
      have hoff := div_le_self (sub_nonneg.mpr hy.1) hL
      linarith only [hd, hoff, hnear, hh]
    · refine ⟨j + 1, Nat.le_succ j, le_rfl, ?_⟩
      have hd := travel (j + 1) le_rfl (9 / 10) y hy_set (by
        rw [abs_of_nonneg (sub_nonneg.mpr hy.2)]
        linarith only [hj, hnear])
      have hoff := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hy.2) hLpos.le
      linarith only [hd, hoff]
  have hbound := compareKnots k l (hk.trans (hij.trans hjl)) hl
  have htriangle : dist (g (p k)) (g (p l)) ≤
      dist (g (p k)) (g x) + dist (g x) (g y) + dist (g (p l)) (g y) := by
    have h₁ := dist_triangle (g (p k)) (g x) (g (p l))
    have h₂ := dist_triangle_right (g x) (g (p l)) (g y)
    linarith only [h₁, h₂]
  have hoffsets : (y - x) / L = (p l - p k) / L + (p k - x) / L + (y - p l) / L := by
    ring
  linarith only [hbound, htriangle, hleft, hright, hoffsets]

/-- The lower quasi-geodesic bound for a Lipschitz replacement with the prescribed mesh. -/
theorem replacementLower {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i + 1) - p i ∧ p (i + 1) - p i ≤ 3 * (C / L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (_hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i + 1)) →
      t ∈ Icc (p i) (p (i + 1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i + 1))) / (p (i + 1) - p i) * |s - t|)
    (hearly : ∀ i : ℕ, i + 2 < n → p (i + 1) - p i = C / L)
    (hlip : LipschitzOnWith (Real.toNNReal (2 * L)) g (Icc a b)) :
    ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → |s - t| / L - 4 * C ≤ dist (g s) (g t) := by
  have hL := hf.2.1
  have hLpos : 0 < L := lt_of_lt_of_le zero_lt_one hL
  have hh := div_pos hC hLpos
  have hmono : ∀ {i j : ℕ}, i ≤ j → j ≤ n → p i ≤ p j :=
    meshMonotone fun i hi => sub_nonneg.mp (hh.le.trans (hwidth i hi).1)
  have hknot {i : ℕ} (hi : i ≤ n) : p i ∈ Icc a b := by
    rw [← hp₀, ← hpn]
    exact ⟨hmono (Nat.zero_le _) hi, hmono hi le_rfl⟩
  have hscale := div_mul_cancel₀ C hLpos.ne'
  have hdilation : 0 ≤ 2 * L := mul_nonneg (by norm_num) hLpos.le
  have htravel {k : ℕ} (hk : k ≤ n) {z : ℝ} (hz : z ∈ Icc a b) {q : ℝ}
      (hq : |p k - z| ≤ q * (C / L)) : dist (g (p k)) (g z) ≤ 2 * q * C := by
    have hd := hlip.dist_le_mul (p k) (hknot hk) z hz
    rw [Real.coe_toNNReal _ hdilation, Real.dist_eq] at hd
    calc
      _ ≤ 2 * L * (q * (C / L)) := hd.trans (mul_le_mul_of_nonneg_left hq hdilation)
      _ = 2 * q * (C / L * L) := by ring
      _ = 2 * q * C := by rw [hscale]
  have hcompare {k l : ℕ} (hkl : k ≤ l) (hl : l ≤ n) :
      (p l - p k) / L - C ≤ dist (g (p k)) (g (p l)) := by
    have hq := (hf.2.2.2 (p k) (p l) (hknot (hkl.trans hl)) (hknot hl)).1
    simpa only [hknots k (hkl.trans hl), hknots l hl, abs_sub_comm (p k) (p l),
      abs_of_nonneg (sub_nonneg.mpr (hmono hkl hl))] using hq
  have ordered (x y : ℝ) (hx : x ∈ Icc a b) (hy : y ∈ Icc a b) (hxy : x < y) :
      |x - y| / L - 4 * C ≤ dist (g x) (g y) := by
    rw [abs_sub_comm, abs_of_pos (sub_pos.mpr hxy)]
    obtain ⟨i, hi, hxi⟩ := existsMeshCell (p := p) hn (by simpa only [hp₀, hpn] using hx)
    obtain ⟨j, hj, hyj⟩ := existsMeshCell (p := p) hn (by simpa only [hp₀, hpn] using hy)
    have hij : i ≤ j := by
      by_contra h
      have hle : j + 1 ≤ i := by omega
      exact hxy.not_ge (hyj.2.trans ((hmono hle hi.le).trans hxi.1))
    by_cases hclose : j ≤ i + 1
    · have hgap : y - x ≤ 3 * (C / L) := by
        have hw₁ := (hwidth i hi).2
        have hw₂ := (hwidth j hj).2
        have hjcases : j = i ∨ j = i + 1 := by omega
        rcases hjcases with rfl | rfl
        · linarith only [hw₁, hh, hxi.1, hyj.2]
        · linarith only [hw₁, hw₂, hxi.1, hyj.2]
      have hparam := div_le_self (sub_nonneg.mpr hxy.le) hL
      linarith only [hgap, hparam, div_le_self hC.le hL, hC, dist_nonneg (x := g x) (y := g y)]
    · refine separatedCellLower hL (by omega) hxi hyj (hearly i (by omega)) (hwidth j hj).2
        hC.le ?_ (fun _ _ hkl hl => hcompare hkl (hl.trans hj))
      intro k hk q z hz hq
      rw [mem_insert_iff, mem_singleton_iff] at hz
      rcases hz with rfl | rfl
      · exact htravel (hk.trans hj) hx hq
      · exact htravel (hk.trans hj) hy hq
  intro s t hs ht
  rcases lt_trichotomy s t with hst | rfl | hts
  · exact ordered s t hs ht hst
  · have hc : -4 * C ≤ 0 := by linarith only [hC]
    simpa only [sub_self, abs_zero, zero_div, zero_sub, neg_mul, dist_self] using hc
  · simpa only [abs_sub_comm t s, dist_comm (g t) (g s)] using ordered t s ht hs hts

end GrassmannianYangyang.Library.Hyperbolic
