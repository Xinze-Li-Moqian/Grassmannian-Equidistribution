module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Oriented
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
import GrassmannianYangyang.Provider.Paper.HomoclinicPoint

@[expose] public noncomputable section

open Filter Module
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang

universe u v

/-- Theorem 2.14 (`thm:homoclinic`, §2): for a smooth Kupka–Smale metric on a
closed connected oriented surface (`finrank ℝ B = 2`), every hyperbolic
periodic orbit `γ` admits a homoclinic point `q` lying outside the orbit of
`γ.point` that approaches the orbit in both forward and backward time. -/
theorem homoclinicPoint
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
    (g : SmoothMetric B M) (hk : KupkaSmale g)
    (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period) :
    ∃ (q : UnitSphere g),
      q ∉ (geodesicFlow g).orbit γ.point ∧
      GrassmannianEquidistribution.Approaches (geodesicFlow g) γ.point q Filter.atTop ∧
      GrassmannianEquidistribution.Approaches (geodesicFlow g) γ.point q Filter.atBot :=
  Provider.homoclinicPoint o g hk γ hh

end GrassmannianYangyang
