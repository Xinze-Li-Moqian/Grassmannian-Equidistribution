module
public import Grassmannian.Theorems.Closing
import Grassmannian.Foundations.Geometry.Topology
public import Grassmannian.Selection.OrbitPersistence
import Grassmannian.Selection.ResidualOrbits
import Grassmannian.Uniqueness.Surfaces
import Grassmannian.Measures.ResidualSets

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

/-- Density is already enough to give both conclusions of the rigidity theorem. -/
theorem rigidity_iff_density (hN : IsClosed N) :
    Target13 B M ↔ Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}} := by
  rw [target13_iff_uniqueness]
  have := smoothMetric_baire B M
  have := hN.isOpen_compl.baireSpace
  exact ⟨fun h ↦ dense_of_mem_residual h, fun h ↦
    residual_of_dense_Gδ ((uniqueness_metrics_isGδ B M).preimage continuous_subtypeVal) h⟩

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

/-- Only equidistribution downstairs and the implication of rigidity
are used in the open set with conjugate points. -/
theorem assemble (hN : IsClosed N)
    (hb : ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.base g.areaProbability)
    (hu : Target13 B M) (hi : Target14 B M) : Target11 B M := by
  apply residual_of_compl_and_interior hN
  · filter_upwards [hu, residual_on_open hN.isOpen_compl hb] with g hg h
    obtain ⟨γ,hγ⟩ := h
    exact ⟨γ,hg.2 γ hγ⟩
  · filter_upwards [hi] with g hg
    obtain ⟨γ,_,hγ⟩ := hg
    exact ⟨γ,individual_to_cumulative g.val γ hγ⟩

end Grassmannian
