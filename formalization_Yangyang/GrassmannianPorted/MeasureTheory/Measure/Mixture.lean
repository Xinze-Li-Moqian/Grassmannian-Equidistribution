-- Ported from formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Mixture.lean (last changed 7f9e95840, sha256 6ad9b1698ae0249a34bc99edde3a975d6dd08b9dd42ad7acca4cd6b88ce8513e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import Mathlib.MeasureTheory.Measure.Support
import TauCeti.MeasureTheory.Measure.ProbabilityMeasure.Borel
import TauCeti.MeasureTheory.Measure.Portmanteau
import TauCeti.MeasureTheory.Integral.Bind

/-!
# Continuous families of conditional laws

A mixture over a full-support probability has full support if the
supports of the conditional measures cover the total space.
-/

@[expose] public noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {X Y Z : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
  [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [HasOuterApproxClosed Y]
  (a : ProbabilityMeasure X) (K : C(X, ProbabilityMeasure Y))

theorem measurable_conditional_law : Measurable (fun x ↦ (K x : Measure Y)) :=
  measurable_subtypeVal.comp K.continuous.measurable_probabilityMeasure

def mixture : ProbabilityMeasure Y :=
  ⟨(a : Measure X).bind (fun x ↦ (K x : Measure Y)),
    isProbabilityMeasure_bind (measurable_conditional_law K).aemeasurable
      (Eventually.of_forall fun x ↦ (K x).property)⟩

theorem integral_mixture [CompactSpace Y] (H : C(Y, ℝ)) :
    ∫ y, H y ∂(mixture a K : Measure Y) =
      ∫ x, ∫ y, H y ∂(K x : Measure Y) ∂(a : Measure X) :=
  Measure.integral_bind (measurable_conditional_law K).aemeasurable
    (H.continuous.integrable_of_hasCompactSupport (μ := (mixture a K : Measure Y))
      (HasCompactSupport.of_compactSpace _))

theorem map_mixture [MeasurableSpace Z] {q : Y → Z} (hq : Measurable q) :
    ((mixture a K).map q : Measure Z) =
      (a : Measure X).bind (fun x ↦ ((K x).map q : Measure Z)) :=
  Measure.map_bind (measurable_conditional_law K).aemeasurable hq.aemeasurable

theorem mixture_projection (π : C(Y, X))
    (hp : ∀ x, ((K x).map π : Measure X) = Measure.dirac x) :
    (mixture a K).map π = a := by
  apply ProbabilityMeasure.toMeasure_injective
  rw [map_mixture a K π.continuous.measurable, funext hp, Measure.bind_dirac]

theorem mixture_invariant (R : C(Y, Y)) (hr : ∀ x, (K x).map R = K x) :
    (mixture a K).map R = mixture a K := by
  apply ProbabilityMeasure.toMeasure_injective
  rw [map_mixture a K R.continuous.measurable]
  simp_rw [hr]
  rfl

theorem mixture_open_pos [Measure.IsOpenPosMeasure (a : Measure X)]
    (hs : ∀ y, ∃ x, y ∈ (K x : Measure Y).support) :
    Measure.IsOpenPosMeasure (mixture a K : Measure Y) := by
  constructor
  rintro U hU ⟨y, hy⟩ hzero
  obtain ⟨x, hx⟩ := hs y
  have hp := ProbabilityMeasure.eventually_measure_pos_of_tendsto_of_mem_support
    (K.continuous.tendsto x) hx (hU.mem_nhds hy)
  have ha : ∀ᵐ y ∂(mixture a K : Measure Y), y ∉ U := by
    simpa only [ae_iff, not_not, ofPred_mem_eq] using hzero
  have hb := Measure.ae_ae_of_ae_bind (m := (a : Measure X))
    (measurable_conditional_law K).aemeasurable ha
  have hn : (a : Measure X) {b | 0 < (K b : Measure Y) U} ≠ 0 :=
    (Measure.measure_pos_of_mem_nhds _ hp).ne'
  apply hn
  have hz : ∀ᵐ b ∂(a : Measure X), ¬ 0 < (K b : Measure Y) U := by
    filter_upwards [hb] with b hb'
    simpa only [ae_iff, not_not, ofPred_mem_eq, not_lt, nonpos_iff_eq_zero] using hb'
  simpa only [not_not] using ae_iff.mp hz

end GrassmannianEquidistribution
