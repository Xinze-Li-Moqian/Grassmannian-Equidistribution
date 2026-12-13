module

public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.Projection
import TauCeti.MeasureTheory.Integral.Bind

/-! # Pairing each Fourier mode with Liouville probability (`prop:analytic`) -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric Surface Real ProbabilityTheory
local notation "IB" => 𝓘(ℝ, B)
local notation "Θ" => AddCircle (2 * π)

namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  {μ : ProbabilityMeasure g.Sphere}
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

theorem pairing_modeDensity (h : μ ∈ g.admissible) (k : ℤ)
    {f : g.Sphere → ℂ} (hf : Continuous f) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    pairing μ (dualMode o k f) = ∫ z, g.modeDensity o μ k z * f z ∂(g.liouville : Measure g.Sphere) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have := g.sphere_compact
  have hm : Measurable (fun z ↦ g.modeDensity o μ k z * f z) :=
    (g.measurable_modeDensity o μ k).mul hf.measurable
  have hi : Integrable (fun z ↦ g.modeDensity o μ k z * f z)
      (g.liouville : Measure g.Sphere) := by
    refine (hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)).mono
      hm.aestronglyMeasurable ?_
    filter_upwards with z
    rw [norm_mul]
    exact mul_le_of_le_one_left (norm_nonneg _) (g.modeDensity_bound o μ k z)
  have hc : Continuous (fun p : g.Sphere × Θ ↦
      AddCircle.fourier k p.2 * f (turn o p.2 p.1)) :=
    ((AddCircle.fourier k).continuous.comp continuous_snd).mul
      (hf.comp ((continuous_turn o).comp continuous_swap))
  have hj : Integrable (dualMode o k f) (μ : Measure g.Sphere) :=
    (hc.integrable_of_hasCompactSupport (μ := (μ : Measure g.Sphere).prod 𝕙)
      (HasCompactSupport.of_compactSpace _)).integral_prod_left
  change Integrable _ ((g.areaProbability : Measure M).bind
    (fun x ↦ (g.angular x : Measure g.Sphere))) at hi
  change pairing μ (dualMode o k f) = ∫ z, g.modeDensity o μ k z * f z
    ∂((g.areaProbability : Measure M).bind (fun x ↦ (g.angular x : Measure g.Sphere)))
  unfold pairing
  rw [g.integral_disintegrate_admissible h hj,
    Measure.integral_bind (measurable_conditional_law g.angular).aemeasurable hi]
  apply integral_congr_ae
  rw [g.areaProbability_ae]
  filter_upwards [g.conditional_admissible h] with x hx
  let z : g.Sphere := UnitTangent.framedDirection (I := IB) (M := M)
    ⟨x, UnitTangent.frameAtPoint x⟩ 0
  have ha : (g.angular x : Measure g.Sphere) = (𝕙).map (fun t ↦ turn o t z) :=
    (map_turn_haar o z).symm
  have ht : Continuous (fun t ↦ turn o t z) :=
    UnitTangent.continuous_framedDirection_at (I := IB) (M := M) ⟨z.val.proj, basedFrame o z⟩
  rw [ha, integral_map ht.measurable.aemeasurable hm.aestronglyMeasurable]
  calc
    _ = g.modeDensity o μ k z * dualMode o k f z := by
      rw [modeDensity, ← integral_mul_const]
      apply integral_congr_ae
      filter_upwards [hx.2.2] with w hw
      obtain ⟨t,rfl⟩ := exists_turn o (z := z) (w := w) hw.1
      rw [dualMode_turn, angleCharacter_from_turn]
    _ = _ := by
      rw [dualMode, ← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with t
      rw [g.modeDensity_turn]
      ring

end SmoothMetric
end GrassmannianEquidistribution
