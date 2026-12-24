module

public import Grassmannian.Paper.Preliminaries.TransverseDisk
public import Grassmannian.Dynamics.PoincareMap.Homoclinic
public import Grassmannian.Dynamics.PoincareMap.Multipliers
import Grassmannian.Dynamics.Flow.LiftReturn
import Grassmannian.Dynamics.Flow.LiftTransversality

/-! # Transfer to the actual unit tangent bundles in `prop:density` -/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
variable (r h : SmoothMetric B M)

local notation "P" => ℝ × ℝ
local notation "inclR" => (fun z : r.Sphere ↦ (z.val : TM))

theorem radial_forward (t : ℝ) (x : r.Sphere) :
    r.radial h (r.radialFlow h t x) = h.flow t (r.radial h x) := by
  rw [radialFlow_apply]
  exact (h.radial r).symm_apply_apply _

theorem radial_backward (t : ℝ) (x : h.Sphere) :
    h.radial r (h.flow t x) = r.radialFlow h t (h.radial r x) := by
  rw [radialFlow_apply,show r.radial h (h.radial r x) = x from (h.radial r).symm_apply_apply _]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem differentiable_normalize (x : h.Sphere) :
    MDifferentiableAt (IB).tangent (IB).tangent r.normalizeVector x.val :=
  (normalizeVector_smooth (isSmoothMetricFamilyOn_const r univ)
    (contMDiffAt_const (c := (0 : ℝ))) contMDiffAt_id (h.unit_ne_zero x)).mdifferentiableAt
      (by simp)

end Grassmannian.SmoothMetric
