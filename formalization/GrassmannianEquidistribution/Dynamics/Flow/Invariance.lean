module

public import GrassmannianEquidistribution.Analysis.Distribution.Transport
public import GrassmannianEquidistribution.Dynamics.Flow.WeakMotion
import TauCeti.Analysis.Calculus.LineDeriv.IntegrationByParts
import TauCeti.Analysis.Distribution.TestFunction.Integral

/-!
# Local flow invariance from Xu = 0

The pushforward of a test density has velocity −div(Xψ). The
distributional equation annihilates precisely this test. This proves
constancy of the pullback on a connected interval of common definition.
-/

public section

open Set Filter TopologicalSpace TestFunction Distribution LineDeriv MeasureTheory
open scoped Topology ContDiff Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {I : Opens ℝ} {U Ω : Opens E} {X : E → E}
  {u : 𝓓'(Ω, ℂ)}

/-- A moving test satisfying the continuity equation weakly pairs to zero
with any distributional first integral. -/
theorem SolvesSmoothTransport.annihilates_velocity (hu : SolvesSmoothTransport u X)
    {ψ d : 𝓓(Ω, ℝ)}
    (hd : ∀ g : E → ℝ, ContDiff ℝ ∞ g →
      (∫ y, d y * g y) = ∫ y, ψ y * fderiv ℝ g y (X y)) : u d = 0 := by
  obtain ⟨n, v, a, ha, hX, he⟩ := hu
  let ρ (i : Fin n) := TestFunction.smulLeftCLMOfContDiffOn (ha i) ψ
  let δ (i : Fin n) := ∂_{v i} (ρ i)
  have hδ : d = -∑ i, δ i := by
    apply TestFunction.ext_of_forall_integral_smul_eq (μ := volume)
    intro g hg _ _
    have hint (i : Fin n) : Integrable (fun x ↦ fderiv ℝ g x (v i) * ρ i x) :=
      (((hg.continuous_fderiv (by simp)).clm_apply continuous_const).mul
        (ρ i).continuous).integrable_of_hasCompactSupport (ρ i).hasCompactSupport.mul_left
    have hparts (i : Fin n) : (∫ x, g x * δ i x) = -∫ x, fderiv ℝ g x (v i) * ρ i x := by
      have h := TauCeti.integral_bilinear_fderiv_right_eq_neg_left_of_hasCompactSupport
        (μ := volume) (ContinuousLinearMap.mul ℝ ℝ) (f := g) (g := (ρ i : E → ℝ))
        (fun _ _ ↦ hg.contDiffAt.of_le (by simp)) ((ρ i).contDiff.of_le (by simp))
        (ρ i).hasCompactSupport (v i)
      simpa only [δ, TestFunction.lineDerivOp_apply_eq_fderiv, ContinuousLinearMap.mul_apply']
        using h
    have hpoint (x : E) : ψ x * fderiv ℝ g x (X x) = ∑ i, fderiv ℝ g x (v i) * ρ i x := by
      by_cases hx : x ∈ Ω
      · rw [hX x hx, map_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        simp only [map_smul, ρ, TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul]
        ring
      · have hz := image_eq_zero_of_notMem_tsupport (fun h ↦ hx (ψ.tsupport_subset h))
        simp [ρ, hz]
    have hright (x : E) : g x • (-∑ i, δ i) x = -∑ i, g x * δ i x := by
      simp [Finset.mul_sum]
    simp_rw [hright, smul_eq_mul, mul_comm (g _) (d _), hd g hg, hpoint]
    rw [integral_neg, integral_finsetSum _ (fun i _ ↦ hint i),
      integral_finsetSum _ (f := fun i x ↦ g x * δ i x) (fun i _ ↦
        (hg.continuous.mul (δ i).continuous).integrable_of_hasCompactSupport
          (δ i).hasCompactSupport.mul_left)]
    simp_rw [hparts, Finset.sum_neg_distrib, neg_neg]
  rw [hδ, map_neg, map_sum]
  have hh := congrArg (fun w : 𝓓'(Ω, ℂ) ↦ w ψ) he
  simpa only [FunLike.coe_sum, Finset.sum_apply, Distribution.smulLeftCLMOfContDiffOn_apply,
    Distribution.lineDerivOp_apply_apply, map_neg, Finset.sum_neg_distrib, zero_apply, ρ, δ] using hh

namespace SmoothMotion

variable (m : SmoothMotion I U Ω X)

theorem hasDerivAt_pull_eq_zero (hu : SolvesSmoothTransport u X) (φ : 𝓓(U, ℝ))
    {t : ℝ} (ht : t ∈ I) : HasDerivAt (fun s ↦ m.pull s u φ) 0 t := by
  obtain ⟨d, h, hd⟩ := m.exists_velocity φ ht
  exact hu.annihilates_velocity hd ▸ h u

theorem pull_eq (hu : SolvesSmoothTransport u X) (hI : IsPreconnected (I : Set ℝ))
    {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I) : m.pull s u = m.pull t u := by
  ext φ
  exact I.isOpen.is_const_of_deriv_eq_zero (f := fun r ↦ m.pull r u φ) hI
    (fun _ hr ↦ (m.hasDerivAt_pull_eq_zero hu φ hr).differentiableAt.differentiableWithinAt)
    (fun _ hr ↦ (m.hasDerivAt_pull_eq_zero hu φ hr).deriv) hs ht

end SmoothMotion

end GrassmannianEquidistribution.Microlocal
