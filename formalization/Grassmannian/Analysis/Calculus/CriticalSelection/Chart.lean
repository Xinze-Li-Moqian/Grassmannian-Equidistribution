module

public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import TauCeti.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# A local graph preserving a fixed linear parameter

At a regular zero, straighten a defining function by a displacement within one
level of the parameter. A local inverse produces a graph over the tangent hyperplane.
Only the scalar displacement is extended, so the parameter identity holds globally.
-/

@[expose] public noncomputable section

open Filter Metric Module Set
open scoped Topology ContDiff

namespace Grassmannian.CriticalSelection

variable {D : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D] [FiniteDimensional ℝ D]
  {τ : D →L[ℝ] ℝ} {k : ℕ}

/-- Near a regular zero of a scalar function, a graph over a proper linear
subspace covers its zero set without changing the linear parameter. -/
theorem exists_parameter_graph {w : D → ℝ} {p v : D} (hk : 1 ≤ k)
    (hw : ContDiff ℝ k w) (hv : τ v = 0) (hd : fderiv ℝ w p v ≠ 0) :
    ∃ (E : Submodule ℝ D) (G : E → D), E ≠ ⊤ ∧ ContDiff ℝ k G ∧
      (∀ y, τ (G y) = τ y) ∧ ∀ᶠ x in 𝓝 p, w x = 0 → x ∈ range G := by
  let L := fderiv ℝ w p
  let u := (L v)⁻¹ • v
  have hu : L u = 1 := by simp [u, smul_eq_mul, inv_mul_cancel₀ (show L v ≠ 0 from hd)]
  have hτ : τ u = 0 := by simp [u, hv]
  let H := fun x ↦ x + (w x - L x) • u
  have hn : (k : WithTop ℕ∞) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hk
  have hH : ContDiffAt ℝ k H p :=
    (contDiff_id.add ((hw.sub L.contDiff).smul contDiff_const)).contDiffAt
  have hD : HasFDerivAt H ((ContinuousLinearEquiv.refl ℝ D) : D →L[ℝ] D) p := by
    have hw' : HasFDerivAt w L p := ((hw.differentiable hn) p).hasFDerivAt
    have h := (hasFDerivAt_id p).add ((hw'.sub L.hasFDerivAt).smul_const u)
    rw [sub_self, ContinuousLinearMap.zero_smulRight, add_zero] at h
    exact h
  let ψ := hH.localInverse hD hn
  have hψ : ContDiffAt ℝ k ψ (H p) := hH.to_localInverse hD hn
  have hleft : ∀ᶠ x in 𝓝 p, ψ (H x) = x :=
    (hH.hasStrictFDerivAt hD hn).eventually_left_inverse
  have hS : ContDiffAt ℝ k (L ∘ ψ) (H p) := L.contDiff.contDiffAt.comp _ hψ
  obtain ⟨V, hV, hVS⟩ := hS.contDiffOn (m := (k : ℕ)) le_rfl (by simp)
  obtain ⟨U, hUV, hU, hpU⟩ := _root_.mem_nhds_iff.mp hV
  obtain ⟨θ, hθ, -, heq⟩ := (hVS.mono hUV).exists_contDiff_eventuallyEq_of_finiteDimensional
    (hU.mem_nhds hpU)
  let E := LinearMap.ker L.toLinearMap
  let G : E → D := fun y ↦ (y : D) + θ y • u
  refine ⟨E, G, ?_, E.subtypeL.contDiff.add ((hθ.comp E.subtypeL.contDiff).smul contDiff_const),
    fun y ↦ by simp [G, hτ], ?_⟩
  · intro h
    have hvE : v ∈ E := by rw [h]; trivial
    exact hd hvE
  filter_upwards [hleft, hH.continuousAt heq] with x hx hθx hzero
  have hmem : H x ∈ E := by
    change L (H x) = 0
    simp [H, hzero, hu, smul_eq_mul]
  refine ⟨⟨H x, hmem⟩, ?_⟩
  change H x + θ (H x) • u = x
  rw [hθx, Function.comp_apply, hx]
  simp [H, hzero, neg_smul]

end Grassmannian.CriticalSelection
