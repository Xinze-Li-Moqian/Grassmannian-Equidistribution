module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GaussBonnet.Euler
import Grassmannian.Geometry.GaussBonnet.TotalCurvature
import Grassmannian.Paper.NoConjugate.HopfCurvature
import Grassmannian.Paper.NoConjugate.NonflatMetricInNeighborhood
public import Grassmannian.Geometry.Riemannian.Conformal

public noncomputable section

open Filter MeasureTheory Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces

universe u v

/-- Lemma 5.3. Relative interior of the no-conjugate-points locus in the
conformal class forces negative Euler characteristic. -/
theorem euler_neg_of_conformalInterior
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M)
    (hg : (⟨g, g.mem_conformalClass_self⟩ : g.conformalClass) ∈
      interior {h : g.conformalClass | NoConjugatePoints h.val}) :
    surfaceEuler B M < 0 := by
  by_contra! hχ
  have hcurv (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
      ∀ x : M, g.scalarCurvature x / 2 = 0 := by
    obtain ⟨hnonpos, hflat⟩ := Grassmannian.Surfaces.hopfCurvature g hg
    apply hflat (le_antisymm hnonpos ?_)
    rw [Grassmannian.Surfaces.gaussBonnet]
    have hχReal : 0 ≤ (surfaceEuler B M : ℝ) := by exact_mod_cast hχ
    exact mul_nonneg (mul_nonneg (by norm_num) Real.pi_nonneg) hχReal
  have hgFlat := hcurv g (interior_subset hg)
  have ho : IsOpen (interior {h : g.conformalClass | NoConjugatePoints h.val}) :=
    isOpen_interior
  obtain ⟨U, hU, hsub⟩ := isOpen_induced_iff.mp ho
  have hgU : g ∈ U := by
    change (⟨g, g.mem_conformalClass_self⟩ : g.conformalClass) ∈ Subtype.val ⁻¹' U
    rwa [hsub]
  obtain ⟨h, hhU, hh, x, hx⟩ :=
    existsNonflatConformalMetricInNeighborhood g hgFlat U (hU.mem_nhds hgU)
  have hh' : (⟨h, hh⟩ : g.conformalClass) ∈
      interior {k : g.conformalClass | NoConjugatePoints k.val} := hsub ▸ hhU
  exact hx (hcurv h (interior_subset hh') x)

end Grassmannian.Surfaces
