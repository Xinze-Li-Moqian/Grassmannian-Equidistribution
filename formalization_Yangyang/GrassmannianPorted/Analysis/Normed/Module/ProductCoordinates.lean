-- Ported from formalization/GrassmannianEquidistribution/Analysis/Normed/Module/ProductCoordinates.lean (last changed d40ad8a472, sha256 16c8b8b7de67beca5d10690ef52e92bb529bc0413a630fcc75cfc3f7c3300e4f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Normed.Operator.Prod

/-!
# Projections in linear product coordinates
-/

@[expose] public section

noncomputable section

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Base projection and angular projection use the same linear
identification as the positive Fourier expansion. -/
def baseCoord (e : (B × ℝ) ≃L[ℝ] E) : E →L[ℝ] B :=
  (ContinuousLinearMap.fst ℝ B ℝ).comp e.symm.toContinuousLinearMap

def angleCoord (e : (B × ℝ) ≃L[ℝ] E) : E →L[ℝ] ℝ :=
  (ContinuousLinearMap.snd ℝ B ℝ).comp e.symm.toContinuousLinearMap

variable (e : (B × ℝ) ≃L[ℝ] E)

@[simp] theorem baseCoord_apply (x : B) (t : ℝ) : baseCoord e (e (x, t)) = x := by
  change (e.symm (e (x, t))).1 = x
  rw [e.symm_apply_apply]

@[simp] theorem angleCoord_apply (x : B) (t : ℝ) : angleCoord e (e (x, t)) = t := by
  change (e.symm (e (x, t))).2 = t
  rw [e.symm_apply_apply]

end GrassmannianEquidistribution.Microlocal
