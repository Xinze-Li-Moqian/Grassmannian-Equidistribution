-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/WeightedLeibniz.lean (last changed d40ad8a472, sha256 841b7b5edb320f1c7d74854eef7632f108fff8b6e226a24bf8180facc4730867).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Distribution.TestFunction.SmulLeft
import TauCeti.Analysis.Calculus.ContDiff.FDeriv.Apply

/-!
# Repeated integration by parts with analytic coefficients

At derivative order j a test is bounded by M R^j. Multiplication by a
coefficient with estimates C C^i i! costs at most 2C as long as 2Cj ≤ R.
This avoids an exponential loss in j at each integration by parts.
-/

@[expose] public section

noncomputable section

open LineDeriv TestFunction TopologicalSpace
open scoped Distributions ContDiff

namespace GrassmannianEquidistribution.Microlocal

private theorem leibniz_term {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 0 ≤ R)
    {n i : ℕ} (hi : i ≤ n) (hn : 2 * C * n ≤ R) :
    (n.choose i : ℝ) * (C * C ^ i * i.factorial) * (M * R ^ (n - i)) ≤
      (1 / 2 : ℝ) ^ i * (C * M * R ^ n) := by
  have hc : (i.factorial : ℝ) * (n.choose i : ℝ) ≤ (n : ℝ) ^ i := by
    exact_mod_cast (Nat.descFactorial_eq_factorial_mul_choose n i ▸
      n.descFactorial_le_pow i : i.factorial * n.choose i ≤ n ^ i)
  calc
    _ = (i.factorial * (n.choose i : ℝ)) * C ^ i * (C * M * R ^ (n - i)) := by ring
    _ ≤ (n : ℝ) ^ i * C ^ i * (C * M * R ^ (n - i)) := by gcongr
    _ = ((n : ℝ) * C) ^ i * (C * M * R ^ (n - i)) := by rw [mul_pow]
    _ ≤ (1 / 2 * R) ^ i * (C * M * R ^ (n - i)) := by
      exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity)
        (by linarith : (n : ℝ) * C ≤ 1 / 2 * R) _) (by positivity)
    _ = _ := by
      rw [mul_pow, show R ^ n = R ^ i * R ^ (n - i) by
        rw [← pow_add, Nat.add_sub_of_le hi]]
      ring

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {Ω : Opens E}

/-- Local product estimate for real or complex analytic coefficients. -/
theorem weighted_smul {𝕜 : Type*} [NormedField 𝕜] [NormedAlgebra ℝ 𝕜] [NormedSpace 𝕜 ℂ]
    [IsScalarTower ℝ 𝕜 ℂ] {b : E → 𝕜} {U : Set E} (hU : IsOpen U)
    (hb : ContDiffOn ℝ ∞ b U) (φ : 𝓓(Ω, ℂ))
    {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 0 ≤ R) {x : E} (hx : x ∈ U)
    (ha : ∀ i : ℕ, ‖iteratedFDeriv ℝ i b x‖ ≤ C * C ^ i * i.factorial)
    {n : ℕ} (hn : 2 * C * n ≤ R)
    (hφ : ∀ j ≤ n, ‖iteratedFDeriv ℝ j (φ : E → ℂ) x‖ ≤ M * R ^ j) :
    ‖iteratedFDeriv ℝ n (fun y ↦ b y • φ y) x‖ ≤ 2 * (C * M * R ^ n) := by
  have h := norm_iteratedFDerivWithin_smul_le hb φ.contDiff.contDiffOn
    hU.uniqueDiffOn hx (n := n) (by simp)
  simp only [fun i ↦ iteratedFDerivWithin_of_isOpen (𝕜 := ℝ) (f := b) i hU hx,
    fun i ↦ iteratedFDerivWithin_of_isOpen (𝕜 := ℝ) (f := (φ : E → ℂ)) i hU hx,
    iteratedFDerivWithin_of_isOpen (𝕜 := ℝ) (f := fun y ↦ b y • φ y) n hU hx] at h
  refine h.trans ?_
  calc
    _ ≤ ∑ i ∈ Finset.range (n + 1), (1 / 2 : ℝ) ^ i * (C * M * R ^ n) := by
      refine Finset.sum_le_sum fun i hi ↦ ?_
      refine le_trans ?_ (leibniz_term hC hM hR (Nat.le_of_lt_succ (Finset.mem_range.mp hi)) hn)
      exact mul_le_mul (mul_le_mul_of_nonneg_left (ha i) (by positivity))
        (hφ _ (Nat.sub_le _ _)) (norm_nonneg _) (by positivity)
    _ ≤ _ := by
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right (sum_geometric_two_le _) (by positivity)

variable {ι : Type*} [Fintype ι] (v : ι → E) {b : ι → E → ℝ}

/-- The differentiated amplitude ∑ᵢ ∂ᵥᵢ(bᵢ φ) in the Fourier identity. -/
def transportStep (hb : ∀ i, ContDiff ℝ ∞ (b i)) (φ : 𝓓(Ω, ℂ)) : 𝓓(Ω, ℂ) :=
  ∑ i, ∂_{v i} (smulLeftCLM' (hb i) φ)

theorem tsupport_transportStep (hb : ∀ i, ContDiff ℝ ∞ (b i)) (φ : 𝓓(Ω, ℂ)) :
    tsupport (transportStep v hb φ) ⊆ tsupport φ := by
  refine closure_minimal (fun x hx ↦ by_contra fun hn ↦ hx ?_) (isClosed_tsupport _)
  rw [transportStep, FunLike.coe_sum, Finset.sum_apply]
  exact Finset.sum_eq_zero fun i _ ↦ image_eq_zero_of_notMem_tsupport fun h ↦ hn
    ((tsupport_smulLeftCLM_subset_right (hb i) φ) ((tsupport_lineDerivOp_subset _ _) h))

private theorem step_bound (hb : ∀ i, ContDiff ℝ ∞ (b i)) (φ : 𝓓(Ω, ℂ))
    {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 0 ≤ R) {x : E}
    (ha : ∀ i (l : ℕ), ‖iteratedFDeriv ℝ l (b i) x‖ ≤ C * C ^ l * l.factorial)
    {j : ℕ} (hj : 2 * C * (↑(j + 1 : ℕ) : ℝ) ≤ R)
    (hφ : ∀ n ≤ j + 1, ‖iteratedFDeriv ℝ n (φ : E → ℂ) x‖ ≤ M * R ^ n) :
    ‖iteratedFDeriv ℝ j (transportStep v hb φ : E → ℂ) x‖ ≤
      M * ((1 + ∑ i, ‖v i‖ * (2 * C)) * R) * R ^ j := by
  let ψ (i : ι) := smulLeftCLM' (hb i) φ
  let f (i : ι) : 𝓓(Ω, ℂ) := ∂_{v i} (ψ i)
  have hsum : ⇑(transportStep v hb φ) = ∑ i, (f i : E → ℂ) := by
    simp only [transportStep, f, ψ, FunLike.coe_sum]
  rw [hsum, iteratedFDeriv_sum_apply (fun i _ ↦
    ((f i).contDiff.of_le (m := j) (by simp)).contDiffAt)]
  refine (norm_sum_le _ _).trans ?_
  calc
    _ ≤ ∑ i, ‖v i‖ * (2 * C) * (M * R ^ (j + 1)) := by
      refine Finset.sum_le_sum fun i _ ↦ ?_
      change ‖iteratedFDeriv ℝ j (∂_{v i} (ψ i) : 𝓓(Ω, ℂ)) x‖ ≤ _
      rw [coe_lineDerivOp_eq_fderiv]
      have hd := ((ψ i).contDiff.of_le (m := (j : WithTop ℕ∞) + 1)
        (by simp)).contDiffOn.norm_iteratedFDeriv_fderiv_apply_le
          (k := j) isOpen_univ (v i) le_rfl (Set.mem_univ x)
      have hm : ‖iteratedFDeriv ℝ (j + 1) (ψ i : E → ℂ) x‖ ≤ 2 * (C * M * R ^ (j + 1)) := by
        simp only [ψ, coe_smulLeftCLM]
        exact weighted_smul isOpen_univ (hb i).contDiffOn φ hC hM hR (Set.mem_univ x)
          (ha i) hj hφ
      refine hd.trans ((mul_le_mul_of_nonneg_left hm (norm_nonneg _)).trans_eq ?_)
      ring
    _ ≤ _ := by
      rw [← Finset.sum_mul, pow_succ]
      have hm : 0 ≤ M * R ^ j * R := by positivity
      linarith

/-- Iterating preserves support. -/
theorem tsupport_iterate_transportStep (hb : ∀ i, ContDiff ℝ ∞ (b i))
    (φ : 𝓓(Ω, ℂ)) (k : ℕ) : tsupport ((transportStep v hb)^[k] φ) ⊆ tsupport φ := by
  induction k with
  | zero => exact Set.Subset.rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    exact (tsupport_transportStep v hb _).trans ih

/-- Each step consumes one derivative and costs a single factor proportional
to R. All spatial estimates on the coefficients are confined to K. -/
theorem iterate_transportStep_bound (hb : ∀ i, ContDiff ℝ ∞ (b i))
    (φ : 𝓓(Ω, ℂ)) {K : Set E} (hs : tsupport φ ⊆ K)
    {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 0 ≤ R)
    (ha : ∀ x ∈ K, ∀ i (l : ℕ), ‖iteratedFDeriv ℝ l (b i) x‖ ≤ C * C ^ l * l.factorial)
    {q : ℕ} (hq : 2 * C * q ≤ R)
    (hφ : ∀ n ≤ q, ∀ x, ‖iteratedFDeriv ℝ n (φ : E → ℂ) x‖ ≤ M * R ^ n)
    (k : ℕ) :
    ∀ j, k + j ≤ q → ∀ x, ‖iteratedFDeriv ℝ j ((transportStep v hb)^[k] φ : E → ℂ) x‖ ≤
      M * ((1 + ∑ i, ‖v i‖ * (2 * C)) * R) ^ k * R ^ j := by
  induction k with
  | zero => simpa using hφ
  | succ k ih =>
    intro j hj x
    by_cases hx : x ∈ K
    · rw [Function.iterate_succ_apply', pow_succ, ← mul_assoc]
      refine step_bound v hb _ hC (by positivity) hR (ha x hx) ?_ (fun n hn ↦ ih n (by omega) x)
      exact (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (by omega : j + 1 ≤ q))
        (by positivity)).trans hq
    · have hz : iteratedFDeriv ℝ j ((transportStep v hb)^[k + 1] φ : E → ℂ) x = 0 :=
        by_contra fun h ↦ hx (hs (tsupport_iterate_transportStep v hb φ _
          (support_iteratedFDeriv_subset j h)))
      rw [hz, norm_zero]
      positivity

end GrassmannianEquidistribution.Microlocal
