module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import GrassmannianYangyang.Frozen.Hyperbolic.TightMetric
import Mathlib.Tactic.Linarith

/-!
# Four-point inequality on the tight span

This library module transfers the four-point distance sum inequality from a nonempty
metric space `X` to its tight span of tight functions equipped with the supremum
distance `D u v = ⨆ x : X, |u x - v x|`, preserving the additive constant `K` exactly.

This is the tight-span analogue of `Bonk_Schramm_extension_hyperbolic` in Sébastien
Gouëzel's AFP Gromov Hyperbolicity development (containing `Morse_Gromov_Theorem`,
`Bonk_Schramm_Extension.thy`, line 1238), used for the quantitative Morse lemma of
Gouëzel–Shchur (arXiv:1810.04579), following Urs Lang, *Injective hulls of certain
discrete metric spaces and groups*, arXiv:1107.5971v2, Proposition 1.3 (first assertion,
pp. 4 and 31–32).
-/

public noncomputable section

open GrassmannianYangyang.Hyperbolic (IsTightFunction tightMetricBounds)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- The supremum distance on tight functions inherits the four-point distance sum
inequality from the underlying nonempty metric space with the same additive constant `K`. -/
theorem tightFourPoint {X : Type*} [MetricSpace X] [Nonempty X] {K : ℝ}
    (hX : ∀ x y z w : X, dist x z + dist y w ≤
      max (dist x y + dist z w) (dist x w + dist y z) + K)
    {f g h j : X → ℝ}
    (hf : IsTightFunction f) (hg : IsTightFunction g) (hh : IsTightFunction h)
    (hj : IsTightFunction j) :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    D f h + D g j ≤ max (D f g + D h j) (D f j + D g h) + K := by
  intro D
  let B : ℝ := max (D f g + D h j) (D f j + D g h) + K
  have hcross : ∀ {u v : X → ℝ}, IsTightFunction u → IsTightFunction v →
      ∀ r : ℝ, D u v ≤ r ↔ ∀ x y : X, dist x y - u x - v y ≤ r :=
    fun hu hv r => ((tightMetricBounds (X := X)).2.2 _ _ hu hv).2 r |>.2
  have hfg : ∀ x y : X, dist x y - f x - g y ≤ D f g := (hcross hf hg (D f g)).mp le_rfl
  have hhj : ∀ z w : X, dist z w - h z - j w ≤ D h j := (hcross hh hj (D h j)).mp le_rfl
  have hfj : ∀ x w : X, dist x w - f x - j w ≤ D f j := (hcross hf hj (D f j)).mp le_rfl
  have hgh : ∀ y z : X, dist y z - g y - h z ≤ D g h := (hcross hg hh (D g h)).mp le_rfl
  have hfh : D f h ≤ B - D g j := by
    refine (hcross hf hh (B - D g j)).mpr fun x z => ?_
    have hgj : D g j ≤ B - (dist x z - f x - h z) := by
      refine (hcross hg hj (B - (dist x z - f x - h z))).mpr fun y w => ?_
      have hquad := hX x y z w
      have hbranch1 : dist x y + dist z w - f x - g y - h z - j w ≤ D f g + D h j := by
        linarith [hfg x y, hhj z w]
      have hbranch2 : dist x w + dist y z - f x - g y - h z - j w ≤ D f j + D g h := by
        linarith [hfj x w, hgh y z]
      have hmax : max (dist x y + dist z w) (dist x w + dist y z) -
          f x - g y - h z - j w ≤ max (D f g + D h j) (D f j + D g h) := by
        rcases le_total (dist x y + dist z w) (dist x w + dist y z) with hle | hle
        · rw [max_eq_right hle]
          exact hbranch2.trans (le_max_right _ _)
        · rw [max_eq_left hle]
          exact hbranch1.trans (le_max_left _ _)
      linarith
    linarith
  linarith

end GrassmannianYangyang.Library.Hyperbolic
