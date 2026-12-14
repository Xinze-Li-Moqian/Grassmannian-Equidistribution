-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/AnalyticBox.lean (last changed 7f9e95840, sha256 d2e5a9dbad43bcf6a9d7467cef3c0aee0d3a1984bea23861987a8dec67bed644).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.FlowBoxDerivative
public import GrassmannianYangyang.Ported.Dynamics.Flow.TransverseSection
import Mathlib.Topology.OpenPartialHomeomorph.Composition

/-! # Building a flow box from an analytic chart expression of the action -/

@[expose] public noncomputable section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace B] [CompleteSpace E]
  {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}

/-- The two analytic germs are expressed in the original ambient chart.
In particular the output section does not assume a preexisting return map. -/
theorem analytic_flowCoordinates (a : OpenPartialHomeomorph N E)
    (L : (ℝ × B) ≃L[ℝ] E) (hp : p ∈ a.source)
    (hf : AnalyticAt ℝ (fun v : ℝ × E ↦ a (φ v.1 (a.symm v.2))) (0,a p))
    (ht : HasDerivAt (fun t ↦ a (φ t p)) (L (1,0)) (0 : ℝ)) :
    ∃ d : FlowCoordinates φ p B, ∃ (σ : B → E) (π : E → B),
      σ 0 = a p ∧ AnalyticAt ℝ σ 0 ∧ AnalyticAt ℝ π (a p) ∧
      d.slice = a.symm ∘ σ ∧ d.project = π ∘ a := by
  let F := fun v : ℝ × E ↦ a (φ v.1 (a.symm v.2))
  have h0 : ∀ᶠ y in 𝓝 (a p), F (0,y) = y := by
    filter_upwards [a.open_target.mem_nhds (a.map_source hp)] with y hy
    simp [F,a.right_inv hy]
  have hg : HasDerivAt (fun t ↦ F (t,a p)) (L (1,0)) (0 : ℝ) := by
    simpa only [F,a.left_inv hp] using ht
  obtain ⟨b,hb,hx,hf',hi⟩ := analytic_flowBox_inverse L (F := F) hf hg h0
  let v : B → E := fun y ↦ a p + L (0,y)
  have hv : AnalyticAt ℝ v 0 :=
    analyticAt_const.add (L.toContinuousLinearMap.analyticAt _ |>.comp
      (analyticAt_const.prod analyticAt_id))
  have hv0 : v 0 = a p := by
    change a p + L 0 = a p
    rw [map_zero,add_zero]
  have hvt : Tendsto v (𝓝 0) (𝓝 (a p)) := by
    simpa only [hv0] using hv.continuousAt.tendsto
  have hs : ∀ᶠ y in 𝓝 0, b (0,y) = v y := by
    filter_upwards [hvt.eventually h0] with y hy
    rw [hf']
    exact hy
  have hm : Tendsto (fun z : ℝ × B ↦ φ z.1 (a.symm (v z.2))) (𝓝 0) (𝓝 p) := by
    have h1 : Tendsto (fun z : ℝ × B ↦ a.symm (v z.2)) (𝓝 0) (𝓝 p) := by
      have hc := (a.symm.continuousAt (a.map_source hp)).tendsto.comp hvt
      rw [a.left_inv hp] at hc
      exact hc.comp (continuousAt_snd (p := (0 : ℝ × B))).tendsto
    have hh := φ.cont'.continuousAt.tendsto (x := ((0 : ℝ),p))
    change Tendsto (Function.uncurry φ.toFun) (𝓝 (0,p)) (𝓝 (φ 0 p)) at hh
    rw [φ.map_zero_apply] at hh
    exact hh.comp (continuousAt_fst.tendsto.prodMk_nhds h1)
  let d : FlowCoordinates φ p B :=
    { toOpenPartialHomeomorph := a.trans b.symm
      mem := ⟨hp,show a p ∈ b.target by rw [← hx]; exact b.map_source hb⟩
      center := by
        change b.symm (a p) = 0
        rw [← hx,b.left_inv hb]
      time := by
        filter_upwards [hm (a.open_source.mem_nhds hp),
          continuousAt_snd.eventually hs] with z hz hz'
        change a.symm (b z) = φ z.1 (a.symm (b (0,z.2)))
        rw [hz',hf']
        exact a.left_inv hz }
  refine ⟨d,fun y ↦ b (0,y),fun x ↦ (b.symm x).2,hx,hv.congr (show (fun y ↦ b (0,y)) =ᶠ[𝓝 0] v from hs).symm,
    analyticAt_snd.comp hi,rfl,rfl⟩

end GrassmannianEquidistribution
