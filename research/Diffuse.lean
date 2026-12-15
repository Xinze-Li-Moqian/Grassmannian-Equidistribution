import Grassmannian.Geometry.GeodesicCurrents.GeodesicCurrent
import Mathlib.MeasureTheory.Measure.Typeclasses.NullSingletonClass
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-! Fixed-current continuity for a diffuse crossing measure.
This experiment treats a bounded Borel crossing kernel supported on a compact
product. The geometric kernel construction, its representation of intersection,
and diffuseness of the Liouville current remain separate obligations. -/

open Filter MeasureTheory Set
open scoped CompactlySupported Topology

namespace Grassmannian.Surfaces

theorem vague_integral_of_diffuse_kernel {X : Type*} [TopologicalSpace X] [T2Space X]
    [FirstCountableTopology X] [MeasurableSpace X] [BorelSpace X]
    {ν : Measure X} [NullSingletonClass ν] [IsFiniteMeasureOnCompacts ν]
    {K : Set X} (hc : IsCompact K) {C : ℝ} {k : X → X → ℝ}
    (hm : ∀ x, Measurable (k x)) (hb : ∀ x y, ‖k x y‖ ≤ C)
    (hs : ∀ x y, k x y ≠ 0 → x ∈ K ∧ y ∈ K)
    (hoff : ∀ x y, y ≠ x → ContinuousAt (fun z ↦ k z y) x) :
    ∀ {ι : Type*} {p : Filter ι} {μ : ι → Measure X} {α : Measure X},
      (∀ f : X →C_c ℝ, Tendsto (fun i ↦ ∫ x, f x ∂μ i) p (𝓝 (∫ x, f x ∂α))) →
      Tendsto (fun i ↦ ∫ x, ∫ y, k x y ∂ν ∂μ i) p (𝓝 (∫ x, ∫ y, k x y ∂ν ∂α)) := by
  let F := fun x ↦ ∫ y, k x y ∂ν
  have hcont : Continuous F := by
    rw [continuous_iff_continuousAt]
    intro x
    refine continuousAt_of_dominated (F := k) (bound := K.indicator fun _ ↦ C)
      (Eventually.of_forall fun z ↦ (hm z).aestronglyMeasurable)
      (Eventually.of_forall fun z ↦ Eventually.of_forall fun y ↦ ?_)
      ((integrableOn_const hc.measure_ne_top).integrable_indicator hc.measurableSet) ?_
    · by_cases hy : y ∈ K
      · rw [indicator_of_mem hy]
        exact hb z y
      · have hz : k z y = 0 := Classical.byContradiction fun h ↦ hy (hs z y h).2
        simp [hy, hz]
    · filter_upwards [ν.ae_ne x] with y hy using hoff x y hy
  have hsupport : HasCompactSupport F := by
    refine HasCompactSupport.of_support_subset_isCompact hc fun x hx ↦ ?_
    by_contra hn
    have hz (y : X) : k x y = 0 := Classical.byContradiction fun h ↦ hn (hs x y h).1
    exact hx (by simp [F, hz])
  intro ι p μ α h
  exact h ⟨⟨F, hcont⟩, hsupport⟩

#print axioms vague_integral_of_diffuse_kernel
end Grassmannian.Surfaces
