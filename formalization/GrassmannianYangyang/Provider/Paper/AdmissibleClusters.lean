module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Frozen.Paper.WeakLimits
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Admissible cluster points of cumulative symmetrized orbital laws (`GE-S3-cluster`)

Provides `GrassmannianYangyang.Provider.admissibleClusters`, proving that for a
base-equidistributed sequence of marked closed geodesics on a closed surface,
the period-weighted cumulative symmetrized orbital probabilities admit a weakly
convergent subsequence and every subsequential weak limit is admissible.
-/

noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

/-- Period-weighted average of the first `n + 1` symmetrized orbital laws. -/
private def cumulativeAvg (g : SmoothMetric B M) (γ : ℕ → MarkedOrbit g) (n : ℕ) :
    ProbabilityMeasure (UnitSphere g) :=
  GrassmannianEquidistribution.weightedProbability (Finset.range (n + 1)) (fun i ↦ (γ i).period)
    (fun i _ ↦ (γ i).period_pos.le)
    (Finset.sum_pos (fun i _ ↦ (γ i).period_pos)
      (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
    (fun i ↦ symmetrizedOrbit (reversal g) (γ i))

/-- Step 1 (flow invariance): every cumulative average is invariant under `geodesicFlow g t`. -/
private theorem cumulativeAvg_flow_invariant (g : SmoothMetric B M) (γ : ℕ → MarkedOrbit g)
    (t : ℝ) (n : ℕ) :
    (cumulativeAvg g γ n).map (geodesicFlow g t) = cumulativeAvg g γ n := by
  rw [cumulativeAvg,
    GrassmannianEquidistribution.map_weightedProbability _ _ _ _ _
      ((geodesicFlow g).continuous_toFun t).measurable]
  congr 1
  funext i
  exact GrassmannianEquidistribution.symmetrizedOrbit_flow (reversal g) (γ i) g.flow_reverse t

/-- Step 1 (reversal invariance): every cumulative average is invariant under `reversal g`. -/
private theorem cumulativeAvg_reversal_invariant (g : SmoothMetric B M) (γ : ℕ → MarkedOrbit g)
    (n : ℕ) :
    (cumulativeAvg g γ n).map (reversal g) = cumulativeAvg g γ n := by
  rw [cumulativeAvg,
    GrassmannianEquidistribution.map_weightedProbability _ _ _ _ _
      (reversal g).continuous.measurable]
  congr 1
  funext i
  exact GrassmannianEquidistribution.symmetrizedOrbit_reversal (reversal g) (γ i)
    g.reverse_involutive

/-- Step 2: the base projections of the cumulative averages converge weakly to
`areaProbability g`. -/
private theorem cumulativeAvg_proj_tendsto [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (γ : ℕ → MarkedOrbit g)
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    Tendsto (fun n ↦ (cumulativeAvg g γ n).map (baseProjection g))
      atTop (𝓝 (areaProbability g)) := by
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  intro F
  let H : C(M, ℝ) := F.toContinuousMap
  have hEq (n : ℕ) :
      ∫ x, F x ∂(((cumulativeAvg g γ n).map (baseProjection g) : ProbabilityMeasure M) :
          Measure M) =
        (∑ i ∈ Finset.range (n + 1),
            ∫ t in (0 : ℝ)..(γ i).period,
              H (baseProjection g (geodesicFlow g t (γ i).point))) /
          ∑ i ∈ Finset.range (n + 1), (γ i).period := by
    change ∫ x, H x ∂(((cumulativeAvg g γ n).map (baseProjection g) : ProbabilityMeasure M) :
        Measure M) = _
    rw [GrassmannianEquidistribution.integral_map_probability,
      show (fun y ↦ H (baseProjection g y)) = (H.comp (baseProjection g) : UnitSphere g → ℝ)
        from rfl,
      cumulativeAvg, GrassmannianEquidistribution.integral_weightedProbability]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    change (γ i).period *
        ∫ y, H (baseProjection g y) ∂(symmetrizedOrbit (reversal g) (γ i) :
          Measure (UnitSphere g)) = _
    rw [← GrassmannianEquidistribution.integral_map_probability _ (baseProjection g) H]
    exact GrassmannianEquidistribution.period_mul_integral_projection (reversal g) (γ i)
      (baseProjection g) g.base_reverse H
  simpa only [hEq] using
    show Tendsto _ atTop (𝓝 (∫ x, F x ∂(areaProbability g : Measure M))) from he H

/-- Step 3: compact metrizability of `ProbabilityMeasure (UnitSphere g)` yields a weakly
convergent subsequence of `cumulativeAvg g γ`. -/
private theorem exists_subseq_tendsto_cumulativeAvg [SecondCountableTopology M]
    (g : SmoothMetric B M) (γ : ℕ → MarkedOrbit g) :
    ∃ ν : ProbabilityMeasure (UnitSphere g), ∃ k : ℕ → ℕ,
      StrictMono k ∧ Tendsto (fun n ↦ cumulativeAvg g γ (k n)) atTop (𝓝 ν) := by
  obtain ⟨ν, -, k, hk, hlim⟩ := isCompact_univ.tendsto_subseq
    (x := cumulativeAvg g γ) (fun _ ↦ mem_univ _)
  exact ⟨ν, k, hk, hlim⟩

/-- Helper: passing from `ProbabilityMeasure.map` to `FiniteMeasure.map`. -/
private theorem toFiniteMeasure_map {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [MeasurableSpace X] [MeasurableSpace Y] [BorelSpace X] [BorelSpace Y]
    (μ : ProbabilityMeasure X) (f : X → Y) :
    (μ.map f).toFiniteMeasure = μ.toFiniteMeasure.map f :=
  FiniteMeasure.toMeasure_injective rfl

/-- Helper: self-conjugation of `geodesicFlow g` by `radial g g` is `geodesicFlow g`. -/
private theorem radial_self_conjFlow (g : SmoothMetric B M) (t : ℝ) :
    (radial g g).conjFlow (geodesicFlow g) t = geodesicFlow g t := by
  funext z
  rw [Homeomorph.conjFlow_apply]
  have hsymm : (radial g g).symm z = z := by
    apply (radial g g).injective
    rw [Homeomorph.apply_symm_apply, g.radial_self]
  rw [hsymm, g.radial_self]

/-- Step 4: every subsequential weak limit of `cumulativeAvg g γ` belongs to `admissible g`. -/
private theorem admissible_of_subseq_tendsto [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (γ : ℕ → MarkedOrbit g)
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g))
    (ν : ProbabilityMeasure (UnitSphere g)) (k : ℕ → ℕ)
    (hk : StrictMono k)
    (hlim : Tendsto (fun n ↦ cumulativeAvg g γ (k n)) atTop (𝓝 ν)) :
    ν ∈ admissible g := by
  have hlimFM : Tendsto (fun n ↦ (cumulativeAvg g γ (k n)).toFiniteMeasure)
      atTop (𝓝 ν.toFiniteMeasure) :=
    (ProbabilityMeasure.tendsto_nhds_iff_toFiniteMeasure_tendsto_nhds atTop).mp hlim
  obtain ⟨hprojLim, hflowLim, hrevLim⟩ :=
    GrassmannianYangyang.weakLimitsInvariant g g (a := fun _ ↦ g) tendsto_const_nhds hlimFM
  have hflow : ∀ t : ℝ, ν.map (geodesicFlow g t) = ν := by
    have hfin := hflowLim fun t n ↦ by
      rw [radial_self_conjFlow, ← toFiniteMeasure_map, cumulativeAvg_flow_invariant]
    intro t
    apply ProbabilityMeasure.toMeasure_injective
    have hEq := congrArg (fun μ : FiniteMeasure (UnitSphere g) ↦ (μ : Measure (UnitSphere g)))
      (hfin t)
    simpa only [radial_self_conjFlow, ← toFiniteMeasure_map,
      ProbabilityMeasure.toMeasure_comp_toFiniteMeasure_eq_toMeasure] using hEq
  have hrev : ν.map (reversal g) = ν := by
    have hfin := hrevLim fun n ↦ by
      rw [← toFiniteMeasure_map, cumulativeAvg_reversal_invariant]
    apply ProbabilityMeasure.toMeasure_injective
    have hEq := congrArg
      (fun μ : FiniteMeasure (UnitSphere g) ↦ (μ : Measure (UnitSphere g))) hfin
    simpa only [← toFiniteMeasure_map,
      ProbabilityMeasure.toMeasure_comp_toFiniteMeasure_eq_toMeasure] using hEq
  have hbase : ν.map (baseProjection g) = areaProbability g := by
    have hprojArea :
        Tendsto (fun n ↦ (cumulativeAvg g γ (k n)).toFiniteMeasure.map (baseProjection g))
          atTop (𝓝 (areaProbability g).toFiniteMeasure) := by
      have h1 := ((ProbabilityMeasure.tendsto_nhds_iff_toFiniteMeasure_tendsto_nhds atTop).mp
        (cumulativeAvg_proj_tendsto g γ he)).comp hk.tendsto_atTop
      simpa only [Function.comp_def, toFiniteMeasure_map] using h1
    let _ : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
    have hfinEq : ν.toFiniteMeasure.map (baseProjection g) = (areaProbability g).toFiniteMeasure :=
      tendsto_nhds_unique hprojLim hprojArea
    apply ProbabilityMeasure.toMeasure_injective
    have hEq := congrArg (fun μ : FiniteMeasure M ↦ (μ : Measure M)) hfinEq
    simpa only [← toFiniteMeasure_map,
      ProbabilityMeasure.toMeasure_comp_toFiniteMeasure_eq_toMeasure] using hEq
  exact ⟨hflow, hrev, hbase⟩

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
variable (γ : ℕ → MarkedOrbit g)

/-- Provider proof for `GrassmannianYangyang.admissibleClusters` (`GE-S3-cluster`). -/
public theorem admissibleClusters
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    let avg := (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1))
        (fun i ↦ (γ i).period)
        (fun i _ ↦ (γ i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (γ i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (γ i)))
    let cluster := fun ν : ProbabilityMeasure S ↦
      ∃ k : ℕ → ℕ, StrictMono k ∧ Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)
    (∃ ν : ProbabilityMeasure S, cluster ν) ∧
      ∀ ν : ProbabilityMeasure S, cluster ν → ν ∈ admissible g :=
  ⟨exists_subseq_tendsto_cumulativeAvg g γ,
    fun ν ⟨k, hk, hlim⟩ ↦ admissible_of_subseq_tendsto g γ he ν k hk hlim⟩

end GrassmannianYangyang.Provider
