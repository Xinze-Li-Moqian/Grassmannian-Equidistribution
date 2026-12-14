-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean (last changed 7f9e95840c, sha256 253cb7de3ce73e4a54d8452b66c67d24a47b38bc661507ee1a21ff82a655490c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Topology.Covering.Loop
public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.Geodesic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Dynamics.Flow.ClosedOrbit

/-!
# Marked free classes and length in §§4 and 5

We work with a representative of a conjugacy class in π₁. The chosen
parametrization fixes its orientation. Reversal exchanges δ and δ⁻¹,
so the unoriented version is recovered by allowing either lift.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

namespace SmoothMetric

variable (g : SmoothMetric B M) {o : M}

/-- One full marked traversal, rescaled to the common domain [0,1]. -/
def traversal (γ : g.flow.PeriodicTrajectory) (s : ℝ) : M :=
  g.base (g.flow (s * γ.period) γ.point)

theorem traversal_eq (γ : g.flow.PeriodicTrajectory) (s : ℝ) :
    g.traversal γ s = g.geodesic γ.point.val (s * γ.period) :=
  (g.geodesic_unit _ _).symm

/-- No division by multiplicity. Two representatives are compared using
the same deck element, with no marked lift fixed in advance. -/
def represents (δ : FundamentalGroup M o) (γ : g.flow.PeriodicTrajectory) : Prop :=
  HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ g.traversal γ t.val)

/-- Length on the common parameter interval for piecewise smooth competitors. -/
def loopLength (c : ℝ → M) : ENNReal :=
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  Manifold.pathELength IB c 0 1

theorem periodic_geodesic (γ : g.flow.PeriodicTrajectory) :
    Function.Periodic (g.geodesic γ.point.val) γ.period :=
  (g.periodic_iff_return γ.point γ.period).mpr γ.apply_period

end SmoothMetric
end GrassmannianEquidistribution
