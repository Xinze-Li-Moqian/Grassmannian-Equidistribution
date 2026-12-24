module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.MeasureTheory.Probability.Borel

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open Grassmannian.Surface Bundle TauCeti
open scoped ComplexConjugate
variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

local notation "m₀" => (liouville g : Measure (UnitSphere g))

local notation "Φ" => geodesicFlow g

/-- Bohr, Lefeuvre and Paternain (2024), Corollary 4.2. An invariant
distribution with smooth zeroth and first Fourier modes is smooth throughout
the conjugate region. Its singular support is closed and flow invariant. -/
theorem externalSingularSupport
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ (u : D) (a b : S → ℂ), IsDistribution o u → WeakFirstIntegral o u →
        SmoothTest o a → SmoothTest o b → HasMode o u 0 (functionPairing m₀ a) →
        HasMode o u 1 (functionPairing m₀ b) →
        let K := singularSupport o m₀ u
        IsClosed K ∧ (∀ t : ℝ, Φ t '' K = K) ∧ ∀ z : S, z ∈ K → ¬ HasConjugatePoints g (fun t ↦ baseProjection g (Φ t z)) := by sorry

end Grassmannian.Surfaces
