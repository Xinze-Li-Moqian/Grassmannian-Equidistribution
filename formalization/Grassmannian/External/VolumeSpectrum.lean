module

public import Grassmannian.Geometry.Liouville.Probability
public import TauCeti.Dynamics.Flow.ClosedOrbit
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology

/-!
# Surface volume spectrum

The interface records the three cited conclusions on a common spectrum.
The abstract existence statement stands for the mod-two sweepout definition and
the cited results. The continuity field can be derived independently from a
future construction of the sweepouts and their mass functional.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Module Set
open scoped ContDiff Manifold NNReal TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces

open Bundle.ContMDiffRiemannianMetric

universe u v

section Surface

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

/-- The geometric trace identifies changes of mark and traversal direction. -/
def geodesicTrace [CompactSpace M] [T2Space M] (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) : Set M :=
  range fun t : ℝ ↦ g.base (g.flow t γ.point)

/-- CM23, Lemma 2.4, continuity on smooth metrics with the chart C⁰ topology. -/
def WidthContinuity (width : ℕ → SmoothMetric B M → ℝ) : Prop :=
  ∀ p : ℕ, 0 < p →
    @Continuous _ _ (chartCkTopology (I := 𝓘(ℝ, B)) (M := M) 0) _ (width p)

variable [CompactSpace M] [T2Space M]

/-- CM23, Theorem 1.2, a positive integer sum of primitive lengths. -/
def WidthRealization (width : ℕ → SmoothMetric B M → ℝ) : Prop :=
  ∀ (p : ℕ), 0 < p → ∀ g : SmoothMetric B M,
    ∃ (n : ℕ) (m : Fin n → ℕ) (γ : Fin n → g.flow.PeriodicTrajectory),
      0 < n ∧ (∀ i, 0 < m i) ∧ (∀ i, (γ i).period = (γ i).primitive.period) ∧
      Function.Injective (fun i ↦ geodesicTrace g (γ i)) ∧
      (∑ i, (m i : ℝ) * (γ i).period) = width p g

variable [MeasurableSpace M] [BorelSpace M]

/-- LMN18, Theorem 1.1, the Weyl limit in dimension two. -/
def WidthWeylLaw (width : ℕ → SmoothMetric B M → ℝ) (c : ℝ) : Prop :=
  ∀ g : SmoothMetric B M, Tendsto
    (fun p : ℕ ↦ width p g / √((p : ℝ) * (g.area.mass : ℝ))) atTop (𝓝 c)

/-- All three assertions concern the same width function. -/
structure SurfaceVolumeSpectrum (B : Type u) (M : Type v)
    [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] (c : ℝ) where
  width : ℕ → SmoothMetric B M → ℝ
  continuity : WidthContinuity width
  realization : WidthRealization width
  weylLaw : WidthWeylLaw width c

end Surface

/-- The volume spectrum exists on every closed connected surface, with
one positive Weyl constant for all surfaces and metrics. -/
theorem externalVolumeSpectrum :
    ∃ c : ℝ, 0 < c ∧ ∀ (B : Type u) (M : Type v)
      [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)] [TopologicalSpace M] [ChartedSpace B M]
      [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
      [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M],
      Nonempty (SurfaceVolumeSpectrum B M c) := by
  sorry

end Grassmannian.Surfaces
