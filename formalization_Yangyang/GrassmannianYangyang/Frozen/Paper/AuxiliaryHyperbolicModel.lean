module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.AuxiliaryHyperbolicModel

public noncomputable section

open Bundle Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- A closed surface of negative Euler characteristic admits one hyperbolic disk model
for its universal cover. The deck action is conjugated by the same disk coordinates
and extends to the closed disk and the ideal boundary circle. -/
theorem auxiliaryHyperbolicModel
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (hχ : surfaceEuler B M < 0) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let openDisk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let unitCircle : Set ℂ := Metric.sphere 0 1
    ∃ h : SmoothMetric B M, (∀ x : M, h.scalarCurvature x = -2) ∧
      letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover x₀).toRiemannianMetric⟩
      let diskDistance : ℂ → ℂ → ℝ := fun z w ↦
        2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))
      ∃ (e : UniversalCover x₀ ≃ₜ openDisk)
        (action : FundamentalGroup M x₀ →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M x₀ →* (unitCircle ≃ₜ unitCircle)),
        (∀ x y : UniversalCover x₀,
          Manifold.riemannianEDist 𝓘(ℝ, B) x y =
            ENNReal.ofReal (diskDistance (e x).val (e y).val)) ∧
        (∀ a : FundamentalGroup M x₀, ∀ x : UniversalCover x₀,
          (action a ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (a • x)).val) ∧
        (∀ a : FundamentalGroup M x₀, ∀ z : unitCircle,
          (action a ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary a z).val) ∧
        (∀ a : FundamentalGroup M x₀, ∀ x y : UniversalCover x₀,
          Manifold.riemannianEDist 𝓘(ℝ, B) (a • x) (a • y) =
            Manifold.riemannianEDist 𝓘(ℝ, B) x y) ∧
        (∀ a : FundamentalGroup M x₀, ∀ x : UniversalCover x₀, a • x = x → a = 1) ∧
        (∀ K : Set (UniversalCover x₀), IsCompact K →
          {a : FundamentalGroup M x₀ |
            ∃ x : UniversalCover x₀, x ∈ K ∧ a • x ∈ K}.Finite) ∧
        ∃ K : Set (UniversalCover x₀), IsCompact K ∧
          ∀ x : UniversalCover x₀, ∃ a : FundamentalGroup M x₀, a • x ∈ K :=
  Provider.auxiliaryHyperbolicModel x₀ hχ

end GrassmannianYangyang
