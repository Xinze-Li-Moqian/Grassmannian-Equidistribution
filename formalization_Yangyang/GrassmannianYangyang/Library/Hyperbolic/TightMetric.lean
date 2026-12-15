module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import Mathlib.Tactic.Linarith

/-!
# Sup distance and coordinate bounds for tight functions

This library module establishes the basic metric identities for tight functions on a
nonempty metric space: distance functions are tight, evaluating the sup distance against
an embedded distance function recovers the tight function, the pointwise absolute
differences of two tight functions are bounded above, and upper bounds on the sup
distance are equivalent both to uniform pointwise bounds and to the cross-coordinate
inequality `dist x y - f x - g y ≤ r`.

These identities supply the tight-span analogue of the isometric embedding
`to_Bonk_Schramm_extension_isometry` in Sébastien Gouëzel's AFP Gromov Hyperbolicity
development (containing `Morse_Gromov_Theorem`, `Bonk_Schramm_Extension.thy`), used for
the quantitative Morse lemma of Gouëzel–Shchur (arXiv:1810.04579), following
Urs Lang, *Injective hulls of certain discrete metric spaces and groups*,
arXiv:1107.5971v2, §3 (3.1)–(3.2) and proof of Proposition 1.3.
-/

public noncomputable section

open GrassmannianYangyang.Hyperbolic (IsTightFunction)

namespace GrassmannianYangyang.Library.Hyperbolic

private lemma isTightFunction_nonneg {X : Type*} [MetricSpace X] {f : X → ℝ}
    (hf : IsTightFunction f) (x : X) : 0 ≤ f x := by
  have h := hf.1 x x
  rw [dist_self] at h
  linarith

private lemma isTightFunction_dist {X : Type*} [MetricSpace X] [Nonempty X] (x : X) :
    IsTightFunction (dist x) := by
  refine ⟨fun y z => ?_, fun z => ?_⟩
  · rw [dist_comm x y]
    exact dist_triangle y x z
  · have hupper : ∀ y : X, dist z y - dist x y ≤ dist x z := fun y => by
      linarith [dist_triangle z x y, dist_comm z x]
    have hbdd : BddAbove (Set.range (fun y : X => dist z y - dist x y)) :=
      ⟨dist x z, by rintro _ ⟨y, rfl⟩; exact hupper y⟩
    refine le_antisymm (ciSup_le hupper) ?_
    calc
      dist x z = dist z x - dist x x := by rw [dist_comm, dist_self, sub_zero]
      _ ≤ ⨆ y : X, dist z y - dist x y := le_ciSup hbdd x

private lemma isTightFunction_le_dist_add {X : Type*} [MetricSpace X] [Nonempty X]
    {f : X → ℝ} (hf : IsTightFunction f) (x z : X) : f x ≤ dist x z + f z := by
  rw [← hf.2 x]
  exact ciSup_le fun y => by linarith [dist_triangle x z y, hf.1 z y]

private lemma isTightFunction_bddAbove_abs_sub {X : Type*} [MetricSpace X] [Nonempty X]
    {f g : X → ℝ} (hf : IsTightFunction f) (hg : IsTightFunction g) :
    BddAbove (Set.range (fun x : X => |f x - g x|)) := by
  obtain ⟨o⟩ := ‹Nonempty X›
  refine ⟨f o + g o, ?_⟩
  rintro _ ⟨x, rfl⟩
  rw [abs_sub_le_iff]
  exact ⟨by linarith [isTightFunction_le_dist_add hf x o, hg.1 o x, dist_comm x o],
    by linarith [isTightFunction_le_dist_add hg x o, hf.1 o x, dist_comm x o]⟩

private lemma iSup_abs_sub_dist_eq {X : Type*} [MetricSpace X] [Nonempty X]
    {f : X → ℝ} (hf : IsTightFunction f) (x : X) :
    (⨆ y : X, |f y - dist x y|) = f x := by
  have hupper : ∀ y : X, |f y - dist x y| ≤ f x := fun y =>
    abs_sub_le_iff.mpr
      ⟨by linarith [isTightFunction_le_dist_add hf y x, dist_comm y x],
        by linarith [hf.1 x y]⟩
  have hbdd : BddAbove (Set.range (fun y : X => |f y - dist x y|)) :=
    ⟨f x, by rintro _ ⟨y, rfl⟩; exact hupper y⟩
  refine le_antisymm (ciSup_le hupper) ?_
  calc
    f x = |f x - dist x x| := by
      rw [dist_self, sub_zero, abs_of_nonneg (isTightFunction_nonneg hf x)]
    _ ≤ ⨆ y : X, |f y - dist x y| := le_ciSup hbdd x

private lemma forall_abs_sub_le_iff_cross {X : Type*} [MetricSpace X] [Nonempty X]
    {f g : X → ℝ} (hf : IsTightFunction f) (hg : IsTightFunction g) (r : ℝ) :
    (∀ x : X, |f x - g x| ≤ r) ↔ ∀ x y : X, dist x y - f x - g y ≤ r := by
  constructor
  · intro h x y
    have hy := (abs_sub_le_iff.mp (h y)).1
    linarith [hf.1 x y]
  · intro h x
    rw [abs_sub_le_iff]
    constructor
    · have hfx : f x ≤ g x + r := by
        rw [← hf.2 x]
        exact ciSup_le fun y => by linarith [h y x, dist_comm x y]
      linarith
    · have hgx : g x ≤ f x + r := by
        rw [← hg.2 x]
        exact ciSup_le fun y => by linarith [h x y]
      linarith

/-- Sup-distance identities and coordinate bounds for tight functions on a nonempty
metric space: distance functions are tight, the sup distance from a tight function
to `dist x` equals `f x`, the coordinatewise differences of two tight functions are
uniformly bounded above, and upper bounds on the sup distance are equivalent both
to pointwise absolute bounds and to the two-coordinate inequality
`dist x y - f x - g y ≤ r`. -/
theorem tightMetricBounds {X : Type*} [MetricSpace X] [Nonempty X] :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    (∀ x : X, IsTightFunction (dist x)) ∧
    (∀ f : X → ℝ, IsTightFunction f → ∀ x : X, D f (dist x) = f x) ∧
    (∀ f g : X → ℝ, IsTightFunction f → IsTightFunction g →
      BddAbove (Set.range (fun x : X => |f x - g x|)) ∧
      ∀ r : ℝ, (D f g ≤ r ↔ ∀ x : X, |f x - g x| ≤ r) ∧
        (D f g ≤ r ↔ ∀ x y : X, dist x y - f x - g y ≤ r)) := by
  refine ⟨isTightFunction_dist, fun f hf x => iSup_abs_sub_dist_eq hf x, fun f g hf hg => ?_⟩
  have hbdd := isTightFunction_bddAbove_abs_sub hf hg
  refine ⟨hbdd, fun r => ?_⟩
  have hsup : (⨆ x : X, |f x - g x|) ≤ r ↔ ∀ x : X, |f x - g x| ≤ r :=
    ⟨fun h x => (le_ciSup hbdd x).trans h, ciSup_le⟩
  exact ⟨hsup, hsup.trans (forall_abs_sub_le_iff_cross hf hg r)⟩

end GrassmannianYangyang.Library.Hyperbolic
