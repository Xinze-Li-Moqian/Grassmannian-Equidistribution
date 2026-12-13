module

public import GrassmannianEquidistribution.Paper.External.ContrerasOliveira

/-! # Theorem 2.14 (`thm:homoclinic`), application to the marked orbit -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

namespace SmoothMetric

/-- Existence uses the cited theorem. Transversality uses only the
equal-orbit case of the metric's intersection condition. -/
theorem transverse_homoclinic (g : SmoothMetric B M)
    (hc : External.ContrerasOliveira B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (hk : g.KupkaSmale)
    (γ : g.flow.PeriodicTrajectory) (hh : g.HyperbolicReturn γ.point γ.period) :
    g.HasTransverseHomoclinic γ.point := by
  obtain ⟨q,hq,h₁,h₂⟩ := hc o g hk γ hh
  have h := (compact_periodic_orbit γ).isClosed
  have hs := h₁.approaches h
  have hu := h₂.approaches h
  exact ⟨q,hq,hs,hu,hk.2 γ γ hh hh q hs hu⟩

end SmoothMetric
end GrassmannianEquidistribution

