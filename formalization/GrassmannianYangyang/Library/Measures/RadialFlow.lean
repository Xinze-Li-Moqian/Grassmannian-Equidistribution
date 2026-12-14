module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
public import TauCeti.Dynamics.Flow.Conjugacy
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence

/-!
# The common unit bundle of `lem:closed-graph`

Use the actual geodesic spray, whose domain is the fixed tangent bundle.
Normalize at the input and normalize back after applying the time map.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Measures

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open ContMDiffRiemannianMetric

variable [CompactSpace M] [T2Space M] (r : SmoothMetric B M)

/-- The geodesic flow of g expressed on the unit sphere of r. -/
def radialFlow (g : SmoothMetric B M) : Flow ℝ r.Sphere :=
  (g.radial r).conjFlow g.flow

theorem radialFlow_apply (g : SmoothMetric B M) (t : ℝ) (z : r.Sphere) :
    (radialFlow r) g t z = g.radial r (g.flow t (r.radial g z)) :=
  Homeomorph.conjFlow_apply ..

theorem continuous_spray_from_reference (k : ℕ∞) (hk : 1 ≤ k) :
    letI := chartCkTopology (I := IB) (M := M) k
    Continuous (fun p : SmoothMetric B M × ℝ × r.Sphere ↦
      (p.1.flow p.2.1 (r.radial p.1 p.2.2)).val) := by
  let _ := chartCkTopology (I := IB) (M := M) k
  have hz : Continuous (fun p : SmoothMetric B M × ℝ × r.Sphere ↦ (r.radial p.1 p.2.2).val) := by
    apply continuous_iff_continuousAt.mpr
    intro p
    exact (p.1.continuousAt_normalizeVector k p.2.2.val (r.unit_ne_zero p.2.2)).comp'
      (f := fun q : SmoothMetric B M × ℝ × r.Sphere ↦ (q.1,q.2.2.val)) (x := p)
      (continuous_fst.prodMk (continuous_subtypeVal.comp
        (continuous_snd.comp continuous_snd))).continuousAt
  exact (continuous_metricSprayFlow k hk).comp (continuous_fst.prodMk
    ((continuous_fst.comp continuous_snd).prodMk hz))

theorem continuous_radialFlow (k : ℕ∞) (hk : 1 ≤ k) :
    letI := chartCkTopology (I := IB) (M := M) k
    Continuous (fun p : SmoothMetric B M × ℝ × r.Sphere ↦ (radialFlow r) p.1 p.2.1 p.2.2) := by
  let _ := chartCkTopology (I := IB) (M := M) k
  simp_rw [radialFlow_apply]
  apply Continuous.subtype_mk
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  let z := p.1.flow p.2.1 (r.radial p.1 p.2.2)
  exact (r.continuousAt_normalizeVector k z.val (p.1.unit_ne_zero z)).comp'
    (f := fun q : SmoothMetric B M × ℝ × r.Sphere ↦
      (r,(q.1.flow q.2.1 (r.radial q.1 q.2.2)).val)) (x := p)
    (continuous_const.prodMk ((continuous_spray_from_reference r) k hk)).continuousAt

theorem continuous_radial_time (t : ℝ) :
    Continuous (fun p : SmoothMetric B M × r.Sphere ↦ (radialFlow r) p.1 t p.2) :=
  ((continuous_radialFlow r) ⊤ le_top).comp
    (continuous_fst.prodMk (continuous_const.prodMk continuous_snd))

theorem continuous_geodesic_from_reference (k : ℕ∞) (hk : 1 ≤ k) :
    letI := chartCkTopology (I := IB) (M := M) k
    Continuous (fun p : SmoothMetric B M × ℝ × r.Sphere ↦
      p.1.base (p.1.flow p.2.1 (r.radial p.1 p.2.2))) :=
  let _ := chartCkTopology (I := IB) (M := M) k
  (FiberBundle.continuous_proj B (TangentSpace IB)).comp
    ((continuous_spray_from_reference r) k hk)

end GrassmannianYangyang.Library.Measures
