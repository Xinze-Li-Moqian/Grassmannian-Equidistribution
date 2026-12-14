module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.IntersectingLinesDisjointEndpoints

public noncomputable section

open Bundle Filter Module Set TauCeti
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang

universe u v

/-- Distinct intersecting lifted lines of a metric without conjugate points have
disjoint ideal endpoint sets in the fixed auxiliary hyperbolic disk. -/
theorem intersectingLinesDisjointEndpoints
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (g h : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover x₀).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    ∀ e : UniversalCover x₀ ≃ₜ disk,
      (∀ x y : UniversalCover x₀,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      let isLift : UnitSphere g → C(ℝ, disk) → Prop := fun v c ↦
        ∀ t : ℝ, UniversalCover.proj (e.symm (c t)) = baseProjection g (geodesicFlow g t v)
      let hasEnds : C(ℝ, disk) → circle → circle → Prop := fun c a b ↦
        Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b.val)
      ∀ (c d : C(ℝ, disk)) (v w : UnitSphere g),
        isLift v c → isLift w d → range c ≠ range d →
        (∃ s t : ℝ, c s = d t) →
        ∀ a b a' b' : circle, hasEnds c a b → hasEnds d a' b' →
          Disjoint ({a, b} : Set circle) {a', b'} :=
  Provider.intersectingLinesDisjointEndpoints x₀ g h hg

end GrassmannianYangyang
