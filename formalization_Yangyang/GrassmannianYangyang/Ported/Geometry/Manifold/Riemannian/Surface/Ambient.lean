-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Ambient.lean (last changed 7f9e95840, sha256 2454cfc9154b0a0f9e97a5e91d3176ef358a2db42f36600b289eda441028df56).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.AngularFrame
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity

/-!
# Analyticity of ambient angular coordinates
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

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {n : ℕ∞ω} (c : AngularFrame o n) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsManifold 𝓘(ℝ, B) n M]

section
variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

omit [FiniteDimensional ℝ B] [IsManifold 𝓘(ℝ, B) n M] in
private theorem analytic_component {z : TM}
    {s : Π x : M, TangentSpace IB x}
    (hs : ContMDiffAt IB (IB).tangent n (fun x ↦ TotalSpace.mk' B x (s x)) z.proj) :
    ContMDiffAt (IB).tangent 𝓘(ℝ) n (fun y : TM ↦ inner ℝ (s y.proj) y.snd) z := by
  exact ContMDiffAt.inner_bundle (E := fun x : M ↦ TangentSpace IB x)
    (b := fun y : TM ↦ y.proj) (v := fun y ↦ s y.proj) (w := fun y ↦ y.snd)
    (hs.comp z (Bundle.contMDiffAt_proj _)) contMDiffAt_id

omit [IsManifold 𝓘(ℝ, B) n M] in
theorem analytic_axis {z : TM} (hz : z.proj ∈ c.U) :
    ContMDiffAt (IB).tangent 𝓘(ℝ) n
      (fun y : TM ↦ inner ℝ (direction c.s y.proj c.δ) y.snd) z := by
  apply analytic_component (z := z) (s := fun x ↦ direction c.s x c.δ)
  exact ((c.frame.contMDiffAt c.isOpen hz 0).const_smul_section (a := cos c.δ)).add_section
    ((c.frame.contMDiffAt c.isOpen hz 1).const_smul_section (a := sin c.δ))

theorem analytic_read {z : SM} (hz : z ∈ c.source) :
    ContMDiffAt (IB).tangent IE n (c.read e) z.val := by
  have hn := analytic_component (z := z.val) (s := fun x ↦ normal c.s x c.δ)
    (((c.frame.contMDiffAt c.isOpen hz.1 0).const_smul_section (a := -sin c.δ)).add_section
      ((c.frame.contMDiffAt c.isOpen hz.1 1).const_smul_section (a := cos c.δ)))
  have hθ : ContMDiffAt (IB).tangent 𝓘(ℝ) n
      (fun y : TM ↦ polarAngle c.s y.proj c.δ y.snd) z.val :=
    contMDiffAt_const.add ((contDiff_arctan.contDiffAt.contMDiffAt).comp _
      (hn.div₀ (c.analytic_axis hz.1) hz.2.ne'))
  have hc : ContMDiffAt IB IB n (chartAt B c.center) z.val.proj :=
    contMDiffOn_chart.contMDiffAt ((chartAt B c.center).open_source.mem_nhds (c.sub hz.1))
  exact e.contDiff.contDiffAt.contMDiffAt.comp _
    ((hc.comp _ (Bundle.contMDiffAt_proj _)).prodMk_space hθ)

end

theorem analytic_decode {w : E} (hw : w ∈ c.target e) :
    ContMDiffAt IE (IB).tangent n (c.decode e) w := by
  let f := (chartAt B c.center).symm ∘ baseCoord e
  have hf : ContMDiffAt IE IB n f w :=
    (contMDiffOn_chart_symm.contMDiffAt
      ((chartAt B c.center).open_target.mem_nhds hw.1)).comp _
        (baseCoord e).contDiff.contDiffAt.contMDiffAt
  have hs (i : Fin 2) : ContMDiffAt IE (IB).tangent n
      (fun y ↦ TotalSpace.mk' B (f y) (c.s i (f y))) w :=
    (c.frame.contMDiffAt c.isOpen hw.2.1 i).comp w hf
  have hθ := (angleCoord e).contDiff (n := n) |>.contDiffAt (x := w)
  exact ContMDiffAt.add_sectionAlong (b := f)
    (s := fun y ↦ cos (angleCoord e y) • c.s 0 (f y))
    (t := fun y ↦ sin (angleCoord e y) • c.s 1 (f y))
    (hθ.cos.contMDiffAt.smul_totalSpace (hs 0))
    (hθ.sin.contMDiffAt.smul_totalSpace (hs 1))

end GrassmannianEquidistribution.Surface.AngularFrame
