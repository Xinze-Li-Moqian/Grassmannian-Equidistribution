module

public import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.OrbitalIndicator
public import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.UniformMass
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Proof

/-!
# Conjugate directions in length-weighted orbit averages

A flow- and reversal-invariant set records a fraction of the total length.
For the open set of conjugate directions, the support lemma bounds this
fraction away from zero uniformly over all sequences equidistributed on the base.
-/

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

/-- The lower bound depends on the metric alone. The first index at which it
holds may depend on the sequence. -/
theorem conjugate_mass (hg : ¬ g.noConjugatePoints) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.base g.areaProbability → ∀ᶠ n in atTop,
        ε ≤ (cumulative (fun j ↦ (γ j).period_pos)
          (fun j ↦ symmetrizedOrbit g.reverse (γ j)) n : Measure g.Sphere).real K := by
  obtain ⟨z,hz⟩ := not_forall.mp hg
  have h := not_not.mp hz
  exact Grassmannian.cumulative_support_bound
    (fun μ hμ ↦ Grassmannian.Surfaces.supportInclusion g μ hμ h)
    ((Grassmannian.Surfaces.indexCriterion (B := B) (M := M)).2.2.1 g).1
    h g.reverse_involutive g.flow_reverse g.base_reverse

/-- Quantitative Corollary 3.2. The fraction of total length contributed by
closed geodesics with conjugate points is eventually bounded below. -/
theorem conjugate_fraction (hg : ¬ g.noConjugatePoints) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.base g.areaProbability → ∀ᶠ n in atTop,
        ε ≤ (∑ j ∈ Finset.range (n + 1), Set.indicator K (fun _ ↦ (γ j).period) (γ j).point) /
          ∑ j ∈ Finset.range (n + 1), (γ j).period := by
  obtain ⟨ε,hε,h⟩ := conjugate_mass g hg
  obtain ⟨ho,hf⟩ := (Grassmannian.Surfaces.indexCriterion (B := B) (M := M)).2.2.1 g
  refine ⟨ε,hε,fun γ he ↦ ?_⟩
  filter_upwards [h γ he] with n hn
  exact hn.trans_eq (cumulative_fraction ho.measurableSet hf (conjugate_reverse g) γ n)

end Grassmannian.Surfaces
