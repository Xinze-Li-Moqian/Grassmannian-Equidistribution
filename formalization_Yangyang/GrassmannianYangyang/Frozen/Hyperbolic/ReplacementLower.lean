module

public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import Mathlib.Topology.MetricSpace.Lipschitz
import GrassmannianYangyang.Library.Hyperbolic.ReplacementLower

/-!
# ReplacementLower

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Isometries.thy, quasi_geodesic_made_lipschitz (2910–3150).
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- The earlier of two separated cells has width exactly C/λ. -/
theorem replacementLower {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3 * (C/L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
      t ∈ Icc (p i) (p (i+1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|)
    (hearly : ∀ i : ℕ, i+2 < n → p (i+1) - p i = C/L)
    (hlip : LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b)) :
    ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → |s-t|/L - 4*C ≤ dist (g s) (g t) :=
  GrassmannianYangyang.Library.Hyperbolic.replacementLower hf hC hn hp₀ hpn hwidth hknots
    hcells hearly hlip

end GrassmannianYangyang.Hyperbolic
