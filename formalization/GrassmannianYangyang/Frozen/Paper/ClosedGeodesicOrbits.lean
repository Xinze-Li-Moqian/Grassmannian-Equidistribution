module

public import GrassmannianYangyang.Frozen.Geometry.ClosedGeodesic
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.ClosedGeodesicOrbits

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti.Manifold
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- GE-S1-curves. Arclength parametrization with the specified period. -/
theorem closedGeodesicOrbits
    : letI : R := ⟨g.toRiemannianMetric⟩
      (∀ γ : MarkedOrbit g,
        let c : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t γ.point)
        IsClosedGeodesic g c γ.period ∧
        (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
        (∫ t in (0:ℝ)..γ.period, ‖curveVelocity IB c t‖) = γ.period ∧
        ∀ f : C(M, ℝ), (∫ t in (0:ℝ)..γ.period, f (c t) * ‖curveVelocity IB c t‖) =
          ∫ t in (0:ℝ)..γ.period, f (baseProjection g (geodesicFlow g t γ.point))) ∧
      (∀ (c : ℝ → M) (T : ℝ), IsClosedGeodesic g c T →
        ∃ γ : MarkedOrbit g, γ.period = T ∧
          (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
          ∀ f : C(M, ℝ), (∫ t in (0:ℝ)..T, f (c t) * ‖curveVelocity IB c t‖) =
            ∫ t in (0:ℝ)..T, f (baseProjection g (geodesicFlow g t γ.point))) :=
  Provider.closedGeodesicOrbits g

end GrassmannianYangyang
