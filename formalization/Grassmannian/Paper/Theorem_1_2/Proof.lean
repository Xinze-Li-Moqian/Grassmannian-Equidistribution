module

public import Grassmannian.Paper.Definitions.Theorem_1_1
public import Grassmannian.Paper.Definitions.Theorem_1_2
import Grassmannian.Paper.Theorem_1_1.Proof
import Grassmannian.Paper.Preliminaries.AdmissibleLimits
import Grassmannian.Paper.Theorem_1_2.ExactVector

@[expose] public section
open Grassmannian Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
namespace Grassmannian

theorem support_le_periodicClosure {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] [MeasurableSpace Y] [BorelSpace Y]
    {φ : Flow ℝ Y} {R : C(Y,Y)} (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    (γ : ℕ → φ.PeriodicTrajectory) {μ : ProbabilityMeasure Y}
    (h : MapClusterPt μ atTop
      (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit R (γ j)))) :
    (μ : Measure Y).support ⊆ closure {y | ∃ t : ℝ, 0 < t ∧ φ t y = y} := by
  intro z hz
  rw [mem_closure_iff]
  intro U ho hu
  obtain ⟨j,t,hj⟩ := orbit_hits_open_of_cluster_support h ho hu hz
  let y := φ t (γ j).point
  have hp : φ (γ j).period y = y := by
    dsimp [y]
    rw [← φ.map_add, add_comm, φ.map_add, (γ j).apply_period]
  rcases hj with h₁|h₂
  · exact ⟨y, h₁, (γ j).period, (γ j).period_pos, hp⟩
  · refine ⟨R y, h₂, (γ j).period, (γ j).period_pos, ?_⟩
    rw [hr]
    congr 1
    calc
      _ = φ (-(γ j).period) (φ (γ j).period y) := congrArg _ hp.symm
      _ = y := by rw [← φ.map_add, neg_add_cancel, φ.map_zero_apply]

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- The exact-vector closing implication on the actual tangent bundle. -/
theorem close_of_tangent (h : Target11 B M) : Target12 B M := by
  have := smoothMetric_baire B M
  apply closing_of_dense_periodic_metrics
  apply dense_of_mem_residual
  filter_upwards [h] with g hg
  obtain ⟨γ,hγ⟩ := hg
  have := g.liouville_open_pos
  have hs := support_le_periodicClosure g.flow_reverse γ hγ.mapClusterPt
  rw [Measure.support_eq_univ] at hs
  exact fun y ↦ hs (mem_univ y)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- The closing result prescribes the original unit vector, including its base point. -/
theorem corollary12 : Target12 B M := by
  let _ : SecondCountableTopology M := ChartedSpace.secondCountable_of_sigmaCompact B M
  let _ : MeasurableSpace M := borel M
  let _ : BorelSpace M := ⟨rfl⟩
  exact close_of_tangent (theorem11 (B := B) (M := M))

end Grassmannian
