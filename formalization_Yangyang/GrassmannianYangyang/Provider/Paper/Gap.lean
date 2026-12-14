module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.RealDeriv

/-! # Uniform radial limits for the angular Herglotz kernel -/

@[expose] public noncomputable section

open Filter Set GrassmannianEquidistribution Real
open scoped Topology

namespace GrassmannianYangyang.Provider

local notation "Θ" => AddCircle (2 * π)

private def kernelDerivative : ℕ → ℂ → ℂ
  | 0 => fun z ↦ (1 + z) / (1 - z)
  | n + 1 => fun z ↦ z * Complex.I * deriv (kernelDerivative n) z

private theorem kernelDerivative_analytic (n : ℕ) {z : ℂ} (hz : z ≠ 1) :
    AnalyticAt ℂ (kernelDerivative n) z := by
  induction n with
  | zero =>
    change AnalyticAt ℂ (fun w : ℂ ↦ (1 + w) / (1 - w)) z
    exact (analyticAt_const.add analyticAt_id).div (analyticAt_const.sub analyticAt_id)
      (sub_ne_zero.mpr hz.symm)
  | succ n ih =>
    change AnalyticAt ℂ (fun w : ℂ ↦ w * Complex.I * deriv (kernelDerivative n) w) z
    exact (analyticAt_id.mul analyticAt_const).mul ih.deriv

private theorem rotate_kernelDerivative (n : ℕ) (z : ℂ) (s : ℝ)
    (hs : z * Complex.exp (s * Complex.I) ≠ 1) :
    let γ := fun t : ℝ ↦ z * Complex.exp (t * Complex.I)
    iteratedDeriv n (kernelDerivative 0 ∘ γ) s = kernelDerivative n (γ s) := by
  let γ := fun t : ℝ ↦ z * Complex.exp (t * Complex.I)
  change iteratedDeriv n (kernelDerivative 0 ∘ γ) s = kernelDerivative n (γ s)
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    have hγ : HasDerivAt γ (γ s * Complex.I) s := by
      simpa only [γ, Complex.ofReal_one, one_mul, mul_assoc] using
        (((hasDerivAt_id' s).ofReal_comp.mul_const Complex.I).cexp.const_mul z)
    have hn := (kernelDerivative_analytic n hs).differentiableAt.hasDerivAt
    have hlocal : iteratedDeriv n (kernelDerivative 0 ∘ γ) =ᶠ[𝓝 s] kernelDerivative n ∘ γ := by
      filter_upwards [hγ.continuousAt.eventually_ne hs] with t ht
      exact ih t ht
    rw [iteratedDeriv_succ, hlocal.deriv_eq]
    exact (hn.scomp (h := γ) s hγ).deriv

private theorem angularDerivative_eq (n : ℕ) {r : ℝ} {θ : Θ}
    (h : (r : ℂ) * angularVector θ ≠ 1) :
    angularHerglotzDerivative n r θ = kernelDerivative n ((r : ℂ) * angularVector θ) := by
  have hshift (s : ℝ) :
      radialHerglotz r (θ + (s : Θ)) =
        kernelDerivative 0 (((r : ℂ) * angularVector θ) * Complex.exp (s * Complex.I)) := by
    rw [radialHerglotz_eq, angularVector_add, angularVector_coe, ← mul_assoc]
    rfl
  rw [angularHerglotzDerivative, funext hshift]
  have hd := rotate_kernelDerivative n ((r : ℂ) * angularVector θ) 0 (by simpa using h)
  simpa only [Function.comp_def, Complex.ofReal_zero, zero_mul, Complex.exp_zero, mul_one]
    using hd

private theorem angularDerivative_continuousOn (n : ℕ) {J K : Set Θ} (hKJ : K ⊆ J) :
    ContinuousOn (fun p : ℝ × Θ × Θ ↦ angularHerglotzDerivative n p.1 (p.2.1 - p.2.2))
      (Icc (1 / 2 : ℝ) 1 ×ˢ (K ×ˢ Jᶜ)) := by
  let Z := fun p : ℝ × Θ × Θ ↦ (p.1 : ℂ) * angularVector (p.2.1 - p.2.2)
  have hZ : Continuous Z := by fun_prop
  rintro ⟨r, θ, φ⟩ ⟨hr, hθ, hφ⟩
  have hdiff : θ - φ ≠ 0 := sub_ne_zero.mpr fun h ↦ hφ (h ▸ hKJ hθ)
  have hp : Z (r, θ, φ) ≠ 1 :=
    radial_off_diagonal ((by norm_num : (0 : ℝ) ≤ 1 / 2).trans hr.1) hdiff
  have hc := (kernelDerivative_analytic n hp).continuousAt.comp (hZ.continuousAt (x := (r, θ, φ)))
  apply ContinuousAt.continuousWithinAt
  refine hc.congr ?_
  filter_upwards [(hZ.continuousAt (x := (r, θ, φ))).eventually_ne hp] with q hq
  exact (angularDerivative_eq n hq).symm

/-- Radial convergence of every angular derivative, uniformly for angle pairs
separated by a compact subarc and the complement of the open gap. -/
theorem gap :
    ∀ J K : Set Θ, IsOpen J → IsCompact K → K ⊆ J → ∀ n : ℕ,
      TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦ angularHerglotzDerivative n r (p.1 - p.2))
        (fun p ↦ angularHerglotzDerivative n 1 (p.1 - p.2)) (𝓝[<] 1) (K ×ˢ Jᶜ) := by
  intro J K hJ hK hKJ n
  have hcompact := (isCompact_Icc (a := (1 / 2 : ℝ)) (b := 1)).prod
    (hK.prod hJ.isClosed_compl.isCompact)
  have hcontinuous := angularDerivative_continuousOn n hKJ
  have huniform := hcompact.uniformContinuousOn_of_continuous hcontinuous
  have hlimit := huniform.tendstoUniformlyOn
    (F := fun (r : ℝ) (p : Θ × Θ) ↦ angularHerglotzDerivative n r (p.1 - p.2))
    (right_mem_Icc.mpr (by norm_num : (1 / 2 : ℝ) ≤ 1))
  rw [nhdsWithin_Icc_eq_nhdsLE (by norm_num : (1 / 2 : ℝ) < 1)] at hlimit
  exact fun u hu ↦ (hlimit u hu).filter_mono (nhdsWithin_mono _ Iio_subset_Iic_self)

end GrassmannianYangyang.Provider
