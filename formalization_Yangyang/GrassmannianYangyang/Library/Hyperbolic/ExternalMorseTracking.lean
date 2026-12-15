module

public import GrassmannianYangyang.Frozen.Hyperbolic.GeodesicTracking
public import GrassmannianYangyang.Frozen.Hyperbolic.SameDeltaExtension

/-!
# Quantitative Morse tracking

The geodesic argument follows Sébastien Gouëzel's AFP theory
`Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
The ambient extension uses Lang's tight-span construction.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- Transfer quantitative Morse tracking through a same-constant geodesic extension. -/
theorem externalMorseTracking
    {X : Type*} [MetricSpace X] (δ a b L C : ℝ) (hδ : 0 ≤ δ)
    (hyp : ∀ x y z w : X,
      min ((dist x w + dist y w - dist x y) / 2) ((dist y w + dist z w - dist y z) / 2) - δ ≤
        (dist x w + dist z w - dist x z) / 2)
    (hab : a ≤ b) (hL : 1 ≤ L) (hC : 0 ≤ C) (f c : ℝ → X)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b →
      |s-t|/L-C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L*|s-t|+C)
    (h₀ : c 0 = f a) (h₁ : c (dist (f a) (f b)) = f b)
    (hc : ∀ s t : ℝ, s ∈ Icc 0 (dist (f a) (f b)) → t ∈ Icc 0 (dist (f a) (f b)) →
      dist (c s) (c t) = |s-t|) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92*L^2*(C+δ) := by
  have hypX : ProductBound X δ := ⟨hδ, fun x y z w => by
    simpa only [Metric.gromovProduct_eq, dist_comm w x, dist_comm w y, dist_comm w z]
      using hyp x y z w⟩
  let _ : Nonempty X := ⟨f a⟩
  obtain ⟨Y, metricY, extension⟩ := sameDeltaGeodesicExtension X hypX
  let _ : MetricSpace Y := metricY
  obtain ⟨i, hi, hypY, hgeo⟩ := extension
  have hq : QuasiGeodesicOn a b L C (i ∘ f) := by
    refine ⟨hab, hL, hC, ?_⟩
    intro s t hs ht
    simpa only [Function.comp_apply, hi.dist_eq] using hf s t hs ht
  have hlength : dist ((i ∘ f) a) ((i ∘ f) b) = dist (f a) (f b) := hi.dist_eq _ _
  have hsegment : SegmentMap (i ∘ c) ((i ∘ f) a) ((i ∘ f) b) := by
    refine ⟨congrArg i h₀, ?_, ?_⟩
    · rw [hlength]
      exact congrArg i h₁
    · intro s t hs ht
      rw [hlength] at hs ht
      simpa only [Function.comp_apply, hi.dist_eq] using hc s t hs ht
  have htrack := geodesicMorseTracking hypY hgeo hq hsegment
  have hImage (g : ℝ → X) (I : Set ℝ) : i '' (g '' I) = (i ∘ g) '' I :=
    Set.image_image i g I
  rw [hlength, ← hImage f (Icc a b), ← hImage c (Icc 0 (dist (f a) (f b))),
    Metric.hausdorffDist_image hi] at htrack
  exact htrack

end GrassmannianYangyang.Hyperbolic.Provider
