module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Index
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.Analysis.Calculus.Deriv.Shift

/-!
# Translation and reversal of complete geodesics in `lem:index-criterion`
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Jacobi

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open MeasureTheory ContMDiffRiemannianMetric

variable [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

variable (z : g.Sphere)

theorem normalIndex_flow (s : ℝ) (b : ℝ → ℝ) :
    g.normalIndex (g.flow s z) (fun t ↦ b (t+s)) = g.normalIndex z b := by
  simp only [normalIndex, deriv_comp_add_const, ← g.flow.map_add]
  exact integral_add_right_eq_self
    (fun t ↦ (deriv b t) ^ 2 - g.scalarCurvature (g.base (g.flow t z)) / 2 * b t ^ 2) s

theorem normalIndex_reverse (b : ℝ → ℝ) :
    g.normalIndex (g.reverse z) (fun t ↦ b (-t)) = g.normalIndex z b := by
  simp only [normalIndex, deriv_comp_neg, neg_sq, g.flow_reverse, g.base_reverse]
  exact integral_neg_eq_self
    (fun t ↦ (deriv b t) ^ 2 - g.scalarCurvature (g.base (g.flow t z)) / 2 * b t ^ 2) volume

theorem negativeIndex_flow (s : ℝ) : g.negativeIndex (g.flow s z) ↔ g.negativeIndex z := by
  have h (t : ℝ) (w : g.Sphere) (hw : g.negativeIndex w) : g.negativeIndex (g.flow t w) := by
    obtain ⟨b,hb,hs,hn⟩ := hw
    exact ⟨fun a ↦ b (a+t), hb.comp (contDiff_id.add contDiff_const),
      hs.comp_homeomorph (Homeomorph.addRight t), ((normalIndex_flow g) w t b).trans_lt hn⟩
  exact ⟨fun hz ↦ by simpa [← g.flow.map_add] using h (-s) _ hz, h s z⟩

theorem negativeIndex_reverse : g.negativeIndex (g.reverse z) ↔ g.negativeIndex z := by
  have h (w : g.Sphere) (hw : g.negativeIndex w) : g.negativeIndex (g.reverse w) := by
    obtain ⟨b,hb,hs,hn⟩ := hw
    exact ⟨fun a ↦ b (-a), hb.comp contDiff_id.neg, hs.comp_homeomorph (Homeomorph.neg ℝ),
      ((normalIndex_reverse g) w b).trans_lt hn⟩
  exact ⟨fun hz ↦ by simpa only [g.reverse_involutive z] using h _ hz, h z⟩

end GrassmannianYangyang.Library.Jacobi
