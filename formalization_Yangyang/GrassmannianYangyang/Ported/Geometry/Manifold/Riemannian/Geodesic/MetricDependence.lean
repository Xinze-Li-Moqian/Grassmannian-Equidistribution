-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean (last changed 7f9e95840, sha256 440c0393b22cf7cf96ddb81086d9af70e652fe4ce9aa150285ce5452fa5f90d6).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Nondegenerate.Christoffel
import GrassmannianYangyang.Ported.Geometry.Manifold.VectorField.Parameters
import TauCeti.Topology.Algebra.Module.BilinearForm

/-!
# Dependence of geodesics on the Riemannian metric

The spray in the tangent bundle chart uses the value and first derivative
of the metric in one fixed base chart. Parameter continuity is sufficient
since the trajectories of each individual spray form a smooth flow.
-/

@[expose] public noncomputable section

open Bundle Set Filter TauCeti TauCeti.Manifold Module ContMDiffRiemannianMetric
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]

local notation "IE" => 𝓘(ℝ, E)
local notation "G" => ContMDiffRiemannianMetric IE ∞ E (fun x : M ↦ TangentSpace IE x)

set_option maxHeartbeats 900000 in
theorem continuousAt_christoffel_chartMetric (k : ℕ∞) (hk : 1 ≤ k) (x : M) (g : G)
    {y : E} (hy : y ∈ (extChartAt IE x).target) :
    letI := chartCkTopology (I := IE) (M := M) k
    ContinuousAt (fun p : G × E ↦
      christoffelSecondKind (p.1.toNondegenerateMetric.chartMetric x) p.2) (g, y) := by
  let _ := chartCkTopology (I := IE) (M := M) k
  let _ : NormedAddCommGroup (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let f := fun p : G × E ↦ p.1.toNondegenerateMetric.chartMetric x
  have h₀ : ContinuousAt (fun p : G × E ↦ f p p.2) (g,y) := by
    have h := (continuous_eval_const (0 : Fin 0 → E)).continuousAt.comp
      (continuousAt_iteratedFDeriv_chartMetric k x (m := 0) bot_le g hy)
    simpa only [f, Function.comp_def, iteratedFDeriv_zero_apply] using h
  have h₁ : ContinuousAt (fun p : G × E ↦ fderiv ℝ (f p) p.2) (g,y) := by
    refine continuousAt_clm_apply.mpr fun u ↦ ?_
    have h := (continuous_eval_const ![u]).continuousAt.comp
      (continuousAt_iteratedFDeriv_chartMetric k x (m := 1) (by simpa using hk) g hy)
    simpa only [f, Function.comp_def, iteratedFDeriv_one_apply, Matrix.cons_val_zero] using h
  have hi := ContinuousLinearMap.isInvertible_of_separatingLeft
    (g.toNondegenerateMetric.nondegenerate_chartMetric hy).1
  simp_rw [christoffelSecondKind_def]
  exact (hi.contDiffAt_christoffelSecondKindOfJet
    (j := (f (g,y) y, fderiv ℝ (f (g,y)) y)) (n := ∞)).continuousAt.comp
      (f := fun p : G × E ↦ (f p p.2, fderiv ℝ (f p) p.2))
      (x := (g,y)) (h₀.prodMk_nhds h₁)

/-- The geodesic vector field on the full tangent bundle with explicit metric. -/
def metricSpray (g : G) (z : TangentBundle IE M) : TangentSpace (IE).tangent z :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨g.toRiemannianMetric⟩
  geodesicSpray IE M z

theorem metricSpray_coordinates (g : G) (a z : TangentBundle IE M)
    (hz : z.proj ∈ (chartAt E a.proj).source) :
    let e := trivializationAt E (TangentSpace IE) a.proj
    let eT := trivializationAt (E × E) (TangentSpace (IE).tangent) a
    (eT (TotalSpace.mk' (E × E) z (metricSpray g z))).2 =
      ((e z).2, -christoffelSecondKind (g.toNondegenerateMetric.chartMetric a.proj)
        (extChartAt IE a.proj z.proj) (e z).2 (e z).2) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨g.toRiemannianMetric⟩
  have hbase : z.proj ∈ (extChartAt IE a.proj).source := by simpa using hz
  have hze : z.proj ∈ (trivializationAt E (TangentSpace IE) a.proj).baseSet := by
    simpa only [TangentBundle.trivializationAt_baseSet] using hz
  have hzT : z ∈ (trivializationAt (E × E) (TangentSpace (IE).tangent) a).baseSet := by
    rw [TangentBundle.trivializationAt_baseSet]
    exact (TangentBundle.mem_chart_source_iff z a).2 hz
  have hc : g.toNondegenerateMetric.IsLeviCivitaConnection
      (CovariantDerivative.leviCivitaConnection IE M) :=
    (g.toNondegenerateMetric.isLeviCivitaConnection_iff_of_apply_eq_inner
      (fun x u v ↦ g.toNondegenerateMetric_apply x u v)).mpr
        (CovariantDerivative.isLeviCivitaConnection_leviCivitaConnection IE)
  dsimp only
  rw [← Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ hzT,
    ← Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ hze,
    TangentBundle.continuousLinearMapAt_trivializationAt_eq_core hz,
    TangentBundle.continuousLinearMapAt_trivializationAt_eq_core hzT,
    ← hc.christoffelMap_apply_eq_christoffelSecondKind (finBasis ℝ E) hbase (by simp)]
  exact tangentCoordChange_geodesicSpray (I := IE) (M := M) hbase z.snd

theorem continuous_metricSpray (k : ℕ∞) (hk : 1 ≤ k) :
    letI := chartCkTopology (I := IE) (M := M) k
    Continuous (fun p : G × TangentBundle IE M ↦
      (⟨p.2, metricSpray p.1 p.2⟩ : TangentBundle (IE).tangent (TangentBundle IE M))) := by
  let _ := chartCkTopology (I := IE) (M := M) k
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨g, a⟩
  rw [FiberBundle.continuousAt_totalSpace]
  refine ⟨continuousAt_snd, ?_⟩
  let e := trivializationAt E (TangentSpace IE) a.proj
  have hp : Continuous (fun p : G × TangentBundle IE M ↦ p.2.proj) :=
    (FiberBundle.continuous_proj E (TangentSpace IE)).comp continuous_snd
  have he : ContinuousAt (fun p : G × TangentBundle IE M ↦ (e p.2).2) (g,a) :=
    ((e.continuousAt FiberBundle.mem_trivializationAt_proj_source).comp continuousAt_snd).snd
  have hz : ContinuousAt (fun p : G × TangentBundle IE M ↦
        (p.1, extChartAt IE a.proj p.2.proj)) (g,a) :=
    continuousAt_fst.prodMk ((continuousAt_extChartAt (I := IE) a.proj).comp'
      (x := (g,a)) (f := fun p : G × TangentBundle IE M ↦ p.2.proj)
      hp.continuousAt)
  have hc := (continuousAt_christoffel_chartMetric k hk a.proj g
    (mem_extChartAt_target a.proj)).comp' (x := (g,a))
      (f := fun p : G × TangentBundle IE M ↦ (p.1, extChartAt IE a.proj p.2.proj)) hz
  apply (he.prodMk ((hc.clm_apply he).clm_apply he).neg).congr
  filter_upwards [hp.continuousAt.preimage_mem_nhds (extChartAt_source_mem_nhds (I := IE)
    a.proj)] with p h
  exact (metricSpray_coordinates p.1 a p.2 (by simpa using h)).symm

variable [CompactSpace M] [T2Space M]

/-- Unrestricted initial velocity. The domain does not depend on the metric. -/
def metricSprayFlow (g : G) : Flow ℝ (TangentBundle IE M) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.sprayFlow IE M

theorem continuous_metricSprayFlow (k : ℕ∞) (hk : 1 ≤ k) :
    letI := chartCkTopology (I := IE) (M := M) k
    Continuous (fun p : G × ℝ × TangentBundle IE M ↦ metricSprayFlow p.1 p.2.1 p.2.2) := by
  let _ := chartCkTopology (I := IE) (M := M) k
  refine continuous_flow_parameters (I := (IE).tangent) (v := metricSpray)
    (φ := metricSprayFlow) (continuous_metricSpray k hk) ?_ ?_
  · intro g z
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨g.toRiemannianMetric⟩
    rw [metricSprayFlow, UnitTangent.sprayFlow]
    exact isMIntegralCurve_globalFlow contMDiff_one_geodesicSpray UnitTangent.complete_spray z
  · intro g
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨g.toRiemannianMetric⟩
    exact UnitTangent.smooth_sprayFlow

theorem continuous_maximalGeodesic (k : ℕ∞) (hk : 1 ≤ k) :
    letI := chartCkTopology (I := IE) (M := M) k
    Continuous (fun p : G × ℝ × TangentBundle IE M ↦
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨p.1.toRiemannianMetric⟩
      maximalGeodesic IE M p.2.2.proj p.2.2.snd p.2.1) := by
  let _ := chartCkTopology (I := IE) (M := M) k
  apply ((FiberBundle.continuous_proj E (TangentSpace IE)).comp
    (continuous_metricSprayFlow k hk)).congr
  rintro ⟨g,t,z⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IE x) := ⟨g.toRiemannianMetric⟩
  exact congrArg TotalSpace.proj (UnitTangent.sprayFlow_eq t z)

end GrassmannianEquidistribution

