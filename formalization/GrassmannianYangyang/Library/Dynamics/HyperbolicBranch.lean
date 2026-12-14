module

public import GrassmannianEquidistribution.Dynamics.Flow.PeriodicSection
public import GrassmannianEquidistribution.Dynamics.Flow.ReturnConjugacy
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Diagonalization
public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.FDeriv.Defs
import GrassmannianEquidistribution.Dynamics.StableManifold.Graph
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.Topology.Compactness.Compact

/-! # Nontrivial weak-manifold points for hyperbolic periodic orbits

Given a `C^1` local Poincaré return diffeomorphism around a periodic orbit on a
surface with no unit-modulus return multipliers, constructs an off-orbit point
with a convergent asymptotic phase in either forward or backward time (covering
sink, source, and saddle cases uniformly without requiring area preservation).
-/

@[expose] public noncomputable section

open Filter Module Set Topology
open scoped ComplexConjugate ContDiff Topology
open GrassmannianEquidistribution

namespace GrassmannianYangyang.Library.Dynamics

local notation "P" => ℝ × ℝ

section PlanarSpectrum

/-- Two-term linear recurrence `u 0 = 0`, `u 1 = 1`, `u (n+2) = tr * u (n+1) - det * u n`. -/
private def recSeq (tr det : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | n + 2 => tr * recSeq tr det (n + 1) - det * recSeq tr det n

private theorem recSeq_cast_eq_sum {tr det : ℝ} {z₁ z₂ : ℂ}
    (hsum : z₁ + z₂ = (tr : ℂ)) (hprod : z₁ * z₂ = (det : ℂ)) :
    ∀ n : ℕ, (recSeq tr det n : ℂ) = ∑ i ∈ Finset.range n, z₁ ^ i * z₂ ^ (n - 1 - i)
  | 0 => by simp [recSeq]
  | 1 => by simp [recSeq]
  | n + 2 => by
    have ih1 := recSeq_cast_eq_sum hsum hprod (n + 1)
    have ih0 := recSeq_cast_eq_sum hsum hprod n
    simp only [recSeq, Complex.ofReal_sub, Complex.ofReal_mul, ih1, ih0, ← hsum, ← hprod]
    have hsplit : ∑ i ∈ Finset.range (n + 1), z₁ ^ i * z₂ ^ (n + 1 - i) =
        z₂ * ∑ i ∈ Finset.range (n + 1), z₁ ^ i * z₂ ^ (n - i) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      have hle : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
      rw [show n + 1 - i = (n - i) + 1 by omega, pow_succ]
      ring
    have hmul : ∑ i ∈ Finset.range n, (z₁ * z₂) * (z₁ ^ i * z₂ ^ (n - 1 - i)) =
        z₁ * ∑ i ∈ Finset.range n, z₁ ^ i * z₂ ^ (n - i) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      have hlt : i < n := Finset.mem_range.mp hi
      rw [show n - i = (n - 1 - i) + 1 by omega, pow_succ]
      ring
    have hsub1 : ∀ i, n + 2 - 1 - i = n + 1 - i := fun _ ↦ rfl
    have hsub0 : ∀ i, n + 1 - 1 - i = n - i := fun _ ↦ rfl
    simp only [hsub1, hsub0]
    have h2 : z₁ * z₂ * ∑ i ∈ Finset.range n, z₁ ^ i * z₂ ^ (n - 1 - i) =
        z₁ * ∑ i ∈ Finset.range n, z₁ ^ i * z₂ ^ (n - i) := by
      rw [Finset.mul_sum, hmul]
    rw [Finset.sum_range_succ (fun i ↦ z₁ ^ i * z₂ ^ (n + 1 - i)), hsplit, h2,
      Finset.sum_range_succ (fun i ↦ z₁ ^ i * z₂ ^ (n - i))]
    simp only [Nat.sub_self, pow_zero, mul_one]
    ring

private theorem recSeq_tendsto_zero {tr det : ℝ} {z₁ z₂ : ℂ}
    (hsum : z₁ + z₂ = (tr : ℂ)) (hprod : z₁ * z₂ = (det : ℂ))
    (h1 : ‖z₁‖ < 1) (h2 : ‖z₂‖ < 1) :
    Tendsto (recSeq tr det) atTop (𝓝 0) := by
  let r : ℝ := max ‖z₁‖ ‖z₂‖
  have hr0 : 0 ≤ r := le_max_of_le_left (norm_nonneg z₁)
  have hr1 : r < 1 := max_lt h1 h2
  have hbound : ∀ n : ℕ, ‖recSeq tr det n‖ ≤ (n : ℝ) * r ^ (n - 1) := by
    intro n
    rw [← Complex.norm_real, recSeq_cast_eq_sum hsum hprod n]
    refine (norm_sum_le _ _).trans ?_
    have hterm : ∀ i ∈ Finset.range n, ‖z₁ ^ i * z₂ ^ (n - 1 - i)‖ ≤ r ^ (n - 1) := by
      intro i hi
      have hlt : i < n := Finset.mem_range.mp hi
      rw [norm_mul, norm_pow, norm_pow]
      calc ‖z₁‖ ^ i * ‖z₂‖ ^ (n - 1 - i)
          ≤ r ^ i * r ^ (n - 1 - i) :=
            mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) (le_max_left _ _) _)
              (pow_le_pow_left₀ (norm_nonneg _) (le_max_right _ _) _)
              (pow_nonneg (norm_nonneg _) _) (pow_nonneg hr0 _)
        _ = r ^ (i + (n - 1 - i)) := (pow_add r i (n - 1 - i)).symm
        _ = r ^ (n - 1) := by congr 1; omega
    calc ∑ i ∈ Finset.range n, ‖z₁ ^ i * z₂ ^ (n - 1 - i)‖
        ≤ ∑ _i ∈ Finset.range n, r ^ (n - 1) := Finset.sum_le_sum hterm
      _ = (n : ℝ) * r ^ (n - 1) := by simp
  have hlim : Tendsto (fun n : ℕ ↦ (n : ℝ) * r ^ (n - 1)) atTop (𝓝 0) := by
    have h0 := tendsto_self_mul_const_pow_of_abs_lt_one (r := r) (by rwa [abs_of_nonneg hr0])
    have h1' : Tendsto (fun n : ℕ ↦ ((n + 1 : ℕ) : ℝ) * r ^ n) atTop (𝓝 0) := by
      have hsum' : (fun n : ℕ ↦ ((n + 1 : ℕ) : ℝ) * r ^ n) =
          fun n : ℕ ↦ (n : ℝ) * r ^ n + r ^ n := by
        funext n; push_cast; ring
      rw [hsum', show (0 : ℝ) = 0 + 0 by norm_num]
      exact h0.add (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1)
    exact (tendsto_add_atTop_iff_nat 1).mp (by simpa using h1')
  exact squeeze_zero_norm hbound hlim

/-- If all complex multipliers of `A : P →L[ℝ] P` lie strictly inside the unit disk,
then some positive power `A ^ k` has operator norm strictly less than `1`. -/
private theorem norm_pow_lt_one_of_multipliers_lt_one (A : P →L[ℝ] P)
    (hspec : ∀ z : ℂ, Planar.Multiplier A.toLinearMap z → ‖z‖ < 1) :
    ∃ k : ℕ, 0 < k ∧ ‖A ^ k‖ < 1 := by
  let tr : ℝ := LinearMap.trace ℝ P A.toLinearMap
  let det : ℝ := LinearMap.det A.toLinearMap
  obtain ⟨z₁, hz₁⟩ := Planar.exists_multiplier A.toLinearMap
  let z₂ : ℂ := (tr : ℂ) - z₁
  have hsum : z₁ + z₂ = (tr : ℂ) := by dsimp [z₂]; ring
  have hprod : z₁ * z₂ = (det : ℂ) := by
    have h := Planar.multiplier_iff.mp hz₁
    dsimp [tr, det, z₂] at h ⊢; linear_combination -h
  have hz₂ : Planar.Multiplier A.toLinearMap z₂ := by
    rw [Planar.multiplier_iff]
    have h := Planar.multiplier_iff.mp hz₁
    dsimp [tr, det, z₂] at h ⊢; linear_combination h
  have hch : A ^ 2 = tr • A - det • (1 : P →L[ℝ] P) := by
    have h := LinearMap.aeval_self_charpoly A.toLinearMap
    rw [Planar.charpoly] at h
    refine ContinuousLinearMap.ext fun v ↦ ?_
    have hv := congrArg (fun f : Module.End ℝ P ↦ f v) h
    simp only [map_add, map_sub, map_mul, Polynomial.aeval_X_pow, Polynomial.aeval_C,
      Polynomial.aeval_X, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.zero_apply,
      Module.algebraMap_end_apply] at hv
    change (A.toLinearMap ^ 2) v = tr • A v - det • v
    rw [← sub_eq_zero]
    calc (A.toLinearMap ^ 2) v - (tr • A v - det • v)
        = (A.toLinearMap ^ 2) v - tr • A v + det • v := by abel
      _ = 0 := hv
  have hpow : ∀ n : ℕ, A ^ (n + 1) = recSeq tr det (n + 1) • A - (det * recSeq tr det n) • 1 := by
    intro n
    induction n with
    | zero => simp [recSeq]
    | succ n ih =>
      calc A ^ (n + 2)
          = A * A ^ (n + 1) := by rw [pow_succ']
        _ = A * (recSeq tr det (n + 1) • A - (det * recSeq tr det n) • 1) := by rw [ih]
        _ = recSeq tr det (n + 1) • A ^ 2 - (det * recSeq tr det n) • A := by
            rw [mul_sub, mul_smul_comm, mul_smul_comm, mul_one, ← sq]
        _ = recSeq tr det (n + 1) • (tr • A - det • 1) - (det * recSeq tr det n) • A := by
            rw [hch]
        _ = (tr * recSeq tr det (n + 1) - det * recSeq tr det n) • A -
            (det * recSeq tr det (n + 1)) • 1 := by
            rw [smul_sub, smul_smul, smul_smul]
            module
        _ = recSeq tr det (n + 2) • A - (det * recSeq tr det (n + 1)) • 1 := rfl
  have hrec := recSeq_tendsto_zero hsum hprod (hspec z₁ hz₁) (hspec z₂ hz₂)
  have hnorm : Tendsto (fun n : ℕ ↦ ‖A ^ (n + 1)‖) atTop (𝓝 0) := by
    refine squeeze_zero
      (g := fun n ↦ |recSeq tr det (n + 1)| * ‖A‖ + |det| * |recSeq tr det n| * ‖(1 : P →L[ℝ] P)‖)
      (fun _ ↦ norm_nonneg _) (fun n ↦ ?_) ?_
    · rw [hpow n]
      exact (norm_sub_le _ _).trans (by
        rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_mul])
    · have h1 := ((tendsto_add_atTop_iff_nat 1).mpr hrec).abs.mul_const ‖A‖
      have h2 := (hrec.abs.const_mul |det|).mul_const ‖(1 : P →L[ℝ] P)‖
      simpa [mul_assoc] using h1.add h2
  obtain ⟨n, hn⟩ := (hnorm.eventually (gt_mem_nhds zero_lt_one)).exists
  exact ⟨n + 1, Nat.succ_pos n, hn⟩

private theorem real_saddle_of_norm_lt_gt (A : P →L[ℝ] P) {z₁ z₂ : ℂ}
    (hz₁ : Planar.Multiplier A.toLinearMap z₁) (hz₂ : Planar.Multiplier A.toLinearMap z₂)
    (hsum : z₁ + z₂ = (LinearMap.trace ℝ P A.toLinearMap : ℂ))
    (hroots : ∀ z, Planar.Multiplier A.toLinearMap z → z = z₁ ∨ z = z₂)
    (hnz : z₁ ≠ 0) (h1lt : ‖z₁‖ < 1) (h2gt : 1 < ‖z₂‖) :
    ∃ (L : P ≃L[ℝ] P) (a b : ℝ), 0 < |a| ∧ |a| < 1 ∧ 1 < |b| ∧
      ∀ v : P, A (L v) = L (a * v.1, b * v.2) := by
  have hconj : Planar.Multiplier A.toLinearMap (conj z₁) := by
    rw [Planar.multiplier_iff] at hz₁ ⊢
    have := congrArg (starRingEnd ℂ) hz₁
    simpa [map_sub, map_add, map_mul, map_pow, Complex.conj_ofReal] using this
  have hr1 : conj z₁ = z₁ := by
    rcases hroots (conj z₁) hconj with h | h
    · exact h
    · exfalso; have := congrArg norm h; rw [Complex.norm_conj] at this; linarith
  have hz1_re : (z₁.re : ℂ) = z₁ := by
    apply Complex.ext <;> simp [Complex.conj_eq_iff_im.mp hr1]
  have hz2_re : (z₂.re : ℂ) = z₂ := by
    have h : z₂ = (LinearMap.trace ℝ P A.toLinearMap : ℂ) - z₁ := by linear_combination hsum
    rw [h, ← hz1_re]; norm_cast
  have ha : Module.End.HasEigenvalue (A.toLinearMap : Module.End ℝ P) z₁.re :=
    Planar.multiplier_ofReal.mp (hz1_re.symm ▸ hz₁)
  have hb : Module.End.HasEigenvalue (A.toLinearMap : Module.End ℝ P) z₂.re :=
    Planar.multiplier_ofReal.mp (hz2_re.symm ▸ hz₂)
  have ha_abs : |z₁.re| = ‖z₁‖ := by rw [← Real.norm_eq_abs, ← Complex.norm_real, hz1_re]
  have hb_abs : |z₂.re| = ‖z₂‖ := by rw [← Real.norm_eq_abs, ← Complex.norm_real, hz2_re]
  have hab : z₁.re ≠ z₂.re := fun h ↦ by linarith [congrArg abs h]
  obtain ⟨L, hL⟩ := Planar.eigenbasis hab ha hb
  exact ⟨L, z₁.re, z₂.re, ha_abs ▸ norm_pos_iff.mpr hnz, ha_abs ▸ h1lt, hb_abs ▸ h2gt, hL⟩

/-- Spectral trichotomy for an invertible hyperbolic linear map `A : P →L[ℝ] P`:
either `A` is a pure contraction, `A⁻¹` is a pure contraction, or `A` is a real saddle. -/
private theorem planar_spectral_trichotomy (A Ainv : P →L[ℝ] P)
    (hAA : A.comp Ainv = ContinuousLinearMap.id ℝ P)
    (hh : ∀ z : ℂ, Planar.Multiplier A.toLinearMap z → ‖z‖ ≠ 1) :
    (∀ z : ℂ, Planar.Multiplier A.toLinearMap z → ‖z‖ < 1) ∨
    (∀ z : ℂ, Planar.Multiplier Ainv.toLinearMap z → ‖z‖ < 1) ∨
    (∃ (L : P ≃L[ℝ] P) (a b : ℝ), 0 < |a| ∧ |a| < 1 ∧ 1 < |b| ∧
      ∀ v : P, A (L v) = L (a * v.1, b * v.2)) := by
  let tr : ℝ := LinearMap.trace ℝ P A.toLinearMap
  let det : ℝ := LinearMap.det A.toLinearMap
  have hdet_ne : det ≠ 0 := by
    intro h0
    have h1 : LinearMap.det (A.toLinearMap * Ainv.toLinearMap) = 1 := by
      have hm : A.toLinearMap * Ainv.toLinearMap = 1 :=
        congrArg ContinuousLinearMap.toLinearMap hAA
      rw [hm, map_one]
    rw [map_mul] at h1
    change det * LinearMap.det Ainv.toLinearMap = 1 at h1
    rw [h0, zero_mul] at h1
    norm_num at h1
  have hnz : ∀ z, Planar.Multiplier A.toLinearMap z → z ≠ 0 := by
    intro z hz h0
    rw [Planar.multiplier_iff, h0] at hz
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, sub_zero,
      zero_add, Complex.ofReal_eq_zero] at hz
    exact hdet_ne hz
  have hinv_mult : ∀ w, Planar.Multiplier Ainv.toLinearMap w →
      w ≠ 0 ∧ Planar.Multiplier A.toLinearMap w⁻¹ := by
    intro w hw
    obtain ⟨v, hv⟩ := hw.exists_hasEigenvector
    have hcomp : (A.toLinearMap.baseChange ℂ) ((Ainv.toLinearMap.baseChange ℂ) v) = v := by
      have hc : (A.toLinearMap ∘ₗ Ainv.toLinearMap).baseChange ℂ = LinearMap.id := by
        have h1 : A.toLinearMap ∘ₗ Ainv.toLinearMap = LinearMap.id :=
          congrArg ContinuousLinearMap.toLinearMap hAA
        rw [h1, LinearMap.baseChange_id]
      have hbc := congrArg (fun f ↦ f v)
        (LinearMap.baseChange_comp (R := ℝ) (A := ℂ) Ainv.toLinearMap A.toLinearMap)
      rw [hc] at hbc
      exact hbc.symm
    have hAv : w • (A.toLinearMap.baseChange ℂ) v = v := by
      rw [← map_smul, ← hv.apply_eq_smul, hcomp]
    have hw0 : w ≠ 0 := by intro h0; rw [h0, zero_smul] at hAv; exact hv.2 hAv.symm
    refine ⟨hw0, Module.End.hasEigenvalue_of_hasEigenvector ⟨?_, hv.2⟩⟩
    rw [Module.End.mem_eigenspace_iff]
    calc (A.toLinearMap.baseChange ℂ) v
        = w⁻¹ • (w • (A.toLinearMap.baseChange ℂ) v) := by
            rw [smul_smul, inv_mul_cancel₀ hw0, one_smul]
      _ = w⁻¹ • v := by rw [hAv]
  obtain ⟨z₁, hz₁⟩ := Planar.exists_multiplier A.toLinearMap
  let z₂ : ℂ := (tr : ℂ) - z₁
  have hsum : z₁ + z₂ = (tr : ℂ) := by dsimp [z₂]; ring
  have hprod : z₁ * z₂ = (det : ℂ) := by
    have h := Planar.multiplier_iff.mp hz₁; dsimp [tr, det, z₂] at h ⊢; linear_combination -h
  have hz₂ : Planar.Multiplier A.toLinearMap z₂ := by
    rw [Planar.multiplier_iff]; have h := Planar.multiplier_iff.mp hz₁
    dsimp [tr, det, z₂] at h ⊢; linear_combination h
  have hroots : ∀ z, Planar.Multiplier A.toLinearMap z → z = z₁ ∨ z = z₂ := by
    intro z hz
    have h := Planar.multiplier_iff.mp hz
    have hfac : (z - z₁) * (z - z₂) = 0 := by
      dsimp [tr, det, z₂] at h ⊢; linear_combination h + hprod
    rcases mul_eq_zero.mp hfac with h1 | h2
    · exact .inl (sub_eq_zero.mp h1)
    · exact .inr (sub_eq_zero.mp h2)
  rcases lt_or_gt_of_ne (hh z₁ hz₁) with h1lt | h1gt <;>
    rcases lt_or_gt_of_ne (hh z₂ hz₂) with h2lt | h2gt
  · left; intro z hz; rcases hroots z hz with rfl | rfl <;> assumption
  · right; right
    exact real_saddle_of_norm_lt_gt A hz₁ hz₂ hsum hroots (hnz z₁ hz₁) h1lt h2gt
  · right; right
    exact real_saddle_of_norm_lt_gt A hz₂ hz₁ (by rw [add_comm, hsum])
      (fun z hz ↦ (hroots z hz).symm) (hnz z₂ hz₂) h2lt h1gt
  · right; left
    intro w hw
    obtain ⟨hw0, hwinv⟩ := hinv_mult w hw
    have hgt : 1 < ‖w⁻¹‖ := by rcases hroots w⁻¹ hwinv with h | h <;> rw [h] <;> assumption
    rw [norm_inv] at hgt
    have hwpos : 0 < ‖w‖ := norm_pos_iff.mpr hw0
    simpa using (lt_inv_comm₀ zero_lt_one hwpos).mp hgt

end PlanarSpectrum

section ContractionOrbits

private theorem hasFDerivAt_iterate {F : P → P} (h0 : F 0 = 0) (hF : DifferentiableAt ℝ F 0) :
    ∀ k : ℕ, F^[k] 0 = 0 ∧ HasFDerivAt (F^[k]) ((fderiv ℝ F 0) ^ k) 0
  | 0 => ⟨rfl, hasFDerivAt_id 0⟩
  | k + 1 => by
    obtain ⟨hk0, hkd⟩ := hasFDerivAt_iterate h0 hF k
    refine ⟨by rw [Function.iterate_succ_apply', hk0, h0], ?_⟩
    have hF' : HasFDerivAt F (fderiv ℝ F 0) (F^[k] 0) := by rw [hk0]; exact hF.hasFDerivAt
    have hcomp := hF'.comp 0 hkd
    change HasFDerivAt (F ∘ F^[k]) (fderiv ℝ F 0 * fderiv ℝ F 0 ^ k) 0 at hcomp
    simpa only [Function.iterate_succ', pow_succ'] using hcomp

private theorem hasFDerivAt_linear_bound {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : E → F} {L : E →L[ℝ] F} (h0 : f 0 = 0) (hf : HasFDerivAt f L 0) :
    ∃ δ > 0, ∃ M : ℝ, 1 ≤ M ∧ ∀ y : E, ‖y‖ < δ → ‖f y‖ ≤ M * ‖y‖ := by
  obtain ⟨δ, hδ, hδb⟩ := Metric.eventually_nhds_iff.mp (hf.isLittleO.bound zero_lt_one)
  refine ⟨δ, hδ, ‖L‖ + 1, by linarith [norm_nonneg L], fun y hy ↦ ?_⟩
  have hy' := hδb (by simpa [dist_zero_right] using hy)
  simp only [sub_zero, h0, one_mul] at hy'
  calc ‖f y‖ = ‖(f y - L y) + L y‖ := by abel_nf
    _ ≤ ‖f y - L y‖ + ‖L y‖ := norm_add_le _ _
    _ ≤ ‖y‖ + ‖L‖ * ‖y‖ := add_le_add hy' (L.le_opNorm y)
    _ = (‖L‖ + 1) * ‖y‖ := by ring

/-- From a `C^1` fixed point `F 0 = 0` whose `k`-th derivative power has norm `< 1`,
every sufficiently small nonzero point has geometrically decaying forward orbit. -/
private theorem exists_exp_contracted_of_pow_lt_one {F : P → P}
    (h0 : F 0 = 0) (hF : DifferentiableAt ℝ F 0) {k : ℕ} (hk : 0 < k)
    (hlt : ‖(fderiv ℝ F 0) ^ k‖ < 1) :
    ∃ θ : ℝ, 0 ≤ θ ∧ θ < 1 ∧
      ∀ ε : ℝ, 0 < ε → ∃ y : P, y ≠ 0 ∧ ∀ n : ℕ, ‖F^[n] y‖ ≤ ε * θ ^ n := by
  let θ₀ : ℝ := (‖(fderiv ℝ F 0) ^ k‖ + 1) / 2
  have hθ₀_pos : 0 < θ₀ := by dsimp [θ₀]; linarith [norm_nonneg ((fderiv ℝ F 0) ^ k)]
  have hθ₀_lt : θ₀ < 1 := by dsimp [θ₀]; linarith
  have hFk := (hasFDerivAt_iterate h0 hF k).2
  have hFk0 := (hasFDerivAt_iterate h0 hF k).1
  have hbound_k : ∀ᶠ y in 𝓝 (0 : P), ‖F^[k] y‖ ≤ θ₀ * ‖y‖ := by
    have hlo := hFk.isLittleO.bound (show 0 < (1 - ‖(fderiv ℝ F 0) ^ k‖) / 2 by linarith)
    filter_upwards [hlo] with y hy
    simp only [sub_zero, hFk0] at hy
    calc ‖F^[k] y‖
        = ‖(F^[k] y - ((fderiv ℝ F 0) ^ k) y) + ((fderiv ℝ F 0) ^ k) y‖ := by abel_nf
      _ ≤ ‖F^[k] y - ((fderiv ℝ F 0) ^ k) y‖ + ‖((fderiv ℝ F 0) ^ k) y‖ := norm_add_le _ _
      _ ≤ (1 - ‖(fderiv ℝ F 0) ^ k‖) / 2 * ‖y‖ + ‖(fderiv ℝ F 0) ^ k‖ * ‖y‖ :=
          add_le_add hy (ContinuousLinearMap.le_opNorm _ _)
      _ = θ₀ * ‖y‖ := by dsimp [θ₀]; ring
  obtain ⟨δ₀, hδ₀_pos, hδ₀⟩ := Metric.eventually_nhds_iff.mp hbound_k
  have hstep_j : ∀ j : Fin k, ∃ δ > 0, ∃ M : ℝ, 1 ≤ M ∧
      ∀ y : P, ‖y‖ < δ → ‖F^[j.val] y‖ ≤ M * ‖y‖ :=
    fun j ↦ hasFDerivAt_linear_bound (hasFDerivAt_iterate h0 hF j.val).1
      (hasFDerivAt_iterate h0 hF j.val).2
  choose δj hδj_pos Mj hMj_ge hMj using hstep_j
  let S : Finset (Fin k) := Finset.univ
  have hSne : S.Nonempty := ⟨⟨0, hk⟩, Finset.mem_univ _⟩
  let δ₁ : ℝ := min δ₀ (S.inf' hSne δj)
  have hδ₁_pos : 0 < δ₁ := lt_min hδ₀_pos ((Finset.lt_inf'_iff hSne).mpr fun j _ ↦ hδj_pos j)
  let M : ℝ := S.sup' hSne Mj
  have hM_ge : 1 ≤ M := (hMj_ge ⟨0, hk⟩).trans (Finset.le_sup' Mj (Finset.mem_univ _))
  let θ : ℝ := θ₀ ^ ((1 : ℝ) / (k : ℝ))
  have hθ_pos : 0 < θ := Real.rpow_pos_of_pos hθ₀_pos _
  have hθ_lt : θ < 1 := Real.rpow_lt_one hθ₀_pos.le hθ₀_lt (by positivity)
  have hθ_pow : θ ^ k = θ₀ := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hθ₀_pos.le,
      one_div_mul_cancel (Nat.cast_ne_zero.mpr hk.ne'), Real.rpow_one]
  refine ⟨θ, hθ_pos.le, hθ_lt, fun ε hε ↦ ?_⟩
  let r : ℝ := min (δ₁ / 2) (ε * θ₀ / (2 * M))
  have hr_pos : 0 < r := lt_min (half_pos hδ₁_pos) (by positivity)
  refine ⟨(r, 0), fun h ↦ hr_pos.ne' (congrArg Prod.fst h), fun n ↦ ?_⟩
  have hry : ‖(r, (0 : ℝ))‖ = r := by
    rw [Prod.norm_def, Real.norm_eq_abs, abs_of_pos hr_pos, norm_zero, max_eq_left hr_pos.le]
  have hiter_k : ∀ q : ℕ, ‖(F^[k])^[q] (r, 0)‖ ≤ θ₀ ^ q * r := by
    intro q
    induction q with
    | zero => simp [hry]
    | succ q ih =>
      have hlt_δ : ‖(F^[k])^[q] (r, 0)‖ < δ₀ := by
        have h1 : θ₀ ^ q ≤ 1 := pow_le_one₀ hθ₀_pos.le hθ₀_lt.le
        have h2 : r < δ₁ := (min_le_left _ _).trans_lt (half_lt_self hδ₁_pos)
        exact ih.trans_lt
          ((mul_le_of_le_one_left hr_pos.le h1).trans_lt (h2.trans_le (min_le_left _ _)))
      rw [Function.iterate_succ_apply']
      calc ‖F^[k] ((F^[k])^[q] (r, 0))‖
          ≤ θ₀ * ‖(F^[k])^[q] (r, 0)‖ := hδ₀ (by simpa [dist_zero_right] using hlt_δ)
        _ ≤ θ₀ * (θ₀ ^ q * r) := mul_le_mul_of_nonneg_left ih hθ₀_pos.le
        _ = θ₀ ^ (q + 1) * r := by rw [pow_succ']; ring
  let q : ℕ := n / k
  let j : Fin k := ⟨n % k, Nat.mod_lt n hk⟩
  have hdecomp : F^[n] (r, 0) = F^[j.val] ((F^[k])^[q] (r, 0)) := by
    rw [← Function.iterate_mul, ← Function.iterate_add_apply]
    congr 1; dsimp [q, j]; have := Nat.div_add_mod n k; omega
  rw [hdecomp]
  have hlt_δj : ‖(F^[k])^[q] (r, 0)‖ < δj j := by
    have h1 : θ₀ ^ q ≤ 1 := pow_le_one₀ hθ₀_pos.le hθ₀_lt.le
    have h2 : r < δ₁ := (min_le_left _ _).trans_lt (half_lt_self hδ₁_pos)
    exact (hiter_k q).trans_lt ((mul_le_of_le_one_left hr_pos.le h1).trans_lt
      (h2.trans_le ((min_le_right _ _).trans (Finset.inf'_le δj (Finset.mem_univ j)))))
  have hpow_le : θ₀ ^ q * θ₀ ≤ θ ^ n := by
    rw [← pow_succ, ← hθ_pow, ← pow_mul]
    apply pow_le_pow_of_le_one hθ_pos.le hθ_lt.le
    have hmod : n % k < k := Nat.mod_lt n hk
    have hdiv : k * q + n % k = n := Nat.div_add_mod n k
    nlinarith
  have hprod_nn : 0 ≤ θ₀ ^ q * θ₀ := by positivity
  calc ‖F^[j.val] ((F^[k])^[q] (r, 0))‖
      ≤ Mj j * ‖(F^[k])^[q] (r, 0)‖ := hMj j _ hlt_δj
    _ ≤ M * (θ₀ ^ q * r) :=
        mul_le_mul (Finset.le_sup' Mj (Finset.mem_univ j)) (hiter_k q) (norm_nonneg _) (by linarith)
    _ ≤ M * (θ₀ ^ q * (ε * θ₀ / (2 * M))) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (min_le_right _ _) (pow_nonneg hθ₀_pos.le _)) (by linarith)
    _ = (ε / 2) * (θ₀ ^ q * θ₀) := by field_simp
    _ ≤ ε * (θ₀ ^ q * θ₀) := mul_le_mul_of_nonneg_right (by linarith) hprod_nn
    _ ≤ ε * θ ^ n := mul_le_mul_of_nonneg_left hpow_le hε.le

/-- Given a `C^1` planar map `R0` with `DiagonalSaddle R0` and its local stable graph `w`,
the induced 1D dynamics on the stable graph contracts geometrically near `0`. -/
private theorem saddle_graph_exp_decay {R0 : P → P} {w : P → ℝ} {a b r : ℝ}
    (hR0 : R0 0 = 0) (hR0_d : DifferentiableAt ℝ R0 0)
    (hR_fd : ∀ v : P, fderiv ℝ R0 0 v = (a * v.1, b * v.2))
    (ha1 : |a| < 1) (hw0 : w 0 = 0) (hwc : DifferentiableAt ℝ w 0)
    (hr_iff : ∀ᶠ v : ℝ × P in 𝓝 0, v.2 ∈ trappedStable R0 r ↔ v.2.2 = w (v.1, v.2.1)) :
    ∃ θ : ℝ, 0 ≤ θ ∧ θ < 1 ∧
      ∀ ε : ℝ, 0 < ε → ∃ y : P, y.1 ≠ 0 ∧ ∀ n : ℕ, ‖R0^[n] y‖ ≤ ε * θ ^ n := by
  obtain ⟨δ_g, hδ_g_pos, hδ_g⟩ := Metric.eventually_nhds_iff.mp hr_iff
  let φ : ℝ → P := fun x ↦ (x, w (0, x))
  let g : ℝ → ℝ := fun x ↦ (R0 (φ x)).1
  have hφ0 : φ 0 = 0 := Prod.ext rfl hw0
  have hφ_diff : DifferentiableAt ℝ φ 0 :=
    differentiableAt_id.prodMk
      (hwc.comp (0 : ℝ) ((differentiableAt_const (0 : ℝ)).prodMk differentiableAt_id))
  have hg_deriv : HasDerivAt g a 0 := by
    have hcomp := (hφ0 ▸ hR0_d.hasFDerivAt : HasFDerivAt R0 (fderiv ℝ R0 0) (φ 0)).comp_hasDerivAt
      0 hφ_diff.hasDerivAt
    have hfst := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt 0 hcomp
    have hd1 : (deriv φ 0).1 = 1 := by
      have h1 := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt 0 hφ_diff.hasDerivAt
      have h2 : HasDerivAt (Prod.fst ∘ φ) 1 0 := hasDerivAt_id 0
      exact h1.unique h2
    have hval : (fderiv ℝ R0 0 (deriv φ 0)).1 = a := by rw [hR_fd, hd1, mul_one]
    change HasDerivAt (Prod.fst ∘ R0 ∘ φ) a 0
    rwa [← hval]
  let θ : ℝ := (|a| + 1) / 2
  have hθ_pos : 0 < θ := by dsimp [θ]; linarith [abs_nonneg a]
  have hθ_lt : θ < 1 := by dsimp [θ]; linarith
  have hg_bound : ∀ᶠ x : ℝ in 𝓝 0, |g x| ≤ θ * |x| := by
    have hlo := hg_deriv.isLittleO.bound (show 0 < (1 - |a|) / 2 by linarith)
    filter_upwards [hlo] with x hx
    have hg0 : g 0 = 0 := by dsimp [g]; rw [hφ0, hR0]; rfl
    simp only [sub_zero, hg0, smul_eq_mul, Real.norm_eq_abs] at hx
    calc |g x| = |(g x - x * a) + x * a| := by ring_nf
      _ ≤ |g x - x * a| + |x * a| := abs_add_le _ _
      _ ≤ (1 - |a|) / 2 * |x| + |a| * |x| := by
          rw [abs_mul, mul_comm |x| |a|]; exact add_le_add hx le_rfl
      _ = θ * |x| := by dsimp [θ]; ring
  obtain ⟨δ_w, hδ_w_pos, K, hK_ge, hφ_lin⟩ :=
    hasFDerivAt_linear_bound hφ0 hφ_diff.hasDerivAt.hasFDerivAt
  have hφ_ev : ∀ᶠ x : ℝ in 𝓝 0, ‖φ x‖ ≤ K * |x| := Metric.eventually_nhds_iff.mpr
    ⟨δ_w, hδ_w_pos, fun y hy ↦ hφ_lin y (by simpa [dist_zero_right] using hy)⟩
  have hR_small : ∀ᶠ x : ℝ in 𝓝 0, ‖R0 (φ x)‖ < δ_g := by
    have ht := (hR0 ▸ hR0_d.continuousAt.tendsto).comp (hφ0 ▸ hφ_diff.continuousAt.tendsto)
    exact (ht.eventually (Metric.ball_mem_nhds 0 hδ_g_pos)).mono fun _ hx ↦ by
      simpa [Metric.mem_ball, dist_zero_right] using hx
  obtain ⟨δ, hδ_pos, hδ⟩ := Metric.eventually_nhds_iff.mp ((hg_bound.and hφ_ev).and hR_small)
  have hδ' : 0 < min δ (δ_g / (2 * K)) := lt_min hδ_pos (by positivity)
  refine ⟨θ, hθ_pos.le, hθ_lt, fun ε hε ↦ ?_⟩
  let x₀ : ℝ := min (min δ (δ_g / (2 * K)) / 2) (ε / (2 * K))
  have hx₀_pos : 0 < x₀ := lt_min (half_pos hδ') (by positivity)
  have hstep : ∀ x : ℝ, |x| ≤ x₀ → R0 (φ x) = φ (g x) ∧ |g x| ≤ θ * |x| ∧ ‖φ x‖ ≤ K * |x| := by
    intro x hx
    have hx_lt_δ : |x| < δ :=
      hx.trans_lt (((min_le_left _ _).trans_lt (half_lt_self hδ')).trans_le (min_le_left _ _))
    have hx_lt_dg : K * |x| < δ_g := by
      have h1 : |x| < δ_g / (2 * K) :=
        hx.trans_lt (((min_le_left _ _).trans_lt (half_lt_self hδ')).trans_le (min_le_right _ _))
      have h2 := mul_lt_mul_of_pos_left h1 (show 0 < K by linarith)
      rw [show K * (δ_g / (2 * K)) = δ_g / 2 by field_simp] at h2; linarith
    obtain ⟨⟨hgx, hφx⟩, hRx⟩ := hδ (by simpa [dist_zero_right] using hx_lt_δ)
    have hφ_in : dist ((0 : ℝ), φ x) 0 < δ_g := by
      rw [dist_zero_right, Prod.norm_def, norm_zero, max_eq_right (norm_nonneg _)]
      exact hφx.trans_lt hx_lt_dg
    have htrapped : φ x ∈ trappedStable R0 r := (hδ_g hφ_in).mpr rfl
    have htrapped_next : R0 (φ x) ∈ trappedStable R0 r :=
      ⟨fun n ↦ by simpa only [← Function.iterate_succ_apply] using htrapped.1 (n + 1),
       (htrapped.2.comp (tendsto_add_atTop_nat 1)).congr fun n ↦
         (Function.iterate_succ_apply R0 n (φ x)).symm⟩
    have hR_in : dist ((0 : ℝ), R0 (φ x)) 0 < δ_g := by
      rw [dist_zero_right, Prod.norm_def, norm_zero, max_eq_right (norm_nonneg _)]; exact hRx
    exact ⟨Prod.ext rfl ((hδ_g hR_in).mp htrapped_next), hgx, hφx⟩
  have hiter : ∀ n : ℕ, R0^[n] (φ x₀) = φ (g^[n] x₀) ∧ |g^[n] x₀| ≤ θ ^ n * x₀ := by
    intro n
    induction n with
    | zero => simp [abs_of_pos hx₀_pos]
    | succ n ih =>
      have hle : |g^[n] x₀| ≤ x₀ :=
        ih.2.trans (mul_le_of_le_one_left hx₀_pos.le (pow_le_one₀ hθ_pos.le hθ_lt.le))
      obtain ⟨hR_eq, hg_le, _⟩ := hstep (g^[n] x₀) hle
      refine ⟨by rw [Function.iterate_succ_apply' R0, ih.1, hR_eq,
          ← Function.iterate_succ_apply' g], ?_⟩
      rw [Function.iterate_succ_apply']
      exact hg_le.trans ((mul_le_mul_of_nonneg_left ih.2 hθ_pos.le).trans_eq (by
        rw [pow_succ']; ring))
  refine ⟨φ x₀, hx₀_pos.ne', fun n ↦ ?_⟩
  rw [(hiter n).1]
  have hle : |g^[n] x₀| ≤ x₀ :=
    (hiter n).2.trans (mul_le_of_le_one_left hx₀_pos.le (pow_le_one₀ hθ_pos.le hθ_lt.le))
  calc ‖φ (g^[n] x₀)‖ ≤ K * |g^[n] x₀| := (hstep _ hle).2.2
    _ ≤ K * (θ ^ n * x₀) := mul_le_mul_of_nonneg_left (hiter n).2 (by linarith)
    _ ≤ K * (θ ^ n * (ε / (2 * K))) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (min_le_right _ _) (pow_nonneg hθ_pos.le _)) (by linarith)
    _ = (ε / 2) * θ ^ n := by field_simp
    _ ≤ ε * θ ^ n := mul_le_mul_of_nonneg_right (by linarith) (pow_nonneg hθ_pos.le _)

/-- From a `C^1` planar saddle `F 0 = 0` with diagonalized eigenvalues `0 < |a| < 1 < |b|`,
the local stable graph `Saddle.stable_graph` supplies arbitrarily small nonzero points
with geometrically decaying forward orbit. -/
private theorem exists_exp_contracted_of_saddle {F : P → P}
    (h0 : F 0 = 0) (hF : ContDiffAt ℝ 1 F 0) (L : P ≃L[ℝ] P)
    {a b : ℝ} (ha0 : 0 < |a|) (ha1 : |a| < 1) (hb1 : 1 < |b|)
    (hL : ∀ v : P, fderiv ℝ F 0 (L v) = L (a * v.1, b * v.2)) :
    ∃ θ : ℝ, 0 ≤ θ ∧ θ < 1 ∧
      ∀ ε : ℝ, 0 < ε → ∃ y : P, y ≠ 0 ∧ ∀ n : ℕ, ‖F^[n] y‖ ≤ ε * θ ^ n := by
  let R : ℝ → P → P := fun _ y ↦ L.symm (F (L y))
  have hR_smooth : ContDiffAt ℝ 1 (Function.uncurry R) 0 := by
    have h1 : ContDiffAt ℝ 1 (fun q : ℝ × P ↦ L q.2) 0 :=
      L.contDiff.contDiffAt.comp 0 contDiffAt_snd
    have h0L : L (0 : ℝ × P).2 = 0 := map_zero L
    have h2 : ContDiffAt ℝ 1 (F ∘ fun q : ℝ × P ↦ L q.2) 0 :=
      ContDiffAt.comp (0 : ℝ × P) (h0L ▸ hF) h1
    exact L.symm.contDiff.contDiffAt.comp _ h2
  have hR0 : ∀ᶠ s : ℝ in 𝓝 0, R s 0 = 0 := Eventually.of_forall fun _ ↦ by
    simp [R, map_zero, h0]
  have hR_fderiv : ∀ v : P, fderiv ℝ (R 0) 0 v = (a * v.1, b * v.2) := by
    intro v
    have hdF : DifferentiableAt ℝ F 0 := hF.differentiableAt one_ne_zero
    have h1 : HasFDerivAt (fun y ↦ F (L y)) ((fderiv ℝ F 0).comp L.toContinuousLinearMap) 0 :=
      (show HasFDerivAt F (fderiv ℝ F 0) (L 0) by rw [map_zero]; exact hdF.hasFDerivAt).comp
        0 L.hasFDerivAt
    have h2 : HasFDerivAt (R 0) (L.symm.toContinuousLinearMap.comp
        ((fderiv ℝ F 0).comp L.toContinuousLinearMap)) 0 :=
      L.symm.hasFDerivAt.comp 0 h1
    rw [h2.fderiv]
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_coe, hL,
      L.symm_apply_apply]
  obtain ⟨w, hw0, hwc, hgraph, _⟩ :=
    Saddle.stable_graph hR_smooth hR0 ⟨a, b, ha0, ha1, hb1, hR_fderiv⟩
  obtain ⟨r, _, hr_iff⟩ :=
    ((show ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < r from self_mem_nhdsWithin).and hgraph).exists
  have hR0_d : DifferentiableAt ℝ (R 0) 0 :=
    (hR_smooth.differentiableAt one_ne_zero).comp 0
      ((differentiableAt_const (0 : ℝ)).prodMk differentiableAt_id)
  obtain ⟨θ, hθ0, hθ1, hex⟩ := saddle_graph_exp_decay (R0 := R 0) (w := w) (r := r)
    (by simp [R, map_zero, h0]) hR0_d hR_fderiv ha1 hw0 (hwc.differentiableAt one_ne_zero) hr_iff
  have hLpos : 0 < ‖L.toContinuousLinearMap‖ + 1 := by
    linarith [norm_nonneg L.toContinuousLinearMap]
  refine ⟨θ, hθ0, hθ1, fun ε hε ↦ ?_⟩
  obtain ⟨y, hy1, hy_dec⟩ := hex (ε / (‖L.toContinuousLinearMap‖ + 1)) (by positivity)
  have hconj : ∀ n : ℕ, F^[n] (L y) = L ((R 0)^[n] y) := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']
      dsimp [R]; rw [L.apply_symm_apply]
  refine ⟨L y, fun h ↦ hy1 (congrArg Prod.fst (L.injective (h.trans (map_zero L).symm))),
    fun n ↦ ?_⟩
  rw [hconj n]
  calc ‖L ((R 0)^[n] y)‖
      ≤ ‖L.toContinuousLinearMap‖ * ‖(R 0)^[n] y‖ := L.toContinuousLinearMap.le_opNorm _
    _ ≤ (‖L.toContinuousLinearMap‖ + 1) * ((ε / (‖L.toContinuousLinearMap‖ + 1)) * θ ^ n) :=
        mul_le_mul (by linarith) (hy_dec n) (norm_nonneg _) hLpos.le
    _ = ε * θ ^ n := by field_simp

/-- Given a `C^1` local Poincaré return diffeomorphism `(F, Finv)` at `0` with no
unit-modulus multipliers, either `F` or `Finv` admits arbitrarily small nonzero
points with geometrically decaying forward iterates. -/
theorem exists_hyperbolic_contracted_point {F Finv : P → P}
    (hF0 : F 0 = 0) (hF : ContDiffAt ℝ 1 F 0)
    (hFinv0 : Finv 0 = 0) (hFinv : ContDiffAt ℝ 1 Finv 0)
    (hFF : ∀ᶠ y in 𝓝 (0 : P), F (Finv y) = y)
    (hh : ∀ z : ℂ, Planar.Multiplier (fderiv ℝ F 0).toLinearMap z → ‖z‖ ≠ 1) :
    (∃ θ : ℝ, 0 ≤ θ ∧ θ < 1 ∧
      ∀ ε : ℝ, 0 < ε → ∃ y : P, y ≠ 0 ∧ ∀ n : ℕ, ‖F^[n] y‖ ≤ ε * θ ^ n) ∨
    (∃ θ : ℝ, 0 ≤ θ ∧ θ < 1 ∧
      ∀ ε : ℝ, 0 < ε → ∃ y : P, y ≠ 0 ∧ ∀ n : ℕ, ‖Finv^[n] y‖ ≤ ε * θ ^ n) := by
  have hdF : DifferentiableAt ℝ F 0 := hF.differentiableAt one_ne_zero
  have hdFinv : DifferentiableAt ℝ Finv 0 := hFinv.differentiableAt one_ne_zero
  have hAA : (fderiv ℝ F 0).comp (fderiv ℝ Finv 0) = ContinuousLinearMap.id ℝ P := by
    have hc : fderiv ℝ (F ∘ Finv) 0 = fderiv ℝ id 0 := Filter.EventuallyEq.fderiv_eq hFF
    rw [fderiv_comp 0 (hFinv0.symm ▸ hdF) hdFinv, hFinv0, fderiv_id] at hc
    exact hc
  rcases planar_spectral_trichotomy (fderiv ℝ F 0) (fderiv ℝ Finv 0) hAA hh with
    hsink | hsource | ⟨L, a, b, ha0, ha1, hb1, hL⟩
  · obtain ⟨k, hk, hlt⟩ := norm_pow_lt_one_of_multipliers_lt_one (fderiv ℝ F 0) hsink
    exact .inl (exists_exp_contracted_of_pow_lt_one hF0 hdF hk hlt)
  · obtain ⟨k, hk, hlt⟩ := norm_pow_lt_one_of_multipliers_lt_one (fderiv ℝ Finv 0) hsource
    exact .inr (exists_exp_contracted_of_pow_lt_one hFinv0 hdFinv hk hlt)
  · exact .inl (exists_exp_contracted_of_saddle hF0 hF L ha0 ha1 hb1 hL)

end ContractionOrbits

section WeakManifoldBridge

variable {N : Type*} [TopologicalSpace N] [T2Space N]

omit [T2Space N] in
private theorem flow_iterate_period (φ : Flow ℝ N) {p : N} {T : ℝ}
    (hT : φ T p = p) : ∀ n : ℕ, φ ((n : ℝ) * T) p = p
  | 0 => by simp
  | n + 1 => by
    push_cast
    rw [add_mul, one_mul, φ.map_add, hT, flow_iterate_period φ hT n]

omit [T2Space N] in
/-- Compact-interval uniform tube lemma for a continuous flow near a point `p`:
for any open neighborhood `U` of the diagonal in `N × N`, there exist `η > 0`
and an open neighborhood `V` of `p` such that `(φ r q, φ (r + δt) p) ∈ U`
for all `r ∈ [0, M]`, `q ∈ V`, and `|δt| < η`. -/
private theorem flow_tube_diag (φ : Flow ℝ N) (p : N) (M : ℝ)
    {U : Set (N × N)} (hUopen : IsOpen U) (hUdiag : ∀ x : N, (x, x) ∈ U) :
    ∃ (V : Set N) (η : ℝ), IsOpen V ∧ p ∈ V ∧ 0 < η ∧
      ∀ r ∈ Icc 0 M, ∀ q ∈ V, ∀ δt : ℝ, |δt| < η → (φ r q, φ (r + δt) p) ∈ U := by
  let F : ℝ × (N × ℝ) → N × N := fun w ↦ (φ w.1 w.2.1, φ (w.1 + w.2.2) p)
  have hFcont : Continuous F :=
    (φ.cont'.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
      (φ.cont'.comp
        ((continuous_fst.add (continuous_snd.comp continuous_snd)).prodMk continuous_const))
  have hsub : Icc 0 M ×ˢ ({(p, (0 : ℝ))} : Set (N × ℝ)) ⊆ F ⁻¹' U := by
    rintro ⟨r, q, δt⟩ ⟨_, hmem⟩
    rw [mem_singleton_iff, Prod.mk.injEq] at hmem
    simp only [mem_preimage, F, hmem.1, hmem.2, add_zero]
    exact hUdiag (φ r p)
  obtain ⟨U₁, W, _, hWopen, hU₁sub, hWmem, hWsub⟩ :=
    generalized_tube_lemma isCompact_Icc isCompact_singleton (hUopen.preimage hFcont) hsub
  have hp0 : (p, (0 : ℝ)) ∈ W := hWmem rfl
  obtain ⟨V, V', hVopen, hV'open, hpV, h0V', hVV'⟩ := isOpen_prod_iff.mp hWopen p 0 hp0
  obtain ⟨η, hη_pos, hη_sub⟩ := Metric.isOpen_iff.mp hV'open 0 h0V'
  refine ⟨V, η, hVopen, hpV, hη_pos, fun r hr q hq δt hδt ↦ ?_⟩
  have hmem : (q, δt) ∈ W :=
    hVV' ⟨hq, hη_sub (by simpa [Metric.mem_ball, dist_zero_right] using hδt)⟩
  exact hWsub (show (r, (q, δt)) ∈ U₁ ×ˢ W from ⟨hU₁sub hr, hmem⟩)

private theorem tseq_find_interval {tseq : ℕ → ℝ} {c : ℝ} (hc : 0 < c)
    (h0 : tseq 0 = 0) (hstep : ∀ n : ℕ, tseq n + c ≤ tseq (n + 1))
    {N : ℕ} {t : ℝ} (ht : tseq N ≤ t) :
    ∃ n : ℕ, N ≤ n ∧ tseq n ≤ t ∧ t < tseq (n + 1) := by
  have hge : ∀ n : ℕ, (n : ℝ) * c ≤ tseq n := by
    intro n; induction n with
    | zero => simp [h0]
    | succ n ih => push_cast; linarith [hstep n]
  have htop : Tendsto tseq atTop atTop :=
    tendsto_atTop_mono hge (tendsto_natCast_atTop_atTop.atTop_mul_const hc)
  have hex : ∃ m : ℕ, t < tseq m := (htop.eventually (eventually_gt_atTop t)).exists
  let m := Nat.find hex
  have hm_gt : t < tseq m := Nat.find_spec hex
  have hm_pos : 0 < m := by
    by_contra h0'; have hm0 : m = 0 := Nat.eq_zero_of_not_pos h0'
    rw [hm0, h0] at hm_gt
    have hNn : (0 : ℝ) ≤ (N : ℝ) * c := mul_nonneg (Nat.cast_nonneg N) hc.le
    linarith [hge N]
  refine ⟨m - 1, ?_, le_of_not_gt (Nat.find_min hex (by omega)), by rwa [Nat.sub_add_cancel hm_pos]⟩
  by_contra hlt
  have hmono : ∀ a b : ℕ, a ≤ b → tseq a ≤ tseq b := by
    intro a b hab; induction hab with
    | refl => exact le_rfl
    | @step m' _ ih => linarith [hstep m']
  linarith [hmono m N (by omega)]

/-- Given a periodic orbit `γ` of `φ` and a flow box `e₀` with differentiable
return time `τ := e₀.returnTime γ.period`, any family of arbitrarily small
nonzero points with geometrically decaying `e₀.poincare γ.period`-iterates
yields an off-orbit point `x` with a convergent forward asymptotic phase. -/
theorem exists_weak_forward_of_exp_contracted
    {φ : Flow ℝ N} (γ : φ.PeriodicTrajectory)
    (e₀ : FlowCoordinates φ γ.point P)
    (hτ_diff : DifferentiableAt ℝ (e₀.returnTime γ.period) 0)
    {θ : ℝ} (hθ0 : 0 ≤ θ) (hθ1 : θ < 1)
    (hex : ∀ ε : ℝ, 0 < ε → ∃ y : P, y ≠ 0 ∧ ∀ n : ℕ, ‖(e₀.poincare γ.period)^[n] y‖ ≤ ε * θ ^ n) :
    ∃ x : N, x ∉ φ.orbit γ.point ∧
      ∃ s : ℝ, ∀ U : Set (N × N), IsOpen U → (∀ z : N, (z, z) ∈ U) →
        ∀ᶠ t in atTop, (φ t x, φ (t + s) γ.point) ∈ U := by
  let Pmap := e₀.poincare γ.period
  let τ := e₀.returnTime γ.period
  have hτ0 : τ 0 = γ.period := e₀.returnTime_zero γ.apply_period
  obtain ⟨δ_τ, hδ_τ_pos, L, hL_ge, hτ_lin⟩ :=
    hasFDerivAt_linear_bound (f := fun y ↦ τ y - γ.period) (by simp [hτ0])
      (hτ_diff.hasFDerivAt.sub_const γ.period)
  have hτ_ev : ∀ᶠ y in 𝓝 (0 : P), |τ y - γ.period| ≤ L * ‖y‖ :=
    Metric.eventually_nhds_iff.mpr ⟨δ_τ, hδ_τ_pos, fun y hy ↦ by
      simpa [Real.norm_eq_abs] using hτ_lin y (by simpa [dist_zero_right] using hy)⟩
  have hτ_tend : Tendsto τ (𝓝 0) (𝓝 γ.period) := hτ0 ▸ hτ_diff.continuousAt.tendsto
  have hτ_pos : ∀ᶠ y in 𝓝 (0 : P), τ y ∈ Icc (γ.period / 2) (2 * γ.period) :=
    hτ_tend.eventually (Icc_mem_nhds (by linarith [γ.period_pos]) (by linarith [γ.period_pos]))
  have hgood : ∀ᶠ y in 𝓝 (0 : P),
      (e₀.slice y ∈ φ.orbit γ.point → e₀.project (e₀.slice y) = 0) ∧
      e₀.project (e₀.slice y) = y ∧
      φ (τ y) (e₀.slice y) = e₀.slice (Pmap y) ∧
      |τ y - γ.period| ≤ L * ‖y‖ ∧
      τ y ∈ Icc (γ.period / 2) (2 * γ.period) :=
    (e₀.slice_tendsto.eventually e₀.project_orbit_near).and
      (e₀.project_slice.and (((e₀.poincare_flow γ.apply_period).mono fun _ h ↦ h.symm).and
        (hτ_ev.and hτ_pos)))
  obtain ⟨δ, hδ_pos, hδ⟩ := Metric.eventually_nhds_iff.mp hgood
  obtain ⟨y, hy_ne, hy_dec⟩ := hex (δ / 2) (half_pos hδ_pos)
  have hy_small : ∀ n : ℕ, ‖Pmap^[n] y‖ < δ := fun n ↦
    (hy_dec n).trans_lt
      ((mul_le_of_le_one_right (half_pos hδ_pos).le (pow_le_one₀ hθ0 hθ1.le)).trans_lt
        (by linarith))
  have hprop : ∀ n : ℕ,
      φ (τ (Pmap^[n] y)) (e₀.slice (Pmap^[n] y)) = e₀.slice (Pmap^[n + 1] y) ∧
      |τ (Pmap^[n] y) - γ.period| ≤ L * ((δ / 2) * θ ^ n) ∧
      τ (Pmap^[n] y) ∈ Icc (γ.period / 2) (2 * γ.period) := by
    intro n
    obtain ⟨_, _, hfl, hlip, hbd⟩ := hδ (by simpa [dist_zero_right] using hy_small n)
    rw [Function.iterate_succ_apply']
    exact ⟨hfl, hlip.trans (mul_le_mul_of_nonneg_left (hy_dec n) (by linarith)), hbd⟩
  have hx_not_orb : e₀.slice y ∉ φ.orbit γ.point := fun horb ↦ by
    obtain ⟨h1, h2, _, _, _⟩ := hδ (by simpa [dist_zero_right] using hy_small 0)
    exact hy_ne (h2.symm.trans (h1 horb))
  let tseq : ℕ → ℝ := fun n ↦ ∑ k ∈ Finset.range n, τ (Pmap^[k] y)
  let eseq : ℕ → ℝ := fun n ↦ ∑ k ∈ Finset.range n, (τ (Pmap^[k] y) - γ.period)
  have ht_eq : ∀ n : ℕ, tseq n = (n : ℝ) * γ.period + eseq n := fun n ↦ by
    dsimp [tseq, eseq]
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
  have hflow_n : ∀ n : ℕ, φ (tseq n) (e₀.slice y) = e₀.slice (Pmap^[n] y) := by
    intro n; induction n with
    | zero => simp [tseq]
    | succ n ih =>
      rw [show tseq (n + 1) = τ (Pmap^[n] y) + tseq n by
          dsimp [tseq]; rw [Finset.sum_range_succ, add_comm],
        φ.map_add, ih]
      exact (hprop n).1
  have hsumm : Summable (fun k : ℕ ↦ τ (Pmap^[k] y) - γ.period) :=
    Summable.of_norm_bounded (g := fun k ↦ (L * (δ / 2)) * θ ^ k)
      ((summable_geometric_of_lt_one hθ0 hθ1).mul_left _) fun k ↦ by
        simpa [Real.norm_eq_abs, mul_assoc] using (hprop k).2.1
  let s_lim : ℝ := ∑' k : ℕ, (τ (Pmap^[k] y) - γ.period)
  refine ⟨e₀.slice y, hx_not_orb, -s_lim, fun U hUopen hUdiag ↦ ?_⟩
  obtain ⟨V, η, hVopen, hpV, hη_pos, htube⟩ := flow_tube_diag φ γ.point (2 * γ.period) hUopen hUdiag
  have hP_lim : Tendsto (fun n : ℕ ↦ Pmap^[n] y) atTop (𝓝 0) :=
    squeeze_zero_norm hy_dec
      (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hθ0 hθ1).const_mul (δ / 2))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (Eventually.and
    ((e₀.slice_tendsto.comp hP_lim).eventually (hVopen.mem_nhds hpV))
    (hsumm.hasSum.tendsto_sum_nat.eventually (Metric.ball_mem_nhds s_lim hη_pos)))
  refine eventually_atTop.mpr ⟨tseq N, fun t ht ↦ ?_⟩
  obtain ⟨n, hn_ge, hn_le, hn_lt⟩ := tseq_find_interval (half_pos γ.period_pos) (by simp [tseq])
    (fun k ↦ by dsimp [tseq]; rw [Finset.sum_range_succ]; linarith [(hprop k).2.2.1]) ht
  let r : ℝ := t - tseq n
  have hr_mem : r ∈ Icc 0 (2 * γ.period) := by
    refine ⟨by linarith, ?_⟩
    have hstep_n : tseq (n + 1) - tseq n = τ (Pmap^[n] y) := by
      dsimp [tseq]; rw [Finset.sum_range_succ]; ring
    linarith [(hprop n).2.2.2]
  have h1 : φ t (e₀.slice y) = φ r (e₀.slice (Pmap^[n] y)) := by
    rw [← hflow_n n, ← φ.map_add, show r + tseq n = t by dsimp [r]; ring]
  have h2 : φ (t + -s_lim) γ.point = φ (r + (eseq n - s_lim)) γ.point := by
    rw [show t + -s_lim = (r + (eseq n - s_lim)) + (n : ℝ) * γ.period by
        dsimp [r]; linarith [ht_eq n],
      φ.map_add, flow_iterate_period φ γ.apply_period n]
  rw [h1, h2]
  exact htube r hr_mem (e₀.slice (Pmap^[n] y)) (hN n hn_ge).1 (eseq n - s_lim) (by
    have hmem : eseq n ∈ Metric.ball s_lim η := (hN n hn_ge).2
    rwa [Metric.mem_ball, Real.dist_eq] at hmem)

end WeakManifoldBridge

end GrassmannianYangyang.Library.Dynamics
