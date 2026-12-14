module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Oriented
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
import GrassmannianYangyang.Provider.Paper.HomoclinicTransversality

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`thm:homoclinic`), homoclinic transversality: for a smooth
Kupka–Smale metric on a closed connected oriented surface (`finrank ℝ B = 2`),
every hyperbolic periodic orbit `γ` has a transverse homoclinic point outside
the orbit of `γ.point`. -/
theorem homoclinicTransversality
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
    (g : SmoothMetric B M) (hk : KupkaSmale g)
    (γ : g.flow.PeriodicTrajectory) (hh : g.HyperbolicReturn γ.point γ.period) :
    g.HasTransverseHomoclinic γ.point :=
  Provider.homoclinicTransversality o g hk γ hh

end GrassmannianYangyang
