module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Oriented
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.HomoclinicPoint
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale

/-!
# Provider for GE-S2-cross (Homoclinic transversality)

Combines the off-orbit homoclinic point from frozen `GE-T2.14`
(`GrassmannianYangyang.homoclinicPoint`) with the diagonal case of
`TransverseIntersections` from `KupkaSmale`.
-/

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v

/-- Native proof of `GE-S2-cross`, combining frozen `GE-T2.14` with the
equal-orbit case of `KupkaSmale.2`. -/
theorem homoclinicTransversality
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
    (g : SmoothMetric B M) (hk : KupkaSmale g)
    (γ : g.flow.PeriodicTrajectory) (hh : g.HyperbolicReturn γ.point γ.period) :
    g.HasTransverseHomoclinic γ.point := by
  obtain ⟨q, hq, hs, hu⟩ := _root_.GrassmannianYangyang.homoclinicPoint o g hk γ hh
  exact ⟨q, hq, hs, hu, hk.2 γ γ hh hh q hs hu⟩

end GrassmannianYangyang.Provider
