module

public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import GrassmannianYangyang.Library.Hyperbolic.ExternalMorseTracking

@[expose] public noncomputable section

open Set Filter
open scoped Topology
namespace GrassmannianYangyang

/-- GE-X-morseTracking. The interval map need not be continuous. -/
theorem externalMorseTracking
    {X : Type*} [MetricSpace X] (δ a b L C : ℝ) (hδ : 0 ≤ δ)
    (hyp : ∀ x y z w : X, min (((dist x w + dist y w - dist x y)/2)) (((dist y w + dist z w - dist y z)/2)) - δ ≤ ((dist x w + dist z w - dist x z)/2))
    (hab : a ≤ b) (hL : 1 ≤ L) (hC : 0 ≤ C) (f c : ℝ → X)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b →
      |s-t|/L-C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L*|s-t|+C)
    (h₀ : c 0 = f a) (h₁ : c (dist (f a) (f b)) = f b)
    (hc : ∀ s t : ℝ, s ∈ Icc 0 (dist (f a) (f b)) → t ∈ Icc 0 (dist (f a) (f b)) →
      dist (c s) (c t) = |s-t|) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92*L^2*(C+δ) :=
  GrassmannianYangyang.Hyperbolic.Provider.externalMorseTracking δ a b L C hδ hyp hab hL hC f c hf h₀ h₁ hc

end GrassmannianYangyang
