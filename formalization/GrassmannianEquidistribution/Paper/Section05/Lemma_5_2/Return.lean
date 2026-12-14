module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Iteration

/-! # Green lines and perturbations of the prime return in `lem:nondegenerate` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "P" => ℝ × ℝ

namespace SmoothMetric

/-- Trace of a transverse linearization in a regular return chart. -/
def HasReturnTrace (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) (τ : ℝ) : Prop :=
  ∃ e : FlowCoordinates g.flow γ.point P, g.ReturnChart γ.period e ∧
    LinearMap.trace ℝ P (fderiv ℝ (e.poincare γ.period) 0).toLinearMap = τ

end SmoothMetric

namespace External

variable (B M)

/-- On a surface an invariant Green space for the linearized geodesic
return is a real line. We retain only the corresponding real multiplier. -/
def GreenLine : Prop :=
  ∀ g : SmoothMetric B M, g.noConjugatePoints → ∀ γ : g.flow.PeriodicTrajectory,
    ∃ a : ℝ, g.HasMultiplier γ.point γ.period a

/-- Fixed prime orbit specialization of the local submersion in the proof
of the surface Franks lemma. Only rotations near the identity are used.
For a return matrix A, tr(R A) = u tr(A) + v (A₁₂ - A₂₁) where R has
columns (u,v), (-v,u). No uniform radius over the orbits is asserted. -/
def PrimeReturnPerturbation : Prop :=
  ∀ (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory),
    γ.period = g.flow.minimalPeriod γ.point →
    ∀ U ∈ 𝓝 g, ∃ τ κ : ℝ, g.HasReturnTrace γ τ ∧
      ∀ᶠ r : P in 𝓝 (1,0), r.1 ^ 2 + r.2 ^ 2 = 1 →
        ∃ h ∈ U, ∃ β : h.flow.PeriodicTrajectory, h.HasReturnTrace β (r.1 * τ + r.2 * κ)

end External

end GrassmannianEquidistribution
