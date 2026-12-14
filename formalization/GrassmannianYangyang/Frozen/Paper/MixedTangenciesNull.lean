module

public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.MixedTangenciesNull

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff Manifold Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Linked lifted geodesics of two metrics meet. For a fixed source line,
target Liouville transverse mass gives zero mass to tangent lines. -/
theorem mixedTangenciesNull
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h k : SmoothMetric B M) (hg : NoConjugatePoints g) (hh : NoConjugatePoints h) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let paths := C(ℝ, disk)
    letI : MeasurableSpace paths := borel paths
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
        let isLiftG : paths → UnitSphere g → Prop := fun c v ↦
          ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)
        let isLiftH : paths → UnitSphere h → Prop := fun d w ↦
          ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t w)
        let hasEnds : paths → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        let linked : Set (E × E) := (currentIntersection action).1
        ∀ (c : paths) (v : UnitSphere g) (x : E), isLiftG c v → hasEnds c x →
          (∀ (d : paths) (w : UnitSphere h) (y : E), isLiftH d w → hasEnds d y →
            (x, y) ∈ linked → ∃ s t : ℝ, c s = d t) ∧
          ∀ (C : Measure E) (τ : Measure paths) (ends : paths → E) (initial : paths → UnitSphere h),
            liouvilleCurrent h p hp C → (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ →
            Measurable ends → (∀ᵐ d ∂τ, hasEnds d (ends d)) → τ.map ends = C →
            Measurable initial → (∀ᵐ d ∂τ, isLiftH d (initial d)) →
            let tangent : UnitSphere h → ℝ → ℝ → Prop := fun w s t ↦
              radial g h (geodesicFlow g s v) = geodesicFlow h t w ∨
                radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t w)
            let tangentLines : Set paths := {d | isLiftH d (initial d) ∧
              ∃ s t : ℝ, c s = d t ∧ tangent (initial d) s t}
            τ tangentLines = 0 ∧
              (∀ᵐ d ∂τ, (x, ends d) ∈ linked →
                ∃ s t : ℝ, c s = d t ∧ ¬tangent (initial d) s t) :=
  Provider.mixedTangenciesNull g h k hg hh o

end GrassmannianYangyang
