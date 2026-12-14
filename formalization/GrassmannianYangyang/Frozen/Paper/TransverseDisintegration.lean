module

public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.TransverseDisintegration

public noncomputable section

open MeasureTheory Set TauCeti
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Finite flow- and reversal-invariant measures lift locally to the disk cover and
disintegrate uniquely into arclength and an oriented transverse measure. Recentring
after a deck translation preserves the transverse measure. -/
theorem transverseDisintegration
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let disk : Set ℂ := Metric.ball 0 1
    let paths := C(ℝ, disk)
    letI : MeasurableSpace paths := borel paths
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p)
      (deck : FundamentalGroup M o →* (disk ≃ₜ disk)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ (δ : FundamentalGroup M o) (x : UniversalCover o), deck δ (e x) = e (δ • x)) →
      let isLine : paths → Prop := fun c ↦ ∃ z : UnitSphere g, ∀ t : ℝ,
        p (c t) = baseProjection g (geodesicFlow g t z)
      (∀ (c : paths), isLine c → ∀ t : ℝ, c t = c 0 → t = 0) ∧
      (∀ K : Set disk, IsCompact K → ∃ bound : ℝ, ∀ (c : paths), isLine c →
        c 0 ∈ K → ∀ t : ℝ, c t ∈ K → |t| ≤ bound) ∧
      ∀ ν : FiniteMeasure (UnitSphere g),
        (ν : Measure (UnitSphere g)).map (reversal g) = ν →
        (∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν) →
        (∃! lift : Measure (disk × UnitSphere g), (endpointCurrent g p hp).1 ν lift) ∧
        ∃ τ : Measure paths, (endpointCurrent g p hp).2.1 ν τ ∧
          (∀ σ : Measure paths, (endpointCurrent g p hp).2.1 ν σ → σ = τ) ∧
          ∀ δ : FundamentalGroup M o, ∃ transport : paths → paths,
            Measurable transport ∧ τ.map transport = τ ∧
            ∀ᵐ c ∂τ,
              (∃ s : ℝ, ∀ t : ℝ, transport c t = deck δ (c (t + s))) ∧
              ∀ t : ℝ, ‖(transport c 0).val‖ ≤ ‖(transport c t).val‖ ∧
                (‖(transport c 0).val‖ = ‖(transport c t).val‖ → 0 ≤ t) :=
  Provider.transverseDisintegration g hg o

end GrassmannianYangyang
