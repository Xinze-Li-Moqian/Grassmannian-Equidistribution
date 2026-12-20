module

public import Grassmannian.Analysis.Calculus.CriticalSelection.Null
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# A secant estimate for continuous selections of critical values

If every interior value admits one critical representation with parameter
derivative bounded above, the same bound holds for the endpoint slope. The
selection need only be continuous, with no differentiable choice of critical
points. The models of the countably many representations can have different
dimensions.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set
open scoped Topology ContDiff

namespace Grassmannian.CriticalSelection

variable {a b c : ℝ} {w : ℝ → ℝ}

/-- Every strictly intermediate level is attained at an interior record time. -/
private theorem exists_record_time (hab : a < b) (hw : ContinuousOn w (Icc a b))
    {y : ℝ} (hy : y ∈ Ioo (w a) (w b)) :
    ∃ t ∈ Ioo a b, w t = y ∧ ∀ s ∈ Icc a t, w s ≤ w t := by
  let S : Set (Icc a b) := {t | w t = y}
  have hS : IsClosed S := isClosed_eq (continuousOn_iff_continuous_domRestrict.mp hw)
    continuous_const
  obtain ⟨t₀, ht₀, ht₀y⟩ := intermediate_value_Ioo hab.le hw hy
  have hne : S.Nonempty := ⟨⟨t₀, Ioo_subset_Icc_self ht₀⟩, ht₀y⟩
  obtain ⟨t, ht, htmin⟩ := hS.isCompact.exists_isMinOn hne continuous_subtypeVal.continuousOn
  have he : w t = y := ht
  have hat : a < (t : ℝ) := t.property.1.lt_of_ne fun h ↦ hy.1.ne ((congrArg w h).trans he)
  have htb : (t : ℝ) < b := t.property.2.lt_of_ne fun h ↦ hy.2.ne (he.symm.trans (congrArg w h))
  refine ⟨t, ⟨hat, htb⟩, he, ?_⟩
  intro s hs
  rw [he]
  by_contra! hs'
  obtain ⟨r, hr, hr'⟩ := intermediate_value_Ioo hs.1
    (hw.mono (Icc_subset_Icc_right (hs.2.trans htb.le))) (show y ∈ Ioo (w a) (w s) from ⟨hy.1, hs'⟩)
  have hrb := hr.2.trans_le (hs.2.trans htb.le)
  have hrt : (t : ℝ) ≤ r := htmin (show (⟨r, hr.1.le, hrb.le⟩ : Icc a b) ∈ S from hr')
  exact (hr.2.trans_le hs.2).not_ge hrt

variable {ι : Type*} [Countable ι] {D : ι → Type*}
  [∀ i, NormedAddCommGroup (D i)] [∀ i, NormedSpace ℝ (D i)] [∀ i, FiniteDimensional ℝ (D i)]
  {τ : ∀ i, D i →L[ℝ] ℝ} {A : ∀ i, D i → ℝ}

/-- A continuous selection with strictly descending critical representations
cannot increase between its endpoints. -/
theorem endpoint_le_of_descending (hab : a < b) (hw : ContinuousOn w (Icc a b))
    (h : ∀ t ∈ Ioo a b, ∃ i, ∃ x : D i, ContDiffAt ℝ ∞ (A i) x ∧
      τ i x = t ∧ A i x = w t ∧ Descending (A i) (τ i) x) :
    w b ≤ w a := by
  let S := fun i ↦ {x : D i | ContDiffAt ℝ ∞ (A i) x ∧
    τ i x ∈ Ioo a b ∧ A i x = w (τ i x) ∧ Descending (A i) (τ i) x ∧
    ∀ s ∈ Icc a (τ i x), w s ≤ w (τ i x)}
  have hnull (i) : volume (A i '' S i) = 0 := by
    refine image_null_of_descendingAt (τ := τ i) (fun _ hx ↦ hx.1) (fun _ hx ↦ hx.2.2.2.1) ?_
    intro x hx y hy hxy
    rw [hx.2.2.1, hy.2.2.1]
    exact hy.2.2.2.2 _ ⟨hx.2.1.1.le, hxy⟩
  have hsub : Ioo (w a) (w b) ⊆ ⋃ i, A i '' S i := by
    intro y hy
    obtain ⟨t, ht, he, hrecord⟩ := exists_record_time hab hw hy
    obtain ⟨i, x, hA, hτ, hx, hd⟩ := h t ht
    refine mem_iUnion.mpr ⟨i, x, ?_, hx.trans he⟩
    exact ⟨hA, hτ.symm ▸ ht, hx.trans (congrArg w hτ.symm), hd, by rwa [hτ]⟩
  have hz := measure_mono_null hsub (measure_iUnion_null hnull)
  rwa [Real.volume_Ioo, ENNReal.ofReal_eq_zero, sub_nonpos] at hz

/-- Endpoint slope bound for a countable family of smooth critical representations.
The bound is required for just one representation at each interior parameter. -/
theorem secant_le_of_critical_selection (hab : a < b) (hw : ContinuousOn w (Icc a b))
    (h : ∀ t ∈ Ioo a b, ∃ i, ∃ x : D i, ContDiffAt ℝ ∞ (A i) x ∧ τ i x = t ∧
      A i x = w t ∧ ∃ d ≤ c, ∀ v, fderiv ℝ (A i) x v = d * τ i v) :
    w b - w a ≤ c * (b - a) := by
  by_contra! hlt
  obtain ⟨c', hc, hc'⟩ := exists_between ((lt_div_iff₀ (sub_pos.mpr hab)).mpr hlt)
  have hv : ContinuousOn (fun t ↦ w t - c' * t) (Icc a b) :=
    hw.sub (continuousOn_const.mul continuousOn_id)
  let B : ∀ i, D i → ℝ := fun i x ↦ A i x - c' * τ i x
  have hle : w b - c' * b ≤ w a - c' * a := by
    apply endpoint_le_of_descending (τ := τ) (A := B) hab hv
    intro t ht
    obtain ⟨i, x, hA, hτ, he, d, hd, he'⟩ := h t ht
    refine ⟨i, x, hA.sub (contDiffAt_const.mul (τ i).contDiff.contDiffAt),
      hτ, by simp [B, he, hτ], d - c', sub_neg.mpr (hd.trans_lt hc), fun v ↦ ?_⟩
    have hdiff : HasFDerivAt (B i) (fderiv ℝ (A i) x - c' • τ i) x :=
      (hA.differentiableAt (by simp)).hasFDerivAt.sub ((τ i).hasFDerivAt.const_mul c')
    rw [hdiff.fderiv]
    change fderiv ℝ (A i) x v - c' * τ i v = _
    rw [he', sub_mul]
  have hs := (lt_div_iff₀ (sub_pos.mpr hab)).mp hc'
  linarith

end Grassmannian.CriticalSelection
