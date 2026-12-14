-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean (last changed 7f9e95840, sha256 0bc05f98ac873e37661e09f46ba7e5406887da0fabf9dd2407c1b353245f829c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.Circle
public import GrassmannianYangyang.Ported.MeasureTheory.Measure.Mixture
public import GrassmannianYangyang.Ported.Paper.Admissible

/-!
# The two probabilities in `eq:liouville` and the set in `def:admissible`

The conditional probability is normalized angular measure, and the base
probability is normalized Riemannian area. This construction uses no
orientation or measurable choice of local frame on M.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

namespace SmoothMetric

variable (g : SmoothMetric B M)

def angular : C(M, ProbabilityMeasure g.Sphere) := by
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  letI : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  have := g.continuous_metric
  exact ⟨UnitTangent.angularLaw, UnitTangent.continuous_angularLaw⟩

def liouville : ProbabilityMeasure g.Sphere := mixture g.areaProbability g.angular

def grassmannianProbability : ProbabilityMeasure g.Grassmannian := g.liouville.map g.line

def admissible : Set (ProbabilityMeasure g.Sphere) :=
  admissibleProbabilities g.flow g.reverse g.base g.areaProbability

theorem liouville_base : g.liouville.map g.base = g.areaProbability := by
  apply mixture_projection
  intro x
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  exact UnitTangent.angularLaw_projection (I := 𝓘(ℝ, B)) x

theorem liouville_reverse : g.liouville.map g.reverse = g.liouville := by
  apply mixture_invariant
  intro x
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  exact UnitTangent.angularLaw_reverse (I := 𝓘(ℝ, B)) x

theorem liouville_open_pos : Measure.IsOpenPosMeasure (g.liouville : Measure g.Sphere) := by
  have := g.areaProbability_open_pos
  apply mixture_open_pos
  intro z
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  exact ⟨z.val.proj, UnitTangent.angularLaw_support z⟩

theorem grassmannian_open_pos :
    Measure.IsOpenPosMeasure (g.grassmannianProbability : Measure g.Grassmannian) := by
  have := g.liouville_open_pos
  exact g.line.continuous.isOpenPosMeasure_map g.line_surjective

theorem integral_liouville (F : C(g.Sphere, ℝ)) :
    ∫ z, F z ∂(g.liouville : Measure g.Sphere) =
      ⨍ x, ∫ z, F z ∂(g.angular x : Measure g.Sphere) ∂(g.area : Measure M) := by
  rw [liouville, integral_mixture, integral_areaProbability]

end SmoothMetric
end GrassmannianEquidistribution
