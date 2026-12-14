module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.CoverComparison

public noncomputable section

open Bundle Module TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianYangyang

universe u v

/-- A compact family of smooth metrics has one comparison factor with a fixed
metric. It bounds both tangent norms and intrinsic distances on the common
universal cover, with each bundle metric pulled back along its projection. -/
theorem coverComparison
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : M) (h : SmoothMetric B M) (K : Set (SmoothMetric B M)) (hK : IsCompact K) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let liftedNorm : SmoothMetric B M → (x : UniversalCover o) → TangentSpace 𝓘(ℝ, B) x → ℝ :=
      fun g x v ↦ Real.sqrt ((g.universalCover o).inner x v v)
    let liftedDistance : SmoothMetric B M → UniversalCover o → UniversalCover o → ENNReal :=
      fun g x y ↦
        letI : RiemannianBundle (fun z : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) z) :=
          ⟨(g.universalCover o).toRiemannianMetric⟩
        Manifold.riemannianEDist 𝓘(ℝ, B) x y
    ∃ scale : ℝ, 1 ≤ scale ∧ ∀ (g : SmoothMetric B M), g ∈ K →
      (∀ (x : UniversalCover o) (v : TangentSpace 𝓘(ℝ, B) x),
        scale⁻¹ * liftedNorm h x v ≤ liftedNorm g x v ∧
          liftedNorm g x v ≤ scale * liftedNorm h x v) ∧
      ∀ x y : UniversalCover o,
        ENNReal.ofReal scale⁻¹ * liftedDistance h x y ≤ liftedDistance g x y ∧
          liftedDistance g x y ≤ ENNReal.ofReal scale * liftedDistance h x y :=
  Provider.coverComparison o h K hK

end GrassmannianYangyang
