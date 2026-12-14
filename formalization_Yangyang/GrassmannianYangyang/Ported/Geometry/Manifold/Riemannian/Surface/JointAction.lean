-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/JointAction.lean (last changed 7f9e95840c, sha256 25e44ad804567616d0ba949993f76d39407976f8d93233049446de8f30a688aa).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.FlowEquation

/-!
# Joint smooth dependence in arbitrary smooth angular coordinates

The chart order is allowed to be either smooth or analytic. Only
smoothness of the geodesic spray is used in this result.
-/

@[expose] public noncomputable section

open Bundle Set Filter TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {n : ℕ∞ω} (c : AngularFrame o n) (e : (B × ℝ) ≃L[ℝ] E)
  (d : AngularFrame o n) [T2Space M] [CompactSpace M] [IsManifold 𝓘(ℝ, B) n M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem AngularFrame.joint_flow (hn : ∞ ≤ n) {p : ℝ × E}
    (hx : p.2 ∈ c.target e) (hy : Φ p.1 ((c.chart e).symm p.2) ∈ d.source) :
    ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ d.chart e (Φ q.1 ((c.chart e).symm q.2))) p := by
  have he : (fun q : ℝ × E ↦ d.chart e (Φ q.1 ((c.chart e).symm q.2))) =ᶠ[𝓝 p]
      (fun q ↦ d.read e (UnitTangent.sprayFlow IB M q.1 (c.decode e q.2))) := by
    filter_upwards [continuousAt_snd.preimage_mem_nhds ((c.open_target e).mem_nhds hx)]
      with q hq
    rw [d.chart_apply, UnitTangent.flow_val, c.chart_symm_val e hq]
  have hs : ContMDiffAt 𝓘(ℝ, ℝ × E) (𝓘(ℝ).prod (IB).tangent) ∞
      (fun q ↦ (q.1, c.decode e q.2)) p :=
    contDiff_fst.contDiffAt.contMDiffAt.prodMk
      (((c.analytic_decode e hx).of_le hn).comp _ contDiff_snd.contDiffAt.contMDiffAt)
  have hr := d.analytic_read e hy
  rw [UnitTangent.flow_val, c.chart_symm_val e hx] at hr
  have hmap := (UnitTangent.smooth_sprayFlow (I := IB) (M := M)
    (p.1, c.decode e p.2)).comp p hs
  have hd := (hr.of_le hn).comp p hmap
  exact hd.contDiffAt.congr_of_eventuallyEq he

end GrassmannianEquidistribution.Surface
