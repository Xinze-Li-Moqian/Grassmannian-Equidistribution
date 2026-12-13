module

public import ExternalInputs.DynamicsApplications
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Homoclinic

/-! # Applications for one prescribed pullback metric -/

@[expose] public noncomputable section

open Bundle Set TauCeti Module Filter
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

open GrassmannianEquidistribution
namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
open OrientationLift

variable [Fact (finrank ℝ B = 2)]

theorem lift_kupka_smale (g : SmoothMetric B M) (h : g.KupkaSmale) :
    (metric g).KupkaSmale :=
  lemma213 g (symplecticReturn B M) h

theorem lift_hyperbolic (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) (hh : g.HyperbolicReturn γ.point γ.period)
    (p : (metric g).Sphere) (hp : sphereProjection g p = γ.point) :
    ∃ δ : (metric g).flow.PeriodicTrajectory, δ.point = p ∧ δ.period = 2*γ.period ∧
      (metric g).HyperbolicReturn δ.point δ.period :=
  hyperbolic_lift g (symplecticReturn B M) γ hh p hp

variable [SecondCountableTopology M] [ConnectedSpace M]

theorem marked_homoclinic (g : SmoothMetric B M)
    (hk : g.KupkaSmale) (γ : g.flow.PeriodicTrajectory)
    (hh : g.HyperbolicReturn γ.point γ.period) (hn : g.negativeIndex γ.point) :
    (TauCeti.Orientable IB M ∧ g.HasMarkedHomoclinic) ∨
      (¬ TauCeti.Orientable IB M ∧ (metric g).HasMarkedHomoclinic) :=
  g.homoclinic_or_lift (contrerasOliveira B M) (fun [_] ↦ contrerasOliveira B Mc)
    (symplecticReturn B M) hk γ hh hn

end ExternalInputs

