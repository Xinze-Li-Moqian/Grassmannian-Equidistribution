module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.JointEndpointContinuity

public noncomputable section

open Bundle Filter Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Ordered ideal endpoints are jointly continuous in the no-conjugate-points metric
and the initial lifted unit vector, with the latter identified radially. -/
theorem jointEndpointContinuity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (h₀ r : SmoothMetric B M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h₀.universalCover x₀).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    ∀ e : UniversalCover x₀ ≃ₜ disk,
      (∀ x y : UniversalCover x₀,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      let p : disk → M := fun z ↦ UniversalCover.proj (e.symm z)
      let initial : Type (max u v) :=
        {z : SmoothMetric B M × (disk × UnitSphere r) //
          NoConjugatePoints z.1 ∧ p z.2.1 = baseProjection r z.2.2}
      let orderedEnds : Type := {ab : circle × circle // ab.1 ≠ ab.2}
      ∃ endpoint : C(initial, orderedEnds), ∀ z : initial,
        ∃ c : C(ℝ, disk), c 0 = z.val.2.1 ∧
          (∀ t : ℝ, p (c t) =
            baseProjection z.val.1 (geodesicFlow z.val.1 t (radial r z.val.1 z.val.2.2))) ∧
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 (endpoint z).val.1.val) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 (endpoint z).val.2.val) :=
  Provider.jointEndpointContinuity x₀ h₀ r

end GrassmannianYangyang
