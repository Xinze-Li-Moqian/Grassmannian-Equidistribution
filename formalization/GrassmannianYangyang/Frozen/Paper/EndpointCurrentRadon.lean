module

public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.EndpointCurrentRadon

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Lines with endpoints in a compact family meet a common ball and spend
uniformly positive time in a larger one. Endpoint push gives an invariant
Radon current for every admissible finite input. -/
theorem endpointCurrentRadon
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        let hasEnds : C(ℝ, disk) → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        (∀ K : Set E, IsCompact K → ∃ r R δ : ℝ, 0 < r ∧ r < R ∧ R < 1 ∧ 0 < δ ∧
          ∀ (c : C(ℝ, disk)) (v : UnitSphere g) (x : E), x ∈ K → hasEnds c x →
            (∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) →
            ∃ t₀ : ℝ, ‖(c t₀).val‖ ≤ r ∧ ∀ t : ℝ, |t - t₀| ≤ δ → ‖(c t).val‖ ≤ R) ∧
        (∀ ν : FiniteMeasure (UnitSphere g),
          (ν : Measure (UnitSphere g)).map (reversal g) = ν →
          (∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν) →
          (∃ α : Measure E, (endpointCurrent g p hp).2.2 ν α) ∧
            ∀ α : Measure E, (endpointCurrent g p hp).2.2 ν α →
              α ∈ (geodesicCurrents action).1) :=
  Provider.endpointCurrentRadon g h hg o

end GrassmannianYangyang
