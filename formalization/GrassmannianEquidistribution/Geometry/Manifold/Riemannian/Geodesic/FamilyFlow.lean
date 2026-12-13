module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.FamilySpray
import TauCeti.Geometry.Manifold.Flow.Parametric

/-! # Smoothness in the metric parameter, flow time and initial vector -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter TopologicalSpace
open ContMDiffRiemannianMetric
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]

local notation "IE" => 𝓘(ℝ,E)
local notation "GM" => ContMDiffRiemannianMetric IE ∞ E (fun x : M ↦ TangentSpace IE x)

local notation "TM" => TangentBundle IE M

variable [CompactSpace M] [T2Space M]

theorem smooth_metricSprayFlow {g : ℝ → GM} (hg : IsSmoothMetricFamilyOn g univ) :
    ContMDiff (𝓘(ℝ).prod (𝓘(ℝ).prod (IE).tangent)) (IE).tangent ∞
      (fun p : ℝ × ℝ × TM ↦ metricSprayFlow (g p.1) p.2.1 p.2.2) := by
  let V := fun t ↦ metricSpray (g t)
  have h (t) : IsCompleteVectorField (V t) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨(g t).toRiemannianMetric⟩
    exact UnitTangent.complete_spray
  have he (t) : flowOf (V t) = metricSprayFlow (g t) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨(g t).toRiemannianMetric⟩
    exact flowOf_eq_globalFlow contMDiff_one_geodesicSpray UnitTangent.complete_spray
  simp_rw [← he]
  rintro ⟨s,t,z⟩
  exact contMDiffAt_flowOf_param (v := V) (n := ⊤) (by simp) (smooth_metricSpray hg)
    ((h s).mem_flowDomain t z)

end GrassmannianEquidistribution
