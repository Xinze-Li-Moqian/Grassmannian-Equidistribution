-- Ported from formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Disintegration.lean (last changed 7f9e95840c, sha256 1fa071297724560394ece9459e9a73419bec68e3ae06a8ea3efc6249fd6b43a9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import Mathlib.Probability.Kernel.CondDistrib
import TauCeti.MeasureTheory.Integral.Bind

/-!
# Disintegration on the fibres of a measurable map

The conditional measures live on the original space and are carried
by a single fibre almost surely. Equivariant endomorphisms over the
identity preserve the conditional probabilities almost surely.
-/

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory Set Filter

namespace GrassmannianEquidistribution

variable {Y X : Type*} [MeasurableSpace Y] [StandardBorelSpace Y] [MeasurableSpace X]
  (π : Y → X) (μ : ProbabilityMeasure Y)

def fiberKernel : Kernel X Y :=
  letI := μ.nonempty
  condDistrib id π (μ : Measure Y)

theorem fiberKernel_markov : IsMarkovKernel (fiberKernel π μ) := by
  let _ := μ.nonempty
  unfold fiberKernel
  infer_instance

theorem fiberKernel_comp (hπ : Measurable π) :
    fiberKernel π μ ∘ₘ (μ.map π : Measure X) = (μ : Measure Y) := by
  let _ := μ.nonempty
  exact (condDistrib_comp_map (μ := (μ : Measure Y)) hπ.aemeasurable
    measurable_id.aemeasurable).trans Measure.map_id

theorem ae_fiberKernel {P : Y → Prop} (hπ : Measurable π)
    (h : ∀ᵐ y ∂(μ : Measure Y), P y) :
    ∀ᵐ x ∂(μ.map π : Measure X), ∀ᵐ y ∂fiberKernel π μ x, P y :=
  Measure.ae_ae_of_ae_comp (by rwa [fiberKernel_comp π μ hπ])

theorem fiberKernel_concentrated [MeasurableEq X] (hπ : Measurable π) :
    ∀ᵐ x ∂(μ.map π : Measure X), ∀ᵐ y ∂fiberKernel π μ x, π y = x := by
  let _ := μ.nonempty
  have := fiberKernel_markov π μ
  have h : (μ.map π : Measure X) ⊗ₘ fiberKernel π μ =
      (μ : Measure Y).map (fun y ↦ (π y, y)) :=
    compProd_map_condDistrib hπ.aemeasurable measurable_id.aemeasurable
  apply Measure.ae_ae_of_ae_compProd (p := fun p : X × Y ↦ π p.2 = p.1)
  rw [h]
  exact (ae_map_iff (hπ.prodMk measurable_id).aemeasurable
    (measurableSet_eq_fun (hπ.comp measurable_snd) measurable_fst)).mpr
    (Eventually.of_forall fun _ ↦ rfl)

theorem fiberKernel_map (hπ : Measurable π) {R : Y → Y} (hr : Measurable R)
    (hs : ∀ y, π (R y) = π y) (hi : μ.map R = μ) :
    ∀ᵐ x ∂(μ.map π : Measure X), (fiberKernel π μ x).map R = fiberKernel π μ x := by
  let _ := μ.nonempty
  have h := condDistrib_map (ν := (μ : Measure Y)) hπ.aemeasurable
    measurable_id.aemeasurable hr.aemeasurable
  rw [show π ∘ R = π from funext hs] at h
  change fiberKernel π (μ.map R) =ᵐ[(μ : Measure Y).map π] condDistrib R π (μ : Measure Y) at h
  rw [hi] at h
  have h' := condDistrib_comp (μ := (μ : Measure Y)) hπ.aemeasurable
    measurable_id.aemeasurable hr
  filter_upwards [h, h'] with x hx hx'
  rw [Kernel.map_apply _ hr] at hx'
  exact hx'.symm.trans hx.symm

theorem bind_fiberKernel (hπ : Measurable π) :
    (μ.map π : Measure X).bind (fiberKernel π μ) = (μ : Measure Y) :=
  fiberKernel_comp π μ hπ

theorem integral_fiberKernel (hπ : Measurable π) {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {f : Y → E} (hf : Integrable f (μ : Measure Y)) :
    ∫ y, f y ∂(μ : Measure Y) =
      ∫ x, ∫ y, f y ∂fiberKernel π μ x ∂(μ.map π : Measure X) := by
  have hi : Integrable f ((μ.map π : Measure X).bind (fiberKernel π μ)) := by
    rwa [bind_fiberKernel π μ hπ]
  exact (congrArg (fun ν ↦ ∫ y, f y ∂ν) (bind_fiberKernel π μ hπ).symm).trans
    (Measure.integral_bind (fiberKernel π μ).aemeasurable hi)

end GrassmannianEquidistribution
