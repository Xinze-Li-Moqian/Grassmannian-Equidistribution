module

public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Frozen.Paper.MarkedPeriodSum
import GrassmannianYangyang.Frozen.Paper.Theorem14
import GrassmannianYangyang.Frozen.Paper.WeightedLimit

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- A reversal-invariant projection has the same pushforward from either
half of the symmetrized orbital measure. The period clears the Haar normalization. -/
private theorem period_mul_projected_test
    {Y Z : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z]
    {φ : Flow ℝ Y} (γ : φ.PeriodicTrajectory) (R : C(Y, Y)) (q : C(Y, Z))
    (hq : ∀ y, q (R y) = q y) (H : C(Z, ℝ)) :
    γ.period * (∫ z, H z ∂((symmetrizedOrbit R γ).map q : Measure Z)) =
      ∫ t in (0 : ℝ)..γ.period, H (q (φ t γ.point)) := by
  let μ : Measure Y := Measure.map γ.circleMap AddCircle.haarAddCircle
  have hqmeas := q.continuous.measurable
  have hmap : ((symmetrizedOrbit R γ).map q : Measure Z) = μ.map q := by
    change Measure.map q ((2 : ℝ≥0∞)⁻¹ • (μ + μ.map R)) = μ.map q
    rw [Measure.map_smul _ hqmeas.aemeasurable, Measure.map_add _ _ hqmeas,
      Measure.map_map hqmeas R.continuous.measurable, show q ∘ R = (q : Y → Z) from funext hq,
      ← two_smul ℝ≥0∞, smul_smul, ENNReal.inv_mul_cancel (by norm_num) (by simp), one_smul]
  rw [hmap, integral_map hqmeas.aemeasurable H.continuous.aestronglyMeasurable]
  change γ.period * (∫ y, (H ∘ q) y ∂Measure.map γ.circleMap AddCircle.haarAddCircle) = _
  rw [integral_map γ.continuous_circleMap.measurable.aemeasurable
    (H.continuous.comp q.continuous).aestronglyMeasurable, AddCircle.integral_haarAddCircle,
    ← AddCircle.integral_preimage γ.period 0, intervalIntegral.integral_of_le γ.period_pos.le]
  simp only [zero_add, Function.comp_apply, Flow.PeriodicTrajectory.circleMap_coe, smul_eq_mul]
  rw [← mul_assoc, mul_inv_cancel₀ γ.period_pos.ne', one_mul]

/-- Individual convergence on the residual interior event implies cumulative
line equidistribution for the same sequence. -/
theorem residualLineEquidistributedOnInterior
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : interior {g : SmoothMetric B M | NoConjugatePoints g} in
      residual (interior {g : SmoothMetric B M | NoConjugatePoints g}),
      ∃ γ : ℕ → MarkedOrbit g.val,
        ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val) := by
  filter_upwards [GrassmannianYangyang.theorem14 (B := B) (M := M)] with g h
  obtain ⟨γ, _, hγ⟩ := h
  refine ⟨γ, fun H ↦ ?_⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨g.val.toRiemannianMetric⟩
  let _ : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
  let _ : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  have hline (z : UnitSphere g.val) :
      lineProjection g.val (reversal g.val z) = lineProjection g.val z :=
    (ProjectiveBundle.lineOf_eq_lineOf_iff _ _).mpr ⟨-1, neg_one_smul ℝ _⟩
  have hmap := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hγ
    (lineProjection g.val).continuous
  have htest := ((ProbabilityMeasure.continuous_integral_continuousMap H).tendsto _).comp hmap
  have hweighted := GrassmannianYangyang.weightedLimit (fun j ↦ (γ j).period_pos)
    (GrassmannianYangyang.tendstoMarkedPeriodSum γ) htest
  have htarget : (liouville g.val).map (lineProjection g.val) = lineProbability g.val := rfl
  simpa only [Function.comp_apply, period_mul_projected_test _ _ _ hline H, htarget] using hweighted

end GrassmannianYangyang.Provider
