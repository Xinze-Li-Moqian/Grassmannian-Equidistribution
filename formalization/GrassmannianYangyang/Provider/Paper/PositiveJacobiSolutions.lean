module

public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
import GrassmannianYangyang.Frozen.Paper.ConjugateDirectionIffNegativeIndex
import GrassmannianYangyang.Frozen.Paper.PositiveJacobiIndex

@[expose] public noncomputable section

open Bundle MeasureTheory ContMDiffRiemannianMetric
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v

/-- Use the positive-square identity and the complete-line index criterion
to exclude conjugate times along an orbit with a positive Jacobi solution. -/
theorem positiveJacobiSolutions
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (z : UnitSphere g) (j : ℝ → ℝ)
    (smooth : ContDiff ℝ 2 j) (positive : ∀ (t : ℝ), 0 < j t)
    (jacobi : ∀ (t : ℝ), deriv (deriv j) t =
      -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t) :
    (∀ (b : ℝ → ℝ), ContDiff ℝ ∞ b → HasCompactSupport b →
      normalIndex g z b = ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2) ∧
    ¬HasConjugatePoints g (fun t : ℝ ↦ baseProjection g (geodesicFlow g t z)) := by
  have hsquare := _root_.GrassmannianYangyang.normalIndex_eq_of_positive_jacobi
    g z j smooth positive jacobi
  refine ⟨hsquare, ?_⟩
  intro hconjugate
  obtain ⟨b, hb, hs, hn⟩ :=
    (_root_.GrassmannianYangyang.conjugateDirection_iff_negativeIndex g z).mp hconjugate
  rw [hsquare b hb hs] at hn
  exact hn.not_ge (integral_nonneg fun _ ↦ mul_nonneg (sq_nonneg _) (sq_nonneg _))

end GrassmannianYangyang.Provider
