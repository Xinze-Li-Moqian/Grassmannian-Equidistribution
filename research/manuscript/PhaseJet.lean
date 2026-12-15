import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Calculus.FDeriv.ContinuousMultilinearMap

/-!
One-dimensional phase substitution, analytic jet estimate.
After the change of phase, Q is the displacement of the analytic chart,
a is the inverse derivative, and b j is the jth Taylor coefficient of
the smooth cutoff (including the inverse factorial). The constants are
independent of the cutoff order. The estimate only needs Q and a on a
closed disk. It makes no analyticity assumption on the cutoff.
-/

open Metric Finset

namespace Grassmannian.Research

theorem phaseJetBound {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {p : ℂ} {R A B M : ℝ} (hR : 0 < R)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hM : 0 ≤ M)
    (Q : ℂ → E) (a : ℂ → ℂ) (hQ : DifferentiableOn ℂ Q (closedBall p R))
    (ha : DifferentiableOn ℂ a (closedBall p R))
    (hQ' : ∀ z ∈ sphere p R, ‖Q z‖ ≤ M) (ha' : ∀ z ∈ sphere p R, ‖a z‖ ≤ A)
    (L : ℕ) (b : ∀ j : ℕ, E [×j]→L[ℂ] ℂ)
    (hb : ∀ j ≤ L, ‖b j‖ ≤ B * (B * L) ^ j / j.factorial) :
    ‖iteratedDeriv L (fun z ↦ a z * ∑ j ∈ range (L+1), b j (fun _ ↦ Q z)) p‖ ≤
      L.factorial * (A * B) * (Real.exp (B * M) / R) ^ L := by
  let F := fun z ↦ a z * ∑ j ∈ range (L+1), b j (fun _ ↦ Q z)
  have hd : DifferentiableOn ℂ F (closedBall p R) := by
    refine ha.fun_mul (DifferentiableOn.fun_sum fun j _ ↦ ?_)
    have hdj : Differentiable ℂ (b j) := fun x ↦ ((b j).hasFDerivAt x).differentiableAt
    exact hdj.comp_differentiableOn (f := fun z (_ : Fin j) ↦ Q z)
      (differentiableOn_pi.mpr fun _ ↦ hQ)
  have hF (z : ℂ) (hz : z ∈ sphere p R) : ‖F z‖ ≤ A * (B * Real.exp (B*M*L)) := by
    unfold F
    rw [norm_mul]
    refine mul_le_mul (ha' z hz) ?_ (norm_nonneg _) hA
    calc
      _ ≤ ∑ j ∈ range (L+1), ‖b j (fun _ ↦ Q z)‖ := norm_sum_le _ _
      _ ≤ ∑ j ∈ range (L+1), B * ((B*M*L) ^ j / j.factorial) := by
        refine sum_le_sum fun j hj ↦ ?_
        refine (ContinuousMultilinearMap.le_mul_prod_of_opNorm_le_of_le
          (b := fun _ : Fin j ↦ M) (hb j (Nat.le_of_lt_succ (mem_range.mp hj)))
          (fun _ ↦ hQ' z hz)).trans_eq ?_
        simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin]
        rw [show B * M * L = B * L * M by ring, mul_pow (B * L)]
        ring
      _ ≤ _ := by
        rw [← Finset.mul_sum]
        exact mul_le_mul_of_nonneg_left (Real.sum_le_exp_of_nonneg (by positivity) _) hB
  refine (Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le L hR
    (hd.diffContOnCl_ball Set.Subset.rfl) hF).trans_eq ?_
  rw [Real.exp_mul_natCast, div_pow]
  ring

#print axioms phaseJetBound

end Grassmannian.Research
