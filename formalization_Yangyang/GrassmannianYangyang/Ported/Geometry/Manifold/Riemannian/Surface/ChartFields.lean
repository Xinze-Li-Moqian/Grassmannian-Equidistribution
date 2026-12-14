-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean (last changed 7f9e95840, sha256 e4157b738e60d0462dc63f055dea470051f6015823deb60ab9fb7c3de9005793).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.AngularChart

/-!
# Horizontal vector fields of an angular chart
-/

@[expose] public noncomputable section

open Bundle Real Set Filter VectorField TauCeti.Manifold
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

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {n : ℕ∞ω} (c : AngularFrame o n) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

/-- Horizontal lift of the represented unit vector in this chart. -/
def X : E → E :=
  let f := (chartAt B c.center).symm
  geodesicField e (mpullback IB IB f (c.s 0)) (mpullback IB IB f (c.s 1))
    (spin c.s 0 ∘ f) (spin c.s 1 ∘ f)

/-- Horizontal lift of its positive normal. -/
def H : E → E :=
  let f := (chartAt B c.center).symm
  normalField e (mpullback IB IB f (c.s 0)) (mpullback IB IB f (c.s 1))
    (spin c.s 0 ∘ f) (spin c.s 1 ∘ f)

section
omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem smooth_frame_of_le (hn : ∞ ≤ n) : IsLocalFrameOn IB B ∞ c.s c.U :=
  ⟨c.frame.linearIndependent, c.frame.generating, fun i ↦ (c.frame.contMDiffOn i).of_le hn⟩

theorem regular_base {w : E} (hw : w ∈ c.target e) :
    ContMDiffAt IB IB ∞ (chartAt B c.center).symm (baseCoord e w) :=
  contMDiffOn_chart_symm.contMDiffAt ((chartAt B c.center).open_target.mem_nhds hw.1)

theorem invertible_base {w : E} (hw : w ∈ c.target e) :
    (mfderiv IB IB (chartAt B c.center).symm (baseCoord e w)).IsInvertible := by
  have h := isInvertible_mfderivWithin_extChartAt_symm (I := IB) (x := c.center)
    (y := baseCoord e w) (by simpa using hw.1)
  simpa using! h

end

theorem frame_equations_of_le [T2Space M] (hn : ∞ ≤ n) {w : E} (hw : w ∈ c.target e) :
    let f := (chartAt B c.center).symm
    SurfaceFrameAt (baseCoord e w) (gaussianCurvature IB (c.decode e w).proj)
      (mpullback IB IB f (c.s 0)) (mpullback IB IB f (c.s 1))
      (spin c.s 0 ∘ f) (spin c.s 1 ∘ f) :=
  surfaceFrameAt (c.smooth_frame_of_le hn) c.isOpen c.ortho hw.2.1
    (c.regular_base e hw) (c.invertible_base e hw)

variable (d : AngularFrame o) [IsManifold 𝓘(ℝ, B) ω M] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

section
omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

omit [IsManifold 𝓘(ℝ, B) ω M] in
theorem smooth_frame : IsLocalFrameOn IB B ∞ d.s d.U :=
  d.smooth_frame_of_le le_top

theorem analytic_base {w : E} (hw : w ∈ d.target e) :
    ContMDiffAt IB IB ω (chartAt B d.center).symm (baseCoord e w) :=
  contMDiffOn_chart_symm.contMDiffAt ((chartAt B d.center).open_target.mem_nhds hw.1)

end

variable (c : AngularFrame o)

theorem analytic_XH {w : E} (hw : w ∈ c.target e) :
    AnalyticAt ℝ (c.X e) w ∧ AnalyticAt ℝ (c.H e) w :=
  analytic_fields e c.frame c.isOpen hw.2.1 (c.analytic_base e hw) (c.invertible_base e hw)

variable [T2Space M]

omit [IsManifold 𝓘(ℝ, B) ω M] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem frame_equations {w : E} (hw : w ∈ c.target e) :
    let f := (chartAt B c.center).symm
    SurfaceFrameAt (baseCoord e w) (gaussianCurvature IB (c.decode e w).proj)
      (mpullback IB IB f (c.s 0)) (mpullback IB IB f (c.s 1))
      (spin c.s 0 ∘ f) (spin c.s 1 ∘ f) :=
  c.frame_equations_of_le e le_top hw

theorem span_XHV {w : E} (hw : w ∈ c.target e) :
    Submodule.span ℝ ({c.X e w, c.H e w, e (0, 1)} : Set E) = ⊤ :=
  (c.frame_equations e hw).frame_span

theorem bracket_VX {w : E} (hw : w ∈ c.target e) :
    lieBracket ℝ (fun _ ↦ e (0, 1)) (c.X e) w = c.H e w :=
  (c.frame_equations e hw).bracket_VX

end GrassmannianEquidistribution.Surface.AngularFrame
