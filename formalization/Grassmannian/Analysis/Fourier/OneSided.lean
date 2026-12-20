module

public import Mathlib.Analysis.Fourier.AddCircle
import Grassmannian.Analysis.Fourier.Angles.Moments
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# Uniqueness on an arc for a one-sided Fourier series

A finite product of translates vanishes everywhere if their zero arcs cover
the circle. Once the first nonzero frequency has been shifted to zero, the
constant coefficient of this product is nonzero by the Cauchy product formula.
-/

@[expose] public noncomputable section

open Set Filter
open scoped Topology

namespace Grassmannian

variable {T : ℝ} {f g : AddCircle T → ℂ}

private def HasLeadingTerm (f : AddCircle T → ℂ) : Prop :=
  ∃ a : ℕ → ℂ, a 0 ≠ 0 ∧ ∀ x, HasSum (fun n : ℕ ↦ AddCircle.fourier (n : ℤ) x * a n) (f x)

private theorem HasLeadingTerm.translate (hf : HasLeadingTerm f) (t : AddCircle T) :
    HasLeadingTerm (fun x ↦ f (x + t)) := by
  obtain ⟨a, ha, hsum⟩ := hf
  refine ⟨fun n : ℕ ↦ AddCircle.fourier (n : ℤ) t * a n, by simpa, fun x ↦ ?_⟩
  exact (hsum (x + t)).congr_fun fun n ↦ by rw [fourier_translate, mul_assoc]

private theorem HasLeadingTerm.mul (hf : HasLeadingTerm f) (hg : HasLeadingTerm g) :
    HasLeadingTerm (fun x ↦ f x * g x) := by
  obtain ⟨a, ha, hsum⟩ := hf
  obtain ⟨b, hb, hsum'⟩ := hg
  refine ⟨fun n ↦ ∑ k ∈ Finset.range (n + 1), a k * b (n - k), ?_, fun x ↦ ?_⟩
  · simpa using mul_ne_zero ha hb
  · have h := hasSum_sum_range_mul_of_summable_norm
      (hsum x).summable.norm (hsum' x).summable.norm
    rw [(hsum x).tsum_eq, (hsum' x).tsum_eq] at h
    refine h.congr_fun fun n ↦ ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k hk ↦ ?_
    have he : (n : ℤ) = (k : ℤ) + ((n - k : ℕ) : ℤ) := by
      have := Finset.mem_range.mp hk
      omega
    rw [he, AddCircle.fourier_add]
    ring

private theorem HasLeadingTerm.prod_translate (hf : HasLeadingTerm f) (s : Finset (AddCircle T)) :
    HasLeadingTerm (fun x ↦ ∏ t ∈ s, f (x + t)) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨fun n ↦ if n = 0 then 1 else 0, by simp, fun x ↦ ?_⟩
    simp only [Finset.prod_empty]
    refine (hasSum_ite_eq 0 (1 : ℂ)).congr_fun fun n ↦ ?_
    by_cases hn : n = 0 <;> simp [hn]
  | @insert t s ht ih =>
    simp only [Finset.prod_insert ht]
    exact (hf.translate t).mul ih

private theorem HasLeadingTerm.not_zero [Fact (0 < T)] (hf : HasLeadingTerm f) :
    ¬ ∀ x, f x = 0 := by
  obtain ⟨a, ha, hsum⟩ := hf
  intro hz
  let c : ℤ → ℂ := fun k ↦ if k < 0 then 0 else a k.toNat
  have hc : AddCircle.fourierCoeff f = c := by
    apply AddCircle.fourierCoeff_eq_of_hasSum
    intro x
    refine (Nat.cast_injective (R := ℤ) |>.hasSum_iff ?_).mp ?_
    · intro k hk
      have hn : k < 0 := by
        by_contra! h
        exact hk ⟨k.toNat, by omega⟩
      simp [c, hn]
    · refine (hsum x).congr_fun fun n ↦ ?_
      simp [c, not_lt.mpr (Int.natCast_nonneg n)]
  apply ha
  have hc0 := congrFun hc 0
  rw [show f = (fun _ ↦ 0) from funext hz, AddCircle.fourierCoeff_const] at hc0
  simpa [c] using hc0.symm

/-- An unconditionally convergent series of nonnegative frequencies that vanishes on
a neighborhood of one point vanishes on the entire circle. -/
theorem oneSided_eq_zero_of_eventuallyEq [Fact (0 < T)] {a : ℕ → ℂ}
    (hsum : ∀ x, HasSum (fun n : ℕ ↦ AddCircle.fourier (n : ℤ) x * a n) (f x))
    {x₀ : AddCircle T} (hzero : ∀ᶠ x in 𝓝 x₀, f x = 0) : ∀ x, f x = 0 := by
  classical
  by_cases h : ∃ n, a n ≠ 0
  · let m := Nat.find h
    let g := fun x ↦ AddCircle.fourier (-(m : ℤ)) x * f x
    have hg : HasLeadingTerm g := by
      refine ⟨fun n ↦ a (n + m), by simpa [m] using Nat.find_spec h, fun x ↦ ?_⟩
      have hlow : ∑ k ∈ Finset.range m, AddCircle.fourier (k : ℤ) x * a k = 0 := by
        refine Finset.sum_eq_zero fun k hk ↦ ?_
        rw [not_ne_iff.mp (Nat.find_min h (Finset.mem_range.mp hk)), mul_zero]
      have ht := (hasSum_nat_add_iff' m).mpr (hsum x)
      rw [hlow, sub_zero] at ht
      refine (ht.mul_left (AddCircle.fourier (-(m : ℤ)) x)).congr_fun fun n ↦ ?_
      rw [← mul_assoc, ← AddCircle.fourier_add, Nat.cast_add,
        show -(m : ℤ) + ((n : ℤ) + m) = n by omega]
    obtain ⟨U, hU, ho, h₀⟩ := mem_nhds_iff.mp hzero
    let V (t : AddCircle T) := (fun x ↦ x + t) ⁻¹' U
    have hcover : univ ⊆ ⋃ t, V t := by
      intro x _
      exact mem_iUnion.mpr ⟨x₀ - x, by simpa [V] using h₀⟩
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V
      (fun _ ↦ ho.preimage (continuous_id.add continuous_const)) hcover
    exfalso
    apply (hg.prod_translate s).not_zero
    intro x
    obtain ⟨t, ht, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    have he : f (x + t) = 0 := hU hx
    exact Finset.prod_eq_zero ht (show g (x + t) = 0 by simp [g, he])
  · push Not at h
    intro x
    simpa [h] using (hsum x).tsum_eq.symm

end Grassmannian
