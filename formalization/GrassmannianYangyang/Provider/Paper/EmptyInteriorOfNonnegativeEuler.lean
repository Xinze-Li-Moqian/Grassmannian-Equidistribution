module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Frozen.Paper.GaussBonnet
import GrassmannianYangyang.Frozen.Paper.HopfCurvature
import GrassmannianYangyang.Frozen.Paper.NonflatMetricInNeighborhood

public noncomputable section

open Filter MeasureTheory Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang.Provider

universe u v

/-- Hopf and Gauss–Bonnet put the no-conjugate-points locus inside the flat locus,
which contains no neighborhood of any of its metrics. -/
theorem emptyInteriorOfNonnegativeEuler
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (hχ : 0 ≤ surfaceEuler B M) :
    interior {g : SmoothMetric B M | NoConjugatePoints g} = ∅ := by
  have hcurv (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
      ∀ x : M, g.scalarCurvature x / 2 = 0 := by
    obtain ⟨hnonpos, hflat⟩ := GrassmannianYangyang.hopfCurvature g hg
    apply hflat (le_antisymm hnonpos ?_)
    rw [GrassmannianYangyang.gaussBonnet]
    have hχReal : 0 ≤ (surfaceEuler B M : ℝ) := by exact_mod_cast hχ
    exact mul_nonneg (mul_nonneg (by norm_num) Real.pi_nonneg) hχReal
  apply eq_empty_iff_forall_notMem.mpr
  intro g hg
  have hgFlat := hcurv g (interior_subset hg)
  obtain ⟨h, hh, x, hx⟩ := GrassmannianYangyang.existsNonflatMetricInNeighborhood g hgFlat _
    (isOpen_interior.mem_nhds hg)
  exact hx (hcurv h (interior_subset hh) x)

end GrassmannianYangyang.Provider
