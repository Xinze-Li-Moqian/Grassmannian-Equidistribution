-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/Generator.lean (last changed 7f9e95840, sha256 c90575bb2f14854d56eb28894ec4b1c26cb10d5913d26512771f38df246caa76).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Dynamics.Flow
public import Mathlib.Analysis.Calculus.ParametricIntegral
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Function.LocallyIntegrable

/-!
# Integration by parts along a measure-preserving flow

Only the derivatives along the orbits have to exist and vary continuously.
-/

@[expose] public noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SecondCountableTopology E]
  {μ : Measure Y} [IsFiniteMeasure μ] {φ : Flow ℝ Y} {f g : Y → E}

theorem integral_generator_eq_zero (hi : ∀ t, μ.map (φ t) = μ)
    (hf : Continuous f) (hg : Continuous g)
    (hd : ∀ y, HasDerivAt (fun t ↦ f (φ t y)) (g y) 0) :
    ∫ y, g y ∂μ = 0 := by
  have h (t : ℝ) (y : Y) : HasDerivAt (fun s ↦ f (φ s y)) (g (φ t y)) t := by
    simpa only [← φ.map_add, sub_add_cancel] using
      (show HasDerivAt (fun s ↦ f (φ (s - t) (φ t y))) (g (φ t y)) t from by
        simpa [Function.comp_def] using (hd (φ t y)).scomp_of_eq t ((hasDerivAt_id' t).sub_const t) (sub_self t).symm)
  let F := fun (t : ℝ) (y : Y) ↦ f (φ t y)
  let G := fun (t : ℝ) (y : Y) ↦ g (φ t y)
  have hc (t) : Continuous (F t) := hf.comp (φ.continuous_toFun t)
  have hm : AEStronglyMeasurable (G 0) μ :=
    (hg.comp (φ.continuous_toFun 0)).aestronglyMeasurable
  obtain ⟨C,hC⟩ := isCompact_univ.exists_bound_of_continuousOn hg.continuousOn
  have hd' := (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := F) (F' := G) (μ := μ) (x₀ := (0 : ℝ)) (bound := fun _ ↦ C)
    univ_mem (Eventually.of_forall fun t ↦ (hc t).aestronglyMeasurable)
    ((hc 0).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    hm (Eventually.of_forall fun y t _ ↦ hC _ (mem_univ _)) (integrable_const _)
    (Eventually.of_forall fun y t _ ↦ h t y)).2
  have he (t : ℝ) : ∫ y, F t y ∂μ = ∫ y, f y ∂μ := by
    unfold F
    rw [← integral_map (φ.continuous_toFun t).measurable.aemeasurable
      hf.aestronglyMeasurable, hi]
  simp only [he, G, φ.map_zero, id_eq] at hd'
  exact hd'.unique (hasDerivAt_const _ _)

end GrassmannianEquidistribution
