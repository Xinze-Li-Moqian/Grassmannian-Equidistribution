module

public import Grassmannian.Paper.Conjugate.SupportOnCover

/-! Proposition 4.1. Identification of an admissible measure whose support is
approximated by primitive nondegenerate periodic directions. -/

@[expose] public noncomputable section

open MeasureTheory Module Set
open scoped ContDiff Manifold Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- Nondegenerate periodic vectors tested at their least positive return time. -/
def primitiveNondegenerateVectors (g : SmoothMetric B M) : Set g.Sphere :=
  {z | ∃ γ : g.flow.PeriodicTrajectory, γ.point = z ∧ γ.period = γ.primitive.period ∧
    g.NondegenerateReturn γ.point γ.period}

theorem liouville_of_conjugate_of_supported (g : SmoothMetric B M)
    (hg : ¬ g.noConjugatePoints) {σ : ProbabilityMeasure g.Sphere} (hσ : σ ∈ g.admissible)
    (hs : σ.toMeasure.support ⊆ closure (primitiveNondegenerateVectors g)) :
    σ = g.liouville := by
  have hsub : primitiveNondegenerateVectors g ⊆ NondegenerateVectors g := by
    rintro _ ⟨γ, rfl, -, hγ⟩
    exact ⟨γ.period, γ.period_pos, γ.apply_period, hγ⟩
  have huniq := fixedMetric g hg ((supportInclusion g σ hσ).trans (hs.trans (closure_mono hsub)))
  exact Set.mem_singleton_iff.mp (huniq ▸ hσ)

end Grassmannian.Surfaces.Alternative
