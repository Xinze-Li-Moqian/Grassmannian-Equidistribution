module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.OrientationCoverIntersection

public noncomputable section

open Bundle MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold NNReal

namespace GrassmannianYangyang

universe u v

/-- Restriction to the orientation double cover keeps the endpoint measures
unchanged and doubles ordered intersection mass. The downstairs pairing is jointly
continuous, symmetric, and bilinear over nonnegative real scalars. -/
theorem orientationCoverIntersection
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    let projection := (orientationCover h).1
    let o := projection x
    let j := FundamentalGroup.map projection x
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ e : UniversalCover o ≃ₜ disk,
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
        ∀ b : FundamentalGroup M o, b ∉ range j →
          (∀ a : FundamentalGroup M o, a ∈ range j ∨ ∃ γ : FundamentalGroup Cover x, a = b * j γ) →
          let upstairs := action.comp j
          let linked := (currentIntersection action).1
          let Domain := {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
            ∀ q : E × E, q ∈ linked → ∃! z : E × E, z ∈ S ∧
              ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)}
          let UpstairsDomain := {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
            ∀ q : E × E, q ∈ linked → ∃! z : E × E, z ∈ S ∧
              ∃ δ : FundamentalGroup Cover x, z = (upstairs δ q.1, upstairs δ q.2)}
          letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
          let Downstairs := (geodesicCurrents action).1
          ∀ (D : Domain) (Dhat : UpstairsDomain),
            let pairing := (currentIntersection action).2 D
            let J : Downstairs → (geodesicCurrents upstairs).1 := fun α ↦
              ⟨α.val, α.property.1, fun γ ↦ α.property.2 (j γ)⟩
            (∀ α β : Downstairs,
              (currentIntersection upstairs).2 Dhat (J α) (J β) = 2 * pairing α β ∧
                pairing α β ≠ ⊤ ∧ pairing α β = pairing β α) ∧
            Continuous (fun q : Downstairs × Downstairs ↦ pairing q.1 q.2) ∧
            ∀ (α₁ α₂ β₁ β₂ : Downstairs) (r : ℝ≥0),
              ((α₁.val + α₂.val).prod β₁.val) D.val = pairing α₁ β₁ + pairing α₂ β₁ ∧
              (α₁.val.prod (β₁.val + β₂.val)) D.val = pairing α₁ β₁ + pairing α₁ β₂ ∧
              (((r : ℝ≥0∞) • α₁.val).prod β₁.val) D.val = (r : ℝ≥0∞) * pairing α₁ β₁ ∧
              (α₁.val.prod ((r : ℝ≥0∞) • β₁.val)) D.val = (r : ℝ≥0∞) * pairing α₁ β₁ :=
  Provider.orientationCoverIntersection h x

end GrassmannianYangyang
