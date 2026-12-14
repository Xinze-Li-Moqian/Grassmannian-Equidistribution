-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/FiberAverage.lean (last changed 7f9e95840c, sha256 1846311e8081c1c25748faea5fdb8de32a4d0c47a760a8184759aa9ccf15611f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Liouville
import TauCeti.MeasureTheory.Integral.Bind

/-! # Proposition 3.4. The base support of a fiber average -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric Real
local notation "IB" => 𝓘(ℝ, B)

namespace SmoothMetric

variable (g : SmoothMetric B M)

omit [Nonempty M] [MeasurableSpace M] [BorelSpace M] in
theorem continuous_angular_integral {F : g.Sphere → ℂ} (hf : Continuous F) :
    Continuous (fun x ↦ ∫ z, F z ∂(g.angular x : Measure g.Sphere)) := by
  have := g.sphere_compact
  have hr := (ProbabilityMeasure.continuous_integral_continuousMap
    (⟨fun z ↦ (F z).re,hf.re⟩ : C(g.Sphere, ℝ))).comp g.angular.continuous
  have hi := (ProbabilityMeasure.continuous_integral_continuousMap
    (⟨fun z ↦ (F z).im,hf.im⟩ : C(g.Sphere, ℝ))).comp g.angular.continuous
  refine (hr.ofReal.add (hi.ofReal.mul_const Complex.I)).congr fun x ↦ ?_
  have h : Integrable F (g.angular x : Measure g.Sphere) :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  change (↑(∫ z, RCLike.re (F z) ∂(g.angular x : Measure g.Sphere)) : ℂ) +
    ↑(∫ z, RCLike.im (F z) ∂(g.angular x : Measure g.Sphere)) * Complex.I = _
  rw [integral_re h, integral_im h]
  exact Complex.re_add_im _

omit [Nonempty M] in
theorem tsupport_angular_integral (F : g.Sphere → ℂ) :
    tsupport (fun x ↦ ∫ z, F z ∂(g.angular x : Measure g.Sphere)) ⊆ g.base '' tsupport F := by
  have := g.sphere_compact
  apply closure_minimal _ ((isClosed_tsupport F).isCompact.image g.base.continuous).isClosed
  intro x hx
  by_contra hn
  apply hx
  apply integral_eq_zero_of_ae
  have hproj : (g.angular x : Measure g.Sphere).map g.base = Measure.dirac x := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
    have : BorelSpace (UnitTangent IB M) := g.sphereBorel
    exact UnitTangent.angularLaw_projection (I := IB) x
  have h : ∀ᵐ y ∂(g.angular x : Measure g.Sphere).map g.base, y = x := by
    rw [hproj]
    exact (ae_dirac_iff (measurableSet_singleton x)).mpr rfl
  filter_upwards [ae_of_ae_map g.base.continuous.measurable.aemeasurable h] with z hz
  exact image_eq_zero_of_notMem_tsupport fun h ↦ hn ⟨z,h,hz⟩

theorem liouville_complex_integral {F : g.Sphere → ℂ} (hf : Continuous F) :
    (∫ z, F z ∂(g.liouville : Measure g.Sphere)) =
    (g.area.toMeasure.real univ)⁻¹ •
      ∫ x, ∫ z, F z ∂(g.angular x : Measure g.Sphere) ∂(g.area : Measure M) := by
  have := g.sphere_compact
  have hi : Integrable F (g.liouville : Measure g.Sphere) :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [← average_eq, g.area.average_eq_integral_normalize g.area_ne_zero]
  exact Measure.integral_bind (measurable_conditional_law g.angular).aemeasurable hi

end SmoothMetric
end GrassmannianEquidistribution

