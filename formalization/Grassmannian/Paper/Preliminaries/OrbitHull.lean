module

public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital

/-! The weakly closed convex hull of symmetrized probabilities of primitive
closed geodesics. Finite mixtures use strictly positive weights, since zero
coefficients may be omitted. -/

@[expose] public noncomputable section

open MeasureTheory Set
open scoped ContDiff Manifold Grassmannian.SmoothMetric

namespace Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

/-- The finite convex combinations of the permitted symmetrized orbital probabilities. -/
def orbitMixtures (permitted : g.flow.PeriodicTrajectory → Prop) : Set (ProbabilityMeasure g.Sphere) :=
  {m | ∃ (n : ℕ) (γ : Fin (n + 1) → g.flow.PeriodicTrajectory) (a : Fin (n + 1) → ℝ)
      (ha : ∀ i, 0 < a i),
    (∀ i, permitted (γ i)) ∧
      m = weightedProbability Finset.univ a (fun i _ ↦ (ha i).le)
        (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty)
        (fun i ↦ symmetrizedOrbit g.reverse (γ i))}

/-- The manuscript's orbital hull `ℋ_g`. -/
def orbitHull : Set (ProbabilityMeasure g.Sphere) :=
  closure (g.orbitMixtures fun γ ↦ γ.period = γ.primitive.period)

end Grassmannian.SmoothMetric
