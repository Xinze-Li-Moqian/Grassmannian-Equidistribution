-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/Recenter.lean (last changed 7f9e95840c, sha256 3735d8fab5f18b93fd61e66244bf0b6e57ea75d70943826c6467ca4e43d20b4a).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.DifferentiableSection
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Topology.Algebra.Group.Basic

/-! # Recentring a transverse section at nearby points -/

@[expose] public noncomputable section

open Set Filter Function
open scoped ContDiff Topology Manifold

namespace GrassmannianEquidistribution.FlowCoordinates

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z] {j : N → Z}
  (e : FlowCoordinates φ p B)

/-- A parametrized disk is regular nearby if both the inclusion and
projection along flow lines are differentiable at nearby section points. -/
def RegularDisk (I : ModelWithCorners ℝ E H) (j : N → Z) : Prop :=
  ∀ᶠ y in 𝓝 (0 : B),
    MDifferentiableAt 𝓘(ℝ,B) I (j ∘ e.slice) y ∧
      ∃ F : Z → B, MDifferentiableAt I 𝓘(ℝ,B) F (j (e.slice y)) ∧
        e.project =ᶠ[𝓝 (e.slice y)] F ∘ j

theorem recenter (h : e.RegularDisk I j) :
    ∀ᶠ y in 𝓝 (0 : B), ∃ d : FlowCoordinates φ (e.slice y) B,
      d.Regular I j ∧ ∀ a, d.slice a = e.slice (a + y) := by
  have hι : Tendsto (fun y : B ↦ ((0 : ℝ),y)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  filter_upwards [hι (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero),
    hι.eventually e.time.eventually_nhds,h] with y hy ht hr
  let d : FlowCoordinates φ (e.slice y) B := {
    toOpenPartialHomeomorph := e.toOpenPartialHomeomorph.transHomeomorph
      ((Homeomorph.refl ℝ).prodCongr (Homeomorph.subRight y))
    mem := e.toOpenPartialHomeomorph.map_target hy
    center := by
      change ((e.toOpenPartialHomeomorph (e.slice y)).1,
        (e.toOpenPartialHomeomorph (e.slice y)).2 - y) = (0 : ℝ × B)
      unfold slice
      rw [e.toOpenPartialHomeomorph.right_inv hy]
      exact Prod.ext rfl (sub_self y)
    time := by
      have h' : Tendsto (fun z : ℝ × B ↦ (z.1,z.2+y)) (𝓝 0) (𝓝 (0,y)) :=
        (continuous_fst.prodMk (continuous_snd.add continuous_const)).tendsto' 0 _ (Prod.ext rfl (zero_add y))
      exact h'.eventually ht }
  refine ⟨d,⟨?_,?_⟩,fun a ↦ rfl⟩
  · have hd : DifferentiableAt ℝ (fun a : B ↦ a+y) 0 :=
      differentiableAt_id.add_const _
    exact hr.1.comp_of_eq 0 (mdifferentiableAt_iff_differentiableAt.mpr hd) (zero_add y)
  · obtain ⟨F,hF,he⟩ := hr.2
    have hd : DifferentiableAt ℝ (fun a : B ↦ a-y) (F (j (e.slice y))) :=
      differentiableAt_id.sub_const _
    refine ⟨(fun a ↦ a-y) ∘ F,(mdifferentiableAt_iff_differentiableAt.mpr hd).comp _ hF,?_⟩
    filter_upwards [he] with q hq
    exact congrArg (fun a ↦ a-y) hq

end GrassmannianEquidistribution.FlowCoordinates
