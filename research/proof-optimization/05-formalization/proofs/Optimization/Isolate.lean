module
public import Optimization.Tail
public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
import Mathlib.Analysis.Calculus.FDeriv.Equiv
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
public import Optimization.Frozen

import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.RadialFlow
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.MeasureTheory.Probability.Borel
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Isolating a nondegenerate mark
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Common
open Surfaces Surfaces.Alternative Greedy Away

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (r : SmoothMetric B M)
local notation "G" => SmoothMetric B M

private theorem fixed_isolated {P : (ℝ × ℝ) → (ℝ × ℝ)}
    (hd : DifferentiableAt ℝ P 0) (h : ∀ v, fderiv ℝ P 0 v = v → v = 0) :
    ∀ᶠ y in 𝓝 (0 : ℝ × ℝ), P y = y → y = 0 := by
  let A := (fderiv ℝ P 0).toLinearMap - LinearMap.id
  have hinj : Function.Injective A := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro v hv
    exact h v (sub_eq_zero.mp (show fderiv ℝ P 0 v - v = 0 from hv))
  obtain ⟨C,_,hC⟩ := A.injective_iff_antilipschitz.mp hinj
  have ho := (hd.hasFDerivAt.sub (hasFDerivAt_id (𝕜 := ℝ) (0 : ℝ × ℝ))).eventually_ne
    (c := 0) ⟨C,hC⟩
  rw [eventually_nhdsWithin_iff] at ho
  filter_upwards [ho] with y hy he
  exact by_contradiction fun hn ↦ hy hn (sub_eq_zero.mpr he)

/-- A nearby return close in both time and initial direction is on the
marked orbit. No conclusion about periods outside this window is used. -/
theorem isolated (g : G) {p : g.Sphere} {T : ℝ} (hT : 0 < T)
    (hp : g.flow T p = p) (hn : g.NondegenerateReturn p T) :
    ∀ᶠ q : g.Sphere × ℝ in 𝓝 (p,T),
      g.flow q.2 q.1 = q.1 → g.flow.orbit q.1 = g.flow.orbit p := by
  obtain ⟨e,_,h⟩ := regularReturnBoxesAt g p
  obtain ⟨hd,ha⟩ := (h.self_of_nhds T hT (by simpa using hp) (by simpa using hn))
  have hproj : Tendsto (fun q : g.Sphere × ℝ ↦ e.project q.1) (𝓝 (p,T)) (𝓝 0) :=
    (show Tendsto e.project (𝓝 p) (𝓝 0) by simpa using e.continuousAt_project.tendsto).comp
      (continuous_fst.tendsto (p,T))
  have ht : Tendsto (fun q : g.Sphere × ℝ ↦ T-q.2) (𝓝 (p,T)) (𝓝 0) := by
    simpa using (tendsto_const_nhds (x:=T)).sub (continuous_snd.tendsto (p,T))
  have hv : Tendsto (fun q : g.Sphere × ℝ ↦ (T-q.2,e.project q.1)) (𝓝 (p,T)) (𝓝 0) :=
    ht.prodMk_nhds hproj
  filter_upwards [hproj.eventually (fixed_isolated hd ha),
    (continuous_fst.tendsto (p,T)).eventually e.flow_slice,hv.eventually e.time,
    hv (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero)] with q h₁ h₂ h₃ h₄ hq
  have hfix : g.flow q.2 (e.slice (e.project q.1)) = e.slice (e.project q.1) := by
    apply (g.flow.toHomeomorph (e.clock q.1)).injective
    change g.flow _ (g.flow _ _) = g.flow _ _
    rw [←g.flow.map_add,add_comm,g.flow.map_add,h₂,hq]
  have hp : e.poincare T (e.project q.1) = e.project q.1 := by
    have he : g.flow T (e.slice (e.project q.1)) =
        g.flow (T-q.2) (e.slice (e.project q.1)) := by
      conv_rhs => rw [←hfix,←g.flow.map_add,sub_add_cancel]
    change e.toOpenPartialHomeomorph.symm (T-q.2,e.project q.1) =
      g.flow (T-q.2) (e.slice (e.project q.1)) at h₃
    unfold FlowCoordinates.poincare
    rw [he,←h₃]
    have hpr := congrArg Prod.snd (e.toOpenPartialHomeomorph.right_inv h₄)
    exact hpr
  rw [h₁ hp,e.slice_zero] at h₂
  exact g.flow.orbit_eq_iff.mpr ⟨e.clock q.1,h₂⟩

end Grassmannian.Optimization.Common
