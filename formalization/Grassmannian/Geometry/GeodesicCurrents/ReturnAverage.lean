module

public import Grassmannian.Dynamics.Flow.DiscreteDrift
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Tactic.Linarith
public import Mathlib.Dynamics.Ergodic.MeasurePreserving
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Function.L1Space.Integrable

@[expose] public section

namespace Grassmannian

/-- If each return to the same cell costs at least the prescribed rate, a
whole orbit segment can lose at most one step per cell. -/
theorem lower_bound_of_same_cell_returns {ι : Type*} [DecidableEq ι]
    (cell : ℕ → ι) (F : ℕ → ℝ) {B : ℝ} (hB : 0 ≤ B)
    (hstep : ∀ i, F i - B ≤ F (i + 1))
    (hreturn : ∀ i j, i ≤ j → cell i = cell j → F i ≤ F j)
    (s : Finset ι) (l n : ℕ) (hln : l ≤ n)
    (hc : ∀ i, l ≤ i → i ≤ n → cell i ∈ s) :
    F l - s.card * B ≤ F n := by
  induction s using Finset.strongInductionOn generalizing l with
  | _ s ih =>
    let V := (Finset.Icc l n).filter (fun i ↦ cell i = cell l)
    have hlV : l ∈ V := Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨le_rfl, hln⟩, rfl⟩
    let j := V.max' ⟨l, hlV⟩
    have hjV : j ∈ V := Finset.max'_mem _ _
    obtain ⟨hj, hcell⟩ := Finset.mem_filter.mp hjV
    obtain ⟨hlj, hjn⟩ := Finset.mem_Icc.mp hj
    have hljF := hreturn l j hlj hcell.symm
    by_cases he : j = n
    · exact (sub_le_self _ (mul_nonneg (Nat.cast_nonneg _) hB)).trans (he ▸ hljF)
    have hjn' : j + 1 ≤ n := Nat.succ_le_of_lt (lt_of_le_of_ne hjn he)
    have hls := hc l le_rfl hln
    have htc : ∀ i, j + 1 ≤ i → i ≤ n → cell i ∈ s.erase (cell l) := by
      intro i hji hin
      apply Finset.mem_erase.mpr
      refine ⟨?_, hc i (hlj.trans (Nat.le_of_succ_le hji)) hin⟩
      intro hi
      have hiV : i ∈ V := Finset.mem_filter.mpr
        ⟨Finset.mem_Icc.mpr ⟨hlj.trans (Nat.le_of_succ_le hji), hin⟩, hi⟩
      exact (Nat.not_succ_le_self j) (hji.trans (Finset.le_max' V i hiV))
    have htail := ih (s.erase (cell l)) (Finset.erase_ssubset hls) (j + 1) hjn' htc
    have hcard : ((s.erase (cell l)).card : ℝ) + 1 = s.card := by
      exact_mod_cast Finset.card_erase_add_one hls
    have hnext := hstep j
    linarith only [htail, hljF, hnext, congrArg (fun c : ℝ ↦ c * B) hcard]

open Filter MeasureTheory Set
open scoped Topology

/-- A lower bound on the average over every return to the same member of
a finite partition gives a lower bound for the space average. -/
theorem integral_lower_bound_of_same_cell_returns {X ι : Type*}
    [MeasurableSpace X] [Fintype ι] (cell : X → ι)
    {μ : Measure X} [IsFiniteMeasure μ] {R : X → X} (hR : MeasurePreserving R μ μ)
    {f : X → ℝ} (hf : Integrable f μ) {a B : ℝ} (hB : 0 ≤ B)
    (hstep : ∀ x, a - B ≤ f x)
    (hreturn : ∀ x i j, i ≤ j → cell (R^[i] x) = cell (R^[j] x) →
      a * (j - i : ℝ) ≤ (∑ k ∈ Finset.range j, f (R^[k] x)) -
        ∑ k ∈ Finset.range i, f (R^[k] x)) :
    a * (μ Set.univ).toReal ≤ ∫ x, f x ∂μ := by
  classical
  let fsum (n : ℕ) (x : X) := ∑ k ∈ Finset.range n, f (R^[k] x)
  have hbound (n : ℕ) (x : X) : a * n - Fintype.card ι * B ≤ fsum n x := by
    let F (i : ℕ) := fsum i x - a * i
    have step (i) : F i - B ≤ F (i + 1) := by
      dsimp [F, fsum]
      rw [Finset.sum_range_succ, Nat.cast_succ]
      linarith only [hstep (R^[i] x)]
    have ret (i j) (hij : i ≤ j) (he : cell (R^[i] x) = cell (R^[j] x)) : F i ≤ F j := by
      dsimp [F, fsum]
      linarith only [hreturn x i j hij he]
    have h := lower_bound_of_same_cell_returns (fun i ↦ cell (R^[i] x)) F hB step ret
      Finset.univ 0 n (Nat.zero_le _) (fun _ _ _ ↦ Finset.mem_univ _)
    simp only [F, fsum, Finset.sum_range_zero, Nat.cast_zero, mul_zero, sub_zero,
      zero_sub, Finset.card_univ] at h
    dsimp [fsum]
    linarith
  have hI (n : ℕ) : Integrable (fsum n) μ :=
    integrable_finsetSum _ (fun k _ ↦ (hR.iterate k).integrable_comp_of_integrable hf)
  have heq (n : ℕ) : ∫ x, fsum n x ∂μ = n * ∫ x, f x ∂μ := by
    dsimp [fsum]
    rw [integral_finsetSum _ (f := fun k x ↦ f (R^[k] x))
      (fun k _ ↦ (hR.iterate k).integrable_comp_of_integrable hf)]
    have hi (k : ℕ) : (∫ x, f (R^[k] x) ∂μ) = ∫ x, f x ∂μ := by
      have hp := hR.iterate k
      have hm : AEStronglyMeasurable f (μ.map (R^[k])) := hp.map_eq.symm ▸ hf.aestronglyMeasurable
      rw [← integral_map hp.measurable.aemeasurable hm, hp.map_eq]
    simp only [hi, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hineq (n : ℕ) :
      (a * (n : ℝ) - Fintype.card ι * B) * (μ Set.univ).toReal ≤
        (n : ℝ) * ∫ x, f x ∂μ := by
    have hi := integral_mono (integrable_const (a * (n : ℝ) - Fintype.card ι * B))
      (hI n) (hbound n)
    simpa only [integral_const, smul_eq_mul, Measure.real, mul_comm (μ Set.univ).toReal, heq n] using hi
  by_contra! h
  let d := a * (μ Set.univ).toReal - ∫ x, f x ∂μ
  have hd : 0 < d := sub_pos.mpr h
  obtain ⟨n, hn⟩ := exists_nat_gt (Fintype.card ι * B * (μ Set.univ).toReal / d)
  have hx := (div_lt_iff₀ hd).mp hn
  dsimp [d] at hx
  nlinarith only [hineq n, hx]

/-- For a continuous compact flow, if for each error there is a finite
partition whose long returning segments have lower-bounded averages, then
every invariant finite measure has a nonnegative integral. -/
theorem integral_nonneg_of_long_returns {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [SecondCountableTopology X] [MeasurableSpace X] [BorelSpace X]
    {μ : Measure X} [IsFiniteMeasure μ] {φ : ℝ → X → X}
    (hφ : Continuous (Function.uncurry φ)) (hφ₀ : ∀ x, φ 0 x = x)
    (hφadd : ∀ t s x, φ (t + s) x = φ t (φ s x))
    (hμ : ∀ t, MeasurePreserving (φ t) μ μ) {f : X → ℝ} (hf : Continuous f)
    (hreturns : ∀ ε > (0 : ℝ), ∃ (L : ℝ) (_ : 0 < L) (n : ℕ) (cell : X → Fin n),
      ∀ x T, L ≤ T → cell (φ T x) = cell x →
        -ε * T ≤ ∫ t in (0 : ℝ)..T, f (φ t x)) :
    0 ≤ ∫ x, f x ∂μ := by
  classical
  have hε (ε : ℝ) (he : 0 < ε) : -ε * (μ Set.univ).toReal ≤ ∫ x, f x ∂μ := by
    obtain ⟨L, hL, n, cell, hcell⟩ := hreturns ε he
    let R := φ L
    let g (x : X) := ∫ t in (0 : ℝ)..1, f (φ (t * L) x)
    have hφL : Continuous (Function.uncurry (fun t x ↦ φ (t * L) x)) :=
      hφ.comp ((continuous_fst.mul_const L).prodMk continuous_snd)
    have hg : Continuous g := by
      apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (f := fun x t ↦ f (φ (t * L) x))
      exact hf.comp (hφL.comp continuous_swap)
    have hIg : Integrable g μ :=
      hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    obtain ⟨b, hb⟩ := (isCompact_univ.image hg).bddBelow
    let B := max 0 (-ε - b)
    have hstep (x) : -ε - B ≤ g x := by
      have := hb (Set.mem_image_of_mem g (Set.mem_univ x))
      have := le_max_right 0 (-ε - b)
      dsimp [B]
      linarith
    have hiter (k : ℕ) (x : X) : R^[k] x = φ ((k : ℝ) * L) x := by
      induction k with
      | zero => simp [hφ₀]
      | succ k ih =>
        rw [Function.iterate_succ_apply', ih, Nat.cast_succ, add_mul, one_mul, add_comm, hφadd]
    have hsum (k : ℕ) (x : X) :
        (∑ i ∈ Finset.range k, g (R^[i] x)) = ∫ t in (0 : ℝ)..k, f (φ (t * L) x) := by
      induction k with
      | zero => simp
      | succ k ih =>
        rw [Finset.sum_range_succ, ih, Nat.cast_succ]
        have hi : Continuous (fun t ↦ f (φ (t * L) x)) :=
          hf.comp (hφL.comp (continuous_id.prodMk continuous_const))
        have hsplit := intervalIntegral.integral_add_adjacent_intervals
          (hi.intervalIntegrable (μ := volume) (0 : ℝ) k) (hi.intervalIntegrable (μ := volume) (k : ℝ) ((k : ℝ) + 1))
        rw [← hsplit]
        congr 1
        let F := fun t : ℝ ↦ f (φ (t * L) x)
        change g (R^[k] x) = ∫ t in (k : ℝ)..(k : ℝ) + 1, F t
        nth_rw 1 [← zero_add (k : ℝ), add_comm (k : ℝ) 1,
          ← intervalIntegral.integral_comp_add_right]
        simp only [g, hiter, F, add_mul, hφadd]
    have hret (x : X) (i j : ℕ) (hij : i ≤ j)
        (hc : cell (R^[i] x) = cell (R^[j] x)) :
        -ε * ((j : ℝ) - i) ≤ (∑ k ∈ Finset.range j, g (R^[k] x)) -
          ∑ k ∈ Finset.range i, g (R^[k] x) := by
      rcases hij.eq_or_lt with rfl | hij
      · simp
      rw [hsum, hsum]
      have hi : Continuous (fun t ↦ f (φ (t * L) x)) :=
        hf.comp (hφL.comp (continuous_id.prodMk continuous_const))
      rw [← intervalIntegral.integral_add_adjacent_intervals
        (hi.intervalIntegrable (0 : ℝ) i) (hi.intervalIntegrable (i : ℝ) j), add_sub_cancel_left]
      let y := R^[i] x
      let T := ((j : ℝ) - i) * L
      have hj : φ T y = R^[j] x := by
        dsimp only [T, y]
        rw [hiter i, hiter j, ← hφadd, ← add_mul, sub_add_cancel]
      have hT : L ≤ T := by
        have hj' : (i : ℝ) + 1 ≤ j := by exact_mod_cast Nat.succ_le_of_lt hij
        dsimp [T]
        nlinarith only [hj', hL]
      have hq := hcell y T hT (by rw [hj]; exact hc.symm)
      let F := fun t : ℝ ↦ f (φ (t * L) x)
      have hshift : (∫ t in (i : ℝ)..(j : ℝ), F t) =
          ∫ t in (0 : ℝ)..((j : ℝ) - i), f (φ (t * L) y) := by
        nth_rw 1 [← zero_add (i : ℝ), ← sub_add_cancel (j : ℝ) (i : ℝ),
          ← intervalIntegral.integral_comp_add_right]
        simp only [F, y, hiter, add_mul, hφadd]
      have hchange := intervalIntegral.integral_comp_mul_right (a := (0 : ℝ))
        (b := (j : ℝ) - i) (fun t ↦ f (φ t y)) hL.ne'
      rw [zero_mul] at hchange
      change _ ≤ ∫ t in (i : ℝ)..(j : ℝ), F t
      rw [hshift, hchange]
      change _ ≤ L⁻¹ * _
      rwa [← div_eq_inv_mul, le_div_iff₀ hL, mul_assoc]
    have h := integral_lower_bound_of_same_cell_returns cell (hμ L) hIg
      (le_max_left (0 : ℝ) (-ε - b)) hstep hret
    rwa [DiscreteDrift.integral_time_one hφL (fun t ↦ hμ (t * L)) hf] at h
  have hlim : Filter.Tendsto (fun ε : ℝ ↦ -ε * (μ Set.univ).toReal)
      (𝓝[>] 0) (𝓝 0) := by
    have hcont : Continuous (fun ε : ℝ ↦ -ε * (μ Set.univ).toReal) :=
      continuous_neg.mul continuous_const
    simpa using (hcont.continuousAt (x := (0 : ℝ))).tendsto.mono_left nhdsWithin_le_nhds
  exact le_of_tendsto hlim (Filter.mem_of_superset self_mem_nhdsWithin (fun ε he ↦ hε ε he))

end Grassmannian
