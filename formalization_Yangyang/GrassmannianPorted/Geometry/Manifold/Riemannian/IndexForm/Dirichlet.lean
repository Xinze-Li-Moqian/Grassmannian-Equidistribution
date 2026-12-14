-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Dirichlet.lean (last changed 7f9e95840, sha256 f9a30b9209f4a9022a92f09d426e8fff737f99e6699646ebb6c845de2de5b92b).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Sobolev.W1p.Zero
public import TauCeti.MeasureTheory.Function.Lp.BoundedContinuous
import Mathlib.Analysis.Calculus.Deriv.Support

/-!
# The scalar Dirichlet index form and smooth tests

Use the graph norm Sobolev space of Tau Ceti. Its closed subspace
`w1p0Submodule` is the closure of the smooth test jets in that norm.
-/

@[expose] public noncomputable section

open MeasureTheory Set TopologicalSpace TauCeti BoundedContinuousFunction
open scoped Distributions InnerProductSpace

namespace GrassmannianEquidistribution

variable {Ω : Opens ℝ} (K : ℝ →ᵇ ℝ)

/-- Squared derivative norm minus the quadratic form of multiplication by K. -/
def dirichletIndex (u : W1p volume Ω 2) : ℝ :=
  ‖W1p.gradient u‖ ^ 2 -
    ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value u), W1p.value u⟫_ℝ

theorem continuous_dirichletIndex :
    Continuous (dirichletIndex (Ω := Ω) K) :=
  (W1p.gradient.continuous.norm.pow 2).sub
    (((mulLpL (volume.restrict (Ω : Set ℝ)) 2 K).continuous.comp W1p.value.continuous).inner
      W1p.value.continuous)

theorem dirichletIndex_test (b : 𝓓(Ω, ℝ)) :
    dirichletIndex K (W1p.ofTestFunctionₗ volume Ω 2 b) =
      ∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2 := by
  let u := W1p.ofTestFunctionₗ volume Ω 2 b
  have hg : ∀ᵐ t ∂volume.restrict (Ω : Set ℝ), W1p.gradient u t = deriv b t := by
    simp only [u, W1p.gradient_ofTestFunctionₗ]
    filter_upwards [gradientTestFunctionLp_apply_ae (mu := volume) 2 b] with t ht
    exact ht.trans (gradient_eq_deriv' ..)
  have hv : ∀ᵐ t ∂volume.restrict (Ω : Set ℝ), W1p.value u t = b t := W1p.value_ofTestFunctionₗ_ae b
  let L : Lp ℝ 2 (volume.restrict (Ω : Set ℝ)) := mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value u)
  rw [dirichletIndex, ← real_inner_self_eq_norm_sq, L2.inner_def, L2.inner_def,
    ← integral_sub (L2.integrable_inner (𝕜 := ℝ) (W1p.gradient u) (W1p.gradient u))
      (L2.integrable_inner (𝕜 := ℝ) L (W1p.value u))]
  trans ∫ t in (Ω : Set ℝ), (deriv b t) ^ 2 - K t * b t ^ 2
  · apply integral_congr_ae
    filter_upwards [hg, hv, coeFn_mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value u)]
      with t ht ht' he
    change ⟪W1p.gradient u t,W1p.gradient u t⟫_ℝ -
      ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value u) t,W1p.value u t⟫_ℝ = _
    rw [he, ht, ht', real_inner_comm, Real.inner_apply, Real.inner_apply, smul_eq_mul]
    ring
  · apply setIntegral_eq_integral_of_forall_compl_eq_zero
    intro t ht
    have hx : t ∉ tsupport b := fun h ↦ ht (b.tsupport_subset h)
    have hz : b t = 0 := (notMem_tsupport_iff_eventuallyEq.mp hx).eq_of_nhds
    simp [hz, deriv_of_notMem_tsupport hx]

/-- Passing from a negative Sobolev direction to one smooth test. -/
theorem dirichletIndex_neg_iff :
    (∃ u : W1p0 volume Ω 2, dirichletIndex K u.val < 0) ↔
      ∃ b : 𝓓(Ω, ℝ), (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0 := by
  constructor
  · rintro ⟨u,hu⟩
    by_contra! h
    have hs : IsClosed {v : W1p volume Ω 2 | 0 ≤ dirichletIndex K v} :=
      isClosed_le continuous_const (continuous_dirichletIndex K)
    have htest (b : 𝓓(Ω, ℝ)) : 0 ≤ dirichletIndex K (W1p.ofTestFunctionₗ volume Ω 2 b) :=
      (dirichletIndex_test K b).symm ▸ h b
    exact hu.not_ge (w1p0Submodule_subset_of_isClosed hs htest u.property)
  · rintro ⟨b,hb⟩
    exact ⟨⟨_, W1p.ofTestFunctionₗ_mem_w1p0Submodule b⟩, (dirichletIndex_test K b).trans_lt hb⟩

end GrassmannianEquidistribution
