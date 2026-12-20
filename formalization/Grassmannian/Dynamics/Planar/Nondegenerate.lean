module

public import Grassmannian.Dynamics.Planar.Multipliers
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Analysis.Normed.Operator.Banach

/-! # The fixed point equation and the multiplier one -/

@[expose] public noncomputable section

namespace Grassmannian

local notation "P" => ℝ × ℝ

/-- The obstruction to continuation is exactly the multiplier one. -/
theorem Planar.no_one_iff_invertible (A : P →L[ℝ] P) :
    ¬ Planar.Multiplier A.toLinearMap 1 ↔
      (ContinuousLinearMap.id ℝ P - A).IsInvertible := by
  rw [← Complex.ofReal_one, Planar.multiplier_ofReal,
    ContinuousLinearMap.isInvertible_iff_bijective]
  constructor
  · intro h
    have hi : Function.Injective (ContinuousLinearMap.id ℝ P - A) := by
      intro x y he
      by_contra hne
      apply h
      have hxy : x - y - A (x - y) = 0 := by
        change (ContinuousLinearMap.id ℝ P - A) (x - y) = 0
        rw [map_sub, he, sub_self]
      exact Module.End.hasEigenvalue_of_hasEigenvector
        ⟨Module.End.mem_eigenspace_iff.mpr (by rw [one_smul]; exact (sub_eq_zero.mp hxy).symm),
          sub_ne_zero.mpr hne⟩
    exact ⟨hi, (LinearMap.injective_iff_surjective
      (f := (ContinuousLinearMap.id ℝ P - A).toLinearMap)).mp hi⟩
  · intro hinv h
    obtain ⟨v, hv, hn⟩ := h.exists_hasEigenvector
    apply hn
    apply hinv.1
    rw [map_zero]
    change v - A v = 0
    rw [Module.End.mem_eigenspace_iff, one_smul] at hv
    exact sub_eq_zero.mpr hv.symm

end Grassmannian
