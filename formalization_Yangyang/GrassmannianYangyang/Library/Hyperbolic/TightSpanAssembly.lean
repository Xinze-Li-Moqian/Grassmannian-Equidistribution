module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightMetric
public import GrassmannianYangyang.Frozen.Hyperbolic.FourPoint
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import Mathlib.Topology.MetricSpace.Isometry

/-!
# Assembling the tight-span extension

Following Lang, Proposition 1.3, use the supremum metric on tight functions.
The segment construction and four-point transfer are explicit inputs.
-/

@[expose] public noncomputable section

open Set

universe u

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- The supremum metric on the tight functions of a nonempty metric space. -/
@[instance_reducible] def tightSpanMetricSpace (X : Type u) [MetricSpace X] [Nonempty X] :
    MetricSpace {f : X → ℝ // IsTightFunction f} where
  dist f g := ⨆ x : X, |f.val x - g.val x|
  dist_self f := by simp
  dist_comm f g := by
    exact iSup_congr fun x => abs_sub_comm (f.val x) (g.val x)
  dist_triangle f g h := by
    have bounds := (tightMetricBounds (X := X)).2.2
    apply ((bounds _ _ f.property h.property).2 _).1.mpr
    intro x
    exact (abs_sub_le _ (g.val x) _).trans (add_le_add
      (le_ciSup (bounds _ _ f.property g.property).1 x)
      (le_ciSup (bounds _ _ g.property h.property).1 x))
  eq_of_dist_eq_zero {f g} he := by
    apply Subtype.ext
    funext x
    have hb := (tightMetricBounds.2.2 _ _ f.property g.property).1
    exact sub_eq_zero.mp (abs_nonpos_iff.mp ((le_ciSup hb x).trans he.le))

/-- Distances in the tight span are literally the suprema of absolute differences. -/
theorem tightSpanMetricSpace_dist {X : Type u} [MetricSpace X] [Nonempty X]
    (f g : {f : X → ℝ // IsTightFunction f}) :
    letI := tightSpanMetricSpace X
    dist f g = ⨆ x : X, |f.val x - g.val x| := rfl

/-- Assemble a geodesic extension with the original product parameter from
segments and the four-point inequality for the raw supremum distance. -/
theorem sameDeltaExtensionOfTightSpan (X : Type u) [MetricSpace X] [Nonempty X]
    {δ : ℝ} (hδ : 0 ≤ δ)
    (hseg : ∀ {f g : X → ℝ}, IsTightFunction f → IsTightFunction g →
      let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
      ∃ c : ℝ → X → ℝ, c 0 = f ∧ c (D f g) = g ∧ (∀ t : ℝ, IsTightFunction (c t)) ∧
        ∀ s t : ℝ, s ∈ Icc 0 (D f g) → t ∈ Icc 0 (D f g) →
          D (c s) (c t) = |s - t|)
    (hfour : ∀ {f g h j : X → ℝ}, IsTightFunction f → IsTightFunction g →
      IsTightFunction h → IsTightFunction j →
      let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
      D f h + D g j ≤ max (D f g + D h j) (D f j + D g h) + 2 * δ) :
    ∃ Y : Type u, ∃ m : MetricSpace Y,
      letI : MetricSpace Y := m
      ∃ i : X → Y, Isometry i ∧ ProductBound Y δ ∧ HasSegments Y := by
  let Y := {f : X → ℝ // IsTightFunction f}
  let _ : MetricSpace Y := tightSpanMetricSpace X
  let i : X → Y := fun x => ⟨dist x, tightMetricBounds.1 x⟩
  refine ⟨Y, tightSpanMetricSpace X, i, Isometry.of_dist_eq ?_,
    (productBound_iff_fourPoint δ hδ).mpr ?_, ?_⟩
  · intro x y
    exact tightMetricBounds.2.1 _ (i x).property y
  · intro f g h j
    exact hfour f.property g.property h.property j.property
  · intro f g
    obtain ⟨c, hc₀, hc₁, ht, hd⟩ := hseg f.property g.property
    exact ⟨fun t => ⟨c t, ht t⟩, Subtype.ext hc₀, Subtype.ext hc₁, hd⟩

end GrassmannianYangyang.Hyperbolic.Provider
