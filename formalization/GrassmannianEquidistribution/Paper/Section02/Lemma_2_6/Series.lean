module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Proof

/-!
# The strictly positive modes of an admissible probability

Here u = F − 1. Both the real part and the factor two are kept for
`lem:herglotz`, `lem:support` and `prop:analytic`.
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

theorem positive_admissible (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (h : μ ∈ g.admissible) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∃ u : (g.Sphere → ℂ) → ℂ, IsDistribution o u ∧
      (∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
        ∑ k ∈ range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f))) ∧
      (∀ f, SmoothTest o f → (u f + conj (u (fun z ↦ conj (f z)))) / 2 =
        pairing μ f - pairing g.liouville f) ∧
      WeakFirstIntegral o u ∧ HasMode o u 0 (fun _ ↦ 0) ∧ HasMode o u 1 (fun _ ↦ 0) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  obtain ⟨F,hF,ht,hr,hX,h0,h1⟩ := g.positive_modes o hp he hs hl (pairing μ)
    (pairing_distribution _) (pairing_real _) (g.firstIntegral_admissible o h)
    (g.zero_admissible o h) (g.odd_admissible o hp h odd_one)
  have hm := g.liouville_admissible_oriented hl o
  have hm0 := g.zero_admissible o hm
  have hm1 := g.odd_admissible o hp hm odd_one
  have hmX := g.firstIntegral_admissible o hm
  refine ⟨fun f ↦ F f - pairing g.liouville f, hF.sub (pairing_distribution _),
    ?_, ?_, ?_, ?_, ?_⟩
  · intro f hf
    simpa only [← Finset.mul_sum, add_sub_cancel_left] using
      (ht f hf).sub_const (pairing g.liouville f)
  · intro f hf
    dsimp only
    rw [pairing_real (o := o) g.liouville _ hf, map_sub, starRingEnd_self_apply]
    linear_combination hr f hf
  · intro f hf
    exact sub_eq_zero.mpr ((hX _ hf).trans (hmX _ hf).symm)
  · intro f hf
    exact sub_eq_zero.mpr ((h0 _ hf).trans (hm0 _ hf).symm)
  · intro f hf
    exact sub_eq_zero.mpr ((h1 _ hf).trans (hm1 _ hf).symm)

end SmoothMetric
end GrassmannianEquidistribution
