module

public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis

@[expose] public section

open MeasureTheory Set
open scoped ENNReal

namespace Grassmannian

noncomputable section

variable {L Y ι : Type*} [MeasurableSpace L] [MeasurableSpace Y] [Fintype ι]

/-- The measure obtained by putting Lebesgue time on every branch of a
geodesic-current suspension. -/
def currentSuspension (α : Measure L) (c : ι → L × ℝ → Y) : Measure Y :=
  ∑ i, (α.prod volume).map (c i)

theorem lintegral_currentSuspension (α : Measure L) [SFinite α]
    (c : ι → L × ℝ → Y) (hc : ∀ i, Measurable (c i))
    (f : Y → ℝ≥0∞) (hf : Measurable f) :
    ∫⁻ y, f y ∂currentSuspension α c =
      ∫⁻ l, ∑ i, ∫⁻ t, f (c i (l, t)) ∂volume ∂α := by
  classical
  let F (i : ι) (l : L) := ∫⁻ t, f (c i (l, t)) ∂volume
  have hF (i : ι) : Measurable (F i) :=
    Measurable.lintegral_prod_right' (hf.comp (hc i))
  change (∫⁻ y, f y ∂currentSuspension α c) = ∫⁻ l, ∑ i, F i l ∂α
  rw [currentSuspension, lintegral_finsetSum_measure,
    lintegral_finsetSum (μ := α) Finset.univ (f := F) (fun i _ ↦ hF i)]
  apply Finset.sum_congr rfl
  intro i _
  rw [lintegral_map hf (hc i)]
  exact lintegral_prod _ (hf.comp (hc i)).aemeasurable

/-- A fiberwise relabeling and translation in time preserves the suspended
measure if it preserves the transverse measure. The relabeling and translation
can be chosen separately on each fiber. -/
theorem currentSuspension_map_eq (α : Measure L) [SFinite α]
    (c : ι → L × ℝ → Y) (hc : ∀ i, Measurable (c i))
    {A : Y → Y} {m : L → L} (hA : Measurable A) (hm : MeasurePreserving m α α)
    (h : ∀ l : L, ∃ (e : ι ≃ ι) (s : ι → ℝ),
      ∀ i t, A (c i (l, t)) = c (e i) (m l, t + s i)) :
    (currentSuspension α c).map A = currentSuspension α c := by
  classical
  apply Measure.ext
  intro U hU
  have htest : Measurable (U.indicator fun _ : Y ↦ (1 : ℝ≥0∞)) :=
    measurable_const.indicator hU
  have hmeas (ν : Measure Y) :
      (∫⁻ y, (U.indicator fun _ : Y ↦ (1 : ℝ≥0∞)) y ∂ν) = ν U := by
    rw [lintegral_indicator hU, lintegral_const, one_mul, Measure.restrict_apply_univ]
  rw [← hmeas, ← hmeas, lintegral_map htest hA]
  change (∫⁻ y, ((U.indicator (fun _ : Y ↦ (1 : ℝ≥0∞))) ∘ A) y ∂currentSuspension α c) = _
  rw [lintegral_currentSuspension α c hc _ (htest.comp hA), lintegral_currentSuspension α c hc _ htest]
  let F (l : L) := ∑ i, ∫⁻ t, U.indicator (fun _ : Y ↦ (1 : ℝ≥0∞)) (c i (l, t)) ∂volume
  have hF : Measurable F :=
    Finset.measurable_sum _ (fun i _ ↦ Measurable.lintegral_prod_right' (htest.comp (hc i)))
  have heq (l : L) : (∑ i, ∫⁻ t, U.indicator (fun _ : Y ↦ (1 : ℝ≥0∞))
      (A (c i (l, t))) ∂volume) = F (m l) := by
    obtain ⟨e, s, hs⟩ := h l
    simp_rw [hs]
    have hchange (i : ι) :
        (∫⁻ t, U.indicator (fun _ : Y ↦ (1 : ℝ≥0∞))
          (c (e i) (m l, t + s i)) ∂volume) =
        ∫⁻ t, U.indicator (fun _ : Y ↦ (1 : ℝ≥0∞)) (c (e i) (m l, t)) ∂volume := by
      let f (t : ℝ) := U.indicator (fun _ : Y ↦ (1 : ℝ≥0∞)) (c (e i) (m l, t))
      have hf : Measurable f := htest.comp ((hc _).comp (measurable_const.prodMk measurable_id))
      exact (measurePreserving_add_right volume (s i)).lintegral_comp hf
    simp_rw [hchange]
    exact e.sum_comp (fun j ↦ ∫⁻ t, U.indicator (fun _ : Y ↦ (1 : ℝ≥0∞)) (c j (m l, t)) ∂volume)
  calc
    _ = ∫⁻ l, F (m l) ∂α := lintegral_congr heq
    _ = _ := hm.lintegral_comp hF

/-- A time cutoff of unit integral recovers the transverse test integral
from the suspended measure, with one contribution for each branch. -/
theorem integral_currentSuspension_transverse (α : Measure L) [SFinite α]
    (c : ι → L × ℝ → Y) (hc : ∀ i, Measurable (c i))
    {f : L → ℝ} (hf : Integrable f α) {ρ : ℝ → ℝ} (hρ : Integrable ρ volume)
    (hρint : ∫ t, ρ t ∂volume = 1)
    {F : Y → ℝ} (hF : Measurable F) (hcomp : ∀ i l t, F (c i (l, t)) = f l * ρ t) :
    ∫ y, F y ∂currentSuspension α c = Fintype.card ι * ∫ l, f l ∂α := by
  classical
  have heq (i : ι) : (fun z ↦ F (c i z)) = fun z ↦ f z.1 * ρ z.2 :=
    funext (fun z ↦ hcomp i z.1 z.2)
  have hi (i : ι) : Integrable F ((α.prod volume).map (c i)) := by
    rw [integrable_map_measure hF.aestronglyMeasurable (hc i).aemeasurable]
    change Integrable (fun z ↦ F (c i z)) _
    rw [heq]
    exact hf.mul_prod hρ
  rw [currentSuspension, integral_finsetSum_measure (fun i _ ↦ hi i)]
  have hterm (i : ι) : (∫ y, F y ∂((α.prod volume).map (c i))) = ∫ l, f l ∂α := by
    rw [integral_map (hc i).aemeasurable hF.aestronglyMeasurable, heq, integral_prod_mul, hρint, mul_one]
  simp only [hterm, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-- Compact sets of the suspension can only see compact transverse sets and
bounded time intervals. -/
theorem currentSuspension_isFiniteMeasureOnCompacts
    [TopologicalSpace L] [TopologicalSpace Y] [T2Space Y] [BorelSpace Y]
    (α : Measure L) [SFinite α] [IsFiniteMeasureOnCompacts α]
    (c : ι → L × ℝ → Y) (hc : ∀ i, Measurable (c i))
    (p : Y → L) (hp : Continuous p) (t : Y → ℝ) (ht : Continuous t)
    (hp_c : ∀ i z, p (c i z) = z.1) (ht_c : ∀ i z, t (c i z) = z.2) :
    IsFiniteMeasureOnCompacts (currentSuspension α c) := by
  classical
  constructor
  intro K hK
  rw [currentSuspension, sum_apply]
  apply ENNReal.sum_lt_top.mpr
  intro i _
  rw [Measure.map_apply (hc i) hK.isClosed.measurableSet]
  have hs : c i ⁻¹' K ⊆ (p '' K) ×ˢ (t '' K) := fun z hz ↦
    show z.1 ∈ p '' K ∧ z.2 ∈ t '' K from
    ⟨⟨c i z, hz, hp_c i z⟩, ⟨c i z, hz, ht_c i z⟩⟩
  refine (measure_mono hs).trans_lt ?_
  rw [Measure.prod_prod]
  exact ENNReal.mul_lt_top (hK.image hp).measure_lt_top (hK.image ht).measure_lt_top

end

end Grassmannian
