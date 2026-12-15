module

public import GrassmannianPorted.Paper.External.Liouville
public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.ExternalLiouville

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Paternain, Salo and Uhlmann, *Geometric Inverse Problems*, author edition
(2022), §3.6, pp. 85–87 before Lemma 3.6.4. On every closed connected oriented
Riemannian surface, the unnormalized Liouville measure `dA_g dθ` is invariant
under every time map of the unit-speed geodesic flow. -/
theorem externalLiouville
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] :
    GrassmannianEquidistribution.External.Liouville B M :=
  Provider.externalLiouville B M

end GrassmannianYangyang
