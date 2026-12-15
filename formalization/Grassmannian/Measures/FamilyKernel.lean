module

public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import TauCeti.MeasureTheory.Measure.ProbabilityMeasure.Borel
public import Mathlib.Probability.Kernel.Composition.MapComap
public import Mathlib.Probability.Kernel.Composition.IntegralCompProd
public import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
public import TauCeti.MeasureTheory.Integral.Bind

/-! Local disintegration after a measurable change of the fibre parameter. -/

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory Set
namespace Grassmannian

/-- Push a measurable family of probabilities forward by a parametrization
that can depend on the base. -/
def pushKernel {X T Y : Type*} [MeasurableSpace X] [MeasurableSpace T]
    [MeasurableSpace Y] (κ : X → ProbabilityMeasure T) (hκ : Measurable κ)
    (r : X × T → Y) : Kernel X Y :=
  (Kernel.id ×ₖ (⟨fun x ↦ (κ x).toMeasure, measurable_subtypeVal.comp hκ⟩ :
    Kernel X T)).map r

theorem pushKernel_apply {X T Y : Type*}
    [MeasurableSpace X] [MeasurableSpace T] [MeasurableSpace Y]
    (κ : X → ProbabilityMeasure T) (hκ : Measurable κ) {r : X × T → Y} (hr : Measurable r)
    (x : X) : pushKernel κ hκ r x = (κ x).toMeasure.map (fun t ↦ r (x, t)) := by
  unfold pushKernel
  let η : Kernel X T := ⟨fun x ↦ (κ x).toMeasure, measurable_subtypeVal.comp hκ⟩
  let _ : IsMarkovKernel η := ⟨fun x ↦ (κ x).prop⟩
  ext A hA
  change ((Kernel.id ×ₖ η).map r) x A = _
  have hx : Measurable (fun t ↦ r (x, t)) := hr.comp measurable_prodMk_left
  rw [Kernel.map_apply' _ hr _ hA, Kernel.id_prod_apply' _ _ (hr hA), Measure.map_apply hx hA]
  rfl

theorem pushKernel_markov {X T Y : Type*}
    [MeasurableSpace X] [MeasurableSpace T] [MeasurableSpace Y]
    (κ : X → ProbabilityMeasure T) (hκ : Measurable κ) {r : X × T → Y}
    (hr : Measurable r) : IsMarkovKernel (pushKernel κ hκ r) := by
  constructor
  intro x
  rw [pushKernel_apply κ hκ hr x]
  exact (Measure.isProbabilityMeasure_map_iff
    (hr.comp measurable_prodMk_left).aemeasurable).mpr inferInstance

/-- The restricted binding law follows from equality on continuous real
tests, for the whole Borel sigma-algebra. -/
theorem bind_restrict_of_continuous {X T Y : Type*} [MeasurableSpace X] [MeasurableSpace T]
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
    [HasOuterApproxClosed Y] (m : Measure X) [IsFiniteMeasure m]
    (μ : Measure Y) [IsFiniteMeasure μ] {U : Set X} (hU : MeasurableSet U)
    (base : Y → X) (κ : X → ProbabilityMeasure T) (hκ : Measurable κ)
    {r : X × T → Y} (hr : Measurable r) (r₀ : X → T → Y)
    (hrr : ∀ x ∈ U, ∀ t, r (x, t) = r₀ x t)
    (hlaw : ∀ f : C(Y, ℝ),
      (∫ y in base ⁻¹' U, f y ∂μ) =
        ∫ x in U, (∫ t, f (r₀ x t) ∂(κ x).toMeasure) ∂m) :
    (m.restrict U).bind (pushKernel κ hκ r) = μ.restrict (base ⁻¹' U) := by
  let η := pushKernel κ hκ r
  let _ : IsMarkovKernel η := pushKernel_markov κ hκ hr
  change (m.restrict U).bind η = _
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  rw [Measure.integral_bind η.aemeasurable
    (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  have ht := hlaw f.toContinuousMap
  change (∫ y in base ⁻¹' U, f y ∂μ) =
    ∫ x in U, (∫ t, f (r₀ x t) ∂(κ x).toMeasure) ∂m at ht
  rw [ht]
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem hU] with x hx
  change ∫ y, f y ∂η x = _
  have hrx : Measurable (fun t ↦ r (x, t)) := hr.comp measurable_prodMk_left
  rw [pushKernel_apply κ hκ hr x,
    integral_map hrx.aemeasurable f.continuous.aestronglyMeasurable]
  simp only [hrr x hx]

end Grassmannian
