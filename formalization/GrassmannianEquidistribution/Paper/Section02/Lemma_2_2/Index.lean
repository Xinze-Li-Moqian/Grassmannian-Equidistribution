module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Directions
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Proof

/-! # The identical compact negative variation on a lifted geodesic -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M
variable [CompactSpace M] [T2Space M]
variable (g : SmoothMetric B M)

local notation "gu" => metric g

theorem normalIndex (z : (gu).Sphere) (b : ℝ → ℝ) :
    (gu).normalIndex z b = g.normalIndex (sphereProjection g z) b := by
  have hsc (x : Mc) : (gu).scalarCurvature x = g.scalarCurvature (projection B M x) :=
    g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj
      (invertible B M) x
  unfold SmoothMetric.normalIndex
  apply integral_congr_ae
  filter_upwards with t
  rw [← sphereProjection_flow, hsc]
  rfl

theorem negativeIndex (z : (gu).Sphere) :
    (gu).negativeIndex z ↔ g.negativeIndex (sphereProjection g z) := by
  simp only [SmoothMetric.negativeIndex, normalIndex]

variable [Fact (finrank ℝ B = 2)]

theorem conjugateDirection (hm : External.MorseIndex B M)
    (hu : External.MorseIndex B Mc) (z : (gu).Sphere) :
    (gu).conjugateDirection z ↔ g.conjugateDirection (sphereProjection g z) := by
  rw [(gu).conjugateDirection_iff_negativeIndex hu, g.conjugateDirection_iff_negativeIndex hm,
    negativeIndex]

end GrassmannianEquidistribution.OrientationLift
