module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Overlap

/-!
# Angular descriptions along the entire geodesic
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

variable (o) in
/-- The geometric part of a motion atlas. For each target time choose
one receiving chart and one common rectangle. Their overlaps are
controlled at the time of comparison, not only at the centre. -/
theorem orbit_motions (z : SM) :
    let C := fun t ↦ atPoint o (Φ t z)
    let w := fun t ↦ (C t).chart e (Φ t z)
    ∃ (I : ℝ → Opens ℝ) (U : ℝ → Opens E)
      (m : ∀ t, SmoothMotion (I t) (U t) ((C t).domain e) ((C t).X e)),
      (∀ t, t ∈ I t) ∧ (∀ t, IsPreconnected (I t : Set ℝ)) ∧
      (∀ t, w 0 ∈ U t) ∧ (∀ t, U t ≤ (C 0).domain e) ∧
      (∀ t, (m t).e t (w 0) = w t) ∧ (m 0).e 0 = OpenPartialHomeomorph.refl E ∧
      (∀ t, ∀ᶠ s in 𝓝 t,
        let k := ((C t).chart e).symm.trans ((C s).chart e)
        (m t).e s (w 0) ∈ k.source ∧ (m s).e s =ᶠ[𝓝 (w 0)] k ∘ (m t).e s) ∧
      (∀ t, ∀ᶠ s in 𝓝 t,
        (m s).back s (w 0) (e (0, 1)) = (m t).back s (w 0) (e (0, 1)) ∧
        (m s).back s (w 0) ((C s).H e (w s)) =
          (m t).back s (w 0) ((C t).H e ((m t).e s (w 0)))) ∧
      (∀ t, ∀ᶠ s in 𝓝 t,
        AnalyticAt ℝ (((m t).e s).symm.trans ((m s).e s)) ((m t).e s (w 0)) ∧
        AnalyticAt ℝ (((m s).e s).symm.trans ((m t).e s)) ((m s).e s (w 0))) := by
  intro C w
  have hm (t : ℝ) : Φ t z ∈ (C t).source := mem_atPoint o _
  have hf (t : ℝ) : Φ t (Φ 0 z) ∈ (C t).source := by rw [Flow.map_zero_apply]; exact hm t
  choose I hi hc h using fun t ↦ (C 0).exists_motion e (C t) (hm 0) (hf t)
    (fun ht ↦ congrArg C ht)
  choose U hu hs h' using h
  choose m h₀ he using h'
  have hw (t) : (m t).e t (w 0) = w t := by
    change (m t).e t ((C 0).chart e (Φ 0 z)) = _
    rw [(he t t (hi t) _ (hu t)).2, ((C 0).chart e).left_inv (hm 0), Flow.map_zero_apply]
  refine ⟨I, U, m, hi, hc, hu, hs, hw, h₀ 0 rfl, ?_, ?_, ?_⟩
  · intro t
    filter_upwards [(I t).isOpen.mem_nhds (hi t)] with s hst
    obtain ⟨hk, he', _⟩ := (C t).overlap e (C s) (m t) (m s) (hu t) (hu s)
      (he t s hst) (he s s (hi s))
    exact ⟨hk, he'⟩
  · intro t
    filter_upwards [(I t).isOpen.mem_nhds (hi t)] with s hst
    rw [← hw s]
    exact (C s).frame_overlap e (C t) (m s) (m t) (hu s) (hu t) (he s s (hi s)) (he t s hst)
  · intro t
    filter_upwards [(I t).isOpen.mem_nhds (hi t)] with s hst
    exact ⟨((C t).overlap e (C s) (m t) (m s) (hu t) (hu s) (he t s hst) (he s s (hi s))).2.2,
      ((C s).overlap e (C t) (m s) (m t) (hu s) (hu t) (he s s (hi s)) (he t s hst)).2.2⟩

end GrassmannianEquidistribution.Surface.AngularFrame
