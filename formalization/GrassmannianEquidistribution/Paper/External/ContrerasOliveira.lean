module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.KupkaSmale
public import GrassmannianEquidistribution.Dynamics.Flow.AsymptoticPhase
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Oriented

/-! # Contreras–Oliveira, Theorem A, existence part (`thm:homoclinic`)

The points on the orbit that furnish the two asymptotic phases may
differ. The input does not assert transversality of the homoclinic.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

variable (B M) in
def External.ContrerasOliveira : Prop :=
  ∀ (_ : TauCeti.Manifold.Orientation IB M (Fin 2)) (g : SmoothMetric B M),
    g.KupkaSmale → ∀ γ : g.flow.PeriodicTrajectory,
      g.HyperbolicReturn γ.point γ.period →
      ∃ q, q ∉ g.flow.orbit γ.point ∧ AsymptoticPhase g.flow γ.point q atTop ∧
        AsymptoticPhase g.flow γ.point q atBot

end GrassmannianEquidistribution

