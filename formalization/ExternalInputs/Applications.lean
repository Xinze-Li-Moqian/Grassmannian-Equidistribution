module

public import ExternalInputs.LiStaffa
public import ExternalInputs.Liouville
public import ExternalInputs.MorseIndex
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Proof
public import GrassmannianEquidistribution.Paper.Section01.Corollary_1_2.Proof
public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.Surfaces

/-!
# Applications using the registered literature inputs

The remaining hypotheses of the two reductions are internal obligations.
-/

@[expose] public section

open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M]

open MeasureTheory TopologicalSpace Filter SmoothMetric

variable [Fact (finrank ℝ B = 2)]
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

theorem oriented_admissible (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) : g.liouville ∈ g.admissible :=
  g.liouville_admissible_oriented (liouville B M) o

theorem generic_base :
    ∀ᶠ g in residual (SmoothMetric B M),
      ∃ γ : ℕ → g.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.base g.areaProbability :=
  generic_base_of_liStaffa Fact.out (liStaffa B M)

omit [MeasurableSpace M] [BorelSpace M] in
theorem index_criterion (g : SmoothMetric B M) (z : g.Sphere) :
    g.conjugateDirection z ↔ g.negativeIndex z :=
  g.conjugateDirection_iff_negativeIndex (morseIndex B M) z

omit [MeasurableSpace M] [BorelSpace M] in
theorem closed_no_conjugate : IsClosed N :=
  isClosed_noConjugatePoints (morseIndex B M)

theorem main_reduction
    (hd : Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}})
    (ha : ∀ᶠ g : interior N in residual (interior N),
      ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
        Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
        Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville)) :
    ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.line g.grassmannianProbability ∧
      Dense (⋃ j, g.line '' g.flow.orbit (γ j).point) :=
  surface_main_reduction (liStaffa B M) closed_no_conjugate
    ((theorem13_of_density hd).mono fun _ h ↦ h.1) ha

theorem closing_reduction
    (hd : Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}})
    (ha : ∀ᶠ g : interior N in residual (interior N),
      ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
        Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
        Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville))
    (g : SmoothMetric B M) (z : g.Sphere) :
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u :=
  surface_closing_reduction (liStaffa B M) closed_no_conjugate
    ((theorem13_of_density hd).mono fun _ h ↦ h.1) ha g z

end ExternalInputs

