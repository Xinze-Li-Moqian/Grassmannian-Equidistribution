module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.OrientationCover.Cover
import Grassmannian.Geometry.OrientationCover.CoverTransport

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open scoped Grassmannian.OrientationLift

namespace Grassmannian.Surfaces

universe u v

/-- Proof of `GE-S2-sheet`, assembling equal-weight lift integration,
pushforward recovery, area doubling, normalized base-area lift, flow and
reversal intertwining, lift of admissible probabilities, and Liouville
pushforward from `Grassmannian.OrientationLift`. -/
theorem orientationSheetLift
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [Nonempty M] [Nonempty (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ (μ : ProbabilityMeasure (UnitSphere g)) (f : C(UnitSphere c.2.2.1, ℝ))
        (s : UnitSphere g → UnitSphere c.2.2.1),
      Function.RightInverse s c.2.2.2.1 →
      ∫ z : UnitSphere c.2.2.1, f z ∂(c.2.2.2.2.2 μ : Measure (UnitSphere c.2.2.1)) =
        ∫ z : UnitSphere g, (f (s z) + f (c.2.2.2.2.1 (s z))) / 2
          ∂(μ : Measure (UnitSphere g))) ∧
    (∀ (μ : ProbabilityMeasure (UnitSphere g)),
      (c.2.2.2.2.2 μ).map c.2.2.2.1 = μ) ∧
    ((area c.2.2.1).mass = 2 * (area g).mass) ∧
    (∀ (μ : ProbabilityMeasure (UnitSphere g)),
      μ.map (baseProjection g) = areaProbability g →
      (c.2.2.2.2.2 μ).map (baseProjection c.2.2.1) = areaProbability c.2.2.1) ∧
    (∀ (t : ℝ) (z : UnitSphere c.2.2.1),
      c.2.2.2.1 (geodesicFlow c.2.2.1 t z) = geodesicFlow g t (c.2.2.2.1 z)) ∧
    (∀ (z : UnitSphere c.2.2.1),
      c.2.2.2.1 (reversal c.2.2.1 z) = reversal g (c.2.2.2.1 z)) ∧
    (∀ (μ : ProbabilityMeasure (UnitSphere g)),
      μ ∈ admissible g → c.2.2.2.2.2 μ ∈ admissible c.2.2.1) ∧
    ((liouville c.2.2.1).map c.2.2.2.1 = liouville g) := by
  refine ⟨fun μ f s hs ↦ Grassmannian.Surfaces.Measures.lift_integral g μ f s hs,
    fun μ ↦ (Grassmannian.OrientationLift.sphereTwoSheeted g).map_lift μ,
    Grassmannian.Surfaces.Measures.area_mass g,
    fun μ hbase ↦ ?_,
    Grassmannian.OrientationLift.sphereProjection_flow g,
    Grassmannian.OrientationLift.sphereProjection_reverse g,
    fun _ hμ ↦ Grassmannian.Surfaces.Measures.lift_admissible g hμ,
    Grassmannian.Surfaces.Measures.map_liouville g⟩
  rw [(Grassmannian.OrientationLift.sphereTwoSheeted g).lift_natural
    (Grassmannian.OrientationLift.twoSheeted B M) μ
    (baseProjection (orientationCover g).2.2.1) (baseProjection g)
    (baseProjection (orientationCover g).2.2.1).continuous (baseProjection g).continuous
    (fun _ ↦ rfl) (fun _ ↦ rfl), hbase,
    Grassmannian.Surfaces.Measures.area_lift g]

end Grassmannian.Surfaces
