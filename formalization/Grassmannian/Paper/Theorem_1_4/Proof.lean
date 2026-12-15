module

public import Grassmannian.Paper.Definitions.Theorem_1_4
public import Grassmannian.Paper.Theorem_1_4.Lemma_6_1.Proof
import Grassmannian.Paper.Theorem_1_4.Genericity
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.Proof
import Grassmannian.Paper.Theorem_1_4.NonnegativeEuler

@[expose] public section
open Grassmannian Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

/-- The individual orbit theorem needs only selection, since persistence
follows from compactness in a fixed class. -/
theorem individual_of_approximation (r : SmoothMetric B M)
    (hsel : ∀ g : interior N,
      ∃ (h : ℕ → interior N) (a : ∀ n, (h n).val.flow.PeriodicTrajectory),
        Tendsto h atTop (𝓝 g) ∧
          Tendsto (fun n ↦ r.referenceOrbit (h n).val (a n)) atTop
            (𝓝 (g.val.liouville.map (g.val.radial r)))) :
    Target14 B M :=
  theorem14_of_selection r (orbitPersistence r) hsel

theorem theorem14 : Target14 B M := by
  by_cases he : Grassmannian.Surfaces.surfaceEuler B M < 0
  · by_cases hn : Nonempty (SmoothMetric B M)
    · obtain ⟨r⟩ := hn
      exact individual_of_approximation r (Grassmannian.Surfaces.nearbyOrbitApproximation he r)
    · exact Filter.Eventually.of_forall fun g ↦ (hn ⟨g.val⟩).elim
  · have hempty := Grassmannian.Surfaces.emptyInteriorOfNonnegativeEuler (not_lt.mp he)
    exact Filter.Eventually.of_forall fun g ↦ (by simpa [hempty] using g.property : False).elim

end Grassmannian
