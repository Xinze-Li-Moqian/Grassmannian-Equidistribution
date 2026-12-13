module

public import ExternalInputs.SymplecticReturn
public import ExternalInputs.ContrerasOliveira
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_12.Proof
public import GrassmannianEquidistribution.Paper.Section02.Theorem_2_14.Proof

/-! # Applications of surface dynamics inputs -/

@[expose] public section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

open GrassmannianEquidistribution

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [Fact (Module.finrank ℝ B = 2)]

local notation "IB" => 𝓘(ℝ, B)

variable (g : SmoothMetric B M)

omit [SecondCountableTopology M] [ConnectedSpace M] in
theorem surface_returns (hsim : g.SimpleReturns) (ht : g.TransverseIntersections) :
    g.KupkaSmale ∧ ∀ γ : g.flow.PeriodicTrajectory,
      (g.HyperbolicReturn γ.point γ.period ∨ g.IrrationalElliptic γ.point γ.period) ∧
      g.NondegenerateReturn γ.point γ.period :=
  g.lemma212 (symplecticReturn B M) hsim ht

theorem transverse_homoclinic (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hk : g.KupkaSmale) (γ : g.flow.PeriodicTrajectory)
    (hh : g.HyperbolicReturn γ.point γ.period) :
    g.HasTransverseHomoclinic γ.point :=
  g.transverse_homoclinic (contrerasOliveira B M) o hk γ hh

end ExternalInputs

