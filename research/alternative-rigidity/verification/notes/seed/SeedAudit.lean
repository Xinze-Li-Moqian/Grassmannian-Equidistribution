import Seed
import BandDensity

/-! Interface and dependency checks for the two independent ends of the no-width argument. -/

noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M


example (g : SmoothMetric B M) (hg : ¬ g.noConjugatePoints)
    (ha : Grassmannian.Surfaces.Alternative.PeriodicApproximation g)
    (hf : g.admissible ≠ {g.liouville}) : Nonempty (Seed g) :=
  seed_of_failure g hg ha hf

#check seed_of_failure
#print Seed
#print axioms smooth_lift_param
#print axioms dense_recurs
#print axioms slice_recurs
#print axioms constant_if_critical_recurrent
#print axioms seed_at_regular
#print axioms constant_of_no_seed
#print axioms free_patch_of_failure
#print axioms seed_of_failure
#print axioms Band.central_singular
#print axioms Band.no_bounded_density

end Grassmannian.NoWidth
