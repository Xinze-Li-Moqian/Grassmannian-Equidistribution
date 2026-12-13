module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Orbit
public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Nondegenerate

/-! # Lemma 5.2, `lem:nondegenerate` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]
  [ConnectedSpace M]

/-- Lemma 5.2 (paper/sections/05-selection.tex, lines 27–31). The class allows inversion.
Periods retain multiplicity, and the return condition covers all marked
periods. The proof does not need an Euler characteristic bound. -/
theorem lemma52 (hs : External.SymplecticReturn B M) (hl : External.GreenLine B M)
    (hf : External.PrimeReturnPerturbation B M) {g : SmoothMetric B M}
    (hg : g ∈ interior (Set.ofPred (fun h : SmoothMetric B M ↦ h.noConjugatePoints))) :
    (∀ {o : M} {δ : FundamentalGroup M o}, δ ≠ 1 →
      ∃ γ : g.flow.PeriodicTrajectory, g.represents δ γ ∧
        ∀ β : g.flow.PeriodicTrajectory, g.represents δ β ∨ g.represents δ⁻¹ β →
          γ.period = β.period ∧ ∃ s : ℝ,
            g.flow s β.point = γ.point ∨ g.flow s β.point = g.reverse γ.point) ∧
    (∀ γ : g.flow.PeriodicTrajectory, g.NondegenerateReturn γ.point γ.period ∧
      ∀ k : ℕ+, g.NondegenerateReturn (γ.iterate k).point (γ.iterate k).period) :=
  ⟨fun hd ↦ SmoothMetric.exists_unique_geodesic hg hd,
   fun γ ↦ ⟨SmoothMetric.nondegenerate_of_interior hs hl hf hg γ,
     fun k ↦ SmoothMetric.nondegenerate_of_interior hs hl hf hg (γ.iterate k)⟩⟩

end GrassmannianEquidistribution
