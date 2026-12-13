module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_4.Distinct
public import GrassmannianEquidistribution.Paper.Definitions.Measures.ReferenceOrbit
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Reference
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Liouville
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

/-! # From orbit continuation and Proposition 5.3 to `thm:individual` -/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric

local notation "IB" => 𝓘(ℝ, B)
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

/-- Radial identification is used only to compare probabilities for
different metrics. The conclusion uses each actual unit bundle. -/
theorem theorem14_of_selection (r : SmoothMetric B M)
    (hmove : ∀ g : interior N, ∀ a : g.val.flow.PeriodicTrajectory,
      ∀ U ∈ 𝓝 (r.referenceOrbit g.val a),
        ∀ᶠ h in 𝓝 g, ∃ b : h.val.flow.PeriodicTrajectory, r.referenceOrbit h.val b ∈ U)
    (hsel : ∀ g : interior N,
      ∃ (h : ℕ → interior N) (a : ∀ n, (h n).val.flow.PeriodicTrajectory),
        Tendsto h atTop (𝓝 g) ∧
          Tendsto (fun n ↦ r.referenceOrbit (h n).val (a n)) atTop
            (𝓝 (g.val.liouville.map (g.val.radial r)))) :
    ∀ᶠ g : interior N in residual (interior N),
      ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
        Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
        Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville) := by
  have he := residual_individual_of_selection
    (G := ↥(interior N)) (K := ProbabilityMeasure r.Sphere)
    (A := fun g ↦ g.val.flow.PeriodicTrajectory)
    (m := fun g ↦ g.val.liouville.map (g.val.radial r))
    (μ := fun g ↦ r.referenceOrbit g.val)
    (r.continuous_liouville_reference.comp continuous_subtypeVal) hmove hsel
  filter_upwards [he] with g hg
  obtain ⟨γ,hγ⟩ := hg
  apply g.val.distinct_subsequence γ
  have ht := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hγ
    (r.radial g.val).continuous
  simpa only [referenceOrbit,radial_probability_inverse] using ht

end GrassmannianEquidistribution
