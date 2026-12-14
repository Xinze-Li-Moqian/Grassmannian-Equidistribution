-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Motion.lean (last changed 7f9e95840, sha256 3301a8367fb385513a64bf89a434ad2266bba2b2ab4345e200801f887b7d0ca4).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.TimeMap
public import GrassmannianYangyang.Ported.Dynamics.Flow.LocalFamily

/-!
# A common flow rectangle around any time of a complete orbit
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]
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

/-- The coordinate domain as an open set for testing distributions. -/
def domain : Opens E := ⟨c.target e, c.open_target e⟩

omit [T2Space M] [CompactSpace M] in
theorem mem_domain {z : SM} (hz : z ∈ c.source) : c.chart e z ∈ c.domain e :=
  c.read_mem e hz

theorem open_inverseDomain :
    IsOpen {p : ℝ × E | p.2 ∈ (c.timeMap e d p.1).target} := by
  have hn : Continuous (fun p : ℝ × E ↦ (-p.1, p.2)) := by fun_prop
  exact (d.open_timeDomain e c).preimage hn

/-- Each segment agrees on its whole rectangle with the actual geodesic
flow, also when its zero-time representative is extended by the identity. -/
theorem exists_motion {z : SM} {t : ℝ} (hz : z ∈ c.source) (ht : Φ t z ∈ d.source)
    (h₀ : t = 0 → d = c) :
    ∃ (I : Opens ℝ), t ∈ I ∧ IsPreconnected (I : Set ℝ) ∧
      ∃ (U : Opens E), c.chart e z ∈ U ∧ U ≤ c.domain e ∧
        ∃ m : SmoothMotion I U (d.domain e) (d.X e),
          (t = 0 → m.e 0 = OpenPartialHomeomorph.refl E) ∧
          ∀ s ∈ I, ∀ x ∈ U, Φ s ((c.chart e).symm x) ∈ d.source ∧
            m.e s x = d.chart e (Φ s ((c.chart e).symm x)) := by
  have hx : c.chart e z ∈ (c.timeMap e d t).source := by
    rw [timeMap_source, (c.chart e).left_inv hz]
    exact ⟨c.mem_domain e hz, ht⟩
  have hzero (h : t = 0) (y) (hy : y ∈ (c.timeMap e d 0).source) :
      c.timeMap e d 0 y = y := by
    rw [timeMap_apply, Flow.map_zero_apply, h₀ h]
    exact (c.chart e).right_inv ((c.timeMap_source e d).mp hy).1
  have hm (s : ℝ) : MapsTo (c.timeMap e d s) (c.timeMap e d s).source (d.domain e) :=
    fun _ hy ↦ d.mem_domain e ((c.timeMap_source e d).mp hy).2
  obtain ⟨I, hi, hc, U, hu, hs, m, h₁, he⟩ :=
    SmoothMotion.exists_localMotion (c.timeMap e d) (c.open_timeDomain e d)
      (c.open_inverseDomain e d) (fun _ hp ↦ c.joint_timeMap e d hp)
      (fun _ hp ↦ c.joint_inverse e d hp) hm (fun _ _ h ↦ c.ode_timeMap e d h) hx hzero
  refine ⟨I, hi, hc, U, hu, fun _ hy ↦ ((c.timeMap_source e d).mp (hs t hi hy)).1,
    m, h₁, fun s h y hy ↦ ?_⟩
  exact ⟨((c.timeMap_source e d).mp (hs s h hy)).2, he s h hy⟩

end GrassmannianEquidistribution.Surface.AngularFrame
