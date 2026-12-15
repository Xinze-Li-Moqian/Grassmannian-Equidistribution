import Grassmannian.Analysis.Microlocal.Analytic.WeightedLeibniz

/-!
Derivative estimate for integration in the original flow box.
The coordinate density d is applied once. The iteration then uses
the Euclidean divergence operator with coefficients bᵢ = Yᵢ / (Yp).
Only jets at points in the support are used. Thus d and bᵢ can be
extended using arbitrary smooth cutoffs beyond that support.
-/

open TestFunction TopologicalSpace Grassmannian.Microlocal
open scoped Distributions ContDiff

namespace Grassmannian.Research

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {Ω : Opens E}

theorem realPhaseBound {ι : Type*} [Fintype ι] (v : ι → E)
    {b : ι → E → ℝ} {d : E → ℝ} (hb : ∀ i, ContDiff ℝ ∞ (b i))
    (hd : ContDiff ℝ ∞ d) (φ : 𝓓(Ω, ℂ))
    {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 0 ≤ R)
    (ha : ∀ x ∈ tsupport φ, ∀ i (l : ℕ),
      ‖iteratedFDeriv ℝ l (b i) x‖ ≤ C * C ^ l * l.factorial)
    (hρ : ∀ x ∈ tsupport φ, ∀ l : ℕ,
      ‖iteratedFDeriv ℝ l d x‖ ≤ C * C ^ l * l.factorial)
    {L : ℕ} (hL : 2 * C * L ≤ R)
    (hφ : ∀ n ≤ L, ∀ x, ‖iteratedFDeriv ℝ n (φ : E → ℂ) x‖ ≤ M * R ^ n) :
    let ψ := (transportStep v hb)^[L] (smulLeftCLM' hd φ)
    tsupport ψ ⊆ tsupport φ ∧ ∀ x, ‖ψ x‖ ≤
      2 * C * M * ((1 + ∑ i, ‖v i‖ * (2 * C)) * R) ^ L := by
  have hs := tsupport_smulLeftCLM_subset_right hd φ
  have hprod (j : ℕ) (hj : j ≤ L) (x : E) :
      ‖iteratedFDeriv ℝ j (smulLeftCLM' hd φ : E → ℂ) x‖ ≤ 2 * C * M * R ^ j := by
    by_cases hx : x ∈ tsupport φ
    · have hjR : 2 * C * j ≤ R :=
        (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hj) (by positivity)).trans hL
      simp only [coe_smulLeftCLM]
      exact (weighted_smul isOpen_univ hd.contDiffOn φ hC hM hR (Set.mem_univ x) (hρ x hx)
        hjR (fun n hn ↦ hφ n (hn.trans hj) x)).trans_eq (by ring)
    · have hz : iteratedFDeriv ℝ j (smulLeftCLM' hd φ : E → ℂ) x = 0 :=
        by_contra fun h ↦ hx (hs (support_iteratedFDeriv_subset j h))
      rw [hz, norm_zero]
      positivity
  refine ⟨(tsupport_iterate_transportStep v hb _ _).trans hs, fun x ↦ ?_⟩
  simpa only [norm_iteratedFDeriv_zero, pow_zero, mul_one] using
    iterate_transportStep_bound v hb _ hs hC (by positivity) hR ha hL hprod L 0 (by omega) x

#print axioms realPhaseBound

end Grassmannian.Research
