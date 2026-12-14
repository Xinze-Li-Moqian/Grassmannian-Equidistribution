-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Overlap.lean (last changed 7f9e95840, sha256 5620287a0e89c2fcee0fe861d9f68878853041fd6f3c18146878fb65c6001a66).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Motion
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Change
import GrassmannianYangyang.Ported.Dynamics.Flow.Overlap

/-!
# Analytic and tangent compatibility of same-time motions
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

variable (d : AngularFrame o) {I J : Opens ℝ} {U W : Opens E}
  {x : E} {s : ℝ} {P : E → UnitTangent 𝓘(ℝ, B) M}

local notation "τ" => OpenPartialHomeomorph.trans
  (OpenPartialHomeomorph.symm (chart c e)) (chart d e)

/-- Two readings of the same points differ by the frame change, including
on a neighbourhood of the marked initial vector. -/
theorem overlap (m : SmoothMotion I U (c.domain e) (c.X e))
    (n : SmoothMotion J W (d.domain e) (d.X e))
    (hx : x ∈ U) (hx' : x ∈ W)
    (hc : ∀ y ∈ U, P y ∈ c.source ∧ m.e s y = c.chart e (P y))
    (hd : ∀ y ∈ W, P y ∈ d.source ∧ n.e s y = d.chart e (P y)) :
    m.e s x ∈ (τ).source ∧ n.e s =ᶠ[𝓝 x] τ ∘ m.e s ∧
      AnalyticAt ℝ ((m.e s).symm.trans (n.e s)) (m.e s x) := by
  have hm : m.e s x ∈ (τ).source := by
    rw [(hc x hx).2]
    refine ⟨c.mem_domain e (hc x hx).1, ?_⟩
    change (c.chart e).symm (c.chart e (P x)) ∈ d.source
    rw [(c.chart e).left_inv (hc x hx).1]
    exact (hd x hx').1
  have he : n.e s =ᶠ[𝓝 x] τ ∘ m.e s := by
    filter_upwards [U.isOpen.mem_nhds hx, W.isOpen.mem_nhds hx'] with y hy hy'
    rw [Function.comp_apply, OpenPartialHomeomorph.trans_apply, (hc y hy).2, (hd y hy').2,
      (c.chart e).left_inv (hc y hy).1]
  exact ⟨hm, he, (c.analytic_change e d hm).congr (m.transition_eq n hx he).symm⟩

variable [T2Space M] [CompactSpace M]

/-- Pulling V and H back to the initial tangent space gives exactly the
same vectors in the two descriptions. -/
theorem frame_overlap (m : SmoothMotion I U (c.domain e) (c.X e))
    (n : SmoothMotion J W (d.domain e) (d.X e))
    (hx : x ∈ U) (hx' : x ∈ W)
    (hc : ∀ y ∈ U, P y ∈ c.source ∧ m.e s y = c.chart e (P y))
    (hd : ∀ y ∈ W, P y ∈ d.source ∧ n.e s y = d.chart e (P y)) :
    m.back s x (e (0, 1)) = n.back s x (e (0, 1)) ∧
      m.back s x (c.H e (m.e s x)) = n.back s x (d.H e (n.e s x)) := by
  obtain ⟨hm, he, _⟩ := c.overlap e d m n hx hx' hc hd
  have hf := (c.analytic_change e d hm).differentiableAt
  refine ⟨m.back_eq n hx hx' he hf (c.change_V e d hm), m.back_eq n hx hx' he hf ?_⟩
  exact (c.change_H e d hm).trans (congrArg (d.H e) he.eq_of_nhds.symm)

end GrassmannianEquidistribution.Surface.AngularFrame
