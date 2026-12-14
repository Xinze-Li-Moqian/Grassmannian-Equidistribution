module

public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
import GrassmannianYangyang.Provider.Paper.LocalLiftConvergence

public noncomputable section

open Filter MeasureTheory
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Radial weak convergence below the cover gives convergence of the full local lifts
on compactly supported tests, including varying tests uniformly converging on a
common compact support. -/
theorem localLiftConvergence
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M) :
    let disk : Set ℂ := Metric.ball 0 1
    let X := disk × UnitSphere g
    ∀ (p : C(disk, M)) (hp : IsCoveringMap p)
      (μ : ∀ j : ℕ, FiniteMeasure (UnitSphere (gSeq j))) (ν : FiniteMeasure (UnitSphere g)),
      Tendsto (fun j : ℕ ↦ (μ j).map (radial (gSeq j) g)) atTop (𝓝 ν) →
      ∀ (lift : ∀ j : ℕ, Measure (disk × UnitSphere (gSeq j))) (limitLift : Measure X),
        (∀ j : ℕ, (endpointCurrent (gSeq j) p hp).1 (μ j) (lift j)) →
        (endpointCurrent g p hp).1 ν limitLift →
        let transport : ℕ → Measure X := fun j ↦
          (lift j).map (fun z ↦ (z.1, radial (gSeq j) g z.2))
        (∀ (f : X → ℝ), Continuous f → HasCompactSupport f →
          Tendsto (fun j : ℕ ↦ ∫ z, f z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift))) ∧
        (∀ K : Set X, IsCompact K →
          ∃ bound : NNReal, (∀ j : ℕ, transport j K ≤ bound) ∧ limitLift K ≤ bound) ∧
        (∀ (K : Set X) (fSeq : ℕ → X → ℝ) (f : X → ℝ),
          IsCompact K → Continuous f → tsupport f ⊆ K →
          (∀ j : ℕ, Continuous (fSeq j) ∧ tsupport (fSeq j) ⊆ K) →
          TendstoUniformlyOn fSeq f atTop K →
          Tendsto (fun j : ℕ ↦ ∫ z, fSeq j z ∂transport j) atTop (𝓝 (∫ z, f z ∂limitLift))) :=
  Provider.localLiftConvergence g gSeq

end GrassmannianYangyang
