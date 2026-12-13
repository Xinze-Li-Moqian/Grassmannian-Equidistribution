module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Subtraction
public import GrassmannianEquidistribution.Paper.External.StrohmaierWitten

/-! # Proposition 3.4. Global constancy from a constant patch -/

@[expose] public noncomputable section

open Bundle Set TauCeti
open scoped Manifold ContDiff

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]
  [MeasurableSpace E] [BorelSpace E]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

variable [ConnectedSpace N] [SecondCountableTopology N] [SigmaCompactSpace N]

theorem constant_of_one_sided_waveFront (hsw : External.StrohmaierWitten E N)
    (u : ScalarDistribution E N) (V : ∀ z : N, TangentSpace IE z)
    (hV : ∀ q ∈ u.analyticWaveFrontSet, 0 < q.snd (V q.proj))
    {U : Set N} (ho : IsOpen U) (hne : U.Nonempty) (c : ℂ)
    (h : ∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = ScalarDistribution.densityIntegral E (fun _ ↦ c) ρ) :
    u = ScalarDistribution.regular E (fun _ ↦ c) := by
  apply sub_eq_zero.mp
  refine hsw _ ?_ U ho hne ?_
  · intro q hq hn
    have hp := hV q (u.analyticWaveFrontSet_sub_constant c hq)
    have hneg := hV _ (u.analyticWaveFrontSet_sub_constant c hn)
    exact hp.not_ge (neg_pos.mp (show 0 < -q.snd (V q.proj) from hneg)).le
  · intro ρ hρ
    change u ρ - ScalarDistribution.regular E (fun _ ↦ c) ρ = 0
    rw [h ρ hρ, ScalarDistribution.regular_apply]
    exact sub_self _

end GrassmannianEquidistribution

