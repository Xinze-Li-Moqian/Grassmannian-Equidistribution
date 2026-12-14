-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Variation.lean (last changed 7f9e95840c, sha256 a36683a01c64338381d3f114896559b28d198a7751fa09cbb7efa9e7d85c2dc9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Reverse
public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Hyperbolicity
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps

/-! # Continuity of the return derivative along the moving orbit -/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

namespace EmbeddedFlow

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P

namespace SectionFamily

variable {F : EmbeddedFlow I j φ} (D : SectionFamily F)
variable {D} {T : ℝ → ℝ}

theorem Periodic.derivative (h : D.Periodic T) :
    ∀ᶠ s in 𝓝 0, DifferentiableAt ℝ (D.returns T s) 0 ∧
      fderiv ℝ (D.returns T s) 0 = fderiv ℝ (Function.uncurry (D.returns T)) (s,0)
        ∘L ContinuousLinearMap.inr ℝ ℝ P := by
  have ht : Tendsto (fun s : ℝ ↦ (s,(0 : P))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [ht.eventually (h.differentiable.eventually (by simp))] with s hs
  have hp : HasFDerivAt (fun y : P ↦ (s,y)) (ContinuousLinearMap.inr ℝ ℝ P) 0 :=
    (hasFDerivAt_const s (0 : P)).prodMk (hasFDerivAt_id _)
  have he := (hs.differentiableAt one_ne_zero).hasFDerivAt.comp (0 : P)
    (f := fun y ↦ (s,y)) hp
  exact ⟨he.differentiableAt,he.fderiv⟩

theorem Periodic.tendsto_derivative (h : D.Periodic T) :
    Tendsto (fun s ↦ fderiv ℝ (D.returns T s) 0) (𝓝 0)
      (𝓝 (fderiv ℝ (D.returns T 0) 0)) := by
  have ht : Tendsto (fun s : ℝ ↦ (s,(0 : P))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  have hc := (h.differentiable.continuousAt_fderiv one_ne_zero).clm_comp
    (continuousAt_const (y := ContinuousLinearMap.inr ℝ ℝ P))
  rw [h.derivative.self_of_nhds.2]
  exact (hc.tendsto.comp ht).congr' (h.derivative.mono fun _ hs ↦ hs.2.symm)

theorem Periodic.hyperbolic (h : D.Periodic T)
    (hh : ∀ z, Planar.Multiplier (fderiv ℝ (D.returns T 0) 0).toLinearMap z → ‖z‖ ≠ 1) :
    ∀ᶠ s in 𝓝 0, ∀ z, Planar.Multiplier (fderiv ℝ (D.returns T s) 0).toLinearMap z →
      ‖z‖ ≠ 1 :=
  h.tendsto_derivative.eventually (Planar.hyperbolic_near hh)

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
