module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.ChangeAtlas
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Proof
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback

/-! # Preservation of conjugate points on the analytic model (`prop:density`) -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.ChangeAtlas

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M N : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ,B) ∞ M] [TopologicalSpace N] [ChartedSpace B N]
  [IsManifold 𝓘(ℝ,B) ∞ N]

local notation "IB" => 𝓘(ℝ,B)
open SmoothMetric UnitTangent
variable (Φ : M ≃ₘ^∞⟮𝓘(ℝ,B), 𝓘(ℝ,B)⟯ N) (h : SmoothMetric B N)

local notation "g" => (@id (SmoothMetric B M) (Φ.pullbackMetricHomeomorph ⊤ h))

local notation "F" => directions Φ h
variable [CompactSpace M] [T2Space M] [CompactSpace N] [T2Space N]

theorem normalIndex (z : (g).Sphere) (b : ℝ → ℝ) :
    (g).normalIndex z b = h.normalIndex (F z) b := by
  have hs : ContMDiff IB IB (∞ + 1) Φ := Φ.contMDiff.of_le (by simp)
  have hi (x : M) := Φ.isInvertible_mfderiv (x := x) (by simp)
  have hsc (x : M) : (g).scalarCurvature x = h.scalarCurvature (Φ x) := by
    rw [Diffeomorph.pullbackMetricHomeomorph_apply ⊤ Φ h hs (fun y ↦ (hi y).injective)]
    exact h.scalarCurvature_pullback_of_isInvertible hs hi x
  unfold SmoothMetric.normalIndex
  apply integral_congr_ae
  filter_upwards with t
  rw [← ChangeAtlas.flow, hsc]
  rfl

variable [Fact (finrank ℝ B = 2)]

theorem noConjugatePoints (hm : External.MorseIndex B M) (hn : External.MorseIndex B N) :
    (g).noConjugatePoints ↔ h.noConjugatePoints := by
  rw [(g).noConjugatePoints_iff_no_negative hm, h.noConjugatePoints_iff_no_negative hn,
    (bijective Φ h).surjective.forall]
  simp only [SmoothMetric.negativeIndex, ChangeAtlas.normalIndex]

end GrassmannianEquidistribution.ChangeAtlas
