module

public import GrassmannianEquidistribution.Paper.External.BLP
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Generator
import TauCeti.MeasureTheory.Integral.Bind

/-!
# The admissible measure in `lem:positive-modes`

The zeroth projection uses the base marginal, the odd modes use reversal,
and only the transport equation uses flow invariance.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)
open Surface
namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  {μ : ProbabilityMeasure g.Sphere}

theorem pairing_average (h : μ.map g.base = g.areaProbability)
    {f : g.Sphere → ℂ} (hf : Continuous f) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    pairing μ (dualMode o 0 f) = pairing g.liouville f := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have := g.sphere_compact
  let H := fun x ↦ ∫ z, f z ∂(g.angular x : Measure g.Sphere)
  have he : dualMode o 0 f = H ∘ g.base := by
    funext z
    rw [dualMode_zero]
    change _ = ∫ w, f w ∂(UnitTangent.angularLaw (I := IB) (M := M) z.val.proj :
      Measure g.Sphere)
    rw [← map_turn_haar o z]
    exact (integral_map (UnitTangent.continuous_framedDirection_at
      (I := IB) (M := M) ⟨z.val.proj, basedFrame o z⟩).measurable.aemeasurable
      hf.aestronglyMeasurable).symm
  have hk := (measurable_conditional_law g.angular).aemeasurable (μ := (g.areaProbability : Measure M))
  have hH : AEStronglyMeasurable H (g.areaProbability : Measure M) :=
    Measure.aestronglyMeasurable_integral_bind hk hf.aestronglyMeasurable
  have hi : Integrable f (g.liouville : Measure g.Sphere) :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have h' : (μ : Measure g.Sphere).map g.base = (g.areaProbability : Measure M) :=
    congrArg ProbabilityMeasure.toMeasure h
  rw [← h'] at hH
  unfold pairing
  rw [he]
  change (∫ z, H (g.base z) ∂(μ : Measure g.Sphere)) = _
  rw [← integral_map g.base.continuous.measurable.aemeasurable hH, h']
  exact (Measure.integral_bind hk hi).symm

theorem zero_admissible (h : μ ∈ g.admissible) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    HasMode o (pairing μ) 0 (pairing g.liouville) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  change IsAdmissible _ _ _ _ μ at h
  exact fun f hf ↦ g.pairing_average o h.areaProjection hf.continuous

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
theorem odd_admissible (hp : External.BLPSmoothProjection B M) (h : μ ∈ g.admissible)
    {k : ℤ} (hk : Odd k) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    HasMode o (pairing μ) k (fun _ ↦ 0) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro f hf
  have hc := (hp g o f k hf).continuous
  change IsAdmissible _ _ _ _ μ at h
  have h' : (μ : Measure g.Sphere).map g.reverse = (μ : Measure g.Sphere) :=
    congrArg ProbabilityMeasure.toMeasure h.reversalInvariant
  have he : pairing μ (dualMode o k f) = -pairing μ (dualMode o k f) := by
    unfold pairing
    conv_lhs => rw [← h', integral_map g.reverse.continuous.measurable.aemeasurable
      hc.aestronglyMeasurable]
    rw [← integral_neg]
    exact integral_congr_ae (Eventually.of_forall fun z ↦ dualMode_turn_pi hk f z)
  exact neg_eq_self.mp he.symm

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
theorem firstIntegral_admissible (h : μ ∈ g.admissible) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    WeakFirstIntegral o (pairing μ) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  change IsAdmissible _ _ _ _ μ at h
  exact fun f hf ↦ integral_flowDerivative_zero (M := M) (B := B) (o := o) (μ := (μ : Measure g.Sphere))
    (fun t ↦ congrArg ProbabilityMeasure.toMeasure (h.flowInvariant t)) hf

end SmoothMetric
end GrassmannianEquidistribution
