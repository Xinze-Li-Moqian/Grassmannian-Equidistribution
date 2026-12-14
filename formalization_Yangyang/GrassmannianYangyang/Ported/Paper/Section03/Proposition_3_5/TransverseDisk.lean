-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransverseDisk.lean (last changed 7f9e95840, sha256 9df5f696cf55ed87d125c60c8df08ae75b208d724c7a5e54e7fdeefbdf9a0617).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section03.Proposition_3_5.RadialFamily
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Existence
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.FlowEquation
import GrassmannianYangyang.Ported.Dynamics.Flow.TransverseFrame

/-! # A common disk for the metric perturbation in `prop:density` -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
variable {g : ℝ → SmoothMetric B M}

def embeddedRadial (r : SmoothMetric B M) (hg : IsSmoothMetricFamilyOn g univ) :
    EmbeddedFlow (IB).tangent (fun z : r.Sphere ↦ (z.val : TM))
      (fun s ↦ r.radialFlow (g s)) where
  embedding := Topology.IsEmbedding.subtypeVal
  act := r.ambientMotion g
  eq := r.ambientMotion_apply
  smooth s t z := (r.smooth_ambientMotion hg s t z).of_le (by simp)

theorem radialFlow_self (r : SmoothMetric B M) : r.radialFlow r = r.flow := by
  ext t z <;> rw [radialFlow_apply,radial_self,radial_self]

variable [Fact (Module.finrank ℝ B = 2)]

theorem geodesic_section (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hg : IsSmoothMetricFamilyOn g univ) (p : (g 0).Sphere) :
    ∃ D : EmbeddedFlow.SectionFamily ((g 0).embeddedRadial hg), D.slice 0 0 = p := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g 0).toRiemannianMetric⟩
  let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  obtain ⟨a,ha,_⟩ := Surface.AngularFrame.exists_centered_of_order (n := ∞) o p
  have hx := a.read_mem e ha
  have hdim : Module.finrank ℝ (B × ℝ) = 3 := by
    rw [Module.finrank_prod,(Fact.out : Module.finrank ℝ B = 2),Module.finrank_self]
  obtain ⟨L,hL⟩ := transverse_frame hdim (a.frame_equations_of_le e le_rfl hx).frame_span
  refine ((g 0).embeddedRadial hg).section_of_chart (a.chart e) ha
    (a.read e) (fun _ ↦ rfl) ((a.analytic_read e ha).of_le (by simp)) ?_ L ?_
  · apply ((a.analytic_decode e hx).of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).congr_of_eventuallyEq
    filter_upwards [(a.chart e).open_target.mem_nhds hx] with w hw
    exact a.chart_symm_val e hw
  · rw [radialFlow_self,hL]
    have h := a.hasDerivAt_orbit_of_le e le_rfl (z := p) (t := 0)
      (by rw [Flow.map_zero_apply]; exact ha)
    rw [Flow.map_zero_apply] at h
    exact h

end GrassmannianEquidistribution.SmoothMetric
