module

public import Grassmannian.Paper.Selection.PeriodicApproximation
public import Grassmannian.Paper.Conjugate.SupportOnCover
public import Grassmannian.Paper.Selection.MixtureTests
public import Grassmannian.Paper.Preliminaries.EquidistributionUpgrade

/-!
# From periodic approximation to both assertions of Theorem 1.3

All generic dynamical assertions are explicit parameters in this file.
The witness used to produce a dense set has no role in the universal
quantifier over sequences in the conclusion.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M)

local notation "S" => UnitSphere g
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)
local notation "G" => SmoothMetric B M
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

/-- No equidistribution on the unit bundle is used to obtain density. -/
theorem periodicDensity {γ : ℕ → g.flow.PeriodicTrajectory}
    (he : ProjectedEquidistributed γ g.base g.areaProbability) :
    K ⊆ closure {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p} :=
  PeriodicRigidity.periodic_dense g.reverse_involutive g.flow_reverse g.base_reverse he
    (supportInclusion g)

theorem fixedMetric_of_base (hg : ¬ g.noConjugatePoints)
    {γ : ℕ → g.flow.PeriodicTrajectory} (he : ProjectedEquidistributed γ g.base g.areaProbability)
    (ha : PeriodicApproximation g) :
    g.admissible = {g.liouville} :=
  fixedMetric g hg ((periodicDensity g he).trans
    (closure_minimal (fun p hp ↦ ha p hp) isClosed_closure))

/-- A weak closure condition on first marginals also suffices. -/
theorem fixedMetric_of_regular_closure (hg : ¬ g.noConjugatePoints)
    (ha : ProjectedRegularClosure g) : g.admissible = {g.liouville} := by
  obtain ⟨μ,hμ,hc⟩ := ha.exists_admissible
  exact fixedMetric g hg ((supportInclusion g μ hμ).trans hc)

end Grassmannian.Surfaces.Alternative
