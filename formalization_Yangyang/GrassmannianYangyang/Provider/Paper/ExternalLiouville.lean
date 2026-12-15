module

public import GrassmannianPorted.Paper.External.Liouville
public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Library.Dynamics.GeodesicLiouville

/-!
# Provider for `GrassmannianYangyang.externalLiouville`

Thin paper-layer provider discharging `GrassmannianEquidistribution.External.Liouville` from
`GrassmannianYangyang.Library.Dynamics.liouvilleIntegral_comp_flow`.
-/

public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v

/-- Paper-layer provider for `GrassmannianYangyang.externalLiouville`: Liouville invariance of the
unnormalized measure `dA_g dθ` under every time map of the unit-speed geodesic flow on a closed
connected Riemannian surface (orientation unused). -/
theorem externalLiouville
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] :
    GrassmannianEquidistribution.External.Liouville B M :=
  fun _ g t F ↦ GrassmannianYangyang.Library.Dynamics.liouvilleIntegral_comp_flow g t F

end GrassmannianYangyang.Provider
