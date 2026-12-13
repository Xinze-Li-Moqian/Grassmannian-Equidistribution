module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Series

/-!
# Applying `thm:singular-support` at the specified direction

No geometric assumption on the curvature or the support of the
probability is used in this application of Corollary 4.2.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)
open Finset Surface
open scoped ComplexConjugate
namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  {μ : ProbabilityMeasure g.Sphere}

theorem admissible_regular (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hb : External.BLPSingularSupport B M) (h : μ ∈ g.admissible) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∃ u : (g.Sphere → ℂ) → ℂ, IsDistribution o u ∧
      (∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
        ∑ k ∈ range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f))) ∧
      (∀ f, SmoothTest o f → (u f + conj (u (fun z ↦ conj (f z)))) / 2 =
        pairing μ f - pairing g.liouville f) ∧
      WeakFirstIntegral o u ∧ HasMode o u 0 (fun _ ↦ 0) ∧ HasMode o u 1 (fun _ ↦ 0) ∧
      ∀ z, g.conjugateDirection z → z ∉ singularSupport o g.liouville u := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  obtain ⟨u,hu,ht,hr,hX,h0,h1⟩ := g.positive_admissible o hp he hs hl h
  refine ⟨u,hu,ht,hr,hX,h0,h1,?_⟩
  have h0' : HasMode o u 0 (functionPairing g.liouville (fun _ ↦ 0)) := by
    intro f hf
    rw [h0 _ hf]
    simp [functionPairing]
  have h1' : HasMode o u 1 (functionPairing g.liouville (fun _ ↦ 0)) := by
    intro f hf
    rw [h1 _ hf]
    simp [functionPairing]
  have hj := (hb g o u _ _ hu hX (smoothTest_const 0) (smoothTest_const 0) h0' h1').2.2
  exact fun z hz hS ↦ hj z hS hz

end SmoothMetric
end GrassmannianEquidistribution
