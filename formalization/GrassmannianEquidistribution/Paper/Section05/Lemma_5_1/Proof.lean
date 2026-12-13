module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_1.Axis
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Nonconjugate
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Length

/-! # Lemma 5.1, `lem:minimizing` -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

namespace SmoothMetric

theorem traversal_smooth (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    ContMDiff 𝓘(ℝ) IB 2 (g.traversal γ) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact (contMDiffOn_univ.mp (UnitTangent.geodesic γ.point).isGeodesicCurveOn.contMDiffOn).comp
    (contDiff_id.mul contDiff_const).contMDiff

theorem traversal_length (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    g.loopLength (g.traversal γ) = ENNReal.ofReal γ.period := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  let _ : EMetricSpace M := .ofRiemannianMetric IB M
  let v := γ.period • γ.point.val.snd
  have ht : g.traversal γ = maximalGeodesic IB M γ.point.val.proj v := by
    funext s
    rw [traversal_eq,mul_comm s]
    exact (g.geodesic_smul γ.point.val γ.period s).symm
  have hu := (isGeodesicallyCompleteAt_of_compactSpace (I := IB)
    γ.point.val.proj).geodesicInterval_eq_univ v
  rw [ht]
  change Manifold.pathELength IB (maximalGeodesic IB M γ.point.val.proj v) 0 1 = _
  rw [pathELength_maximalGeodesic (I := IB) (M := M)
    (p := γ.point.val.proj) (v := v) (s := 0) (t := 1) (hu.symm ▸ mem_univ _) (hu.symm ▸ mem_univ _),
    ← ofReal_norm]
  simp [v,norm_smul,Real.norm_of_nonneg γ.period_pos.le,γ.point.property]

end SmoothMetric

open scoped TauCeti

/-- Every marked closed geodesic minimizes against all piecewise C¹
competitors with the same monodromy. The chosen parameter interval
contains a full period, including its traversal multiplicity. -/
theorem lemma51 [ConnectedSpace M] {g : SmoothMetric B M} (hg : g.noConjugatePoints)
    {o : M} {δ : FundamentalGroup M o} {γ : g.flow.PeriodicTrajectory}
    (hγ : g.represents δ γ) {c : ℝ → M} (hc : IsPiecewiseContMDiffOn IB 1 c 0 1)
    (hm : HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val)) :
    ENNReal.ofReal γ.period ≤ g.loopLength c := by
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
  obtain ⟨y,hy⟩ := exists_displacement_le_length hi hc hm
  have hγ' : HasMonodromy (UniversalCover.proj (x₀ := o)) δ
      (fun t ↦ g.geodesic γ.point.val (t.val * γ.period)) := by
    simpa only [SmoothMetric.represents,SmoothMetric.traversal_eq] using hγ
  have ht := period_le_displacement hq hi (isGeodesicallyCompleteAt_of_compactSpace (I := IB))
    (isCoveringMap_exp_of_no_conjugate hg) γ.point.property γ.period_pos
    (g.periodic_geodesic γ) hγ' y
  rw [edist_dist] at hy
  exact (ENNReal.ofReal_le_ofReal ht).trans hy

end GrassmannianEquidistribution
