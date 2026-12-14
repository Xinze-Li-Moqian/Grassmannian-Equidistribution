-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean (last changed 7f9e95840c, sha256 c4235c9d021072c74ae1844f02779244ad3851a823c4d1ac791726569fa242c3).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.SmoothMetric
public import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Support
import Mathlib.Topology.Metrizable.Urysohn
import TauCeti.Topology.FiberBundle.Separation

/-!
# Borel structures and normalized base area in `eq:liouville`

The measurable spaces are scoped to the smooth-metric model. The
projective fibre need not be oriented.
-/

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "I" => 𝓘(ℝ, B)

namespace SmoothMetric

variable (g : SmoothMetric B M)

@[instance_reducible] def sphereMeasurable : MeasurableSpace g.Sphere := borel g.Sphere

attribute [scoped instance] sphereMeasurable

theorem sphereBorel : BorelSpace g.Sphere := ⟨rfl⟩

attribute [scoped instance] sphereBorel

variable [FiniteDimensional ℝ B]

@[instance_reducible] def linesMeasurable : MeasurableSpace g.Grassmannian :=
  borel g.Grassmannian

attribute [scoped instance] linesMeasurable

theorem linesBorel : BorelSpace g.Grassmannian := ⟨rfl⟩

attribute [scoped instance] linesBorel sphere_compact lines_compact

variable [CompactSpace M]

omit [CompactSpace M] in
theorem sphereSecondCountable [SecondCountableTopology M] : SecondCountableTopology g.Sphere :=
  secondCountableTopology_induced g.Sphere (TangentBundle I M) Subtype.val

attribute [scoped instance] sphereSecondCountable

theorem sphereMetrizable [T2Space M] [SecondCountableTopology M] : MetrizableSpace g.Sphere := by
  have := g.sphere_compact
  infer_instance

attribute [scoped instance] sphereMetrizable

variable [MeasurableSpace M] [BorelSpace M]

/-- Unnormalized Riemannian area. -/
def area : FiniteMeasure M :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  ⟨riemannianVolume I M, inferInstance⟩

theorem area_open_pos : Measure.IsOpenPosMeasure (g.area : Measure M) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  TauCeti.isOpenPosMeasure_riemannianVolume

variable [Nonempty M]

theorem area_ne_zero : g.area ≠ 0 := by
  let := g.area_open_pos
  intro h
  have hp := isOpen_univ.measure_ne_zero (g.area : Measure M) univ_nonempty
  exact hp (by simp [h])

def areaProbability : ProbabilityMeasure M := g.area.normalize

theorem integral_areaProbability (F : M → ℝ) :
    ∫ x, F x ∂(g.areaProbability : Measure M) = ⨍ x, F x ∂(g.area : Measure M) :=
  (g.area.average_eq_integral_normalize g.area_ne_zero F).symm

theorem areaProbability_open_pos : Measure.IsOpenPosMeasure (g.areaProbability : Measure M) := by
  let := g.area_open_pos
  rw [areaProbability, FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
    ← Measure.coe_nnreal_smul]
  exact Measure.isOpenPosMeasure_smul _ (by
    exact_mod_cast inv_ne_zero (g.area.mass_ne_zero_iff.mpr g.area_ne_zero))

end SmoothMetric
end GrassmannianEquidistribution
