module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianEquidistribution.Paper.Section01.Theorem_1_4.Distinct
import Mathlib.MeasureTheory.Measure.Portmanteau

/-! # Provider for `GE-S5-distinct` (`distinctOrbitImages`)

Extracts a strictly increasing subsequence of marked orbits with pairwise distinct
base geodesic traces from any sequence whose symmetrized orbital measures converge
weakly to the Liouville probability.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- Provider proof for `GrassmannianYangyang.distinctOrbitImages` (`GE-S5-distinct`).
Reuses the rank-obstruction, open-complement zero-mass, Portmanteau, and escape-subsequence
steps from `GrassmannianEquidistribution.Paper.Section01.Theorem_1_4.Distinct`. -/
theorem distinctOrbitImages
    (g : SmoothMetric B M)
    (_χ : surfaceEuler B M < 0)
    (_hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (a : ℕ → MarkedOrbit g)
    (h : Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g))) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ Function.Injective
      (fun n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point) := by
  let A : ℕ → Set M := fun n ↦ g.base '' g.flow.orbit (a n).point
  have ht : Tendsto (fun n ↦ (symmetrizedOrbit g.reverse (a n)).map g.base) atTop
      (𝓝 g.areaProbability) := by
    simpa only [g.liouville_base] using
      ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ h g.base.continuous
  have he (i : ℕ) : ∀ᶠ n in atTop, A n ≠ A i := by
    have hcl : IsClosed (A i) := by
      unfold A
      rw [← (a i).range_circleMap]
      exact ((isCompact_range (a i).continuous_circleMap).image g.base.continuous).isClosed
    have hne : (A i)ᶜ.Nonempty := Set.nonempty_compl.mpr (g.trace_ne_univ (a i))
    have := g.areaProbability_open_pos
    have hp : 0 < (g.areaProbability : Measure M) (A i)ᶜ :=
      hcl.isOpen_compl.measure_pos (g.areaProbability : Measure M) hne
    have hl := ProbabilityMeasure.le_liminf_measure_open_of_tendsto ht hcl.isOpen_compl
    filter_upwards [eventually_lt_of_lt_liminf (hp.trans_le hl)] with n hn hni
    have hdis : Disjoint (A i)ᶜ (A n) := by rw [hni]; exact disjoint_compl_left
    exact hn.ne' (g.base_orbit_zero (a n) hcl.isOpen_compl.measurableSet hdis)
  exact GrassmannianEquidistribution.injective_subsequence_of_escape A he

end GrassmannianYangyang.Provider
