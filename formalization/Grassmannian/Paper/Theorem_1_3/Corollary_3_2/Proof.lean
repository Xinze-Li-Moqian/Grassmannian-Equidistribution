module

public import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.OrbitalIndicator

import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Proof
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Paper.Preliminaries.AdmissibleLimits

@[expose] public noncomputable section
open MeasureTheory Filter Set Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open Grassmannian (cumulative)
namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "K" => Set.ofPred (fun z : S ↦ HasConjugatePoints g (fun t ↦ g.base (g.flow t z)))

/-- Corollary 3.2. Some marked orbit has conjugate points. -/
theorem conjugateMember (γ : ℕ → MarkedOrbit g)
    (hg : ¬ NoConjugatePoints g)
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    ∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point)) := by
  obtain ⟨z,hz⟩ := not_forall.mp hg
  obtain ⟨μ,hμ,hcl⟩ := exists_admissible_cluster g.reverse_involutive
    g.flow_reverse g.base_reverse he
  have hc : z ∈ K := not_not.mp hz
  obtain ⟨ho,hf⟩ := (indexCriterion (B := B) (M := M)).2.2.1 g
  obtain ⟨j,t,hj⟩ := orbit_hits_open_of_cluster_support hcl ho hc (supportInclusion g μ hμ hc)
  refine ⟨j, (hf _ t).mp ?_⟩
  exact hj.elim id (conjugate_reverse g _).mp

end Grassmannian.Surfaces
