module

public import Grassmannian.Geometry.GeodesicCurrents.FrameSection
public import Grassmannian.Geometry.GeodesicCurrents.FrameSuspension
public import Grassmannian.Geometry.GeodesicCurrents.KleinFrameDeck

@[expose] public noncomputable section

open MeasureTheory Set
open scoped ENNReal NNReal Topology

namespace Grassmannian.Surfaces.Measures

open ClosingMatrix

/-- The invariant law upstairs obtained by putting Lebesgue time on each
of the four lifts of the unordered line of a frame. -/
def kleinFrameMeasure (α : Measure KleinLine) : Measure Frame :=
  currentSuspension α frameChart

theorem kleinFrameMeasure_finiteOnCompacts (α : Measure KleinLine) [SFinite α]
    [IsFiniteMeasureOnCompacts α] : IsFiniteMeasureOnCompacts (kleinFrameMeasure α) :=
  currentSuspension_isFiniteMeasureOnCompacts α frameChart measurable_frameChart
    frameLine continuous_frameLine frameTime continuous_frameTime
    frameLine_frameChart frameTime_frameChart

theorem frameMeasurePreserving_translation (α : Measure KleinLine) [SFinite α] (t : ℝ) :
    MeasurePreserving (fun g : Frame ↦ g * frameTranslation t) (kleinFrameMeasure α)
      (kleinFrameMeasure α) where
  measurable := measurable_id.mul_const _
  map_eq := by
    apply currentSuspension_map_eq α frameChart measurable_frameChart (measurable_id.mul_const _)
      (MeasurePreserving.id α)
    intro l
    refine ⟨Equiv.refl _, fun _ ↦ t, fun i s ↦ ?_⟩
    change (branchBase l i * frameTranslation s) * frameTranslation t =
      branchBase l i * frameTranslation (s + t)
    rw [frameTranslation_mul, mul_assoc]

theorem left_multiplication_relabels_frameBranches {a : KleinLine ≃ₜ KleinLine} (g : Frame)
    (hg : ∀ h, frameLine (g * h) = a (frameLine h)) (l : KleinLine) :
    ∃ (e : FrameBranch ≃ FrameBranch) (s : FrameBranch → ℝ),
      ∀ i t, g * frameChart i (l, t) = frameChart (e i) (a l, t + s i) := by
  let b i := g * branchBase l i
  let N i := timeZeroFrame (b i)
  have hline (i) : frameLine (N i) = a l := by
    rw [show frameLine (N i) = frameLine (b i) from frameLine_timeZero _]
    change frameLine (g * branchBase l i) = a l
    rw [hg, frameLine_branchBase]
  choose j hj using fun i ↦ exists_branchBase_eq_of_line (N i) (a l) (hline i) (frameTime_timeZero _)
  have hji : Function.Injective j := by
    intro i₁ i₂ he
    have hN : N i₁ = N i₂ := (hj i₁).symm.trans ((congrArg (branchBase (a l)) he).trans (hj i₂))
    have hmul : branchBase l i₁ * frameTranslation (-frameTime (b i₁)) =
        branchBase l i₂ * frameTranslation (-frameTime (b i₂)) := by
      apply mul_left_cancel (a := g)
      simpa only [N, b, timeZeroFrame, mul_assoc] using hN
    have hB := congrArg timeZeroFrame hmul
    rw [timeZero_translate, timeZero_translate] at hB
    apply branchBase_injective l
    simpa [timeZeroFrame, frameTime_branchBase, frameTranslation_zero] using hB
  let e := Equiv.ofBijective j (Finite.injective_iff_bijective.mp hji)
  refine ⟨e, fun i ↦ frameTime (b i), ?_⟩
  intro i t
  change (g * (branchBase l i * frameTranslation t)) =
    branchBase (a l) (j i) * frameTranslation (t + frameTime (b i))
  rw [hj, add_comm t, frameTranslation_mul]
  change _ = timeZeroFrame (b i) * (frameTranslation (frameTime (b i)) * frameTranslation t)
  rw [← mul_assoc (timeZeroFrame (b i)), timeZero_recover]
  exact (mul_assoc _ _ _).symm

theorem frameMeasurePreserving_left {a : KleinLine ≃ₜ KleinLine} (g : Frame)
    (hg : ∀ h, frameLine (g * h) = a (frameLine h))
    (α : Measure KleinLine) [SFinite α] (hα : α.map a = α) :
    MeasurePreserving (fun h : Frame ↦ g * h) (kleinFrameMeasure α) (kleinFrameMeasure α) :=
  ⟨measurable_const.mul measurable_id,
    currentSuspension_map_eq α frameChart measurable_frameChart (measurable_const.mul measurable_id)
      ⟨a.continuous.measurable, hα⟩ (left_multiplication_relabels_frameBranches g hg)⟩

variable {Γ : Type*} [Group Γ]

theorem frameMeasure_deck_invariant (D : Γ →* (Disk ≃ₜ Disk))
    (a : Γ →* (KleinLine ≃ₜ KleinLine))
    (hon : ∀ b l x, onLine (a b l) (D b x) ↔ onLine l x)
    (α : Measure KleinLine) [SFinite α] (hα : ∀ b, α.map (a b) = α) :
    SMulInvariantMeasure (frameDeck D) Frame (kleinFrameMeasure α) := by
  constructor
  intro g S hS
  have h := frameMeasurePreserving_left g.val
    (frameDeck_line D a hon g) α (hα (frameDeckLabel D g))
  exact h.measure_preimage hS.nullMeasurableSet

set_option maxHeartbeats 800000 in
/-- Restricting the upstairs law to a Borel transversal defines the finite
flow-invariant law used to integrate periodized tests. -/
theorem frameMeasurePreserving_quotientFlow (Λ : Subgroup Frame) [Countable Λ]
    {D : Set Frame} (hD : MeasurableSet D)
    (htrans : ∀ x, ∃! g : Frame, g ∈ D ∧ frameQuotientMk Λ g = x)
    (α : Measure KleinLine) [SFinite α] [SMulInvariantMeasure Λ Frame (kleinFrameMeasure α)] (t : ℝ) :
    MeasurePreserving (quotientFrameFlow Λ t)
      (((kleinFrameMeasure α).restrict D).map (frameQuotientMk Λ))
      (((kleinFrameMeasure α).restrict D).map (frameQuotientMk Λ)) := by
  have hc : Continuous (quotientFrameFlow Λ t) :=
    continuous_frameRight_apply Λ (frameTranslation t)
  refine ⟨hc.measurable, ?_⟩
  let e := (Homeomorph.mulRight (frameTranslation t)).toMeasurableEquiv
  have he : MeasurePreserving e (kleinFrameMeasure α) (kleinFrameMeasure α) :=
    frameMeasurePreserving_translation α t
  apply map_transversal_measure_eq_of_commute (G := Λ) (μ := kleinFrameMeasure α)
    hD (continuous_frameQuotientMk Λ).measurable
    (fun g x ↦ (frameQuotientMk_eq_iff Λ _ _).mpr ⟨g, rfl⟩) ?_ ?_ e he ?_ hc.measurable
    (fun x ↦ (quotientFrameFlow_mk Λ x t).symm)
  · intro g a b h
    exact Subtype.ext (mul_right_cancel h)
  · intro g
    obtain ⟨x, ⟨hx, heq⟩, hu⟩ := htrans (frameQuotientMk Λ g)
    simp_rw [frameQuotientMk_eq_iff] at heq hu
    exact ⟨x, ⟨hx, heq⟩, hu⟩
  · intro g x
    exact mul_assoc _ _ _

end Grassmannian.Surfaces.Measures
