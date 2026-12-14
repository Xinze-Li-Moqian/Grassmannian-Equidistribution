-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AnalyticAction.lean (last changed 7f9e95840, sha256 d2747e9ee245b7920ed273a5e6659c90c946411dbd605ae32b31dfa79d5c7f9b).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.TimeMap
public import GrassmannianYangyang.Ported.Analysis.ODE.PicardPath

/-! # Joint analyticity of short geodesic trajectories -/

@[expose] public noncomputable section

open Bundle Real Set Filter Metric
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable [T2Space M] [CompactSpace M]

local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

theorem analytic_timeMap_zero {x : E} (hx : x ∈ c.target e) :
    AnalyticAt ℝ (fun q : ℝ × E ↦ c.timeMap e c q.1 q.2) (0,x) := by
  have hm : (0,x) ∈ {p : ℝ × E | p.2 ∈ (c.timeMap e c p.1).source} := by
    change x ∈ (c.timeMap e c 0).source
    rw [timeMap_source,Flow.map_zero_apply]
    exact ⟨hx,(c.chart e).map_target hx⟩
  have hc := (c.joint_timeMap e c (p := (0,x)) hm).continuousAt
  have hid (y : E) (hy : y ∈ c.target e) : c.timeMap e c 0 y = y := by
    rw [timeMap_apply,Flow.map_zero_apply,(c.chart e).right_inv hy]
  obtain ⟨F,d,hF,hd,he⟩ := analytic_endpoint_of_trajectory (c.analytic_XH e hx).1
  have hb : ∀ᶠ u in 𝓝 ((0 : ℝ),x), dist (c.timeMap e c u.1 u.2) x < d :=
    hc.preimage_mem_nhds ((Metric.isOpen_ball (x := x) (ε := d)).mem_nhds (by
      change dist (c.timeMap e c 0 x) x < d
      simpa only [hid _ hx,dist_self] using hd))
  obtain ⟨r,hr,hR⟩ := Metric.mem_nhds_iff.mp
    (inter_mem ((c.open_timeDomain e c).mem_nhds hm) hb)
  apply hF.congr
  filter_upwards [ball_mem_nhds ((0 : ℝ),x) hr,continuousAt_fst.preimage_mem_nhds
    (ball_mem_nhds (0 : ℝ) hd)] with u hu hd'
  have hstep (s : ℝ) (hs : s ∈ Icc (0 : ℝ) 1) :
      u.2 ∈ (c.timeMap e c (s*u.1)).source ∧ dist (c.timeMap e c (s*u.1) u.2) x < d := by
    apply hR (a := (s*u.1,u.2))
    rw [mem_ball,Prod.dist_eq,max_lt_iff] at hu ⊢
    refine ⟨?_,hu.2⟩
    rw [dist_zero_right,norm_mul,Real.norm_eq_abs,abs_of_nonneg hs.1]
    exact (mul_le_of_le_one_left (norm_nonneg u.1) hs.2).trans_lt
      (by simpa only [dist_zero_right] using hu.1)
  have heq := he u.1 (fun s ↦ c.timeMap e c (s*u.1) u.2) hd'
    (fun s hs ↦ (hstep s hs).2) (fun s hs ↦ by
      have hder : HasDerivAt (fun t : ℝ ↦ t * u.1) u.1 s := by
        simpa using (hasDerivAt_id' s).mul_const u.1
      exact (c.ode_timeMap e c (hstep s hs).1).scomp s hder)
  have hu' : u.2 ∈ c.target e :=
    ((c.timeMap_source e c).mp (hstep 0 (by simp)).1).1
  simpa only [zero_mul,one_mul,hid _ hu'] using heq

variable (o) in
theorem analytic_action_zero :
    letI := chartedSpace o e
    ∀ z, ContMDiffAt (𝓘(ℝ).prod IE) IE ω (fun p : ℝ × SM ↦ Φ p.1 p.2) (0,z) := by
  let := chartedSpace o e
  have := isManifold o e
  intro z
  let a := atPoint o z
  have ha : z ∈ a.source := mem_atPoint o z
  have hx : a.chart e z ∈ a.target e := a.read_mem e ha
  have hca : a.chart e ∈ atlas E SM := ⟨a,rfl⟩
  have hd : ContMDiffAt IE IE ω (a.chart e) z :=
    contMDiffAt_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hca) ha
  let F := fun q : ℝ × SM ↦ (q.1,a.chart e q.2)
  have hF : ContMDiffAt (𝓘(ℝ).prod IE) 𝓘(ℝ, ℝ × E) ω F (0,z) :=
    contMDiffAt_fst.prodMk_space (hd.comp _ contMDiffAt_snd)
  have hG := (a.analytic_timeMap_zero e hx).contDiffAt.contMDiffAt.comp (0,z) hF
  have hi : ContMDiffAt IE IE ω (a.chart e).symm (a.chart e z) :=
    contMDiffAt_symm_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hca) hx
  have hz : Φ 0 z ∈ a.source := by simpa using ha
  refine (hi.comp_of_eq hG ?_).congr_of_eventuallyEq ?_
  · change a.timeMap e a 0 (a.chart e z) = _
    rw [timeMap_apply, (a.chart e).left_inv ha,Flow.map_zero_apply]
  · filter_upwards [continuousAt_snd.preimage_mem_nhds (a.open_source.mem_nhds ha),
      ((Φ).cont'.continuousAt (x := (0,z))).preimage_mem_nhds
        (a.open_source.mem_nhds hz)] with q hq hq'
    change Φ q.1 q.2 = (a.chart e).symm (a.timeMap e a q.1 (a.chart e q.2))
    rw [timeMap_apply,(a.chart e).left_inv hq]
    exact ((a.chart e).left_inv hq').symm

end GrassmannianEquidistribution.Surface.AngularFrame
