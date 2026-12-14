-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularChart.lean (last changed 7f9e95840c, sha256 74bab792dba0dc2f31ff223204c63ee54434e10771b3fd0c6340910ce51739c6).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Ambient

/-!
# The oriented analytic atlas of the unit tangent bundle
-/

@[expose] public noncomputable section

open Bundle Real Set Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

section

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {n : ℕ∞ω} (c : AngularFrame o n) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsManifold 𝓘(ℝ, B) n M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

omit [IsManifold 𝓘(ℝ, B) n M] in
theorem open_source : IsOpen c.source := by
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  have h₁ : Continuous (fun y : SM ↦ y.val.proj) :=
    (FiberBundle.continuous_proj B (fun x : M ↦ TangentSpace IB x)).comp continuous_subtypeVal
  have h₂ := (c.analytic_axis (z := z.val) hz.1).continuousAt.comp
    (x := z) continuousAt_subtypeVal
  exact inter_mem (h₁.continuousAt.preimage_mem_nhds (c.isOpen.mem_nhds hz.1))
    (h₂.preimage_mem_nhds (Ioi_mem_nhds hz.2))

omit [IsManifold 𝓘(ℝ, B) n M]
     [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
theorem open_target : IsOpen (c.target e) := by
  refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
  have h := (baseCoord e).continuous.continuousAt (x := w)
  have hf := ((chartAt B c.center).symm.continuousAt hw.1).comp h
  have ha : ContinuousAt (fun v ↦ angleCoord e v - c.δ) w :=
    ((angleCoord e).continuous.sub continuous_const).continuousAt
  exact inter_mem (h.preimage_mem_nhds ((chartAt B c.center).open_target.mem_nhds hw.1))
    (inter_mem (hf.preimage_mem_nhds (c.isOpen.mem_nhds hw.2.1))
      (ha.preimage_mem_nhds (isOpen_Ioo.mem_nhds hw.2.2)))

open Classical in
def unchart (w : E) : SM :=
  if h : w ∈ c.target e then ⟨c.decode e w, c.decode_unit e h⟩
  else ⟨TotalSpace.mk' B c.center (c.s 0 c.center), (c.ortho _ c.mem).norm_eq_one 0⟩

omit [IsManifold 𝓘(ℝ, B) n M]
     [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private theorem unchart_eq {w : E} (hw : w ∈ c.target e) :
    c.unchart e w = ⟨c.decode e w, c.decode_unit e hw⟩ := by
  simp only [unchart, hw, ↓reduceDIte]

/-- Actual angular chart of the sphere subspace. -/
def chart : OpenPartialHomeomorph SM E where
  toFun z := c.read e z.val
  invFun := c.unchart e
  source := c.source
  target := c.target e
  map_source' := fun _ hz ↦ c.read_mem e hz
  map_target' := by
    intro w hw
    rw [c.unchart_eq e hw]
    exact c.decode_mem e hw
  left_inv' := by
    intro z hz
    apply Subtype.ext
    rw [c.unchart_eq e (c.read_mem e hz)]
    exact c.decode_read e hz
  right_inv' := by
    intro w hw
    rw [c.unchart_eq e hw]
    exact c.read_decode e hw
  open_source := c.open_source
  open_target := c.open_target e
  continuousOn_toFun := fun z hz ↦
    ((c.analytic_read e hz).continuousAt.comp (x := z) continuousAt_subtypeVal).continuousWithinAt
  continuousOn_invFun := by
    have hi : Topology.IsInducing (Subtype.val : SM → TM) := ⟨rfl⟩
    refine (hi.continuousOn_iff (f := c.unchart e)).mpr ?_
    have hd : ContinuousOn (c.decode e) (c.target e) :=
      fun w hw ↦ (c.analytic_decode e hw).continuousAt.continuousWithinAt
    refine hd.congr fun w hw ↦ ?_
    rw [Function.comp_apply, c.unchart_eq e hw]

@[simp] theorem chart_source : (c.chart e).source = c.source := rfl
@[simp] theorem chart_target : (c.chart e).target = c.target e := rfl

theorem chart_apply (z : SM) : c.chart e z = c.read e z.val := rfl

theorem chart_symm_val {w : E} (hw : w ∈ (c.chart e).target) :
    ((c.chart e).symm w).val = c.decode e w :=
  congrArg Subtype.val (c.unchart_eq e hw)

theorem change_regular (d : AngularFrame o n) {w : E}
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source) :
    ContDiffAt ℝ n ((c.chart e).symm.trans (d.chart e)) w := by
  have he : d.read e ∘ c.decode e =ᶠ[𝓝 w] ((c.chart e).symm.trans (d.chart e)) := by
    filter_upwards [(c.open_target e).mem_nhds hw.1] with v hv
    exact congrArg (d.read e) (c.chart_symm_val e hv).symm
  have ha := d.analytic_read e (z := (c.chart e).symm w) hw.2
  rw [c.chart_symm_val e hw.1] at ha
  exact ((ha.comp w (c.analytic_decode e hw.1)).contDiffAt).congr_of_eventuallyEq he.symm

end

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)
  [IsManifold 𝓘(ℝ, B) ω M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem analytic_change (d : AngularFrame o) {w : E}
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source) :
    AnalyticAt ℝ ((c.chart e).symm.trans (d.chart e)) w :=
  (c.change_regular e d hw).analyticAt

variable (o) in
/-- A choice of positive frame and angular branch at each unit vector. -/
def atPoint (z : SM) : AngularFrame o := (exists_centered o z).choose

variable (o) in
theorem mem_atPoint (z : SM) : z ∈ (atPoint o z).source :=
  (exists_centered o z).choose_spec.1

variable (o) in
/-- All the oriented frame charts, with the preceding preferred charts. -/
@[reducible] def chartedSpace : ChartedSpace E SM where
  atlas := range (fun c : AngularFrame o ↦ c.chart e)
  chartAt z := (atPoint o z).chart e
  mem_chart_source := mem_atPoint o
  chart_mem_atlas z := ⟨atPoint o z, rfl⟩

variable (o) in
theorem isManifold :
    letI := chartedSpace o e
    IsManifold IE ω SM := by
  let := chartedSpace o e
  have : FiniteDimensional ℝ E := .of_injective e.symm.toLinearMap e.symm.injective
  apply isManifold_of_contDiffOn
  rintro _ _ ⟨c, rfl⟩ ⟨d, rfl⟩ w hw
  exact ((c.analytic_change e d hw.1).contDiffAt).contDiffWithinAt

end GrassmannianEquidistribution.Surface.AngularFrame
