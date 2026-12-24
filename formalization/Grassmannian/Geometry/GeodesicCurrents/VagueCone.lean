module

public import Mathlib.Analysis.LocallyConvex.Separation
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real
public import Mathlib.Topology.ContinuousMap.CompactlySupported
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Tactic

@[expose] public section

open Filter Set MeasureTheory
open scoped CompactlySupported Topology ENNReal NNReal

namespace Grassmannian

/-- Positive finite combinations of orbit tests approximate a vector of
current tests once every separating test that is positive on the orbits is
positive on the current. -/
theorem mem_closure_positive_test_combinations {X L ι : Type*} [Nonempty L] [Fintype ι]
    [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    (α : Measure X) (leaf : L → Measure X)
    [IsFiniteMeasureOnCompacts α] [∀ l, IsFiniteMeasureOnCompacts (leaf l)]
    (tests : ι → X →C_c ℝ)
    (hpos : ∀ f : X →C_c ℝ, (∀ l, 0 ≤ ∫ x, f x ∂leaf l) → 0 ≤ ∫ x, f x ∂α) :
    (fun i ↦ ∫ x, tests i x ∂α) ∈ closure
      {z : ι → ℝ | ∃ (n : ℕ) (w : Fin (n + 1) → ℝ≥0) (l : Fin (n + 1) → L),
        (∀ i, 0 < w i) ∧ z = ∑ j, (w j : ℝ) • (fun i ↦ ∫ x, tests i x ∂leaf (l j))} := by
  classical
  let v (l : L) (i : ι) := ∫ x, tests i x ∂leaf l
  let q (i : ι) := ∫ x, tests i x ∂α
  let S := {z : ι → ℝ | ∃ (n : ℕ) (w : Fin (n + 1) → ℝ≥0) (l : Fin (n + 1) → L),
        (∀ i, 0 < w i) ∧ z = ∑ j, (w j : ℝ) • v (l j)}
  have hsing (l : L) {t : ℝ} (ht : 0 < t) : t • v l ∈ S := by
    exact ⟨0, fun _ ↦ Real.toNNReal t, fun _ ↦ l, fun _ ↦ Real.toNNReal_pos.mpr ht,
      by simp [Real.coe_toNNReal _ ht.le]⟩
  have hconv : Convex ℝ S := by
    intro u hu z hz a b ha hb hab
    rcases ha.eq_or_lt with rfl | ha
    · have : b = 1 := by simpa using hab
      simpa [this] using hz
    rcases hb.eq_or_lt with rfl | hb
    · have : a = 1 := by simpa using hab
      simpa [this] using hu
    obtain ⟨n, w, l, hw, rfl⟩ := hu
    obtain ⟨m, w', l', hw', rfl⟩ := hz
    let W : Fin ((n + 1) + (m + 1)) → ℝ≥0 :=
      Fin.addCases (fun i ↦ Real.toNNReal a * w i) (fun i ↦ Real.toNNReal b * w' i)
    let Z : Fin ((n + 1) + (m + 1)) → L := Fin.addCases l l'
    refine ⟨(n + 1) + m, W, Z, ?_, ?_⟩
    · exact Fin.addCases (m := n + 1) (n := m + 1)
        (fun i ↦ by simpa [W] using mul_pos (Real.toNNReal_pos.mpr ha) (hw i))
        (fun i ↦ by simpa [W] using mul_pos (Real.toNNReal_pos.mpr hb) (hw' i))
    · have hjoin : a • (∑ j, (w j : ℝ) • v (l j)) + b • (∑ j, (w' j : ℝ) • v (l' j)) =
          ∑ j : Fin (n + 1 + (m + 1)), (W j : ℝ) • v (Z j) := by
        rw [Fin.sum_univ_add (a := n + 1) (b := m + 1) (fun j ↦ (W j : ℝ) • v (Z j))]
        simp only [W, Z, Fin.addCases_left, Fin.addCases_right, NNReal.coe_mul,
          Real.coe_toNNReal _ ha.le, Real.coe_toNNReal _ hb.le, mul_smul, Finset.smul_sum]
      exact hjoin
  change q ∈ closure S
  by_contra hq
  obtain ⟨F, b, hb, hF⟩ := geometric_hahn_banach_point_closed hconv.closure
    isClosed_closure hq
  have hv (l : L) : 0 ≤ F (v l) := by
    by_contra! hn
    let t := max 1 (b / F (v l))
    have ht : 0 < t := zero_lt_one.trans_le (le_max_left _ _)
    have hh := hF _ (subset_closure (hsing l ht))
    have ht' := mul_le_mul_of_nonpos_right (le_max_right 1 (b / F (v l))) hn.le
    rw [div_mul_cancel₀ _ hn.ne] at ht'
    exact (not_lt_of_ge ht') (by simpa using hh)
  have hbn : b ≤ 0 := by
    let l := Classical.choice (inferInstance : Nonempty L)
    by_contra! h
    let t := b / (|F (v l)| + 1)
    have ht : 0 < t := div_pos h (by positivity)
    have hh := hF _ (subset_closure (hsing l ht))
    have hlt : t * F (v l) < b := by
      dsimp [t]
      rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
      nlinarith only [mul_lt_mul_of_pos_left (lt_add_of_le_of_pos (le_abs_self (F (v l))) zero_lt_one) h]
    exact (not_lt_of_ge hlt.le) (by simpa using hh)
  let f : X →C_c ℝ := ∑ i, F (Pi.single i 1) • tests i
  have heq (μ : Measure X) [IsFiniteMeasureOnCompacts μ] :
      (∫ x, f x ∂μ) = F (fun i ↦ ∫ x, tests i x ∂μ) := by
    dsimp only [f]
    simp only [CompactlySupportedContinuousMap.sum_apply, CompactlySupportedContinuousMap.smul_apply,
      smul_eq_mul]
    rw [integral_finsetSum _ (fun i _ ↦
      (show Integrable (fun x ↦ tests i x) μ from
        (tests i).continuous.integrable_of_hasCompactSupport (tests i).hasCompactSupport).const_mul _)]
    simp only [integral_const_mul]
    let z (i : ι) := ∫ x, tests i x ∂μ
    change ∑ i, F (Pi.single i 1) * z i = F z
    have hz : (∑ i, z i • (Pi.single i 1 : ι → ℝ)) = z := by
      ext i
      simp [Finset.sum_apply, Pi.single_apply, mul_ite]
    nth_rw 2 [← hz]
    simp [map_sum, mul_comm]
  have hf := hpos f (fun l ↦ by simpa only [heq] using hv l)
  exact (not_lt_of_ge (by simpa only [heq] using hf : 0 ≤ F q)) (by simpa using hb.trans_le hbn)

/-- A cone of locally finite measures is vaguely dense at a current whenever
no compactly supported continuous test separates that current from the cone. -/
theorem finite_measure_combinations_vaguely_dense {X L : Type*} [Nonempty L]
    [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    (α : Measure X) (leaf : L → Measure X)
    [IsFiniteMeasureOnCompacts α] [∀ l, IsFiniteMeasureOnCompacts (leaf l)]
    (hpos : ∀ f : X →C_c ℝ, (∀ l, 0 ≤ ∫ x, f x ∂leaf l) → 0 ≤ ∫ x, f x ∂α) :
    letI : TopologicalSpace (Measure X) :=
      TopologicalSpace.induced (fun μ : Measure X ↦ fun f : X →C_c ℝ ↦ ∫ x, f x ∂μ) inferInstance
    ∀ U ∈ 𝓝 α, ∃ (n : ℕ) (w : Fin (n + 1) → ℝ≥0) (l : Fin (n + 1) → L),
      (∀ i, 0 < w i) ∧ (∑ i, (w i : ℝ≥0∞) • leaf (l i)) ∈ U := by
  classical
  intro U hU
  let test (μ : Measure X) (f : X →C_c ℝ) := ∫ x, f x ∂μ
  rw [nhds_induced] at hU
  obtain ⟨V, hV, hVU⟩ := Filter.mem_comap.mp hU
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨I, A, hA, hAV⟩ := hV
  let tests : I → X →C_c ℝ := fun i ↦ i.val
  let O : Set (I → ℝ) := univ.pi (fun i ↦ A i.val)
  have hO : O ∈ 𝓝 (fun i ↦ test α (tests i)) :=
    set_pi_mem_nhds finite_univ (fun i _ ↦ hA i.val)
  obtain ⟨_, hmem, ⟨n, w, l, hw, rfl⟩⟩ :=
    mem_closure_iff_nhds.mp (mem_closure_positive_test_combinations α leaf tests hpos) O hO
  let σ := ∑ i, (w i : ℝ≥0∞) • leaf (l i)
  refine ⟨n, w, l, hw, hVU (hAV (fun f hf ↦ ?_))⟩
  have he := hmem ⟨f, hf⟩ (mem_univ _)
  convert he using 1
  dsimp [test, σ, tests]
  have hint (j : Fin (n + 1)) : Integrable (fun x ↦ f x) ((w j : ℝ≥0∞) • leaf (l j)) :=
    (f.continuous.integrable_of_hasCompactSupport f.hasCompactSupport).smul_measure ENNReal.coe_ne_top
  change (∫ x, f x ∂(∑ j, (w j : ℝ≥0∞) • leaf (l j))) = _
  rw [integral_finsetSum_measure (fun j _ ↦ hint j)]
  simp [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, NNReal.smul_def]

end Grassmannian
