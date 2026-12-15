module

public import Mathlib.Basic.Real.Basic
import GrassmannianYangyang.Library.Hyperbolic.ReplacementMesh

/-!
# Mesh for the Lipschitz replacement of a quasi-geodesic

This is the mesh in Sébastien Gouëzel's AFP `Morse_Gromov_Theorem` development,
Isometries.thy, used for Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

namespace GrassmannianYangyang.Hyperbolic

/-- A mesh with fixed early widths and two bounded tail widths. -/
theorem existsReplacementMesh (a b h : ℝ) (hh : 0 < h) (hab : a + 2*h < b) :
    ∃ n : ℕ, ∃ p : ℕ → ℝ, 0 < n ∧ p 0 = a ∧ p n = b ∧
      (∀ i : ℕ, i < n → h ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3*h/2) ∧
      ∀ i : ℕ, i+2 < n → p (i+1) - p i = h :=
  GrassmannianYangyang.Library.Hyperbolic.existsReplacementMesh a b h hh hab

end GrassmannianYangyang.Hyperbolic
