module

public import Grassmannian.Paper.Definitions.Theorem_1_3
import Grassmannian.Paper.Preliminaries.EquidistributionUpgrade
import Grassmannian.Geometry.Riemannian.Topology
import Grassmannian.Paper.Theorem_1_3.Genericity
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Proof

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

/-- Uniqueness upgrades every base-equidistributed sequence at that metric. -/
theorem target13_iff_uniqueness :
    Target13 B M ↔ ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} := by
  constructor
  · intro h
    exact h.mono fun _ hg ↦ hg.1
  · intro h
    filter_upwards [h] with g hg
    refine ⟨hg, fun γ hb ↦ ?_⟩
    exact cumulative_tendsto_of_unique_admissible hg g.val.reverse_involutive g.val.flow_reverse γ
      ((projectedEquidistributed_iff γ g.val.reverse g.val.base g.val.base_reverse _).mp hb)

/-- Density is already enough to give both conclusions of the rigidity theorem. -/
theorem rigidity_iff_density (hN : IsClosed N) :
    Target13 B M ↔ Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}} := by
  rw [target13_iff_uniqueness]
  have := smoothMetric_baire B M
  have := hN.isOpen_compl.baireSpace
  exact ⟨fun h ↦ dense_of_mem_residual h, fun h ↦
    residual_of_dense_Gδ ((uniqueness_metrics_isGδ B M).preimage continuous_subtypeVal) h⟩

theorem theorem13 : Target13 B M :=
  (rigidity_iff_density Grassmannian.Surfaces.closedNoConjugate).mpr Grassmannian.Surfaces.denseRigidity

end Grassmannian
