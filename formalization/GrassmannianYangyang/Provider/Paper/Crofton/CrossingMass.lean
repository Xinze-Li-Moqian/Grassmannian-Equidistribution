module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Prod

/-!
# Tonelli crossing-mass identity for `GE-S4-crofton`

Generic measure-theoretic Tonelli identity expressing the product measure `(τ₁.prod τ₂) S` of a
measurable crossing set `S ⊆ P₁ × P₂` in terms of the pushforward `((τ₁.prod volume).map F)` on
`W ×ˢ univ`, given an a.e. slice identity relating `τ₂ (Prod.mk c ⁻¹' S)` to the Lebesgue measure
of `{t : ℝ | (F (c, t)).1 ∈ W}`.
-/

public noncomputable section

open Filter MeasureTheory Set
open scoped ENNReal

namespace GrassmannianYangyang.Provider.Crofton

/-- Generic Tonelli crossing-mass identity: if for `τ₁`-a.e. `c`, the slice measure
`τ₂ (Prod.mk c ⁻¹' S)` equals `K * volume {t : ℝ | (F (c, t)).1 ∈ W}`, then
`(τ₁.prod τ₂) S = K * ((τ₁.prod volume).map F) (W ×ˢ univ)`. Works for all `SFinite` (in
particular `SigmaFinite`) measures `τ₁` and `τ₂`. -/
theorem crossingMass_eq
    {P₁ P₂ Y V : Type*} [MeasurableSpace P₁] [MeasurableSpace P₂]
    [MeasurableSpace Y] [MeasurableSpace V]
    {τ₁ : Measure P₁} {τ₂ : Measure P₂} [SFinite τ₁] [SFinite τ₂]
    {S : Set (P₁ × P₂)} (hS : MeasurableSet S)
    {F : P₁ × ℝ → Y × V} (hF : Measurable F)
    {W : Set Y} (hW : MeasurableSet W)
    {K : ℝ≥0∞}
    (hslice : ∀ᵐ c ∂τ₁, τ₂ (Prod.mk c ⁻¹' S) = K * volume {t : ℝ | (F (c, t)).1 ∈ W}) :
    (τ₁.prod τ₂) S = K * ((τ₁.prod (volume : Measure ℝ)).map F) (W ×ˢ (univ : Set V)) := by
  let T : Set (P₁ × ℝ) := F ⁻¹' (W ×ˢ (univ : Set V))
  have hT : MeasurableSet T := hF (hW.prod MeasurableSet.univ)
  have hT_slice (c : P₁) : Prod.mk c ⁻¹' T = {t : ℝ | (F (c, t)).1 ∈ W} := by
    ext t
    simp [T]
  calc (τ₁.prod τ₂) S
      = ∫⁻ c, τ₂ (Prod.mk c ⁻¹' S) ∂τ₁ := Measure.prod_apply hS
    _ = ∫⁻ c, K * volume {t : ℝ | (F (c, t)).1 ∈ W} ∂τ₁ := lintegral_congr_ae hslice
    _ = ∫⁻ c, K * (volume : Measure ℝ) (Prod.mk c ⁻¹' T) ∂τ₁ := by
          simp_rw [hT_slice]
    _ = K * ∫⁻ c, (volume : Measure ℝ) (Prod.mk c ⁻¹' T) ∂τ₁ :=
          lintegral_const_mul K (measurable_measure_prodMk_left hT)
    _ = K * (τ₁.prod (volume : Measure ℝ)) T := by
          rw [← Measure.prod_apply hT]
    _ = K * ((τ₁.prod (volume : Measure ℝ)).map F) (W ×ˢ (univ : Set V)) := by
          rw [Measure.map_apply hF (hW.prod MeasurableSet.univ)]

/-- Pointwise variant of `crossingMass_eq` when the slice identity holds for every `c : P₁`. -/
theorem crossingMass_eq_of_forall
    {P₁ P₂ Y V : Type*} [MeasurableSpace P₁] [MeasurableSpace P₂]
    [MeasurableSpace Y] [MeasurableSpace V]
    {τ₁ : Measure P₁} {τ₂ : Measure P₂} [SFinite τ₁] [SFinite τ₂]
    {S : Set (P₁ × P₂)} (hS : MeasurableSet S)
    {F : P₁ × ℝ → Y × V} (hF : Measurable F)
    {W : Set Y} (hW : MeasurableSet W)
    {K : ℝ≥0∞}
    (hslice : ∀ c : P₁, τ₂ (Prod.mk c ⁻¹' S) = K * volume {t : ℝ | (F (c, t)).1 ∈ W}) :
    (τ₁.prod τ₂) S = K * ((τ₁.prod (volume : Measure ℝ)).map F) (W ×ˢ (univ : Set V)) :=
  crossingMass_eq hS hF hW (Eventually.of_forall hslice)

/-- Variant of `crossingMass_eq` accepting a slice family `A : P₁ → Set ℝ` that agrees with
`{t : ℝ | (F (c, t)).1 ∈ W}` for `τ₁`-a.e. `c`. -/
theorem crossingMass_eq_of_slice_eq
    {P₁ P₂ Y V : Type*} [MeasurableSpace P₁] [MeasurableSpace P₂]
    [MeasurableSpace Y] [MeasurableSpace V]
    {τ₁ : Measure P₁} {τ₂ : Measure P₂} [SFinite τ₁] [SFinite τ₂]
    {S : Set (P₁ × P₂)} (hS : MeasurableSet S)
    {F : P₁ × ℝ → Y × V} (hF : Measurable F)
    {W : Set Y} (hW : MeasurableSet W)
    {K : ℝ≥0∞} {A : P₁ → Set ℝ}
    (hA : ∀ᵐ c ∂τ₁, A c = {t : ℝ | (F (c, t)).1 ∈ W})
    (hslice : ∀ᵐ c ∂τ₁, τ₂ (Prod.mk c ⁻¹' S) = K * volume (A c)) :
    (τ₁.prod τ₂) S = K * ((τ₁.prod (volume : Measure ℝ)).map F) (W ×ˢ (univ : Set V)) := by
  refine crossingMass_eq hS hF hW ?_
  filter_upwards [hA, hslice] with c hc hsc
  rw [hsc, hc]

end GrassmannianYangyang.Provider.Crofton
