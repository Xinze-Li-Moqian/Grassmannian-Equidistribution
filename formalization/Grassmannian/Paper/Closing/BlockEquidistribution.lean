module

public import Grassmannian.Paper.Closing.WeightedAverages
public import Grassmannian.Paper.Definitions.Cumulative
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Topology.Metrizable.Basic

/-! Approximation of a finite mixture by repetitions of length-weighted blocks. -/

@[expose] public noncomputable section

open Filter Finset MeasureTheory TopologicalSpace
open scoped Topology

namespace Grassmannian

section Stages

variable {A : Type*}

/-- The number of terms before stage `k`, for an arbitrary sequence of
positive stage sizes. -/
private def stageStart (size : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => stageStart size k + size k

private theorem stageStart_ge {size : ℕ → ℕ} (hs : ∀ k, 0 < size k) (k : ℕ) :
    k ≤ stageStart size k := by
  induction k with
  | zero => simp [stageStart]
  | succ k ih =>
    rw [stageStart]
    have := hs k
    omega

private theorem stageStart_strictMono {size : ℕ → ℕ} (hs : ∀ k, 0 < size k) :
    StrictMono (stageStart size) :=
  strictMono_nat_of_lt_succ fun k ↦ Nat.lt_add_of_pos_right (hs k)

private def stageIndex (size : ℕ → ℕ) (hs : ∀ k, 0 < size k) (n : ℕ) : ℕ :=
  Nat.find (show ∃ k, n < stageStart size (k + 1) from ⟨n, (stageStart_ge hs _).trans_lt' (by omega)⟩)

private theorem stageIndex_bounds {size : ℕ → ℕ} (hs : ∀ k, 0 < size k) (n : ℕ) :
    stageStart size (stageIndex size hs n) ≤ n ∧ n < stageStart size (stageIndex size hs n + 1) := by
  classical
  have hex : ∃ k, n < stageStart size (k + 1) :=
    ⟨n, lt_of_lt_of_le (Nat.lt_succ_self _) (stageStart_ge hs _)⟩
  change stageStart size (Nat.find hex) ≤ n ∧ n < stageStart size (Nat.find hex + 1)
  refine ⟨?_, Nat.find_spec hex⟩
  cases h : Nat.find hex with
  | zero => simp [stageStart]
  | succ k =>
    exact Nat.le_of_not_gt (Nat.find_min hex (show k < Nat.find hex by omega))

private theorem stageIndex_eq {size : ℕ → ℕ} (hs : ∀ k, 0 < size k) {n k : ℕ}
    (h₁ : stageStart size k ≤ n) (h₂ : n < stageStart size (k + 1)) :
    stageIndex size hs n = k := by
  obtain ⟨h₃, h₄⟩ := stageIndex_bounds hs n
  have hmono := (stageStart_strictMono hs).monotone
  rcases lt_trichotomy (stageIndex size hs n) k with h | h | h
  · exact False.elim ((not_lt_of_ge (h₁.trans' (hmono h))) h₄)
  · exact h
  · exact False.elim ((not_lt_of_ge (h₃.trans' (hmono h))) h₂)

variable (width copies : ℕ → ℕ) (block : ℕ → ℕ → A)
variable (hw : ∀ k, 0 < width k) (hc : ∀ k, 0 < copies k)

private def repeatedBlockSequence (n : ℕ) : A :=
  let size := fun k ↦ copies k * width k
  let k := stageIndex size (fun k ↦ Nat.mul_pos (hc k) (hw k)) n
  block k ((n - stageStart size k) % width k)

private theorem repeatedBlockSequence_apply (k i : ℕ) (hi : i < copies k * width k) :
    repeatedBlockSequence width copies block hw hc
      (stageStart (fun j ↦ copies j * width j) k + i) = block k (i % width k) := by
  have h₁ : stageStart (fun j ↦ copies j * width j) k ≤
      stageStart (fun j ↦ copies j * width j) k + i := Nat.le_add_right _ _
  have h₂ : stageStart (fun j ↦ copies j * width j) k + i <
      stageStart (fun j ↦ copies j * width j) (k + 1) := by
    simpa only [stageStart, Nat.add_lt_add_iff_left] using hi
  simp [repeatedBlockSequence, stageIndex_eq (fun j ↦ Nat.mul_pos (hc j) (hw j)) h₁ h₂]

private theorem sum_repeated_block (f : ℕ → ℝ) (w c : ℕ) :
    (∑ j ∈ range (c * w), f (j % w)) = c * ∑ j ∈ range w, f j := by
  induction c with
  | zero => simp
  | succ c ih =>
    rw [Nat.succ_mul, sum_range_add, ih, Nat.cast_succ, add_mul, one_mul]
    congr 1
    apply sum_congr rfl
    intro j hj
    rw [Nat.mul_comm c w, Nat.mul_add_mod, Nat.mod_eq_of_lt (mem_range.mp hj)]

private theorem sum_repeatedBlockSequence (f : A → ℝ) (k : ℕ) :
    (∑ j ∈ range (stageStart (fun j ↦ copies j * width j) k),
      f (repeatedBlockSequence width copies block hw hc j)) =
      ∑ j ∈ range k, (copies j : ℝ) * ∑ i ∈ range (width j), f (block j i) := by
  induction k with
  | zero => simp [stageStart]
  | succ k ih =>
    rw [stageStart, sum_range_add, ih, sum_range_succ, ← sum_repeated_block]
    congr 1
    apply sum_congr rfl
    intro j hj
    rw [repeatedBlockSequence_apply width copies block hw hc _ _ (mem_range.mp hj)]

private theorem sum_partial_stage (f : A → ℝ) (k r : ℕ) (hr : r ≤ copies k * width k) :
    (∑ j ∈ range r, f (repeatedBlockSequence width copies block hw hc
      (stageStart (fun j ↦ copies j * width j) k + j))) =
      (r / width k : ℕ) * (∑ j ∈ range (width k), f (block k j)) +
        ∑ j ∈ range (r % width k), f (block k j) := by
  have he : (∑ j ∈ range r, f (repeatedBlockSequence width copies block hw hc
      (stageStart (fun j ↦ copies j * width j) k + j))) =
      ∑ j ∈ range r, f (block k (j % width k)) := by
    apply sum_congr rfl
    intro j hj
    rw [repeatedBlockSequence_apply width copies block hw hc _
      _ ((mem_range.mp hj).trans_le hr)]
  rw [he]
  have hs : r / width k * width k + r % width k = r :=
    (by rw [Nat.mul_comm]; exact Nat.div_add_mod r (width k))
  conv_lhs => rw [← hs, sum_range_add, sum_repeated_block (fun j ↦ f (block k j))]
  congr 1
  apply sum_congr rfl
  intro j hj
  rw [Nat.mul_comm (r / width k) (width k), Nat.mul_add_mod,
    Nat.mod_eq_of_lt ((mem_range.mp hj).trans (Nat.mod_lt _ (hw k)))]

end Stages

section Repetition

variable {A : Type*} (ℓ : A → ℝ) (hℓ : ∀ a, 0 < ℓ a)
variable (width : ℕ → ℕ) (block : ℕ → ℕ → A) (hw : ∀ k, 0 < width k)

/-- Sum of the traversal lengths in a finite block. -/
def blockLength (k : ℕ) : ℝ := ∑ i ∈ range (width k), ℓ (block k i)

include hℓ hw in
theorem blockLength_pos (k : ℕ) : 0 < blockLength ℓ width block k :=
  sum_pos (fun _ _ ↦ hℓ _) (nonempty_range_iff.mpr (hw k).ne')

include hℓ hw in
/-- Concatenate finite blocks after repeating each sufficiently often to bound
the fraction of length carried by an incomplete copy of the next block. The
same sequence works for every bounded test whose block averages converge. -/
theorem exists_repeated_blocks :
    ∃ a : ℕ → A, (∀ n, ∃ k i, i < width k ∧ a n = block k i) ∧
      ∀ (f : A → ℝ) (L : ℝ), (∃ C, ∀ x, |f x| ≤ C) →
      Tendsto (fun k ↦ (∑ i ∈ range (width k), ℓ (block k i) * f (block k i)) /
        blockLength ℓ width block k) atTop (𝓝 L) →
      Tendsto (fun n ↦ (∑ i ∈ range (n + 1), ℓ (a i) * f (a i)) /
        (∑ i ∈ range (n + 1), ℓ (a i))) atTop (𝓝 L) := by
  let b := blockLength ℓ width block
  have hb : ∀ k, 0 < b k := blockLength_pos ℓ hℓ width block hw
  let c := fun k : ℕ ↦ ⌈((k : ℝ) + 1) * (1 + b (k + 1)) / b k⌉₊ + 1
  have hc (k : ℕ) : 0 < c k := Nat.succ_pos _
  let start := stageStart (fun k ↦ c k * width k)
  let index := stageIndex (fun k ↦ c k * width k) (fun k ↦ Nat.mul_pos (hc k) (hw k))
  let a := repeatedBlockSequence width c block hw hc
  refine ⟨a, fun n ↦ ⟨index n, (n - start (index n)) % width (index n),
    Nat.mod_lt _ (hw _), rfl⟩, ?_⟩
  intro f L ⟨C, hC⟩ hlim
  let dev := fun x : A ↦ f x - L
  let numer := fun n ↦ ∑ i ∈ range n, ℓ (a i) * dev (a i)
  let denom := fun n ↦ ∑ i ∈ range n, ℓ (a i)
  let q := fun k ↦ ∑ i ∈ range (width k), ℓ (block k i) * dev (block k i)
  have hC' (x : A) : |dev x| ≤ C + |L| := by
    simp only [dev, sub_eq_add_neg]
    exact (abs_add_le (f x) (-L)).trans (by rw [abs_neg]; exact add_le_add_left (hC x) _)
  have hlook (k : ℕ) : ((k : ℝ) + 1) * (1 + b (k + 1)) ≤ c k * b k := by
    have hceil := Nat.le_ceil (((k : ℝ) + 1) * (1 + b (k + 1)) / b k)
    apply (div_le_iff₀ (hb k)).mp
    exact hceil.trans (by simpa only [c, Nat.cast_add, Nat.cast_one] using le_add_of_nonneg_right zero_le_one)
  have hstage (k : ℕ) : 0 < (c k : ℝ) * b k := mul_pos (by exact_mod_cast hc k) (hb k)
  have hdiv : Tendsto (fun n ↦ ∑ j ∈ range n, (c j : ℝ) * b j) atTop atTop := by
    apply tendsto_length_sum zero_lt_one
    intro j
    apply le_trans _ (hlook j)
    nlinarith [show 0 ≤ (j : ℝ) by positivity, (hb (j + 1)).le,
      mul_nonneg (show 0 ≤ (j : ℝ) by positivity) (hb (j + 1)).le]
  have hblock : Tendsto (fun k ↦ q k / b k) atTop (𝓝 0) := by
    apply (tendsto_sub_nhds_zero_iff.mpr hlim).congr
    intro k
    simp only [q, dev, mul_sub, sum_sub_distrib, ← sum_mul, sub_div]
    change _ = _ - b k * L / b k
    rw [mul_div_cancel_left₀ L (hb k).ne']
  have havg := tendsto_weighted_averages hstage hdiv hblock
  have hstart : Tendsto (fun k ↦ numer (start (k + 1)) / denom (start (k + 1)))
      atTop (𝓝 0) := by
    apply havg.congr
    intro k
    dsimp only [numer, denom, start, a]
    rw [sum_repeatedBlockSequence width c block hw hc (fun x ↦ ℓ x * dev x),
      sum_repeatedBlockSequence width c block hw hc ℓ]
    change _ = (∑ j ∈ range (k + 1), (c j : ℝ) * q j) /
      ∑ j ∈ range (k + 1), (c j : ℝ) * b j
    congr 1
    apply sum_congr rfl
    intro j _
    rw [mul_assoc, mul_div_cancel₀ _ (hb j).ne']
  have htotal : Tendsto (fun n ↦ numer n / denom n) atTop (𝓝 0) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    have hthird : 0 < ε / 3 := by positivity
    obtain ⟨K₁, hK₁⟩ := Metric.tendsto_atTop.mp hstart _ hthird
    obtain ⟨K₂, hK₂⟩ := Metric.tendsto_atTop.mp hblock _ hthird
    obtain ⟨K₃, hK₃⟩ := exists_nat_gt ((C + |L|) / (ε / 3))
    let K := max (K₁ + 1) (max K₂ (K₃ + 1))
    refine ⟨start K, fun n hn ↦ ?_⟩
    let k := index n
    obtain ⟨hkn, hnk⟩ := stageIndex_bounds (fun j ↦ Nat.mul_pos (hc j) (hw j)) n
    change start k ≤ n at hkn
    change n < start (k + 1) at hnk
    have hmono := (stageStart_strictMono (fun j ↦ Nat.mul_pos (hc j) (hw j))).monotone
    have hk : K ≤ k := by
      by_contra! hlt
      exact (not_lt_of_ge (hn.trans' (hmono hlt))) hnk
    have hk₁ : K₁ + 1 ≤ k := (le_max_left _ _).trans hk
    have hk₂ : K₂ ≤ k := (le_max_left _ _).trans ((le_max_right _ _).trans hk)
    have hk₃ : K₃ + 1 ≤ k := (le_max_right _ _).trans ((le_max_right _ _).trans hk)
    have hks : 0 < k := by omega
    let r := n - start k
    have hnr : start k + r = n := Nat.add_sub_of_le hkn
    have hr : r ≤ c k * width k := by
      change n < start k + c k * width k at hnk
      omega
    have hpref (F : A → ℝ) :
        (∑ j ∈ range n, F (a j)) = (∑ j ∈ range (start k), F (a j)) +
          (r / width k : ℕ) * (∑ j ∈ range (width k), F (block k j)) +
          ∑ j ∈ range (r % width k), F (block k j) := by
      conv_lhs => rw [← hnr, sum_range_add]
      rw [sum_partial_stage width c block hw hc F k r hr, add_assoc]
    let rem := ∑ j ∈ range (r % width k), ℓ (block k j)
    let err := ∑ j ∈ range (r % width k), ℓ (block k j) * dev (block k j)
    have hd : denom n = denom (start k) + (r / width k : ℕ) * b k + rem := hpref ℓ
    have he : numer n = numer (start k) + (r / width k : ℕ) * q k + err :=
      hpref (fun x ↦ ℓ x * dev x)
    have hrem : 0 ≤ rem := sum_nonneg fun _ _ ↦ (hℓ _).le
    have hremb : rem ≤ b k := sum_le_sum_of_subset_of_nonneg
      (range_mono (Nat.mod_lt _ (hw k)).le) (fun _ _ _ ↦ (hℓ _).le)
    have hdenom : (k : ℝ) * (1 + b k) ≤ denom (start k) := by
      have heq : k - 1 + 1 = k := by omega
      have hprev := hlook (k - 1)
      rw [heq, Nat.cast_sub (by omega), Nat.cast_one, sub_add_cancel] at hprev
      refine hprev.trans ?_
      unfold denom start a
      rw [sum_repeatedBlockSequence]
      exact single_le_sum (fun i _ ↦ (hstage i).le) (mem_range.mpr (by omega : k - 1 < k))
    have hdenompos : 0 < denom n := by
      rw [hd]
      have hkp : 0 < (k : ℝ) := by exact_mod_cast hks
      linarith [lt_of_lt_of_le (mul_pos hkp (by linarith [hb k] : 0 < 1 + b k)) hdenom,
        mul_nonneg (Nat.cast_nonneg (r / width k)) (hb k).le]
    have hA := hK₁ (k - 1) (by omega)
    rw [show k - 1 + 1 = k by omega, Real.dist_eq, sub_zero, abs_div,
      abs_of_nonneg (sum_nonneg (fun _ _ ↦ (hℓ _).le) : 0 ≤ denom (start k)),
      div_lt_iff₀ (lt_of_lt_of_le
        (mul_pos (by exact_mod_cast hks) (by linarith [hb k])) hdenom)] at hA
    have hB := hK₂ k hk₂
    rw [Real.dist_eq, sub_zero, abs_div, abs_of_pos (hb k), div_lt_iff₀ (hb k)] at hB
    have herr : |err| ≤ (C + |L|) * b k := by
      have hCpos : 0 ≤ C + |L| := (abs_nonneg _).trans (hC' (a 0))
      calc
        |err| ≤ ∑ j ∈ range (r % width k), |ℓ (block k j) * dev (block k j)| :=
          abs_sum_le_sum_abs _ _
        _ ≤ ∑ j ∈ range (r % width k), (C + |L|) * ℓ (block k j) := by
          apply sum_le_sum
          intro j _
          rw [abs_mul, abs_of_pos (hℓ _), mul_comm (C + |L|)]
          exact mul_le_mul_of_nonneg_left (hC' _) (hℓ _).le
        _ ≤ _ := by rw [← mul_sum]; exact mul_le_mul_of_nonneg_left hremb hCpos
    have hsmall : C + |L| ≤ (ε / 3) * k := by
      rw [mul_comm]
      exact (div_le_iff₀ hthird).mp (hK₃.le.trans (by exact_mod_cast (show K₃ ≤ k by omega)))
    rw [Real.dist_eq, sub_zero, abs_div, abs_of_pos hdenompos, div_lt_iff₀ hdenompos, he]
    have hpartial : |(r / width k : ℕ) * q k| ≤ (ε / 3) * ((r / width k : ℕ) * b k) := by
      rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg _), mul_left_comm (ε / 3)]
      exact mul_le_mul_of_nonneg_left hB.le (Nat.cast_nonneg _)
    have hE : |err| ≤ (ε / 3) * denom n := calc
      _ ≤ (C + |L|) * b k := herr
      _ ≤ (ε / 3) * ((k : ℝ) * (1 + b k)) := by
        rw [← mul_assoc]
        nlinarith [mul_le_mul_of_nonneg_right hsmall (hb k).le,
          mul_nonneg hthird.le (show 0 ≤ (k : ℝ) by positivity)]
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_left _ hthird.le
        rw [hd]
        linarith [hdenom, mul_nonneg (Nat.cast_nonneg (r / width k)) (hb k).le]
    calc
      _ ≤ |numer (start k)| + |(r / width k : ℕ) * q k| + |err| :=
        (abs_add_le _ _).trans (add_le_add_left (abs_add_le _ _) _)
      _ ≤ (ε / 3) * (denom (start k) + (r / width k : ℕ) * b k) +
          (ε / 3) * denom n := by linarith
      _ < ε * denom n := by rw [hd]; nlinarith [mul_nonneg hthird.le hrem]
  have hprefix := htotal.comp (tendsto_add_atTop_nat 1)
  rw [← tendsto_sub_nhds_zero_iff]
  apply hprefix.congr
  intro n
  simp only [Function.comp_apply, numer, denom, dev, mul_sub, sum_sub_distrib, ← sum_mul, sub_div]
  rw [mul_div_cancel_left₀ _ (sum_pos (fun _ _ ↦ hℓ _)
    (nonempty_range_iff.mpr (Nat.succ_ne_zero _))).ne']

end Repetition

private def repetitionCount (a ℓ : ℝ) (n : ℕ) : ℕ :=
  ⌈((n : ℝ) + 1) * (a / ℓ)⌉₊

private theorem scaledRepetition_tendsto {a ℓ : ℝ} (ha : 0 < a) (hℓ : 0 < ℓ) :
    Tendsto (fun n : ℕ ↦ ℓ * repetitionCount a ℓ n / ((n : ℝ) + 1))
      atTop (𝓝 a) := by
  have hdiv : Tendsto (fun n : ℕ ↦ (n : ℝ) + 1) atTop atTop :=
    tendsto_atTop_mono (fun _ ↦ le_add_of_nonneg_right zero_le_one)
      tendsto_natCast_atTop_atTop
  have hlim : Tendsto (fun n : ℕ ↦ a + ℓ / ((n : ℝ) + 1)) atTop (𝓝 a) := by
    simpa only [Function.comp_apply, div_eq_mul_inv, mul_zero, add_zero] using
      tendsto_const_nhds.add ((tendsto_inv_atTop_zero.comp hdiv).const_mul ℓ)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim ?_ ?_
  · intro n
    have hn : 0 < (n : ℝ) + 1 := by positivity
    have hab := Nat.le_ceil (((n : ℝ) + 1) * (a / ℓ))
    rw [le_div_iff₀ hn]
    unfold repetitionCount
    calc
      a * ((n : ℝ) + 1) = ℓ * (((n : ℝ) + 1) * (a / ℓ)) := by field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left hab hℓ.le
  · intro n
    have hn : 0 < (n : ℝ) + 1 := by positivity
    have hab := Nat.ceil_lt_add_one (show 0 ≤ ((n : ℝ) + 1) * (a / ℓ) by positivity)
    rw [div_le_iff₀ hn]
    unfold repetitionCount
    calc
      _ ≤ ℓ * (((n : ℝ) + 1) * (a / ℓ) + 1) := mul_le_mul_of_nonneg_left hab.le hℓ.le
      _ = (a + ℓ / ((n : ℝ) + 1)) * ((n : ℝ) + 1) := by field_simp

variable {Y ι : Type*} [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  [Fintype ι] [Nonempty ι]

/-- Replace each normalized coefficient by a length times a natural number.
For a coefficient `a i` and length `ℓ i`, the multiplicity at order `n` is
`ceil ((n+1) * a i / ℓ i)`. -/
theorem tendsto_rounded_weightedProbability (a ℓ : ι → ℝ)
    (ha : ∀ i, 0 < a i) (hℓ : ∀ i, 0 < ℓ i) (μ : ι → ProbabilityMeasure Y) :
    ∃ m : ℕ → ι → ℕ, (∀ n i, 0 < m n i) ∧
    ∃ hm : ∀ n, 0 < ∑ i, ℓ i * m n i,
        Tendsto (fun n ↦ weightedProbability (Y := Y) univ (fun i ↦ ℓ i * m n i)
          (fun i _ ↦ mul_nonneg (hℓ i).le (Nat.cast_nonneg _)) (hm n) μ)
          atTop (𝓝 (weightedProbability (Y := Y) univ a (fun i _ ↦ (ha i).le)
            (sum_pos (fun i _ ↦ ha i) univ_nonempty) μ)) := by
  classical
  let m := fun (n : ℕ) (i : ι) ↦ repetitionCount (a i) (ℓ i) n
  have hm (n : ℕ) (i : ι) : 0 < m n i := by
    have hn : 0 < ((n : ℝ) + 1) * (a i / ℓ i) :=
      mul_pos (by positivity) (div_pos (ha i) (hℓ i))
    exact Nat.cast_pos.mp (hn.trans_le (Nat.le_ceil _))
  have hmpos (n : ℕ) : 0 < ∑ i, ℓ i * m n i :=
    sum_pos (fun i _ ↦ mul_pos (hℓ i) (by exact_mod_cast hm n i)) univ_nonempty
  refine ⟨m, hm, hmpos, ?_⟩
  apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
  intro F
  let f := fun i ↦ ∫ y, F y ∂(μ i : Measure Y)
  change Tendsto (fun n ↦ ∫ y, F.toContinuousMap y ∂(weightedProbability univ
    (fun i ↦ ℓ i * m n i) (fun i _ ↦ mul_nonneg (hℓ i).le (Nat.cast_nonneg _))
    (hmpos n) μ : Measure Y)) atTop
    (𝓝 (∫ y, F.toContinuousMap y ∂(weightedProbability univ a (fun i _ ↦ (ha i).le)
      (sum_pos (fun i _ ↦ ha i) univ_nonempty) μ : Measure Y)))
  simp only [integral_weightedProbability]
  change Tendsto (fun n ↦ (∑ i, (ℓ i * m n i) * f i) / (∑ i, ℓ i * m n i)) atTop
    (𝓝 ((∑ i, a i * f i) / (∑ i, a i)))
  have hs (i : ι) := scaledRepetition_tendsto (ha i) (hℓ i)
  have hn : Tendsto (fun n : ℕ ↦ ∑ i, (ℓ i * m n i / ((n : ℝ) + 1)) * f i) atTop
      (𝓝 (∑ i, a i * f i)) :=
    tendsto_finsetSum _ fun i _ ↦ (hs i).mul_const _
  have hd : Tendsto (fun n : ℕ ↦ ∑ i, ℓ i * m n i / ((n : ℝ) + 1)) atTop (𝓝 (∑ i, a i)) :=
    tendsto_finsetSum _ fun i _ ↦ hs i
  apply (hn.div hd (sum_pos (fun i _ ↦ ha i) univ_nonempty).ne').congr
  intro n
  simp only [Pi.div_apply, div_mul_eq_mul_div, ← sum_div]
  have hne : (n : ℝ) + 1 ≠ 0 := by positivity
  field_simp

/-- Realize a convex mixture as a weak limit of finite words whose weights
are the prescribed positive lengths of their entries. -/
theorem exists_approximating_blocks (a ℓ : ι → ℝ)
    (ha : ∀ i, 0 < a i) (hℓ : ∀ i, 0 < ℓ i) (μ : ι → ProbabilityMeasure Y) :
    ∃ (width : ℕ → ℕ) (block : ℕ → ℕ → ι) (hw : ∀ n, 0 < width n),
      Tendsto (fun n ↦ weightedProbability (range (width n))
        (fun j ↦ ℓ (block n j)) (fun j _ ↦ (hℓ (block n j)).le)
        (blockLength_pos ℓ hℓ width block hw n) (fun j ↦ μ (block n j))) atTop
      (𝓝 (weightedProbability univ a (fun i _ ↦ (ha i).le)
        (sum_pos (fun i _ ↦ ha i) univ_nonempty) μ)) := by
  classical
  obtain ⟨m, hm, hmpos, hlim⟩ := tendsto_rounded_weightedProbability a ℓ ha hℓ μ
  let width := fun n ↦ Fintype.card ((i : ι) × Fin (m n i))
  let e (n : ℕ) : Fin (width n) ≃ ((i : ι) × Fin (m n i)) := (Fintype.equivFin _).symm
  let block (n j : ℕ) : ι := if hj : j < width n then (e n ⟨j, hj⟩).1 else Classical.choice ‹Nonempty ι›
  have hw (n : ℕ) : 0 < width n := by
    have : Nonempty ((i : ι) × Fin (m n i)) :=
      ⟨⟨Classical.choice ‹Nonempty ι›, ⟨0, hm _ _⟩⟩⟩
    exact Fintype.card_pos
  have hsum (n : ℕ) (f : ι → ℝ) :
      (∑ j ∈ range (width n), f (block n j)) = ∑ i, (m n i : ℝ) * f i := by
    rw [← Fin.sum_univ_eq_sum_range]
    have heq (j : Fin (width n)) : block n j.val = (e n j).1 := dite_eq_left j.isLt
    simp only [heq]
    rw [(e n).sum_comp (fun x ↦ f x.1), Fintype.sum_sigma]
    simp
  refine ⟨width, block, hw, ?_⟩
  apply hlim.congr
  intro n
  apply ProbabilityMeasure.toMeasure_injective
  ext s hs
  symm
  change (weightedProbability (range (width n)) (fun j ↦ ℓ (block n j))
    (fun j _ ↦ (hℓ (block n j)).le) (blockLength_pos ℓ hℓ width block hw n)
    (fun j ↦ μ (block n j)) : Measure Y) s =
    (weightedProbability univ (fun i ↦ ℓ i * m n i)
      (fun i _ ↦ mul_nonneg (hℓ i).le (Nat.cast_nonneg _)) (hmpos n) μ : Measure Y) s
  rw [weightedProbability_apply (range (width n)) (fun j ↦ ℓ (block n j))
    (fun j _ ↦ (hℓ (block n j)).le) (blockLength_pos ℓ hℓ width block hw n)
    (fun j ↦ μ (block n j)) s, weightedProbability_apply]
  have hsum' : (∑ j ∈ range (width n), ℓ (block n j)) = ∑ i, ℓ i * m n i := by
    rw [hsum n ℓ]
    exact sum_congr rfl fun i _ ↦ mul_comm _ _
  rw [hsum']
  rw [← Fin.sum_univ_eq_sum_range]
  have heq (j : Fin (width n)) : block n j.val = (e n j).1 := dite_eq_left j.isLt
  simp only [heq]
  rw [(e n).sum_comp (fun x ↦ ENNReal.ofReal (ℓ x.1 / ∑ i, ℓ i * m n i) *
    (μ x.1 : Measure Y) s), Fintype.sum_sigma]
  apply sum_congr rfl
  intro i _
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [← mul_assoc, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
  congr 2
  ring

section OrbitalWords

variable {A : Type*} (ℓ : A → ℝ) (hℓ : ∀ a, 0 < ℓ a) (μ : A → ProbabilityMeasure Y)

/-- The probability of a finite word with positive traversal lengths. -/
def wordProbability (n : ℕ) (hn : 0 < n) (w : ℕ → A) : ProbabilityMeasure Y :=
  weightedProbability (range n) (fun j ↦ ℓ (w j)) (fun j _ ↦ (hℓ (w j)).le)
    (blockLength_pos ℓ hℓ (fun _ ↦ n) (fun _ ↦ w) (fun _ ↦ hn) 0) (fun j ↦ μ (w j))

/-- Weak convergence of probabilities of finite words yields weak convergence
along all prefixes of a single sequence of entries. -/
theorem exists_equidistributed_of_words {m : ProbabilityMeasure Y}
    (width : ℕ → ℕ) (word : ℕ → ℕ → A) (hw : ∀ k, 0 < width k)
    (hwords : Tendsto (fun k ↦ wordProbability ℓ hℓ μ (width k) (hw k) (word k))
      atTop (𝓝 m)) :
    ∃ a : ℕ → A, Tendsto (cumulative (fun j ↦ hℓ (a j)) (fun j ↦ μ (a j))) atTop (𝓝 m) := by
  obtain ⟨a, -, ha⟩ := exists_repeated_blocks ℓ hℓ width word hw
  refine ⟨a, ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr fun F ↦ ?_⟩
  let f := fun x : A ↦ ∫ y, F.toContinuousMap y ∂(μ x : Measure Y)
  let L := ∫ y, F.toContinuousMap y ∂(m : Measure Y)
  have htest := ((ProbabilityMeasure.continuous_integral_continuousMap F.toContinuousMap).tendsto m).comp hwords
  have hm : Tendsto (fun k ↦ (∑ i ∈ range (width k), ℓ (word k i) * f (word k i)) /
      blockLength ℓ width word k) atTop (𝓝 L) := by
    apply htest.congr
    intro k
    exact integral_weightedProbability _ _ _ _ _ F.toContinuousMap
  have hbound : ∃ C, ∀ x, |f x| ≤ C := by
    refine ⟨‖F‖, fun x ↦ ?_⟩
    rw [← Real.norm_eq_abs]
    change ‖∫ y, F y ∂(μ x : Measure Y)‖ ≤ ‖F‖
    simpa only [probReal_univ, mul_one] using (norm_integral_le_of_norm_le_const (μ := (μ x : Measure Y))
      (Filter.Eventually.of_forall F.norm_coe_le_norm))
  change Tendsto (fun n ↦ ∫ y, F.toContinuousMap y ∂(cumulative
    (fun j ↦ hℓ (a j)) (fun j ↦ μ (a j)) n : Measure Y)) atTop (𝓝 L)
  simp only [integral_cumulative]
  exact ha f L hbound hm

/-- The finite convex combinations of the probabilities attached to the entries. -/
def weightedWordMixtures : Set (ProbabilityMeasure Y) :=
  {p | ∃ (n : ℕ) (w : Fin (n + 1) → A) (a : Fin (n + 1) → ℝ) (ha : ∀ i, 0 < a i),
    p = weightedProbability univ a (fun i _ ↦ (ha i).le)
      (sum_pos (fun i _ ↦ ha i) univ_nonempty) (fun i ↦ μ (w i))}

/-- Every point of the weakly closed convex hull of the available probabilities
is a limit of length-weighted prefix averages. -/
theorem exists_equidistributed_of_weightedWordMixtures [PseudoMetrizableSpace (ProbabilityMeasure Y)]
    {m : ProbabilityMeasure Y} (hm : m ∈ closure (weightedWordMixtures μ)) :
    ∃ a : ℕ → A, Tendsto (cumulative (fun j ↦ hℓ (a j)) (fun j ↦ μ (a j))) atTop (𝓝 m) := by
  let _ := TopologicalSpace.pseudoMetrizableSpacePseudoMetric (ProbabilityMeasure Y)
  have hblock (k : ℕ) : ∃ (n : ℕ) (w : ℕ → A) (hn : 0 < n),
      dist (wordProbability ℓ hℓ μ n hn w) m < 1 / ((k : ℝ) + 1) := by
    let ε := 1 / ((k : ℝ) + 1)
    have hε : 0 < ε := by positivity
    obtain ⟨p, hpball, hp⟩ := mem_closure_iff.mp hm _ Metric.isOpen_ball (Metric.mem_ball_self hε)
    obtain ⟨n, w, a, ha, rfl⟩ := hp
    obtain ⟨width, block, hw, hlim⟩ :=
      exists_approximating_blocks a (fun i ↦ ℓ (w i)) ha (fun i ↦ hℓ (w i)) (fun i ↦ μ (w i))
    obtain ⟨i, hi⟩ := (hlim.eventually (Metric.isOpen_ball.mem_nhds hpball)).exists
    exact ⟨width i, fun j ↦ w (block i j), hw i, hi⟩
  choose width word hw hd using hblock
  refine exists_equidistributed_of_words ℓ hℓ μ width word hw (Metric.tendsto_atTop.mpr ?_)
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ⟨N, fun k hk ↦ ((hd k).trans_le ?_).trans hN⟩
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hk)

end OrbitalWords

end Grassmannian
