module

public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Seed
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Proof
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Obstruction
import Grassmannian.Geometry.Riemannian.Topology
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Mathlib.Topology.Baire.Lemmas

/-!
# Theorem 1.3 by simultaneous observations

A regular recurrent point on a periodic-free patch would yield a band
of tori of common frequency. Varying the metric would make the base
averages of every smooth function affine across this band, which is
impossible on its central conjugate torus.

The shorter proof from a sequence on the base is in the sibling module
SequenceProof. The two arguments share the fixed-metric analysis and
the generic approximation of periodic vectors.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian

open NoWidth Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- The two generic properties used here concern the flow at the chosen
metric. Neither asserts that an equidistributed sequence exists. -/
theorem NoWidth.rigidity (g : SmoothMetric B M) (hg : ¬ g.noConjugatePoints)
    (ha : PeriodicApproximation g) (hs : PairStable g) : g.admissible = {g.liouville} := by
  by_contra hf
  obtain ⟨s⟩ := seed_of_failure g hg ha hf
  obtain ⟨b⟩ := band_of_seed s
  exact b.impossible hs

/-- Both assertions on the same residual set, with exactly the original target. -/
theorem theorem13_alternative : Target13 B M := by
  refine target_of_generic_input (fun g ↦ PeriodicApproximation g ∧ PairStable g)
    (genericPeriodicApproximation.and genericPairStable) ?_
  exact fun g hg h ↦ NoWidth.rigidity g hg h.1 h.2

/-- In the original smooth topology the conclusion holds on a dense
Gδ in the open subspace, with both clauses for each of its metrics. -/
theorem NoWidth.denseGδ :
    let C := {g : SmoothMetric B M | ¬ g.noConjugatePoints}
    ∃ W : Set C, IsGδ W ∧ Dense W ∧ ∀ g ∈ W, g.val.admissible = {g.val.liouville} ∧
      ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.val.base g.val.areaProbability →
        Tendsto (cumulative (fun j ↦ (γ j).period_pos)
          (fun j ↦ symmetrizedOrbit g.val.reverse (γ j))) atTop (𝓝 g.val.liouville) := by
  intro C
  let _ := smoothMetric_baire B M
  have ho : IsOpen C := (closedNoConjugate (B := B) (M := M)).isOpen_compl
  let _ := ho.baireSpace
  exact eventually_residual.mp (theorem13_alternative (B := B) (M := M))

end Grassmannian
