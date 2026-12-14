module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel

/-! # Provider for `GE-S5-normalize` (`normalizeWeightedOrbits`)

Cancels positive weights from a weakly convergent sequence of radially transported
weighted symmetrized orbital measures by applying `FiniteMeasure.tendsto_normalize_of_tendsto`
at the nonzero limit `(unnormalizedLiouville g).map (radial g r)`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology NNReal
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma toFiniteMeasure_map_eq
    {α β : Type*} [TopologicalSpace α] [MeasurableSpace α] [BorelSpace α]
    [TopologicalSpace β] [MeasurableSpace β] [BorelSpace β]
    (μ : ProbabilityMeasure α) (f : α → β) :
    μ.toFiniteMeasure.map f = (μ.map f).toFiniteMeasure := by
  apply FiniteMeasure.toMeasure_injective
  simp [FiniteMeasure.toMeasure_map, ProbabilityMeasure.toMeasure_map]

private lemma mass_smul_toFiniteMeasure
    {α : Type*} [TopologicalSpace α] [MeasurableSpace α] [BorelSpace α]
    (c : ℝ≥0) (μ : ProbabilityMeasure α) :
    (c • μ.toFiniteMeasure).mass = c := by
  apply ENNReal.coe_injective
  rw [FiniteMeasure.ennreal_mass]
  simp

private lemma smul_toFiniteMeasure_ne_zero
    {α : Type*} [TopologicalSpace α] [MeasurableSpace α] [BorelSpace α]
    {c : ℝ≥0} (hc : c ≠ 0) (μ : ProbabilityMeasure α) :
    c • μ.toFiniteMeasure ≠ 0 := by
  intro h0
  have hmass : (c • μ.toFiniteMeasure).mass = c := mass_smul_toFiniteMeasure c μ
  rw [h0] at hmass
  exact hc hmass.symm

private lemma normalize_smul_toFiniteMeasure
    {α : Type*} [TopologicalSpace α] [MeasurableSpace α] [BorelSpace α] [Nonempty α]
    {c : ℝ≥0} (hc : c ≠ 0) (μ : ProbabilityMeasure α) :
    (c • μ.toFiniteMeasure).normalize = μ := by
  have hne : c • μ.toFiniteMeasure ≠ 0 := smul_toFiniteMeasure_ne_zero hc μ
  apply ProbabilityMeasure.toMeasure_injective
  rw [FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ hne, mass_smul_toFiniteMeasure]
  change ((c⁻¹ : ℝ≥0) : ENNReal) • (((c : ℝ≥0) : ENNReal) • (μ : Measure α)) = (μ : Measure α)
  rw [smul_smul, ← ENNReal.coe_mul, inv_mul_cancel₀ hc, ENNReal.coe_one, one_smul]

/-- Provider proof for `GrassmannianYangyang.normalizeWeightedOrbits` (`GE-S5-normalize`).
Divides the weakly converging weighted orbital finite measures by their total mass
tending to `A_g > 0`, cancelling the positive scalars `w n * (a n).period`. -/
theorem normalizeWeightedOrbits
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (r g : SmoothMetric B M)
    (h : ℕ → SmoothMetric B M)
    (a : ∀ n : ℕ, MarkedOrbit (h n))
    (w : ℕ → ℝ)
    (hw : ∀ n : ℕ, (0 : ℝ) < w n)
    (hl : Tendsto
      (fun n : ℕ ↦
        (Real.toNNReal (w n * (a n).period) •
          (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure).map
          (radial (h n) r))
      atTop (𝓝 ((unnormalizedLiouville g).map (radial g r)))) :
    Tendsto (fun n : ℕ ↦ referenceOrbit r (h n) (a n)) atTop
      (𝓝 ((liouville g).map (radial g r))) := by
  have : Nonempty (UnitSphere r) :=
    MeasureTheory.nonempty_of_isProbabilityMeasure (liouville r : Measure (UnitSphere r))
  have hrg : AEMeasurable (radial g r) (liouville g : Measure (UnitSphere g)) :=
    (radial g r).continuous.measurable.aemeasurable
  have hL_eq :
      (unnormalizedLiouville g).map (radial g r) =
        g.area.mass • ((liouville g).map (radial g r)).toFiniteMeasure := by
    change (g.area.mass • (liouville g).toFiniteMeasure).map (radial g r) = _
    rw [FiniteMeasure.map_smul _ hrg, toFiniteMeasure_map_eq]
  have hAg : g.area.mass ≠ 0 := by
    intro h0
    apply g.area_ne_zero
    apply FiniteMeasure.toMeasure_injective
    have hu : (g.area : Measure M) Set.univ = 0 := by
      rw [← FiniteMeasure.ennreal_mass, h0, ENNReal.coe_zero]
    exact Measure.measure_univ_eq_zero.mp hu
  have hL_ne : (unnormalizedLiouville g).map (radial g r) ≠ 0 := by
    rw [hL_eq]
    exact smul_toFiniteMeasure_ne_zero hAg ((liouville g).map (radial g r))
  have hnorm := FiniteMeasure.tendsto_normalize_of_tendsto hl hL_ne
  have hL_norm :
      ((unnormalizedLiouville g).map (radial g r)).normalize =
        (liouville g).map (radial g r) := by
    rw [hL_eq, normalize_smul_toFiniteMeasure hAg]
  have hν_norm (n : ℕ) :
      ((Real.toNNReal (w n * (a n).period) •
        (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure).map
        (radial (h n) r)).normalize = referenceOrbit r (h n) (a n) := by
    have hrn : AEMeasurable (radial (h n) r)
        (symmetrizedOrbit (reversal (h n)) (a n) : Measure (UnitSphere (h n))) :=
      (radial (h n) r).continuous.measurable.aemeasurable
    have hcn : Real.toNNReal (w n * (a n).period) ≠ 0 :=
      ne_of_gt (Real.toNNReal_pos.mpr (mul_pos (hw n) (a n).period_pos))
    rw [FiniteMeasure.map_smul _ hrn, toFiniteMeasure_map_eq,
      normalize_smul_toFiniteMeasure hcn]
    rfl
  simpa only [hν_norm, hL_norm] using hnorm

end GrassmannianYangyang.Provider
