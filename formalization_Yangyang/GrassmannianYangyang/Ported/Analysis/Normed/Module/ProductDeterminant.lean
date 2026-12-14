-- Ported from formalization/GrassmannianEquidistribution/Analysis/Normed/Module/ProductDeterminant.lean (last changed 7f9e95840, sha256 8a9e78ec6aad2b96d5e3b5a687c66d919946798cf651129b63d71b48e1bea65f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Normed.Module.ProductCoordinates
public import Mathlib.Topology.Algebra.Module.Determinant
import TauCeti.LinearAlgebra.Determinant.Prod

/-!
# Determinants of maps fixing the vertical generator
-/

public section

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem det_eq_of_vertical (e : (B × ℝ) ≃L[ℝ] E) (L : E →L[ℝ] E) (A : B →L[ℝ] B)
    (hv : L (e (0, 1)) = e (0, 1))
    (hb : ∀ w, baseCoord e (L w) = A (baseCoord e w)) :
    L.det = A.det := by
  let g := e.symm.toLinearEquiv.toLinearMap ∘ₗ L.toLinearMap ∘ₗ e.toLinearEquiv.toLinearMap
  have h (t : ℝ) : g (0, t) = (0, t) := by
    change e.symm (L (e (0, t))) = _
    have ht : ((0, t) : B × ℝ) = t • ((0, 1) : B × ℝ) := by simp
    rw [ht, map_smul, map_smul, hv, map_smul, e.symm_apply_apply]
  have h₁ : LinearMap.fst ℝ B ℝ ∘ₗ g ∘ₗ LinearMap.inl ℝ B ℝ = A.toLinearMap := by
    ext x
    change baseCoord e (L (e (x, 0))) = A x
    rw [hb, baseCoord_apply]
  have h₂ : LinearMap.snd ℝ B ℝ ∘ₗ g ∘ₗ LinearMap.inr ℝ B ℝ = LinearMap.id := by
    exact LinearMap.ext fun t ↦ congrArg Prod.snd (h t)
  have hg : LinearMap.det g = L.det := LinearMap.det_conj L.toLinearMap e.symm.toLinearEquiv
  rw [← hg, LinearMap.det_eq_det_mul_det_of_fst_apply_inr (g := g)
    (fun t ↦ congrArg Prod.fst (h t)), h₁, h₂, LinearMap.det_id, mul_one]

end GrassmannianEquidistribution.Microlocal
