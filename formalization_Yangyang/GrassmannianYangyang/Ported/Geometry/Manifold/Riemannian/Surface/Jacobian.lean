-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Jacobian.lean (last changed 7f9e95840, sha256 92aa2edab6a4b3f6cbaa081eeb9922c6d79d3130edabf49d6c84cc8dc24b2921).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Change
import GrassmannianYangyang.Ported.Analysis.Normed.Module.ProductDeterminant
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart

/-!
# The base map and Jacobian in oriented angular coordinates
-/

@[expose] public noncomputable section

open Bundle Real Set Filter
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

variable (d : AngularFrame o)
local notation "τ" => OpenPartialHomeomorph.trans
  (OpenPartialHomeomorph.symm (chart c e)) (chart d e)
local notation "β" => OpenPartialHomeomorph.trans
  (OpenPartialHomeomorph.symm (chartAt B (center c))) (chartAt B (center d))

/-- The base domain in local Euclidean coordinates. -/
def baseDomain : Set B :=
  (chartAt B c.center).target ∩ (chartAt B c.center).symm ⁻¹' c.U

theorem isOpen_baseDomain : IsOpen c.baseDomain :=
  (chartAt B c.center).symm.continuousOn.isOpen_inter_preimage
    (chartAt B c.center).open_target c.isOpen

theorem base_mem {w : E} (hw : w ∈ c.target e) : baseCoord e w ∈ c.baseDomain :=
  ⟨hw.1, hw.2.1⟩

/-- The overlap of the base charts, written in the coordinates of c. -/
def baseOverlap : Set B :=
  (chartAt B c.center).target ∩ (chartAt B c.center).symm ⁻¹' (c.U ∩ d.U)

theorem isOpen_baseOverlap : IsOpen (c.baseOverlap d) :=
  (chartAt B c.center).symm.continuousOn.isOpen_inter_preimage
    (chartAt B c.center).open_target (c.isOpen.inter d.isOpen)

theorem baseOverlap_subset : c.baseOverlap d ⊆ (β).source :=
  fun _ hx ↦ ⟨hx.1, d.sub hx.2.2⟩

theorem mapsTo_baseOverlap : MapsTo β (c.baseOverlap d) d.baseDomain := by
  intro y hy
  have h := d.sub hy.2.2
  exact ⟨(chartAt B d.center).map_source h, by
    simpa only [mem_preimage, OpenPartialHomeomorph.coe_trans, Function.comp_apply,
      (chartAt B d.center).left_inv h] using hy.2.2⟩

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem base_overlap {w : E} (hw : w ∈ (τ).source) :
    baseCoord e w ∈ c.baseOverlap d := by
  have h : ((c.chart e).symm w).val.proj ∈ d.U := hw.2.1
  rw [c.chart_symm_val e hw.1] at h
  exact ⟨hw.1.1, hw.1.2.1, h⟩

theorem base_change {w : E} (hw : w ∈ (τ).source) :
    baseCoord e (τ w) = β (baseCoord e w) := by
  change baseCoord e (d.read e ((c.chart e).symm w).val) = _
  rw [c.chart_symm_val e hw.1, read, baseCoord_apply]
  rfl

/-- The angular coordinate contributes exactly +1 to the Jacobian.
The varying rotation of the frame contributes only an off-diagonal block. -/
theorem det_change {w : E} (hw : w ∈ (τ).source) :
    (fderiv ℝ τ w).det = (fderiv ℝ β (baseCoord e w)).det := by
  have hm := c.baseOverlap_subset d (c.base_overlap e d hw)
  have hd := (TauCeti.contDiffAt_symm_trans_of_mem_maximalAtlas
    (IsManifold.chart_mem_maximalAtlas (I := IB) (n := ω) _)
    (IsManifold.chart_mem_maximalAtlas _) hm).differentiableAt (by simp)
  have h₁ := (baseCoord e).hasFDerivAt.comp w (c.analytic_change e d hw).differentiableAt.hasFDerivAt
  have h₂ := hd.hasFDerivAt.comp w (baseCoord e).hasFDerivAt
  have he : baseCoord e ∘ τ =ᶠ[𝓝 w] β ∘ baseCoord e :=
    ((τ).open_source.eventually_mem hw).mono fun _ hy ↦ c.base_change e d hy
  exact det_eq_of_vertical e _ _ (c.change_V e d hw)
    (fun v ↦ DFunLike.congr_fun (h₁.unique (h₂.congr_of_eventuallyEq he)) v)

end GrassmannianEquidistribution.Surface.AngularFrame
