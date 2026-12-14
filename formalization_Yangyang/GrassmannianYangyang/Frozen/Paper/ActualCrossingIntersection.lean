module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.ActualCrossingIntersection

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff Manifold Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- In a common metric the ordered intersection of endpoint pushes is the product
transverse mass of actual linked crossings through a Borel section of the cover. -/
theorem actualCrossingIntersection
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
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        let paths := C(ℝ, disk)
        letI : MeasurableSpace paths := borel paths
        let isLine : paths → Prop := fun c ↦ ∃ v : UnitSphere g, ∀ t : ℝ,
          p (c t) = baseProjection g (geodesicFlow g t v)
        let hasEnds : paths → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        let linked := (currentIntersection action).1
        let Domain := {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
          ∀ q : E × E, q ∈ linked → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)}
        let represents : FiniteMeasure (UnitSphere g) → Measure paths →
            (paths → E) → Measure E → Prop := fun ν τ ends α ↦
          (ν : Measure (UnitSphere g)).map (reversal g) = ν ∧
          (∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν) ∧
          (endpointCurrent g p hp).2.1 ν τ ∧ Measurable ends ∧
          (∀ᵐ c ∂τ, hasEnds c (ends c)) ∧ τ.map ends = α
        ∀ (D : Domain) (W : Set disk), MeasurableSet W →
          (∀ x : M, ∃! z : disk, z ∈ W ∧ p z = x) →
          ∀ (α β : (geodesicCurrents action).1) (ν₁ ν₂ : FiniteMeasure (UnitSphere g))
            (τ₁ τ₂ : Measure paths) (ends₁ ends₂ : paths → E),
            represents ν₁ τ₁ ends₁ α.val → represents ν₂ τ₂ ends₂ β.val →
            let crossings : Set (paths × paths) := {q |
              isLine q.1 ∧ isLine q.2 ∧ hasEnds q.1 (ends₁ q.1) ∧ hasEnds q.2 (ends₂ q.2) ∧
              (ends₁ q.1, ends₂ q.2) ∈ linked ∧
              ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W}
            MeasurableSet crossings ∧
              (currentIntersection action).2 D α β = (τ₁.prod τ₂) crossings :=
  Provider.actualCrossingIntersection g h hg o

end GrassmannianYangyang
