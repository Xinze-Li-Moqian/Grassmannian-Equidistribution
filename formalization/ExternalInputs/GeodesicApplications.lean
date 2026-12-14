module

public import ExternalInputs.GeodesicReturn
public import ExternalInputs.SymplecticReturn
public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Proof

/-! # Lemma 5.2, `lem:nondegenerate` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]
  [ConnectedSpace M] [Fact (Module.finrank ℝ B = 2)]

/-- Lemma 5.2 for closed connected surfaces, including all iterates. -/
theorem lemma52 {g : SmoothMetric B M}
    (hg : g ∈ interior (Set.ofPred (fun h : SmoothMetric B M ↦ h.noConjugatePoints))) :
    (∀ {o : M} {δ : FundamentalGroup M o}, δ ≠ 1 →
      ∃ γ : g.flow.PeriodicTrajectory, g.represents δ γ ∧
        ∀ β : g.flow.PeriodicTrajectory, g.represents δ β ∨ g.represents δ⁻¹ β →
          γ.period = β.period ∧ ∃ s : ℝ,
            g.flow s β.point = γ.point ∨ g.flow s β.point = g.reverse γ.point) ∧
    (∀ γ : g.flow.PeriodicTrajectory, g.NondegenerateReturn γ.point γ.period ∧
      ∀ k : ℕ+, g.NondegenerateReturn (γ.iterate k).point (γ.iterate k).period) :=
  GrassmannianEquidistribution.lemma52 (symplecticReturn B M) (greenLine B M)
    (primeReturnPerturbation B M) hg

end ExternalInputs
