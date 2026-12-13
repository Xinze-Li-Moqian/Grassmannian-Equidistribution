module

public import ExternalInputs.WhitneyApplications
public import ExternalInputs.AnalyticApplications
public import ExternalInputs.MarkedApplications
public import ExternalInputs.Applications
public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.Rigidity

/-!
# Proposition 3.5 and Theorem 1.3 relative to the registered literature

Only the final two reductions require the individual orbit assertion on
the interior of the locus without conjugate points.
-/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution
namespace ExternalInputs

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric OrientationLift
local notation "IB" => 𝓘(ℝ, B)
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

local notation "ℰ" => WithLp 2 (B × ℝ)

theorem proposition35 :
    Dense {g : ↥Nᶜ | g.val.admissible = {g.val.liouville}} := by
  let _ : MeasurableSpace B := borel _
  have : BorelSpace B := ⟨rfl⟩
  exact GrassmannianEquidistribution.proposition35
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ liStaffa B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSmoothProjection B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpExpansion B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSzego B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ liouville B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSingularSupport B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ morseIndex B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ symplecticReturn B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ contreras B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ contrerasOliveira B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSmoothProjection B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpExpansion B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSzego B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ liouville B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSingularSupport B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ morseIndex B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ symplecticReturn B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ contrerasOliveira B Y)
    (whitneyEmbedding B M) (fun Y [_] [_] [_] [_] [_] [_] ↦ whitneyApproximation B Y)
    (fun Z [_] [_] [_] [_] ↦ strohmaierWitten ℰ Z) abbondandoloMajer

theorem theorem13 :
    ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} ∧
      ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.val.base g.val.areaProbability →
          ProjectedEquidistributed γ g.val.line g.val.grassmannianProbability := by
  let _ : MeasurableSpace B := borel _
  have : BorelSpace B := ⟨rfl⟩
  exact GrassmannianEquidistribution.theorem13
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ liStaffa B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSmoothProjection B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpExpansion B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSzego B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ liouville B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSingularSupport B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ morseIndex B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ symplecticReturn B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ contreras B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ contrerasOliveira B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSmoothProjection B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpExpansion B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSzego B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ liouville B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] [_] [_] ↦ blpSingularSupport B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ morseIndex B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ symplecticReturn B Y)
    (fun Y [_] [_] [_] [_] [_] [_] [_] ↦ contrerasOliveira B Y)
    (whitneyEmbedding B M) (fun Y [_] [_] [_] [_] [_] [_] ↦ whitneyApproximation B Y)
    (fun Z [_] [_] [_] [_] ↦ strohmaierWitten ℰ Z) abbondandoloMajer

theorem main_of_individual
    (ha : ∀ᶠ g : interior N in residual (interior N),
      ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
        Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
        Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville)) :
    ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.line g.grassmannianProbability ∧
      Dense (⋃ j, g.line '' g.flow.orbit (γ j).point) :=
  main_reduction ExternalInputs.proposition35 ha

theorem closing_of_individual
    (ha : ∀ᶠ g : interior N in residual (interior N),
      ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
        Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
        Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville))
    (g : SmoothMetric B M) (z : g.Sphere) :
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u :=
  closing_reduction ExternalInputs.proposition35 ha g z

end ExternalInputs
