module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Minimum
public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Corner
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
import TauCeti.Geometry.Manifold.Topology

/-! # Existence in `lem:nondegenerate` for every compact metric -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

open scoped TauCeti

namespace SmoothMetric

theorem exists_representative [ConnectedSpace M] (g : SmoothMetric B M)
    {o : M} {δ : FundamentalGroup M o} (hd : δ ≠ 1) :
    ∃ γ : g.flow.PeriodicTrajectory, g.represents δ γ := by
  have : LocallyPathConnectedSpace M := (IB).locallyPathConnectedSpace_of_chartedSpace M
  have : SemilocallySimplyConnectedSpace M := (IB).semilocallySimplyConnectedSpace M
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover o) IB
  let _ : MetricSpace (UniversalCover o) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover o)
  have hq := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have hi := UniversalCover.isLocalRiemannianIsometry_proj (I := IB) o
  obtain ⟨z,T,hT,hm,hmin⟩ := UnitTangent.minimal_segment hq hi hd
  have hp : Function.Periodic (g.geodesic z.val) T := by
    rw [show g.geodesic z.val = fun t ↦ g.base (g.flow t z) from funext (g.geodesic_unit z)]
    exact UnitTangent.minimal_no_corner hq hi hT hm hmin
  exact ⟨⟨z,T,hT,(g.periodic_iff_return _ _).mp hp,g.exists_flow_ne z⟩,hm⟩

end SmoothMetric
end GrassmannianEquidistribution
