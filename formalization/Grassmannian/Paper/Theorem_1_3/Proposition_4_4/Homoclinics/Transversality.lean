module

public import Grassmannian.Geometry.Surface.Oriented
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Homoclinics.Point
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale

/-!
# Proof of GE-S2-cross (Homoclinic transversality)

Combines the off-orbit homoclinic point from `GE-T2.14`
(`Grassmannian.Surfaces.homoclinicPoint`) with the diagonal case of
`TransverseIntersections` from `KupkaSmale`.
-/

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace Grassmannian.Surfaces

universe u v

/-- Native proof of `GE-S2-cross`, combining `GE-T2.14` with the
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
  obtain ⟨q, hq, hs, hu⟩ := _root_.Grassmannian.Surfaces.homoclinicPoint o g hk γ hh
  exact ⟨q, hq, hs, hu, hk.2 γ γ hh hh q hs hu⟩

end Grassmannian.Surfaces
