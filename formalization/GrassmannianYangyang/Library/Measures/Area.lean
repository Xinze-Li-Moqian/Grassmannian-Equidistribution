module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Relative.DensityFamily
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Relative.CompactSupport
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.WithMetric

/-!
# Weak continuity of area in `lem:closed-graph`

The density relative to a fixed base metric is jointly continuous. The
argument only needs the topology of uniform convergence in charts.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Measures

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open MeasureTheory ContMDiffRiemannianMetric

variable [CompactSpace M] [MeasurableSpace M] [BorelSpace M]

theorem continuous_integral_area (r : SmoothMetric B M) (k : ℕ∞)
    {u : SmoothMetric B M → M → ℝ} :
    letI := chartCkTopology (I := IB) (M := M) k
    Continuous (Function.uncurry u) →
      Continuous (fun g : SmoothMetric B M ↦ ∫ x, u g x ∂(g.area : Measure M)) := by
  let _ := chartCkTopology (I := IB) (M := M) k
  intro hu
  have hd := continuous_relativeVolumeDensity_family r id (continuous_metricTensor_chartCk k)
  have hc := continuousOn_integral_riemannianVolume_of_isCompact r
    (g := fun g : SmoothMetric B M ↦ g) (u := u) (s := univ) isCompact_univ
    (hd.mul hu).continuousOn (fun _ _ _ h ↦ (h trivial).elim)
  exact (continuousOn_univ.mp hc).congr fun g ↦ WithMetric.integral_comp_ofWithMetric g (u g)

variable (B M) in
theorem continuous_area (k : ℕ∞) :
    letI := chartCkTopology (I := IB) (M := M) k
    Continuous (fun g : SmoothMetric B M ↦ g.area) := by
  let _ := chartCkTopology (I := IB) (M := M) k
  refine continuous_iff_continuousAt.mpr fun g ↦
    FiniteMeasure.tendsto_iff_forall_integral_tendsto.mpr fun F ↦ ?_
  exact ((continuous_integral_area g) k (u := fun _ ↦ F)
    (F.continuous.comp continuous_snd)).tendsto g

variable (B M) in
theorem continuous_areaProbability [Nonempty M] :
    Continuous (fun g : SmoothMetric B M ↦ g.areaProbability) :=
  continuous_iff_continuousAt.mpr fun g ↦
    FiniteMeasure.tendsto_normalize_of_tendsto ((continuous_area B M ⊤).tendsto g) g.area_ne_zero

end GrassmannianYangyang.Library.Measures
