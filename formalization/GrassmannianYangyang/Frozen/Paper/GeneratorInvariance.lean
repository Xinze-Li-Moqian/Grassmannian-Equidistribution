module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import TauCeti.Dynamics.Flow.Conjugacy
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.GeneratorInvariance

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`lem:closed-graph`, `eq:invariance-limit`), infinitesimal
invariance criterion for finite Borel measures on the unit tangent bundle
and passage to weak limits under uniform convergence of generators on smooth
tests. Smooth tests are restrictions of `C^∞` real functions on the tangent
bundle. -/
theorem generatorInvariance
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (r g : SmoothMetric B M) :
    (∀ (ν : FiniteMeasure (UnitSphere g)),
      (∀ (t : ℝ), ν.map (geodesicFlow g t) = ν) ↔
        ∀ (F : TangentBundle 𝓘(ℝ, B) M → ℝ),
          ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
          ∫ z : UnitSphere g, deriv (fun t : ℝ ↦ F (geodesicFlow g t z).val) 0
            ∂(ν : Measure (UnitSphere g)) = 0) ∧
    (∀ (ν : ℕ → FiniteMeasure (UnitSphere r)) (ν₀ : FiniteMeasure (UnitSphere r))
        (X : ℕ → (UnitSphere r → ℝ) → (UnitSphere r → ℝ)),
      Tendsto ν atTop (𝓝 ν₀) →
      (∀ (n : ℕ) (F : TangentBundle 𝓘(ℝ, B) M → ℝ),
        ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
        Integrable (X n (fun w : UnitSphere r ↦ F w.val)) (ν n : Measure (UnitSphere r)) ∧
        ∫ z : UnitSphere r, X n (fun w : UnitSphere r ↦ F w.val) z
          ∂(ν n : Measure (UnitSphere r)) = 0) →
      (∀ (F : TangentBundle 𝓘(ℝ, B) M → ℝ),
        ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
        TendstoUniformly (fun n : ℕ ↦ X n (fun w : UnitSphere r ↦ F w.val))
          (fun z : UnitSphere r ↦
            deriv (fun t : ℝ ↦
              F ((radial g r).conjFlow (geodesicFlow g) t z).val) 0) atTop) →
      ∀ (t : ℝ), ν₀.map ((radial g r).conjFlow (geodesicFlow g) t) = ν₀) :=
  Provider.generatorInvariance r g

end GrassmannianYangyang
