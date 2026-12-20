module
public import Optimization.Cutoff
public import Optimization.Endpoint
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Fixed sets of zero arclength
One unit of arclength along every initial direction is enough. This
criterion works for all invariant laws, including singular ones.
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Optimization.Away

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M]

local notation "G" => SmoothMetric B M

/-- A consequence of arclength nullity on every immersed smooth arc,
formulated only on the unit speed geodesic segments we need. -/
def NullHits (g : G) (K : Set M) : Prop :=
  ∀ z : g.Sphere, (volume.restrict (Icc (0:ℝ) 1)) {t | g.base (g.flow t z) ∈ K} = 0

theorem projection_null (g : G) {K : Set M} (hk : MeasurableSet K) (hn : NullHits g K)
    (m : ProbabilityMeasure g.Sphere) (hm : Invariant g m) :
    ((m.map g.base).toMeasure) K = 0 := by
  let _ := g.sphereSecondCountable
  let T : Measure ℝ := volume.restrict (Icc (0:ℝ) 1)
  let U := {p : ℝ × g.Sphere | g.base (g.flow p.1 p.2) ∈ K}
  have hU : MeasurableSet U :=
    (g.base.continuous.comp (g.flow.continuous continuous_fst continuous_snd)).measurable hk
  have hz : (T.prod m.toMeasure) U = 0 := by
    rw [Measure.prod_apply_symm hU]
    have hx (z : g.Sphere) : T ((fun t ↦ (t,z)) ⁻¹' U) = 0 := hn z
    simp only [hx,lintegral_zero]
  have h (t : ℝ) : m.toMeasure (Prod.mk t ⁻¹' U) = (m.map g.base).toMeasure K := by
    rw [ProbabilityMeasure.map_apply' _ g.base.continuous.measurable.aemeasurable hk]
    change m.toMeasure ((g.flow t) ⁻¹' (g.base ⁻¹' K)) = m.toMeasure (g.base ⁻¹' K)
    rw [← ProbabilityMeasure.map_apply' _ (g.flow.continuous_toFun t).measurable.aemeasurable
      (g.base.continuous.measurable hk),hm t]
  rw [Measure.prod_apply hU] at hz
  simpa only [h,lintegral_const,T,Measure.restrict_apply_univ,Real.volume_Icc,sub_zero,
    ENNReal.ofReal_one,mul_one] using hz

theorem area_null [Fact (finrank ℝ B = 2)] [ConnectedSpace M]
    (g : G) {K : Set M} (hk : MeasurableSet K) (hn : NullHits g K) :
    g.areaProbability.toMeasure K = 0 := by
  have h : g.liouville ∈ g.admissible := Surfaces.liouvilleMemAdmissible g
  simpa only [g.liouville_base] using projection_null g hk hn g.liouville h.flowInvariant

end Grassmannian.Optimization.Away

