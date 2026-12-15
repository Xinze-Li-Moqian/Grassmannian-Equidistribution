module

public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Tactic.Linarith

/-!
# Upper, Lipschitz, and image bounds for the piecewise-geodesic replacement

Given a quasi-geodesic `f` on `[a, b]` with constants `L ≥ 1` and `C > 0`, a positive mesh
`a = p 0 < p 1 < ⋯ < p n = b` with cell widths in `[C / L, 3 * (C / L) / 2]`, and an
interpolant `g` agreeing with `f` at the knots with affine speed on each cell, we establish
the global `2 * L`-Lipschitz bound, the upper quasi-geodesic bound with additive loss `3 * C`,
the pointwise distance bound `4 * C`, and the Hausdorff distance bound `2 * C`.

This follows `quasi_geodesic_made_lipschitz` (lines 2680–2909) in `Isometries.thy`, part of
Sébastien Gouëzel's AFP entry `Morse_Gromov_Theorem` (`Gromov_Hyperbolicity`), and
Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (QuasiGeodesicOn)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- Positive cell widths make the mesh knots monotone on `0, ..., n`. -/
private lemma knot_mono {p : ℕ → ℝ} {n : ℕ} {h : ℝ} (hh : 0 < h)
    (hstep : ∀ i : ℕ, i < n → h ≤ p (i + 1) - p i) :
    ∀ {i j : ℕ}, i ≤ j → j ≤ n → p i ≤ p j := by
  intro i j hij hj
  induction j with
  | zero =>
    have hi : i = 0 := Nat.le_zero.mp hij
    rw [hi]
  | succ j ih =>
    rcases Nat.eq_or_lt_of_le hij with rfl | hlt
    · exact le_rfl
    · have hij' : i ≤ j := Nat.lt_succ_iff.mp hlt
      have h1 : p i ≤ p j := ih hij' (Nat.le_of_succ_le hj)
      have h2 : h ≤ p (j + 1) - p j := hstep j (Nat.lt_of_succ_le hj)
      linarith

/-- Any two strictly ordered knots through `n` are separated by at least the minimum step size. -/
private lemma knot_sep {p : ℕ → ℝ} {n : ℕ} {h : ℝ} (hh : 0 < h)
    (hstep : ∀ i : ℕ, i < n → h ≤ p (i + 1) - p i)
    {i j : ℕ} (hij : i < j) (hj : j ≤ n) :
    h ≤ p j - p i := by
  have h1 : h ≤ p (i + 1) - p i := hstep i (Nat.lt_of_lt_of_le hij hj)
  have h2 : p (i + 1) ≤ p j := knot_mono hh hstep hij hj
  linarith

/-- The closed mesh cells `[p i, p (i + 1)]` for `i < n` cover `[a, b]`. -/
private lemma exists_cell_mem {a b : ℝ} {p : ℕ → ℝ} {n : ℕ}
    (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b) :
    ∀ t : ℝ, t ∈ Icc a b → ∃ i : ℕ, i < n ∧ t ∈ Icc (p i) (p (i + 1)) := by
  suffices hcov : ∀ k : ℕ, 1 ≤ k → k ≤ n →
      ∀ t : ℝ, t ∈ Icc a (p k) → ∃ i : ℕ, i < k ∧ t ∈ Icc (p i) (p (i + 1)) by
    intro t ht
    rw [← hpn] at ht
    exact hcov n hn le_rfl t ht
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
    intro _ t ht
    refine ⟨0, Nat.zero_lt_one, ?_⟩
    simpa [hp₀] using ht
  | succ k hk ih =>
    intro hkn t ht
    rcases le_total t (p k) with hle | hge
    · obtain ⟨i, hi, hti⟩ := ih (Nat.le_of_succ_le hkn) t ⟨ht.1, hle⟩
      exact ⟨i, Nat.lt_succ_of_lt hi, hti⟩
    · exact ⟨k, Nat.lt_succ_self k, hge, ht.2⟩

/-- On a single cell `[p i, p (i + 1)]`, the affine interpolant satisfies both the
`2 * L`-Lipschitz bound and the local `L * |s - t| + C` upper bound. -/
private lemma cell_dist_bounds {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hp₀ : p 0 = a) (hpn : p n = b)
    (hstep : ∀ i : ℕ, i < n → C / L ≤ p (i + 1) - p i)
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i + 1)) →
      t ∈ Icc (p i) (p (i + 1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i + 1))) / (p (i + 1) - p i) * |s - t|)
    {i : ℕ} (hi : i < n) {s t : ℝ}
    (hs : s ∈ Icc (p i) (p (i + 1))) (ht : t ∈ Icc (p i) (p (i + 1))) :
    dist (g s) (g t) ≤ 2 * L * |s - t| ∧ dist (g s) (g t) ≤ L * |s - t| + C := by
  have hL : 0 < L := by linarith [hf.2.1]
  have hCL : 0 < C / L := div_pos hC hL
  set w : ℝ := p (i + 1) - p i
  have hw_ge : C / L ≤ w := hstep i hi
  have hw_pos : 0 < w := lt_of_lt_of_le hCL hw_ge
  have hpi_mem : p i ∈ Icc a b := by
    rw [← hp₀, ← hpn]
    exact ⟨knot_mono hCL hstep (Nat.zero_le i) hi.le, knot_mono hCL hstep hi.le le_rfl⟩
  have hpi1_mem : p (i + 1) ∈ Icc a b := by
    rw [← hp₀, ← hpn]
    exact ⟨knot_mono hCL hstep (Nat.zero_le _) hi, knot_mono hCL hstep hi le_rfl⟩
  have hf_cell : dist (f (p i)) (f (p (i + 1))) ≤ L * w + C := by
    have hq := (hf.2.2.2 (p i) (p (i + 1)) hpi_mem hpi1_mem).2
    have habs : |p i - p (i + 1)| = w := by
      rw [abs_sub_comm, abs_of_pos hw_pos]
    rwa [habs] at hq
  have hCw : C ≤ L * w := by
    have h := (div_le_iff₀ hL).mp hw_ge
    linarith
  have hslope_lip : dist (f (p i)) (f (p (i + 1))) / w ≤ 2 * L := by
    rw [div_le_iff₀ hw_pos]
    linarith
  have hcell_eq : dist (g s) (g t) = dist (f (p i)) (f (p (i + 1))) / w * |s - t| :=
    hcells i hi s t hs ht
  have hlip : dist (g s) (g t) ≤ 2 * L * |s - t| := by
    rw [hcell_eq]
    exact mul_le_mul_of_nonneg_right hslope_lip (abs_nonneg _)
  have hst_le_w : |s - t| ≤ w := by
    rw [abs_le]
    constructor <;> linarith [hs.1, hs.2, ht.1, ht.2]
  have hupper : dist (g s) (g t) ≤ L * |s - t| + C := by
    rw [hcell_eq, div_mul_eq_mul_div, div_le_iff₀ hw_pos]
    have h1 : dist (f (p i)) (f (p (i + 1))) * |s - t| ≤ (L * w + C) * |s - t| :=
      mul_le_mul_of_nonneg_right hf_cell (abs_nonneg _)
    have h2 : C * |s - t| ≤ C * w := mul_le_mul_of_nonneg_left hst_le_w hC.le
    linarith
  exact ⟨hlip, hupper⟩

/-- Ordered parameters `s < t` in `[a, b]` satisfy both the global `2 * L`-Lipschitz bound
and the global upper quasi-geodesic bound with additive constant `3 * C`. -/
private lemma ordered_dist_bounds {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hstep : ∀ i : ℕ, i < n → C / L ≤ p (i + 1) - p i)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i + 1)) →
      t ∈ Icc (p i) (p (i + 1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i + 1))) / (p (i + 1) - p i) * |s - t|)
    {s t : ℝ} (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) (hst : s < t) :
    dist (g s) (g t) ≤ 2 * L * |s - t| ∧ dist (g s) (g t) ≤ L * |s - t| + 3 * C := by
  have hL : 0 < L := by linarith [hf.2.1]
  have hCL : 0 < C / L := div_pos hC hL
  obtain ⟨i, hi, hsi⟩ := exists_cell_mem hn hp₀ hpn s hs
  obtain ⟨j, hj, htj⟩ := exists_cell_mem hn hp₀ hpn t ht
  have hij : i ≤ j := by
    by_contra hji
    have hlt : j + 1 ≤ i := Nat.lt_of_not_ge hji
    have hle : p (j + 1) ≤ p i := knot_mono hCL hstep hlt hi.le
    linarith [hsi.1, htj.2]
  rcases Nat.eq_or_lt_of_le hij with rfl | hlt
  · obtain ⟨hlip, hup⟩ := cell_dist_bounds hf hC hp₀ hpn hstep hcells hi hsi htj
    exact ⟨hlip, by linarith⟩
  · have hi1_le_j : i + 1 ≤ j := hlt
    have hpi1_le_pj : p (i + 1) ≤ p j := knot_mono hCL hstep hi1_le_j hj.le
    have hpi1_cell : p (i + 1) ∈ Icc (p i) (p (i + 1)) :=
      ⟨knot_mono hCL hstep (Nat.le_succ i) hi, le_rfl⟩
    have hpj_cell : p j ∈ Icc (p j) (p (j + 1)) :=
      ⟨le_rfl, knot_mono hCL hstep (Nat.le_succ j) hj⟩
    obtain ⟨hlip1, hup1⟩ := cell_dist_bounds hf hC hp₀ hpn hstep hcells hi hsi hpi1_cell
    obtain ⟨hlip3, hup3⟩ := cell_dist_bounds hf hC hp₀ hpn hstep hcells hj hpj_cell htj
    have hpi1_mem : p (i + 1) ∈ Icc a b := by
      rw [← hp₀, ← hpn]
      exact ⟨knot_mono hCL hstep (Nat.zero_le _) hi, knot_mono hCL hstep hi le_rfl⟩
    have hpj_mem : p j ∈ Icc a b := by
      rw [← hp₀, ← hpn]
      exact ⟨knot_mono hCL hstep (Nat.zero_le _) hj.le, knot_mono hCL hstep hj.le le_rfl⟩
    have hmid_eq : dist (g (p (i + 1))) (g (p j)) = dist (f (p (i + 1))) (f (p j)) := by
      rw [hknots (i + 1) hi, hknots j hj.le]
    have hup2 : dist (g (p (i + 1))) (g (p j)) ≤ L * |p (i + 1) - p j| + C := by
      rw [hmid_eq]
      exact (hf.2.2.2 (p (i + 1)) (p j) hpi1_mem hpj_mem).2
    have hlip2 : dist (g (p (i + 1))) (g (p j)) ≤ 2 * L * |p (i + 1) - p j| := by
      rcases Nat.eq_or_lt_of_le hi1_le_j with heq | hstrict
      · simp [heq]
      · have hsep : C / L ≤ p j - p (i + 1) := knot_sep hCL hstep hstrict hj.le
        have hC_le : C ≤ L * (p j - p (i + 1)) := by
          have := (div_le_iff₀ hL).mp hsep
          linarith
        have habs_mid : |p (i + 1) - p j| = p j - p (i + 1) := by
          rw [abs_sub_comm, abs_of_nonneg (by linarith)]
        rw [habs_mid] at hup2 ⊢
        linarith
    have htri : dist (g s) (g t) ≤
        dist (g s) (g (p (i + 1))) + dist (g (p (i + 1))) (g (p j)) + dist (g (p j)) (g t) := by
      linarith [dist_triangle (g s) (g (p j)) (g t),
        dist_triangle (g s) (g (p (i + 1))) (g (p j))]
    have habs1 : |s - p (i + 1)| = p (i + 1) - s := by
      rw [abs_sub_comm, abs_of_nonneg (by linarith [hsi.2])]
    have habs2 : |p (i + 1) - p j| = p j - p (i + 1) := by
      rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    have habs3 : |p j - t| = t - p j := by
      rw [abs_sub_comm, abs_of_nonneg (by linarith [htj.1])]
    have habs_st : |s - t| = t - s := by
      rw [abs_sub_comm, abs_of_pos (by linarith)]
    rw [habs1] at hlip1 hup1
    rw [habs2] at hlip2 hup2
    rw [habs3] at hlip3 hup3
    rw [habs_st]
    constructor <;> linarith

/-- Every parameter in `[a, b]` lies within `C / L` of a mesh knot in `[a, b]` where `g` and `f`
agree. -/
private lemma exists_nearby_knot {a b L C : ℝ} {X : Type*} {f g : ℝ → X}
    (hL : 0 < L) (hC : 0 < C) {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i + 1) - p i ∧ p (i + 1) - p i ≤ 3 * (C / L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    {t : ℝ} (ht : t ∈ Icc a b) :
    ∃ u : ℝ, u ∈ Icc a b ∧ |t - u| ≤ C / L ∧ g u = f u := by
  have hCL : 0 < C / L := div_pos hC hL
  have hstep : ∀ i : ℕ, i < n → C / L ≤ p (i + 1) - p i := fun i hi => (hwidth i hi).1
  obtain ⟨i, hi, hti⟩ := exists_cell_mem hn hp₀ hpn t ht
  have hw_le : p (i + 1) - p i ≤ 3 * (C / L) / 2 := (hwidth i hi).2
  rcases le_total (t - p i) (C / L) with hleft | hright
  · refine ⟨p i, ?_, ?_, hknots i hi.le⟩
    · rw [← hp₀, ← hpn]
      exact ⟨knot_mono hCL hstep (Nat.zero_le i) hi.le, knot_mono hCL hstep hi.le le_rfl⟩
    · rwa [abs_of_nonneg (by linarith [hti.1])]
  · refine ⟨p (i + 1), ?_, ?_, hknots (i + 1) hi⟩
    · rw [← hp₀, ← hpn]
      exact ⟨knot_mono hCL hstep (Nat.zero_le _) hi, knot_mono hCL hstep hi le_rfl⟩
    · rw [abs_sub_comm, abs_of_nonneg (by linarith [hti.2])]
      linarith

/-- Global `2 * L`-Lipschitz bound, upper quasi-geodesic bound with error `3 * C`, pointwise
error `4 * C`, and Hausdorff distance bound `2 * C` for a cellwise affine interpolant of a
quasi-geodesic on a positive mesh. -/
theorem replacementUpper {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3 * (C/L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
      t ∈ Icc (p i) (p (i+1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|) :
    LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      (∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (g s) (g t) ≤ L * |s-t| + 3*C) ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C := by
  have hL : 0 < L := by linarith [hf.2.1]
  have hstep : ∀ i : ℕ, i < n → C / L ≤ p (i + 1) - p i := fun i hi => (hwidth i hi).1
  have hglobal : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b →
      dist (g s) (g t) ≤ 2 * L * |s - t| ∧ dist (g s) (g t) ≤ L * |s - t| + 3 * C := by
    intro s t hs ht
    rcases lt_trichotomy s t with hlt | rfl | hgt
    · exact ordered_dist_bounds hf hC hn hp₀ hpn hstep hknots hcells hs ht hlt
    · simp only [dist_self, sub_self, abs_zero, mul_zero, zero_add]
      exact ⟨le_rfl, by linarith⟩
    · obtain ⟨hlip, hup⟩ := ordered_dist_bounds hf hC hn hp₀ hpn hstep hknots hcells ht hs hgt
      rw [dist_comm, abs_sub_comm] at hlip hup
      exact ⟨hlip, hup⟩
  have hLip : LipschitzOnWith (Real.toNNReal (2 * L)) g (Icc a b) := by
    rw [lipschitzOnWith_iff_dist_le_mul]
    intro s hs t ht
    rw [Real.coe_toNNReal _ (by linarith), Real.dist_eq]
    exact (hglobal s t hs ht).1
  have hUpper : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (g s) (g t) ≤ L * |s - t| + 3 * C :=
    fun s t hs ht => (hglobal s t hs ht).2
  have hLC : L * (C / L) = C := mul_div_cancel₀ C hL.ne'
  have hPointwise : ∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4 * C := by
    intro t ht
    obtain ⟨u, hu, htu, hgu⟩ := exists_nearby_knot hL hC hn hp₀ hpn hwidth hknots ht
    have hftu : dist (f t) (f u) ≤ 2 * C := by
      have h1 : dist (f t) (f u) ≤ L * |t - u| + C := (hf.2.2.2 t u ht hu).2
      have h2 : L * |t - u| ≤ L * (C / L) := mul_le_mul_of_nonneg_left htu hL.le
      linarith
    have hgtu : dist (g u) (g t) ≤ 2 * C := by
      have h1 : dist (g u) (g t) ≤ 2 * L * |u - t| := (hglobal u t hu ht).1
      rw [abs_sub_comm] at h1
      have h2 : 2 * L * |t - u| ≤ 2 * L * (C / L) := mul_le_mul_of_nonneg_left htu (by linarith)
      linarith
    have htri : dist (f t) (g t) ≤ dist (f t) (f u) + dist (g u) (g t) := by
      rw [hgu]
      exact dist_triangle _ _ _
    linarith
  have hHaus : Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2 * C := by
    refine Metric.hausdorffDist_le_of_mem_dist (by linarith) ?_ ?_
    · rintro _ ⟨t, ht, rfl⟩
      obtain ⟨u, hu, htu, hgu⟩ := exists_nearby_knot hL hC hn hp₀ hpn hwidth hknots ht
      refine ⟨g u, ⟨u, hu, rfl⟩, ?_⟩
      rw [hgu]
      have h1 : dist (f t) (f u) ≤ L * |t - u| + C := (hf.2.2.2 t u ht hu).2
      have h2 : L * |t - u| ≤ L * (C / L) := mul_le_mul_of_nonneg_left htu hL.le
      linarith
    · rintro _ ⟨t, ht, rfl⟩
      obtain ⟨u, hu, htu, hgu⟩ := exists_nearby_knot hL hC hn hp₀ hpn hwidth hknots ht
      refine ⟨f u, ⟨u, hu, rfl⟩, ?_⟩
      rw [← hgu]
      have h1 : dist (g t) (g u) ≤ 2 * L * |t - u| := (hglobal t u ht hu).1
      have h2 : 2 * L * |t - u| ≤ 2 * L * (C / L) := mul_le_mul_of_nonneg_left htu (by linarith)
      linarith
  exact ⟨hLip, hUpper, hPointwise, hHaus⟩

end GrassmannianYangyang.Library.Hyperbolic
