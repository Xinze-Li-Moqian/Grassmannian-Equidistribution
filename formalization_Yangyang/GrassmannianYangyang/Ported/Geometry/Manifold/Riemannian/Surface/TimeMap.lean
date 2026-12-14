-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/TimeMap.lean (last changed 7f9e95840, sha256 13ed0a1f259812e5187aa41aede2998eacf67cf568b05cbf0a5e74df93c46eb5).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.JointAction

/-!
# Time maps between two angular charts
-/

@[expose] public noncomputable section

open Bundle Real Set Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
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

variable (d : AngularFrame o)

/-- The genuine time-s map from the initial frame to the receiving frame. -/
def timeMap (s : ℝ) : OpenPartialHomeomorph E E :=
  (c.chart e).symm.trans (((Φ).toHomeomorph s).transOpenPartialHomeomorph (d.chart e))

theorem timeMap_source {s : ℝ} {x : E} :
    x ∈ (c.timeMap e d s).source ↔
      x ∈ c.target e ∧ Φ s ((c.chart e).symm x) ∈ d.source := Iff.rfl

theorem timeMap_target {s : ℝ} {y : E} :
    y ∈ (c.timeMap e d s).target ↔ y ∈ (d.timeMap e c (-s)).source := Iff.rfl

theorem timeMap_apply (s : ℝ) (x : E) :
    c.timeMap e d s x = d.chart e (Φ s ((c.chart e).symm x)) := rfl

theorem timeMap_symm_apply (s : ℝ) (y : E) :
    (c.timeMap e d s).symm y = d.timeMap e c (-s) y := rfl

/-- Both the time and the initial state may vary. -/
theorem open_timeDomain :
    IsOpen {p : ℝ × E | p.2 ∈ (c.timeMap e d p.1).source} := by
  refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
  obtain ⟨hx, hy⟩ := (c.timeMap_source e d).mp hp
  have hc := ((c.chart e).symm.continuousAt hx).comp (x := p) continuousAt_snd
  have h := (Φ).cont'.continuousAt.comp (x := p) (continuousAt_fst.prodMk_nhds hc)
  exact inter_mem (continuousAt_snd.preimage_mem_nhds ((c.open_target e).mem_nhds hx))
    (h.preimage_mem_nhds (d.open_source.mem_nhds hy))

theorem joint_timeMap {p : ℝ × E} (hp : p.2 ∈ (c.timeMap e d p.1).source) :
    ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ c.timeMap e d q.1 q.2) p := by
  obtain ⟨hx, hy⟩ := (c.timeMap_source e d).mp hp
  exact c.joint_flow e d le_top hx hy

theorem joint_inverse {p : ℝ × E} (hp : p.2 ∈ (c.timeMap e d p.1).target) :
    ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ (c.timeMap e d q.1).symm q.2) p := by
  have h := d.joint_timeMap e c (p := (-p.1, p.2)) ((c.timeMap_target e d).mp hp)
  have hneg : ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ (-q.1, q.2)) p :=
    contDiffAt_fst.neg.prodMk contDiffAt_snd
  have hi := h.comp p hneg
  exact hi

theorem smooth_timeMap (s : ℝ) :
    ContDiffOn ℝ ∞ (c.timeMap e d s) (c.timeMap e d s).source :=
  fun x hx ↦ ((c.joint_timeMap e d (p := (s, x)) hx).comp x
    (contDiffAt_const.prodMk contDiffAt_id)).contDiffWithinAt

theorem smooth_inverse (s : ℝ) :
    ContDiffOn ℝ ∞ (c.timeMap e d s).symm (c.timeMap e d s).target :=
  fun y hy ↦ ((c.joint_inverse e d (p := (s, y)) hy).comp y
    (contDiffAt_const.prodMk contDiffAt_id)).contDiffWithinAt

theorem ode_timeMap {s : ℝ} {x : E} (hx : x ∈ (c.timeMap e d s).source) :
    HasDerivAt (fun r ↦ c.timeMap e d r x) (d.X e (c.timeMap e d s x)) s :=
  d.hasDerivAt_orbit e ((c.timeMap_source e d).mp hx).2

variable (o) in
/-- Smooth dependence jointly in time and the initial unit vector for
the analytic manifold structure defined by the positive frame atlas. -/
theorem smooth_flow :
    letI := chartedSpace o e
    ContMDiff (𝓘(ℝ).prod IE) IE ∞ (fun p : ℝ × SM ↦ Φ p.1 p.2) := by
  let := chartedSpace o e
  have := isManifold o e
  intro p
  let a := atPoint o p.2
  let b := atPoint o (Φ p.1 p.2)
  have ha : p.2 ∈ a.source := mem_atPoint o _
  have hb : Φ p.1 p.2 ∈ b.source := mem_atPoint o _
  have hca : a.chart e ∈ atlas E SM := ⟨a, rfl⟩
  have hcb : b.chart e ∈ atlas E SM := ⟨b, rfl⟩
  have hd : ContMDiffAt IE IE ∞ (a.chart e) p.2 :=
    contMDiffAt_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hca) ha
  let F := fun q : ℝ × SM ↦ (q.1, a.chart e q.2)
  have hF : ContMDiffAt (𝓘(ℝ).prod IE) 𝓘(ℝ, ℝ × E) ∞ F p :=
    contMDiffAt_fst.prodMk_space (hd.comp p contMDiffAt_snd)
  have hx : (F p).2 ∈ (a.timeMap e b (F p).1).source := by
    change a.chart e p.2 ∈ (a.timeMap e b p.1).source
    rw [timeMap_source, (a.chart e).left_inv ha]
    exact ⟨a.read_mem e ha, hb⟩
  have hG := (a.joint_timeMap e b (p := F p) hx).contMDiffAt.comp p hF
  have hi : ContMDiffAt IE IE ∞ (b.chart e).symm (a.timeMap e b (F p).1 (F p).2) :=
    contMDiffAt_symm_of_mem_maximalAtlas (IsManifold.subset_maximalAtlas hcb)
      ((a.timeMap e b _).map_source hx).1
  refine (hi.comp p hG).congr_of_eventuallyEq ?_
  filter_upwards [continuousAt_snd.preimage_mem_nhds (a.open_source.mem_nhds ha),
    ((Φ).cont'.continuousAt (x := p)).preimage_mem_nhds (b.open_source.mem_nhds hb)] with q hq hq'
  change Φ q.1 q.2 = (b.chart e).symm (a.timeMap e b q.1 (a.chart e q.2))
  rw [timeMap_apply, (a.chart e).left_inv hq]
  exact ((b.chart e).left_inv hq').symm

end GrassmannianEquidistribution.Surface.AngularFrame
