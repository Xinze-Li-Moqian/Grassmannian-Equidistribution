module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Proof
public import GrassmannianEquidistribution.Paper.Section02.Theorem_2_14.Proof
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Index
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Invariance

/-! # Proposition 3.5 (`prop:density`), obtaining the three open properties -/

@[expose] public noncomputable section

open Bundle Set TauCeti Module Filter
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
open OrientationLift

namespace SmoothMetric

variable (g : SmoothMetric B M)

/-- The data to retain after the smooth genericity argument. Each
condition refers to one and the same periodic trajectory. -/
def HasMarkedHomoclinic : Prop :=
  ∃ δ : g.flow.PeriodicTrajectory, g.HyperbolicReturn δ.point δ.period ∧
    g.negativeIndex δ.point ∧ g.HasTransverseHomoclinic δ.point

variable [Fact (finrank ℝ B = 2)] [ConnectedSpace M]

/-- Apply Theorem A only on a connected oriented surface. Neither its
conclusion nor genericity is postulated for a pullback metric. -/
theorem homoclinic_or_lift
    (hc : External.ContrerasOliveira B M)
    (hcu : ∀ [ConnectedSpace Mc], External.ContrerasOliveira B Mc)
    (hs : External.SymplecticReturn B M)
    (hk : g.KupkaSmale) (γ : g.flow.PeriodicTrajectory)
    (hh : g.HyperbolicReturn γ.point γ.period) (hn : g.negativeIndex γ.point) :
    (TauCeti.Orientable IB M ∧ g.HasMarkedHomoclinic) ∨
      (¬ TauCeti.Orientable IB M ∧ (metric g).HasMarkedHomoclinic) := by
  by_cases ho : TauCeti.Orientable IB M
  · obtain ⟨o⟩ := orientation_of_orientable ho
    exact .inl ⟨ho,γ,hh,hn,g.transverse_homoclinic hc o hk γ hh⟩
  · have : ConnectedSpace Mc := OrientationLift.connected ho
    have hku := lemma213 g hs hk
    obtain ⟨p,hp⟩ := (sphereTwoSheeted g).surjective γ.point
    obtain ⟨δ,hδ,_,hd⟩ := hyperbolic_lift g hs γ hh p hp
    have hn' : (metric g).negativeIndex δ.point := by
      rw [OrientationLift.negativeIndex,hδ,hp]
      exact hn
    exact .inr ⟨ho,δ,hd,hn',(metric g).transverse_homoclinic
      hcu (canonical B M) hku δ hd⟩

end SmoothMetric
end GrassmannianEquidistribution

