module

public import GrassmannianEquidistribution.Paper.Section02.Disintegration.AreaProjection
public import GrassmannianEquidistribution.Paper.Section04.Proposition_4_3.FiberBound
import Mathlib.Probability.Kernel.MeasurableIntegral

/-!
# Second inequality and equality in the angular estimate of `prop:angular`

Use the intrinsic fibre Gram determinant to avoid joint measurability
assumptions about a choice of frame. Area is unnormalized.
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

open ProbabilityTheory Real

private theorem measurable_pair_integral {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (κ : Kernel X Y) [IsMarkovKernel κ] {F : Y → Y → ℝ}
    (hF : Measurable (Function.uncurry F)) :
    StronglyMeasurable (fun x ↦ ∫ v, ∫ w, F v w ∂κ x ∂κ x) := by
  apply StronglyMeasurable.integral_kernel_prod_right
  exact StronglyMeasurable.integral_kernel_prod_right'
    (κ := κ.comap Prod.fst measurable_fst)
    (hF.stronglyMeasurable.comp_measurable (measurable_fst.snd.prodMk measurable_snd))

namespace SmoothMetric

variable (g : SmoothMetric B M)

/-- Integral over area of the conditional double integral of |sin(θ−φ)|. -/
def angularEnergy (κ : Kernel M g.Sphere) : ℝ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  ∫ x, UnitTangent.meanSine (I := 𝓘(ℝ, B)) (κ x) ∂(g.area : Measure M)

theorem angularEnergy_admissible {μ : ProbabilityMeasure g.Sphere} (hμ : μ ∈ g.admissible) :
    g.angularEnergy (fiberKernel g.base μ) ≤ 2 / π * (g.area : Measure M).real univ ∧
      (2 / π * (g.area : Measure M).real univ ≤ g.angularEnergy (fiberKernel g.base μ) →
        μ = g.liouville) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  have : SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M) := g.sphereSecondCountable
  have := g.continuous_metric
  let κ := fiberKernel g.base μ
  have : IsMarkovKernel κ := fiberKernel_markov g.base μ
  let f (x : M) := UnitTangent.meanSine (I := 𝓘(ℝ, B)) (κ x)
  have h : ∀ᵐ x ∂(g.area : Measure M),
      f x ∈ Icc 0 (2 / π) ∧ (f x = 2 / π → κ x = (g.angular x : Measure g.Sphere)) := by
    filter_upwards [g.conditional_admissible hμ] with x hx
    exact UnitTangent.meanSine_bound_and_rigidity (I := 𝓘(ℝ, B)) x (κ x)
      (hx.2.2.mono fun _ hz ↦ hz.1) hx.2.1
  have hle : f ≤ᵐ[(g.area : Measure M)] (fun _ ↦ 2 / π) := h.mono fun _ hx ↦ hx.1.2
  have hm : StronglyMeasurable f := measurable_pair_integral κ
    (UnitTangent.measurable_absoluteSine (I := 𝓘(ℝ, B)) (M := M))
  have hi : Integrable f (g.area : Measure M) := by
    apply Integrable.of_bound hm.aestronglyMeasurable (2 / π)
    filter_upwards [h] with x hx
    rw [Real.norm_of_nonneg hx.1.1]
    exact hx.1.2
  have hc := integrable_const (μ := (g.area : Measure M)) (2 / π)
  have he : (∫ _ : M, 2 / π ∂(g.area : Measure M)) = 2 / π * (g.area : Measure M).real univ :=
    (integral_const _).trans (mul_comm _ _)
  rw [← he]
  have hu := integral_mono_ae hi hc hle
  refine ⟨hu, fun hge ↦ ProbabilityMeasure.toMeasure_injective ?_⟩
  rw [← g.disintegrate_admissible hμ]
  apply Measure.bind_congr_right
  rw [g.areaProbability_ae]
  filter_upwards [h, (integral_eq_iff_of_ae_le hi hc hle).mp (le_antisymm hu hge)] with x hx hx'
  exact hx.2 hx'

/-- The finite-measure version. The geometric crossing estimate and Crofton
identity suffice to supply the reverse inequality in the rigidity clause. -/
theorem angularEnergy_bound (ν : FiniteMeasure g.Sphere)
    (hf : ∀ t, (ν : Measure g.Sphere).map (g.flow t) = ν)
    (hr : (ν : Measure g.Sphere).map g.reverse = ν)
    (hp : (ν : Measure g.Sphere).map g.base = g.area) :
    ∃ κ : Kernel M g.Sphere, IsMarkovKernel κ ∧
      (g.area : Measure M).bind κ = (ν : Measure g.Sphere) ∧
      (∀ᵐ x ∂(g.area : Measure M), ∀ᵐ z ∂κ x, g.base z = x) ∧
      g.angularEnergy κ ≤ 2 / π * (g.area : Measure M).real univ ∧
      (2 / π * (g.area : Measure M).real univ ≤ g.angularEnergy κ →
        ν = g.unnormalizedLiouville) := by
  obtain ⟨μ, hμ, e, hd⟩ := g.exists_admissible_of_area_projection ν hf hr hp
  obtain ⟨hu, hrig⟩ := g.angularEnergy_admissible hμ
  refine ⟨fiberKernel g.base μ, fiberKernel_markov _ _, hd, ?_, hu, fun h ↦ ?_⟩
  · exact (g.conditional_admissible hμ).mono fun _ hx ↦ hx.2.2.mono fun _ hz ↦ hz.1
  · rw [e, hrig h]
    rfl

end SmoothMetric
end GrassmannianEquidistribution
