-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/LinearChange.lean (last changed 7f9e95840, sha256 cd05780d4dc81b5d23415012a75287ec6ad8be3c7db7658f0a56e17cdc83cdce).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.TransverseSection
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Analysis.Analytic.Constructions

/-! # Linear changes of coordinates in a flow box -/

@[expose] public noncomputable section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.FlowCoordinates

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  (e : FlowCoordinates φ p B) (A : B ≃L[ℝ] B)

/-- Replace section parameters y by A y, leaving the flow time unchanged. -/
def linearChange : FlowCoordinates φ p B where
  toOpenPartialHomeomorph := e.toOpenPartialHomeomorph.transHomeomorph
    ((Homeomorph.refl ℝ).prodCongr A.symm.toHomeomorph)
  mem := e.mem
  center := by
    change ((e.toOpenPartialHomeomorph p).1,A.symm (e.toOpenPartialHomeomorph p).2) = _
    rw [e.center_eq]
    exact Prod.ext rfl (map_zero A.symm)
  time := by
    have h : Tendsto (fun z : ℝ × B ↦ (z.1,A z.2)) (𝓝 0) (𝓝 0) := by
      have hc : Continuous (fun z : ℝ × B ↦ (z.1,A z.2)) := by fun_prop
      have h0 : ((0 : ℝ × B).1,A (0 : ℝ × B).2) = 0 := Prod.ext rfl (map_zero A)
      have h := hc.tendsto 0
      rw [h0] at h
      exact h
    exact h.eventually e.time

theorem linearChange_slice (y : B) : (e.linearChange A).slice y = e.slice (A y) := rfl
theorem linearChange_project (z : N) : (e.linearChange A).project z = A.symm (e.project z) := rfl

theorem linearChange_poincare (T : ℝ) :
    (e.linearChange A).poincare T = A.symm ∘ (e.poincare T) ∘ A := rfl

theorem analytic_linearChange {T : ℝ} (h : AnalyticAt ℝ (e.poincare T) 0) :
    AnalyticAt ℝ ((e.linearChange A).poincare T) 0 :=
  (A.symm.toContinuousLinearMap.analyticAt _).comp (h.comp_of_eq (A.toContinuousLinearMap.analyticAt 0) (map_zero A))

theorem linearChange_deriv {T : ℝ} (h : DifferentiableAt ℝ (e.poincare T) 0)
    (v : B) : fderiv ℝ ((e.linearChange A).poincare T) 0 v =
      A.symm (fderiv ℝ (e.poincare T) 0 (A v)) := by
  have hc : DifferentiableAt ℝ (e.poincare T) (A 0) := (map_zero A).symm ▸ h
  have h₁ := hc.hasFDerivAt.comp (0 : B) A.hasFDerivAt
  have hh := (A.symm.hasFDerivAt.comp (0 : B) h₁).fderiv
  rw [linearChange_poincare,hh,map_zero]
  rfl

end GrassmannianEquidistribution.FlowCoordinates
