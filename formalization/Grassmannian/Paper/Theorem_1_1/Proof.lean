module

public import Grassmannian.Paper.Definitions.Theorem_1_1
public import Grassmannian.Paper.Definitions.Theorem_1_3
public import Grassmannian.Paper.Definitions.Theorem_1_4
import Grassmannian.Paper.Theorem_1_3.Proof
import Grassmannian.Paper.Theorem_1_4.Proof
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Paper.Preliminaries.GenericBase
import Grassmannian.Paper.Theorem_1_1.ResidualSets
import Grassmannian.Paper.Theorem_1_1.WeightedAverages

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

/-- The same marked sequence, with no change of parametrization. -/
theorem individual_to_cumulative (g : SmoothMetric B M) (γ : ℕ → g.flow.PeriodicTrajectory)
    (h : Tendsto (fun j ↦ symmetrizedOrbit g.reverse (γ j)) atTop (𝓝 g.liouville)) :
    Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit g.reverse (γ j)))
      atTop (𝓝 g.liouville) := by
  refine (lengthEquidistributed_iff _ _).mp ⟨fun j ↦ (γ j).period_pos, fun F ↦ ?_⟩
  exact tendsto_weighted_averages (fun j ↦ (γ j).period_pos)
    (tendsto_sum_period g.exists_flow_ne γ)
    (((ProbabilityMeasure.continuous_integral_continuousMap F).tendsto _).comp h)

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

theorem theorem11 : Target11 B M :=
  assemble Grassmannian.Surfaces.closedNoConjugate Grassmannian.Surfaces.genericBase theorem13 theorem14

end Grassmannian
