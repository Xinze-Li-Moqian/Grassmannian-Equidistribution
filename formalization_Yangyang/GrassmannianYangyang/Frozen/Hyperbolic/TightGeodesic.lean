module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import GrassmannianYangyang.Library.Hyperbolic.TightGeodesic

/-!
# TightGeodesic

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Lang Prop.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- D is the real sup distance between tight functions. -/
theorem tightGeodesic {X : Type*} [MetricSpace X] [Nonempty X]
    {f g : X → ℝ} (hf : IsTightFunction f) (hg : IsTightFunction g) :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    ∃ c : ℝ → X → ℝ, c 0 = f ∧ c (D f g) = g ∧ (∀ t : ℝ, IsTightFunction (c t)) ∧
      ∀ s t : ℝ, s ∈ Icc 0 (D f g) → t ∈ Icc 0 (D f g) →
        D (c s) (c t) = |s-t| :=
  GrassmannianYangyang.Library.Hyperbolic.tightGeodesic hf hg

end GrassmannianYangyang.Hyperbolic
