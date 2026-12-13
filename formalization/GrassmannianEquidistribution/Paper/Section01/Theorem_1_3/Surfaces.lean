module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.Proof
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Reference
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Liouville
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Topology
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# `thm:rigidity` from `prop:density` on smooth Riemannian surfaces

One closed test gives the inclusion of Liouville probability, and a countable
family of open tests gives the opposite inclusion. Thus no independent
geodesic-invariance hypothesis is needed for this implication.
-/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

variable (B M) in
theorem uniqueness_metrics_isGδ :
    IsGδ {g : SmoothMetric B M | g.admissible = {g.liouville}} := by
  cases isEmpty_or_nonempty (SmoothMetric B M) with
  | inl h => exact (isOpen_discrete _).isGδ
  | inr h =>
    obtain ⟨r⟩ := h
    have := smoothMetric_completelyMetrizable B M
    have hδ := isGδ_exact_fiber_of_closed_graph (F := r.referenceAdmissible)
      r.reference_closed_graph r.continuous_liouville_reference
    convert hδ using 1
    exact Set.ext fun g ↦ (r.uniqueness_radial_iff g).symm

theorem liouville_mem_of_dense_uniqueness (hd : Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}})
    (g : ↥Nᶜ) : g.val.liouville ∈ g.val.admissible := by
  let r := g.val
  have hc : IsClosed {h : ↥Nᶜ | h.val.liouville.map (h.val.radial r) ∈
      r.referenceAdmissible h.val} :=
    r.reference_closed_graph.preimage (continuous_subtypeVal.prodMk
      (r.continuous_liouville_reference.comp continuous_subtypeVal))
  have hmem : r.liouville.map (r.radial r) ∈ r.referenceAdmissible r :=
    closure_minimal (fun (h : ↥Nᶜ) hh ↦ ((r.uniqueness_radial_iff h.val).mpr hh).ge
      (mem_singleton _)) hc (hd g)
  simpa only [radial_probability_inverse] using r.reference_to_admissible r hmem

/-- The only remaining premise is the density assertion of Proposition 3.5. -/
theorem theorem13_of_density (hd : Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}}) :
    ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} ∧
      ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.val.base g.val.areaProbability →
          ProjectedEquidistributed γ g.val.line g.val.grassmannianProbability := by
  have hδ : IsGδ {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}} :=
    (uniqueness_metrics_isGδ B M).preimage continuous_subtypeVal
  filter_upwards [residual_of_dense_Gδ hδ hd] with g hg
  change g.val.admissible = {g.val.liouville} at hg
  exact ⟨hg, projectedEquidistributed_of_unique_admissible hg g.val.reverse_involutive
    g.val.flow_reverse g.val.base_reverse g.val.line_reverse⟩

end GrassmannianEquidistribution
