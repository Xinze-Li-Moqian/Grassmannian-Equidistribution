-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/FamilySpray.lean (last changed 7f9e95840, sha256 4661dbde8daf2682cd318cbef0d49b0c3ae9fc1bc38d6060dd379f95192278af).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Family
import TauCeti.Geometry.Manifold.VectorBundle.NondegenerateMetric.Family
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Christoffel.Family

/-! # Joint regularity of the geodesic spray in a smooth family -/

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
local notation "JT" => ModelWithCorners.prod 𝓘(ℝ) (ModelWithCorners.tangent IE)

variable {g : ℝ → ContMDiffRiemannianMetric 𝓘(ℝ,E) ∞ E (fun x : M ↦ TangentSpace 𝓘(ℝ,E) x)}

omit [FiniteDimensional ℝ E] in
theorem chartMetric_smooth_family (hg : IsSmoothMetricFamilyOn g univ)
    (x : M) {q : ℝ × E} (hq : q.2 ∈ (extChartAt IE x).target) :
    ContMDiffAt (𝓘(ℝ).prod IE) 𝓘(ℝ,E →L[ℝ] E →L[ℝ] ℝ) ∞
      (fun p : ℝ × E ↦ (g p.1).toNondegenerateMetric.chartMetric x p.2) q := by
  let m : ContMDiffNondegenerateMetricFamily IE M 𝓘(ℝ) ℝ :=
    ContMDiffNondegenerateMetricFamily.ofContMDiff (fun p ↦ (g p.1).inner p.2)
      (isSmoothMetricFamilyOn_univ.mp hg) (fun p ↦ ⟨(g p.1).symm p.2⟩) (fun p ↦ by
        constructor <;> intro v hv <;> by_contra he <;> exact ((g p.1).pos p.2 v he).ne' (hv v))
  have he (t : ℝ) : m.metric t = (g t).toNondegenerateMetric := by
    apply ContMDiffNondegenerateMetric.ext
    intro y v w
    rw [ContMDiffNondegenerateMetricFamily.metric_apply]
    unfold m
    erw [ContMDiffNondegenerateMetricFamily.ofContMDiff_apply]
    exact ((g t).toNondegenerateMetric_apply y v w).symm
  have hm := m.contMDiffAt_chartMetric x hq (by simp)
  simp_rw [he] at hm
  exact hm

set_option maxHeartbeats 1000000 in
theorem smooth_metricSpray (hg : IsSmoothMetricFamilyOn g univ) :
    ContMDiff JT (IE).tangent.tangent ∞
      (fun p : ℝ × TM ↦ (⟨p.2,metricSpray (g p.1) p.2⟩ : TangentBundle (IE).tangent TM)) := by
  rintro ⟨r,a⟩
  rw [contMDiffAt_totalSpace_iff]
  refine ⟨contMDiffAt_snd,?_⟩
  let e := trivializationAt E (TangentSpace IE) a.proj
  have hz : ContMDiffAt JT (IE).tangent ∞ (fun p : ℝ × TM ↦ p.2) (r,a) := contMDiffAt_snd
  obtain ⟨hp,hv⟩ := contMDiffAt_totalSpace_iff.mp hz
  have hx : ContMDiffAt JT (𝓘(ℝ).prod IE) ∞
      (fun p : ℝ × TM ↦ (p.1,extChartAt IE a.proj p.2.proj)) (r,a) :=
    contMDiffAt_fst.prodMk ((contMDiffAt_extChartAt (x := a.proj)).comp_of_eq hp rfl)
  have hi : (extChartAt IE a.proj a.proj) ∈ (extChartAt IE a.proj).target :=
    mem_extChartAt_target a.proj
  let c := fun t ↦ (g t).toNondegenerateMetric.chartMetric a.proj
  have hc : ContMDiffAt (𝓘(ℝ).prod IE) 𝓘(ℝ,E →L[ℝ] E →L[ℝ] E) ∞
      (fun q : ℝ × E ↦ christoffelSecondKind (c q.1) q.2) (r,extChartAt IE a.proj a.proj) :=
    ContMDiffAt.christoffelSecondKind_family_of_nondegenerate (g := c)
      (chartMetric_smooth_family hg a.proj hi) (by simp)
      ((g r).toNondegenerateMetric.nondegenerate_chartMetric hi)
  apply (hv.prodMk_space (((hc.comp_of_eq hx rfl).clm_apply hv).clm_apply hv).neg).congr_of_eventuallyEq
  filter_upwards [hp.continuousAt.preimage_mem_nhds
    (chart_source_mem_nhds E a.proj)] with p h
  exact metricSpray_coordinates (g p.1) a p.2 h

end GrassmannianEquidistribution
