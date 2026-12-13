module

public import GrassmannianEquidistribution.Analysis.Calculus.AreaPrimitive
public import GrassmannianEquidistribution.Dynamics.Iteration.Tangent
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! # Action of an iterate on its domain of definition

The disk itself need not be invariant, nor is an iterate asserted to
be defined as a local diffeomorphism away from the admissible points.
-/

@[expose] public noncomputable section

open Filter Set Metric Complex
open scoped ComplexConjugate Topology ContDiff

namespace GrassmannianEquidistribution.Elliptic

attribute [local instance] Complex.finrank_real_complex_fact

local notation "Ω" => Complex.orientation.areaForm'

open Function

variable {F : ℂ → ℂ} {R : ℝ}

theorem action_iterate (h : ∀ x ∈ ball (0 : ℂ) R,
    ContDiffAt ℝ 2 F x ∧ PreservesAreaAt F x) (n : ℕ) :
    ∃ A : ℂ → ℝ, ∀ x, (∀ k < n, F^[k] x ∈ ball (0 : ℂ) R) →
      ContDiffAt ℝ 2 (F^[n]) x ∧ PreservesAreaAt (F^[n]) x ∧
        HasFDerivAt A (areaDefect (F^[n]) x) x := by
  obtain ⟨S,hS⟩ := disk_primitive h
  induction n with
  | zero =>
    refine ⟨fun _ ↦ 0, fun x _ ↦ ⟨contDiffAt_id,?_,?_⟩⟩
    · intro v w
      simp [fderiv_id]
    · have he : areaDefect id x = 0 := by ext v; simp [areaDefect,fderiv_id]
      rw [iterate_zero,he]
      exact hasFDerivAt_const _ _
  | succ n ih =>
    obtain ⟨A,hA⟩ := ih
    refine ⟨A + S ∘ F^[n],fun x hx ↦ ?_⟩
    obtain ⟨hd,ha,hp⟩ := hA x (fun k hk ↦ hx k (by omega))
    have hy := hx n (Nat.lt_succ_self n)
    obtain ⟨hF,haF⟩ := h _ hy
    have he := hd.differentiableAt (by norm_num)
    have hf := hF.differentiableAt (by norm_num)
    rw [iterate_succ']
    refine ⟨hF.comp _ hd,?_,?_⟩
    · intro v w
      rw [fderiv_comp _ hf he,ContinuousLinearMap.comp_apply,ContinuousLinearMap.comp_apply,
        haF _ _,ha _ _]
    · have hh := hp.add ((hS _ hy).comp x he.hasFDerivAt)
      have hdef : areaDefect (F ∘ F^[n]) x = areaDefect (F^[n]) x +
          (areaDefect F (F^[n] x)).comp (fderiv ℝ (F^[n]) x) := by
        ext v
        simp [areaDefect,fderiv_comp _ hf he]
      rw [hdef]
      exact hh

theorem area_rescaled {s : ℝ} (hs : s ≠ 0) {x : ℂ}
    (h : ContDiffAt ℝ 2 F (s • x)) (ha : PreservesAreaAt F (s • x)) :
    ContDiffAt ℝ 2 (rescaled s F) x ∧ PreservesAreaAt (rescaled s F) x := by
  refine ⟨?_,?_⟩
  · have h₁ : ContDiffAt ℝ 2 (fun y : ℂ ↦ s • y) x := (contDiffAt_const (c := s)).smul contDiffAt_id
    exact (contDiffAt_const (c := s⁻¹)).smul (h.comp x h₁)
  · intro v w
    rw [(rescaled_deriv hs (h.differentiableAt (by norm_num))).fderiv]
    exact ha _ _

end GrassmannianEquidistribution.Elliptic

