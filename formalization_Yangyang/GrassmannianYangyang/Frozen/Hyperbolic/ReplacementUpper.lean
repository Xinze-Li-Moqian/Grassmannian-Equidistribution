module

public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Lipschitz
import GrassmannianYangyang.Library.Hyperbolic.ReplacementUpper

/-!
# ReplacementUpper

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence: Isometries.thy, quasi_geodesic_made_lipschitz (2680–2909).
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- Bounds concern the full positive mesh. -/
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
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C :=
  GrassmannianYangyang.Library.Hyperbolic.replacementUpper hf hC hn hp₀ hpn hwidth hknots hcells

end GrassmannianYangyang.Hyperbolic
