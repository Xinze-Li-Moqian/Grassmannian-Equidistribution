module

public import Grassmannian.Paper.Conjugate.SupportOnCover
public import Grassmannian.Paper.Selection.Separation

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

/-- Proposition 4.1 on the admissible set of a uniformly dense test family. -/
theorem liouville_mem_orbitHull_of_conjugate (g : SmoothMetric B M)
    {f : ℕ → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯}
    (hd : Dense (range fun j ↦ (⟨f j, (f j).contMDiff.continuous⟩ : C(M, ℝ))))
    (hg : g ∈ admissibleMetrics f) (hc : ¬ g.noConjugatePoints) : g.liouville ∈ g.orbitHull := by
  obtain ⟨σ, hσ, ha, hs⟩ := exists_admissible_mem_orbitHull g f hd hg
  exact liouville_of_conjugate_of_supported g hc ha hs ▸ hσ

end Grassmannian.Surfaces.Alternative
