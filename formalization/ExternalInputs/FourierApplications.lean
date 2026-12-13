module

public import ExternalInputs.Liouville
public import ExternalInputs.BLP
public import ExternalInputs.MorseIndex
public import GrassmannianEquidistribution.Paper.Section03.Corollary_3_2.Oriented

/-!
# Applications in `lem:positive-modes` and `lem:support`
-/

@[expose] public section

open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] [Fact (finrank ℝ B = 2)]

open Finset Filter MeasureTheory SmoothMetric Surface
open scoped ComplexConjugate
local notation "IB" => 𝓘(ℝ, B)

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

theorem positive_modes :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ u : (g.Sphere → ℂ) → ℂ, IsDistribution o u → IsRealDistribution o u →
      WeakFirstIntegral o u → HasMode o u 0 (pairing g.liouville) →
      HasMode o u 1 (fun _ ↦ 0) →
      ∃ F : (g.Sphere → ℂ) → ℂ, IsDistribution o F ∧
        (∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦ pairing g.liouville f +
          2 * ∑ k ∈ range n, u (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (F f))) ∧
        (∀ f, SmoothTest o f → (F f + conj (F (fun z ↦ conj (f z)))) / 2 = u f) ∧
        WeakFirstIntegral o F ∧ HasMode o F 0 (pairing g.liouville) ∧
        HasMode o F 1 (fun _ ↦ 0) :=
  g.positive_modes o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M) (liouville B M)

theorem admissible_regular {μ : ProbabilityMeasure g.Sphere} (h : μ ∈ g.admissible) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∃ u : (g.Sphere → ℂ) → ℂ, IsDistribution o u ∧
      (∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
        ∑ k ∈ range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f))) ∧
      (∀ f, SmoothTest o f → (u f + conj (u (fun z ↦ conj (f z)))) / 2 =
        pairing μ f - pairing g.liouville f) ∧
      WeakFirstIntegral o u ∧ HasMode o u 0 (fun _ ↦ 0) ∧ HasMode o u 1 (fun _ ↦ 0) ∧
      ∀ z, g.conjugateDirection z → z ∉ singularSupport o g.liouville u :=
  g.admissible_regular o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M)
    (liouville B M) (blpSingularSupport B M) h

include o in
theorem support_oriented {μ : ProbabilityMeasure g.Sphere} (h : μ ∈ g.admissible)
    (z : g.Sphere) (hz : g.conjugateDirection z) :
    z ∈ (μ : Measure g.Sphere).support :=
  g.lemma31_oriented o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M)
    (liouville B M) (blpSingularSupport B M) (morseIndex B M) h z hz

include o in
theorem negative_oriented (hg : ¬g.noConjugatePoints)
    {γ : ℕ → g.flow.PeriodicTrajectory}
    (hγ : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ j, g.conjugateDirection (γ j).point :=
  g.corollary32_oriented o (blpSmoothProjection B M) (blpExpansion B M) (blpSzego B M)
    (liouville B M) (blpSingularSupport B M) (morseIndex B M) hg hγ

end ExternalInputs
