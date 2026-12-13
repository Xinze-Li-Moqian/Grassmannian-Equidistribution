module

public import ExternalInputs.StrohmaierWitten
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Continuation

/-! # Constancy relative to unique continuation -/

@[expose] public section

open Bundle Set TauCeti
open scoped Manifold ContDiff

open GrassmannianEquidistribution
namespace ExternalInputs

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]
  [MeasurableSpace E] [BorelSpace E]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

variable [ConnectedSpace N] [SecondCountableTopology N] [SigmaCompactSpace N]

theorem constant_of_waveFront (u : ScalarDistribution E N) (V : ∀ z : N, TangentSpace IE z)
    (hV : ∀ q ∈ u.analyticWaveFrontSet, 0 < q.snd (V q.proj))
    {U : Set N} (ho : IsOpen U) (hne : U.Nonempty) (c : ℂ)
    (h : ∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = ScalarDistribution.densityIntegral E (fun _ ↦ c) ρ) :
    u = ScalarDistribution.regular E (fun _ ↦ c) :=
  constant_of_one_sided_waveFront (strohmaierWitten E N) u V hV ho hne c h

end ExternalInputs

