module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
import Mathlib.Order.Fin.Basic

/-!
# Constant-speed interpolation on a finite mesh

This is the affine segment construction and boundary agreement in
`quasi_geodesic_made_lipschitz` (`Isometries.thy`, lines 2381–2394 and 2643–2696),
from Sébastien Gouëzel's AFP entry `Morse_Gromov_Theorem` (`Gromov_Hyperbolicity`)
and Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (HasSegments)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- Rescale a unit-speed segment to a cell of positive width. -/
private lemma existsAffineCell {X : Type*} [MetricSpace X] (hX : HasSegments X)
    (x y : X) {u v : ℝ} (huv : u < v) :
    ∃ c : ℝ → X, c u = x ∧ c v = y ∧
      ∀ s t : ℝ, s ∈ Icc u v → t ∈ Icc u v →
        dist (c s) (c t) = dist x y / (v - u) * |s - t| := by
  obtain ⟨c, hleft, hright, hdist⟩ := hX x y
  let speed := dist x y / (v - u)
  have hspeed : 0 ≤ speed := div_nonneg dist_nonneg (sub_pos.mpr huv).le
  have hend : speed * (v - u) = dist x y := div_mul_cancel₀ _ (sub_ne_zero.mpr huv.ne')
  have hparam {t : ℝ} (ht : t ∈ Icc u v) : speed * (t - u) ∈ Icc 0 (dist x y) := by
    refine ⟨mul_nonneg hspeed (sub_nonneg.mpr ht.1), ?_⟩
    rw [← hend]
    exact mul_le_mul_of_nonneg_left (sub_le_sub_right ht.2 u) hspeed
  refine ⟨fun t => c (speed * (t - u)), ?_, ?_, ?_⟩
  · simpa only [sub_self, mul_zero] using hleft
  · simpa only [hend] using hright
  · intro s t hs ht
    change dist (c (speed * (s - u))) (c (speed * (t - u))) = speed * |s - t|
    rw [hdist _ _ (hparam hs) (hparam ht), ← mul_sub, sub_sub_sub_cancel_right,
      abs_mul, abs_of_nonneg hspeed]

/-- Interpolate the knot values by constant-speed segments on the closed mesh cells. -/
theorem existsReplacementInterpolation {X : Type*} [MetricSpace X] (hX : HasSegments X)
    (f : ℝ → X) (n : ℕ) (p : ℕ → ℝ) (hn : 0 < n)
    (hp : ∀ i : ℕ, i < n → 0 < p (i + 1) - p i) :
    ∃ g : ℝ → X, (∀ i : ℕ, i ≤ n → g (p i) = f (p i)) ∧
      ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i + 1)) →
        t ∈ Icc (p i) (p (i + 1)) →
        dist (g s) (g t) = dist (f (p i)) (f (p (i + 1))) / (p (i + 1) - p i) * |s - t| := by
  classical
  have hstep (i : Fin n) : p i < p (i + 1) := sub_pos.mp (hp i i.isLt)
  have hmono : StrictMono (fun i : Fin (n + 1) => p i) :=
    Fin.strictMono_iff_lt_succ.mpr hstep
  have knot_lt {i j : ℕ} (hij : i < j) (hj : j ≤ n) : p i < p j :=
    hmono (show (⟨i, by omega⟩ : Fin (n + 1)) < ⟨j, by omega⟩ from hij)
  choose c hc using fun i : Fin n => existsAffineCell hX (f (p i)) (f (p (i + 1))) (hstep i)
  let cell (i : Fin n) := Icc (p i) (p (i + 1))
  have agree_of_lt {i j : Fin n} {t : ℝ} (hij : i < j)
      (hi : t ∈ cell i) (hj : t ∈ cell j) : c i t = c j t := by
    have hindices : (i : ℕ) + 1 ≤ (j : ℕ) := hij
    rcases eq_or_lt_of_le hindices with hnext | hgap
    · have hbound : t ≤ p j := hnext ▸ hi.2
      have ht : t = p j := le_antisymm hbound hj.1
      calc
        c i t = c i (p (i + 1)) := by rw [ht, hnext]
        _ = f (p (i + 1)) := (hc i).2.1
        _ = c j t := by rw [hnext, ht, (hc j).1]
    · exact (not_le_of_gt (knot_lt hgap j.isLt.le) (hj.1.trans hi.2)).elim
  have agree {i j : Fin n} {t : ℝ} (hi : t ∈ cell i) (hj : t ∈ cell j) : c i t = c j t := by
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact agree_of_lt hij hi hj
    · rfl
    · exact (agree_of_lt hji hj hi).symm
  let g (t : ℝ) := if ht : ∃ i, t ∈ cell i then c ht.choose t else f (p 0)
  have eq_cell {i : Fin n} {t : ℝ} (ht : t ∈ cell i) : g t = c i t := by
    have hex : ∃ j, t ∈ cell j := ⟨i, ht⟩
    dsimp only [g]
    rw [dite_eq_left hex]
    exact agree hex.choose_spec ht
  refine ⟨g, ?_, ?_⟩
  · intro i hi
    rcases eq_or_lt_of_le hi with heq | hlt
    · subst i
      let j : Fin n := ⟨n - 1, by omega⟩
      have hj : (j : ℕ) + 1 = n := by
        change n - 1 + 1 = n
        omega
      have hmem : p (j + 1) ∈ cell j := ⟨(hstep j).le, le_rfl⟩
      calc
        g (p n) = g (p (j + 1)) := by rw [hj]
        _ = c j (p (j + 1)) := eq_cell hmem
        _ = f (p n) := by rw [(hc j).2.1, hj]
    · let j : Fin n := ⟨i, hlt⟩
      have hmem : p i ∈ cell j := ⟨le_rfl, (hstep j).le⟩
      exact (eq_cell hmem).trans (hc j).1
  · intro i hi s t hs ht
    let j : Fin n := ⟨i, hi⟩
    rw [eq_cell (i := j) hs, eq_cell (i := j) ht]
    exact (hc j).2.2 s t hs ht

end GrassmannianYangyang.Library.Hyperbolic
