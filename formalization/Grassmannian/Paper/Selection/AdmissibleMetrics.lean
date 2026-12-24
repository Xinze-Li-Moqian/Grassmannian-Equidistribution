module

public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.Geometry.Riemannian.Conformal
public import Grassmannian.Paper.Preliminaries.ReturnGeometry

/-! The strict single-test conditions and their countable intersection from
Definition 3.6. -/

@[expose] public noncomputable section

open MeasureTheory Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

local notation "Tests" => C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯

/-- A primitive nondegenerate orbit witnesses the strict lower arclength bound. -/
def testAdmissible (f : Tests) (ε : ℝ) : Set (SmoothMetric B M) :=
  {g | ∃ γ : g.flow.PeriodicTrajectory, γ.period = γ.primitive.period ∧
      g.NondegenerateReturn γ.point γ.period ∧
      (∫ x, f x ∂(g.areaProbability : Measure M)) - ε <
        (∫ t in (0 : ℝ)..γ.period, f (g.base (g.flow t γ.point))) / γ.period}

/-- The generic admissibility conditions for a fixed countable dense family of tests. -/
def admissibleMetrics (f : ℕ → Tests) : Set (SmoothMetric B M) :=
  ⋂ j : ℕ, ⋂ n : ℕ, testAdmissible (f j) (1 / ((n : ℝ) + 1))

end Grassmannian.Surfaces.Alternative
