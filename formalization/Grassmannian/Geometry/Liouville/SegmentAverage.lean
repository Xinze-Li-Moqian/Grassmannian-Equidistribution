module

public import Grassmannian.Geometry.Liouville.RadialFlow
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! # Base averages of geodesic segments with variable endpoints in time

The time interval is rescaled to [0,1]. This gives a continuous
extension to zero length on a fixed reference sphere bundle.
-/

@[expose] public noncomputable section

open MeasureTheory Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] (r : SmoothMetric B M)

local notation "G" => SmoothMetric B M

/-- Average of a continuous test along a segment, parametrized by the
metric, the initial ray in the reference sphere, and the length. -/
def segmentAverage (f : C(M, ℝ)) (p : G × r.Sphere × ℝ) : ℝ :=
  ∫ s in (0 : ℝ)..1, f (p.1.base (p.1.flow (s * p.2.2) (r.radial p.1 p.2.1)))

theorem continuous_segmentAverage (f : C(M, ℝ)) : Continuous (r.segmentAverage f) := by
  unfold segmentAverage
  refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (f := fun (p : G × r.Sphere × ℝ) (s : ℝ) ↦
      f (p.1.base (p.1.flow (s * p.2.2) (r.radial p.1 p.2.1)))) ?_ _ _
  let k := fun p : (G × r.Sphere × ℝ) × ℝ ↦ (p.1.1, p.2 * p.1.2.2, p.1.2.1)
  have hk : Continuous k := by unfold k; fun_prop
  have hc : Continuous (fun p : G × ℝ × r.Sphere ↦
      p.1.base (p.1.flow p.2.1 (r.radial p.1 p.2.2))) :=
    r.continuous_geodesic_from_reference ⊤ le_top
  have hd := f.continuous.comp (hc.comp hk)
  exact hd

theorem segmentAverage_eq (f : C(M, ℝ)) (g : G) (z : g.Sphere) {T : ℝ} (hT : 0 < T) :
    r.segmentAverage f (g, g.radial r z, T) =
      (∫ t in (0 : ℝ)..T, f (g.base (g.flow t z))) / T := by
  have he : r.radial g (g.radial r z) = z := g.radialMap_inverse r z
  unfold segmentAverage
  simp only [he]
  simpa only [zero_mul, one_mul, smul_eq_mul, inv_mul_eq_div] using
    intervalIntegral.integral_comp_mul_right (a := (0 : ℝ)) (b := 1)
      (fun t ↦ f (g.base (g.flow t z))) hT.ne'

end Grassmannian.SmoothMetric
