-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Iteration/AreaDerivative.lean (last changed 7f9e95840c, sha256 84105097c625fad1b366d207d323096a83a8290ebd787405684e7e72beaf783e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Calculus.AreaPrimitive
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.FinCases

/-! # Determinants on the real tangent plane of ℂ -/

@[expose] public noncomputable section

open Filter Set Metric Complex
open scoped ComplexConjugate Topology ContDiff

namespace GrassmannianEquidistribution.Elliptic

attribute [local instance] Complex.finrank_real_complex_fact

local notation "Ω" => Complex.orientation.areaForm'

theorem area_det (D : Module.End ℝ ℂ) (v w : ℂ) :
    Ω (D v) (D w) = LinearMap.det D * Ω v w := by
  let o := Complex.orientation
  change o.areaForm (D v) (D w) = LinearMap.det D * o.areaForm v w
  rw [o.areaForm_to_volumeForm,o.areaForm_to_volumeForm,
    o.volumeForm_robust Complex.orthonormalBasisOneI rfl]
  have he : ![D v,D w] = D ∘ ![v,w] := by
    funext i
    fin_cases i <;> rfl
  rw [he,Module.Basis.det_comp]

theorem PreservesAreaAt.det {F : ℂ → ℂ} {x : ℂ} (h : PreservesAreaAt F x) :
    LinearMap.det (fderiv ℝ F x).toLinearMap = 1 := by
  have he := (area_det (fderiv ℝ F x).toLinearMap 1 I).symm.trans (h 1 I)
  simpa [area_apply] using he

end GrassmannianEquidistribution.Elliptic

