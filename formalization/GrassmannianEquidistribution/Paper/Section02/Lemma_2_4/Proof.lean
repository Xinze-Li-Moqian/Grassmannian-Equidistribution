module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Proof
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.IndexForm.Scalar

/-!
# The obstruction in `lem:positive-jacobi` for actual conjugate directions

The identity itself is `Microlocal.index_eq_of_positive_jacobi`.
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open MeasureTheory ContMDiffRiemannianMetric

variable [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

theorem no_positive_jacobi [Fact (Module.finrank ℝ B = 2)] (hm : External.MorseIndex B M)
    {z : g.Sphere} (hz : g.conjugateDirection z) {j : ℝ → ℝ}
    (hj : ContDiff ℝ 2 j)
    (he : ∀ t, deriv (deriv j) t = -(g.scalarCurvature (g.base (g.flow t z)) / 2) * j t) :
    ¬ ∀ t, 0 < j t := by
  intro hp
  obtain ⟨b,hb,hs,h⟩ := (g.conjugateDirection_iff_negativeIndex hm z).mp hz
  unfold normalIndex at h
  rw [Microlocal.index_eq_of_positive_jacobi hj hp he (hb.of_le (by simp)) hs] at h
  exact h.not_ge (integral_nonneg fun _ ↦ mul_nonneg (sq_nonneg _) (sq_nonneg _))

end GrassmannianEquidistribution.SmoothMetric
