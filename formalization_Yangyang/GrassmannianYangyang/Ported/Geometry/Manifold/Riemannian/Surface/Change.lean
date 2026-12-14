-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Change.lean (last changed 7f9e95840, sha256 903760831db369157f5a6b4c7b9e7af98e3914eada8405650f265932760a3254).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.FlowEquation
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Vertical
import GrassmannianYangyang.Ported.Analysis.Calculus.VectorField

/-!
# Compatibility of the canonical frame across angular charts
-/

@[expose] public noncomputable section

open Bundle Real Set Filter VectorField
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable (d : AngularFrame o)

local notation "τ" => OpenPartialHomeomorph.trans
  (OpenPartialHomeomorph.symm (chart c e)) (chart d e)

private theorem change_velocity {w : E} (hw : w ∈ (τ).source)
    {η : ℝ → SM} (h₀ : η 0 = (c.chart e).symm w)
    (hm : ∀ᶠ t in 𝓝 0, η t ∈ c.source)
    {v v' : E} (hc : HasDerivAt (fun t ↦ c.chart e (η t)) v 0)
    (hd : HasDerivAt (fun t ↦ d.chart e (η t)) v' 0) :
    fderiv ℝ τ w v = v' := by
  have hf := (c.analytic_change e d hw).differentiableAt.hasFDerivAt
  have he : w = c.chart e (η 0) := by rw [h₀, (c.chart e).right_inv hw.1]
  have h := hf.comp_hasDerivAt_of_eq 0 hc he
  have heq : (fun t ↦ d.chart e (η t)) =ᶠ[𝓝 0] τ ∘ (fun t ↦ c.chart e (η t)) := by
    filter_upwards [hm] with t ht
    exact congrArg (d.chart e) ((c.chart e).left_inv ht).symm
  exact (h.congr_of_eventuallyEq heq).unique hd

theorem change_V {w : E} (hw : w ∈ (τ).source) :
    fderiv ℝ τ w (e (0, 1)) = e (0, 1) := by
  let z := (c.chart e).symm w
  have hz : z ∈ c.source := (c.chart e).map_target hw.1
  exact c.change_velocity e d hw (η := fun t ↦ rotate o t z) (rotate_zero o z)
    ((c.eventually_rotate e hz).mono fun _ ht ↦ ht.1)
    (c.hasDerivAt_rotate e hz) (d.hasDerivAt_rotate e (z := z) hw.2)

variable [T2Space M] [CompactSpace M]

local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

theorem change_X {w : E} (hw : w ∈ (τ).source) :
    fderiv ℝ τ w (c.X e w) = d.X e (τ w) := by
  let z := (c.chart e).symm w
  have hz : z ∈ c.source := (c.chart e).map_target hw.1
  have h₀ : Φ 0 z ∈ c.source := by rwa [Flow.map_zero_apply]
  have h₁ : Φ 0 z ∈ d.source := by rw [Flow.map_zero_apply]; exact hw.2
  have he : c.chart e z = w := (c.chart e).right_inv hw.1
  have hm : Continuous (fun t ↦ Φ t z) := (Φ).continuous continuous_id continuous_const
  refine c.change_velocity e d hw (η := fun t ↦ Φ t z) ((Φ).map_zero_apply z)
    (hm.continuousAt.eventually (c.open_source.eventually_mem h₀)) ?_ ?_
  · simpa only [Flow.map_zero_apply, he] using c.hasDerivAt_orbit e h₀
  · simpa only [Flow.map_zero_apply] using! d.hasDerivAt_orbit e h₁

/-- Use the bracket [V,X] rather than a choice of horizontal trivialization. -/
theorem change_H {w : E} (hw : w ∈ (τ).source) :
    fderiv ℝ τ w (c.H e w) = d.H e (τ w) := by
  have : FiniteDimensional ℝ E := .of_injective e.symm.toLinearMap e.symm.injective
  have hw' : τ w ∈ d.target e := (d.chart e).map_source hw.2
  rw [← c.bracket_VX e hw.1, ← d.bracket_VX e hw']
  exact fderiv_lieBracket_of_eventually_related
    ((c.analytic_change e d hw).contDiffAt.of_le le_top)
    (differentiableAt_const _) (c.analytic_XH e hw.1).1.differentiableAt
    (differentiableAt_const _) (d.analytic_XH e hw').1.differentiableAt
    (((τ).open_source.eventually_mem hw).mono fun _ hy ↦ c.change_V e d hy)
    (((τ).open_source.eventually_mem hw).mono fun _ hy ↦ c.change_X e d hy)

end GrassmannianEquidistribution.Surface.AngularFrame
