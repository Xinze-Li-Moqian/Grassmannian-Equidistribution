-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Bump.lean (last changed 7f9e95840, sha256 968ec117538a9e87f65c3424ac0ccc1b8907607e37f12122debf07be09a3e173).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Fourier.Tests
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-!
# Local tests on the sphere bundle

A compact chart ball suffices for both separation of smooth germs and
the one-sided inequality used in `lem:support`.
-/

@[expose] public noncomputable section

open Metric

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable [T2Space M]

theorem exists_direction_bump (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    {U : Set SM} (hU : U ∈ 𝓝 z) :
    ∃ ψ : SM → ℝ, SmoothTest o (fun y ↦ (ψ y : ℂ)) ∧ tsupport ψ ⊆ U ∧
      (∀ y, 0 ≤ ψ y) ∧ ψ z = 1 := by
  obtain ⟨c,hz,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  let p := c.chart ι
  have ht := p.map_source hz
  have hU' := p.symm.continuousAt ht
  obtain ⟨r,hr,hK⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (inter_mem (p.open_target.mem_nhds ht)
      (hU'.preimage_mem_nhds (show U ∈ 𝓝 (p.symm (p z)) by rwa [p.left_inv hz])))
  let K := closedBall (p z) r
  let ρ : ContDiffBump (p z) := ⟨r / 2, r, by positivity, by linarith⟩
  let ψ := p.source.indicator (ρ ∘ p)
  have hKt : K ⊆ p.target := fun _ hx ↦ (hK hx).1
  have hk : IsCompact (p.symm '' K) :=
    (isCompact_closedBall _ _).image_of_continuousOn (p.symm.continuousOn.mono hKt)
  have hs : tsupport ψ ⊆ p.symm '' K := by
    apply closure_minimal _ hk.isClosed
    intro x hx
    have hxp : x ∈ p.source := by
      by_contra hn
      exact hx (indicator_of_notMem hn _)
    refine ⟨p x, ?_, p.left_inv hxp⟩
    have hrx : p x ∈ Function.support ρ := by
      change ρ (p x) ≠ 0
      simpa only [Function.mem_support, ψ, indicator_of_mem hxp, Function.comp_apply] using hx
    rw [ρ.support_eq] at hrx
    exact ball_subset_closedBall hrx
  refine ⟨ψ, ?_, hs.trans (image_subset_iff.mpr fun _ h ↦ (hK h).2),
    fun y ↦ indicator_nonneg (fun x _ ↦ ρ.nonneg) y, ?_⟩
  · intro y
    by_cases hy : y ∈ p.source
    · apply SmoothAtDirection.of_chart (c := c) hy
      have hρ : ContDiffAt ℝ ∞ (fun w ↦ (ρ w : ℂ)) (p y) :=
        Complex.ofRealCLM.contDiff.contDiffAt.comp _ ρ.contDiffAt
      apply hρ.congr_of_eventuallyEq
      filter_upwards [p.open_target.eventually_mem (p.map_source hy)] with w hw
      change ((ψ (p.symm w) : ℝ) : ℂ) = _
      simp only [ψ, indicator_of_mem (p.map_target hw), Function.comp_apply, p.right_inv hw]
    · have hys : y ∉ tsupport ψ := by
        intro h
        obtain ⟨x,hx,rfl⟩ := hs h
        exact hy (p.map_target (hKt hx))
      apply (smoothTest_const (o := o) 0 y).congr
      filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hys] with x hx
      simp [hx]
  · simp only [ψ, indicator_of_mem (show z ∈ p.source from hz), Function.comp_apply]
    exact ρ.one_of_mem_closedBall (mem_closedBall_self ρ.rIn_pos.le)

end GrassmannianEquidistribution.Surface
