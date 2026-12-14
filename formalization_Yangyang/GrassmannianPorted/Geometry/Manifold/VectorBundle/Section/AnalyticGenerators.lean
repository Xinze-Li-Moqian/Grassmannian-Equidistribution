-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/AnalyticGenerators.lean (last changed 7f9e95840, sha256 7596ec2cb766299b364e80014682934357636191dae601b1d2c7265ea150a66b).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Geometry.Manifold.PartitionOfUnity
public import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import TauCeti.Geometry.Manifold.ContMDiff.LeftInverse
import TauCeti.Geometry.Manifold.ContMDiff.FiniteDimension
import TauCeti.Geometry.Manifold.VectorBundle.Section.Coordinates

/-! # Smooth coefficients in a finite analytic family spanning every fiber

A pointwise continuous linear right inverse in section coordinates can
be chosen analytically on a neighborhood. Only the smooth coefficients
are glued. No analytic partition of unity is used.
-/

@[expose] public noncomputable section

open Bundle Set Filter Function TauCeti
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

local notation "IB" => 𝓘(ℝ,B)

variable {V : M → Type*} [∀ x, AddCommGroup (V x)] [∀ x, Module ℝ (V x)]
  [∀ x, TopologicalSpace (V x)] [TopologicalSpace (TotalSpace F V)]
  [FiberBundle F V] [VectorBundle ℝ F V]

theorem eventually_contMDiffAt_of_analytic {x : M} {f : M → E}
    (h : ContMDiffAt IB 𝓘(ℝ,E) ω f x) :
    ∀ᶠ y in 𝓝 x, ContMDiffAt IB 𝓘(ℝ,E) ω f y := by
  have h₀ : ContDiffAt ℝ ω (f ∘ (extChartAt IB x).symm) (extChartAt IB x x) := by
    rw [contMDiffAt_iff_source,show range (𝓘(ℝ,B)) = univ from range_id,
      contMDiffWithinAt_univ,contMDiffAt_iff_contDiffAt] at h
    exact h
  filter_upwards [(continuousAt_extChartAt x).eventually (h₀.eventually (by simp)),
    (chartAt B x).open_source.mem_nhds (mem_chart_source _ _)] with y hy hz
  rw [contMDiffAt_iff_source_of_mem_source hz]
  exact hy.contMDiffAt.contMDiffWithinAt

variable [FiniteDimensional ℝ B] [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    [T2Space M] [SigmaCompactSpace M] [ContMDiffVectorBundle ∞ F V 𝓘(ℝ,B)]

/-- A smooth section can be written in any analytic generating family
with smooth globally defined coefficients. -/
theorem smooth_coefficients (T : ∀ x, E →L[ℝ] V x)
    (ha : ∀ v, ContMDiff IB ((IB).prod 𝓘(ℝ,F)) ω (fun x ↦ TotalSpace.mk' F x (T x v)))
    (hs : ∀ x, Surjective (T x)) (s : Cₛ^∞⟮IB; F,V⟯) :
    ∃ f : C^∞⟮IB,M; 𝓘(ℝ,E),E⟯, ∀ x, T x (f x) = s x := by
  let t := fun x ↦ (T x) ⁻¹' {s x}
  have hc (x : M) : Convex ℝ (t x) :=
    (convex_singleton (s x)).linear_preimage (T x).toLinearMap
  refine exists_contMDiffMap_forall_mem_convex_of_local IB hc ?_
  intro x
  let e := trivializationAt F V x
  have hx : x ∈ e.baseSet := FiberBundle.mem_baseSet_trivializationAt _ _ _
  let A := fun y ↦ (e.continuousLinearMapAt ℝ y).comp (T y)
  have hA : ContMDiffAt IB 𝓘(ℝ,E →L[ℝ] F) ω A x :=
    contMDiffAt_clm_apply.mpr fun v ↦
      (ha v x).contMDiffAt_continuousLinearMapAt_trivializationAt
  have hu : Surjective (A x) := by
    intro a
    obtain ⟨v,hv⟩ := (e.continuousLinearEquivAt ℝ x hx).surjective a
    obtain ⟨u,hu⟩ := hs x v
    exact ⟨u,by rw [show A x u = e.continuousLinearEquivAt ℝ x hx (T x u) from
      e.continuousLinearMapAt_apply_of_mem ℝ hx _,hu,hv]⟩
  have hr : (A x).HasRightInverse := by
    obtain ⟨R,hR⟩ := (A x).toLinearMap.exists_rightInverse_of_surjective
      (LinearMap.range_eq_top.mpr hu)
    exact ⟨R.toContinuousLinearMap, fun y ↦ DFunLike.congr_fun hR y⟩
  obtain ⟨R,hR,he⟩ := hA.exists_contMDiffAt_rightInverse hr
  let W := {y | ContMDiffAt IB 𝓘(ℝ,F →L[ℝ] E) ω R y ∧
    RightInverse (R y) (A y) ∧ y ∈ e.baseSet}
  have hW : W ∈ 𝓝 x := (eventually_contMDiffAt_of_analytic hR).and
    (he.and (e.open_baseSet.mem_nhds hx))
  let u := fun y ↦ (e ⟨y,s y⟩).2
  refine ⟨W,hW,fun y ↦ R y (u y),?_,?_⟩
  · intro y hy
    exact ((hy.1.of_le (by simp : (∞ : ℕ∞ω) ≤ ω)).clm_apply
      ((e.contMDiffAt_section_iff hy.2.2).mp (s.contMDiff y))).contMDiffWithinAt
  · intro y hy
    apply (e.continuousLinearEquivAt ℝ y hy.2.2).injective
    exact (e.continuousLinearMapAt_apply_of_mem ℝ hy.2.2 (T y (R y (u y)))).symm.trans
      (hy.2.1 (u y))

end GrassmannianEquidistribution
