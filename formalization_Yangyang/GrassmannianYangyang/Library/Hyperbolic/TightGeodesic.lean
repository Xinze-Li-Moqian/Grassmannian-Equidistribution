module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import GrassmannianYangyang.Frozen.Hyperbolic.TightMetric
import GrassmannianYangyang.Frozen.Hyperbolic.TightRetraction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Geodesic parametrizations in the tight span

Given two tight functions `f` and `g` on a nonempty metric space `X`, projecting their
affine interpolation onto the tight span via the nonexpansive retraction yields a
unit-speed geodesic parametrization from `f` to `g` for the supremum distance.

This follows Urs Lang, *Injective hulls of certain discrete metric spaces and groups*,
arXiv:1107.5971v2, Propositions 3.1 and 3.8, supplying the tight-span counterpart of the
`geodesic_space` instance in `Bonk_Schramm_Extension.thy` from Sébastien Gouëzel's AFP
development `Gromov_Hyperbolicity` (containing `Morse_Gromov_Theorem`), used for the
quantitative Morse lemma of Gouëzel–Shchur, arXiv:1810.04579.
-/

public noncomputable section

open Set
open GrassmannianYangyang.Hyperbolic
  (IsTightFunction existsTightRetraction tightMetricBounds)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- The real supremum distance between two real-valued functions on `X`. -/
private def supDist {X : Type*} (u v : X → ℝ) : ℝ :=
  ⨆ x : X, |u x - v x|

/-- Upper bounds on `supDist` between tight functions are equivalent to uniform pointwise bounds. -/
private lemma supDist_le_iff {X : Type*} [MetricSpace X] [Nonempty X]
    {u v : X → ℝ} (hu : IsTightFunction u) (hv : IsTightFunction v)
    {r : ℝ} : supDist u v ≤ r ↔ ∀ x : X, |u x - v x| ≤ r :=
  ((tightMetricBounds.2.2 u v hu hv).2 r).1

/-- Each coordinate difference of two tight functions is bounded by their supremum distance. -/
private lemma abs_sub_le_supDist {X : Type*} [MetricSpace X] [Nonempty X]
    {u v : X → ℝ} (hu : IsTightFunction u) (hv : IsTightFunction v)
    (x : X) : |u x - v x| ≤ supDist u v :=
  (supDist_le_iff hu hv).mp le_rfl x

/-- The supremum distance of a function to itself is zero. -/
private lemma supDist_self {X : Type*} [Nonempty X] (u : X → ℝ) : supDist u u = 0 := by
  simp [supDist]

/-- The supremum distance between tight functions is nonnegative. -/
private lemma supDist_nonneg {X : Type*} [MetricSpace X] [Nonempty X]
    {u v : X → ℝ} (hu : IsTightFunction u) (hv : IsTightFunction v) :
    0 ≤ supDist u v := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  exact (abs_nonneg _).trans (abs_sub_le_supDist hu hv x₀)

/-- The supremum distance is symmetric. -/
private lemma supDist_comm {X : Type*} (u v : X → ℝ) : supDist u v = supDist v u :=
  iSup_congr fun x => abs_sub_comm (u x) (v x)

/-- Tight functions at zero supremum distance are equal. -/
private lemma eq_of_supDist_eq_zero {X : Type*} [MetricSpace X] [Nonempty X]
    {u v : X → ℝ} (hu : IsTightFunction u)
    (hv : IsTightFunction v) (h0 : supDist u v = 0) : u = v := by
  funext x
  have hle : |u x - v x| ≤ 0 := h0 ▸ abs_sub_le_supDist hu hv x
  exact sub_eq_zero.mp (abs_nonpos_iff.mp hle)

/-- The supremum distance satisfies the triangle inequality on tight functions. -/
private lemma supDist_triangle {X : Type*} [MetricSpace X] [Nonempty X]
    {u v w : X → ℝ} (hu : IsTightFunction u) (hv : IsTightFunction v)
    (hw : IsTightFunction w) : supDist u w ≤ supDist u v + supDist v w := by
  rw [supDist_le_iff hu hw]
  intro x
  exact (abs_sub_le (u x) (v x) (w x)).trans
    (add_le_add (abs_sub_le_supDist hu hv x) (abs_sub_le_supDist hv hw x))

/-- A convex combination of two tight functions is admissible. -/
private lemma affine_admissible {X : Type*} [MetricSpace X]
    {f g : X → ℝ} (hf : IsTightFunction f) (hg : IsTightFunction g)
    {L t : ℝ} (hL : 0 < L) (ht : t ∈ Icc 0 L) :
    ∀ x y : X, dist x y ≤
      ((1 - t / L) * f x + (t / L) * g x) + ((1 - t / L) * f y + (t / L) * g y) := by
  intro x y
  have hα0 : 0 ≤ t / L := div_nonneg ht.1 hL.le
  have hα1 : t / L ≤ 1 := (div_le_one hL).mpr ht.2
  have h1 : (1 - t / L) * dist x y ≤ (1 - t / L) * (f x + f y) :=
    mul_le_mul_of_nonneg_left (hf.1 x y) (by linarith)
  have h2 : (t / L) * dist x y ≤ (t / L) * (g x + g y) :=
    mul_le_mul_of_nonneg_left (hg.1 x y) hα0
  linarith

/-- Any two tight functions on a nonempty metric space are joined by a unit-speed geodesic
parametrization in the tight span, totalized to tight values outside the parameter interval. -/
theorem tightGeodesic {X : Type*} [MetricSpace X] [Nonempty X]
    {f g : X → ℝ} (hf : IsTightFunction f) (hg : IsTightFunction g) :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    ∃ c : ℝ → X → ℝ, c 0 = f ∧ c (D f g) = g ∧ (∀ t : ℝ, IsTightFunction (c t)) ∧
      ∀ s t : ℝ, s ∈ Icc 0 (D f g) → t ∈ Icc 0 (D f g) →
        D (c s) (c t) = |s-t| := by
  change ∃ c : ℝ → X → ℝ, c 0 = f ∧ c (supDist f g) = g ∧ (∀ t : ℝ, IsTightFunction (c t)) ∧
    ∀ s t : ℝ, s ∈ Icc 0 (supDist f g) → t ∈ Icc 0 (supDist f g) →
      supDist (c s) (c t) = |s - t|
  set L : ℝ := supDist f g
  have hL0 : 0 ≤ L := supDist_nonneg hf hg
  rcases eq_or_lt_of_le hL0 with hL_zero | hL_pos
  · have hfg : f = g := eq_of_supDist_eq_zero hf hg hL_zero.symm
    refine ⟨fun _ => f, rfl, hfg, fun _ => hf, ?_⟩
    intro s t hs ht
    have hs0 : s = 0 := le_antisymm (hL_zero ▸ hs.2) hs.1
    have ht0 : t = 0 := le_antisymm (hL_zero ▸ ht.2) ht.1
    simp [hs0, ht0, supDist_self]
  · obtain ⟨P, hP_tight, hP_fix, hP_lip⟩ := existsTightRetraction (X := X)
    let aff : ℝ → X → ℝ := fun t x => (1 - t / L) * f x + (t / L) * g x
    let c : ℝ → X → ℝ := fun t => if t ∈ Icc 0 L then P (aff t) else f
    have h0_mem : (0 : ℝ) ∈ Icc 0 L := ⟨le_rfl, hL_pos.le⟩
    have hL_mem : L ∈ Icc 0 L := ⟨hL_pos.le, le_rfl⟩
    have hc0 : c 0 = f := by
      have haff0 : aff 0 = f := by
        funext x
        simp [aff]
      simp only [c, h0_mem, ↓reduceIte, haff0, hP_fix f hf]
    have hcL : c L = g := by
      have haffL : aff L = g := by
        funext x
        simp [aff, div_self hL_pos.ne']
      simp only [c, hL_mem, ↓reduceIte, haffL, hP_fix g hg]
    have hc_tight : ∀ t : ℝ, IsTightFunction (c t) := by
      intro t
      by_cases ht : t ∈ Icc 0 L
      · simp only [c, ht, ↓reduceIte]
        exact hP_tight (aff t) (affine_admissible hf hg hL_pos ht)
      · simp only [c, ht, ↓reduceIte]
        exact hf
    have hc_upper : ∀ s t : ℝ, s ∈ Icc 0 L → t ∈ Icc 0 L → supDist (c s) (c t) ≤ |s - t| := by
      intro s t hs ht
      rw [supDist_le_iff (hc_tight s) (hc_tight t)]
      have hdiff : ∀ x : X, |aff s x - aff t x| ≤ |s - t| := by
        intro x
        have hident : aff s x - aff t x = ((t - s) / L) * (f x - g x) := by
          dsimp [aff]
          ring
        rw [hident, abs_mul, abs_div, abs_of_pos hL_pos, abs_sub_comm t s]
        have hfgx : |f x - g x| ≤ L := abs_sub_le_supDist hf hg x
        have hmul : |s - t| / L * |f x - g x| ≤ |s - t| / L * L :=
          mul_le_mul_of_nonneg_left hfgx (div_nonneg (abs_nonneg _) hL_pos.le)
        rwa [div_mul_cancel₀ _ hL_pos.ne'] at hmul
      have hPlip := hP_lip (aff s) (aff t) |s - t|
        (affine_admissible hf hg hL_pos hs)
        (affine_admissible hf hg hL_pos ht) hdiff
      simpa only [c, hs, ht, ↓reduceIte] using hPlip
    have hc_ordered : ∀ s t : ℝ, s ∈ Icc 0 L → t ∈ Icc 0 L → s ≤ t →
        supDist (c s) (c t) = |s - t| := by
      intro s t hs ht hst
      have hup : supDist (c s) (c t) ≤ t - s := by
        have h := hc_upper s t hs ht
        rwa [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hst)] at h
      have h0s : supDist (c 0) (c s) ≤ s := by
        have h := hc_upper 0 s h0_mem hs
        rwa [zero_sub, abs_neg, abs_of_nonneg hs.1] at h
      have htL : supDist (c t) (c L) ≤ L - t := by
        have h := hc_upper t L ht hL_mem
        rwa [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr ht.2)] at h
      have htri1 : supDist (c 0) (c L) ≤ supDist (c 0) (c t) + supDist (c t) (c L) :=
        supDist_triangle (hc_tight 0) (hc_tight t) (hc_tight L)
      have htri2 : supDist (c 0) (c t) ≤ supDist (c 0) (c s) + supDist (c s) (c t) :=
        supDist_triangle (hc_tight 0) (hc_tight s) (hc_tight t)
      have h0L : supDist (c 0) (c L) = L := by rw [hc0, hcL]
      have hlow : t - s ≤ supDist (c s) (c t) := by linarith
      rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hst)]
      exact le_antisymm hup hlow
    refine ⟨c, hc0, hcL, hc_tight, ?_⟩
    intro s t hs ht
    rcases le_total s t with hst | hts
    · exact hc_ordered s t hs ht hst
    · rw [supDist_comm, abs_sub_comm]
      exact hc_ordered t s ht hs hts

end GrassmannianYangyang.Library.Hyperbolic
