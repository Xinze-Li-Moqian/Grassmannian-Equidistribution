module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.Represents
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.PeriodicIndex

@[expose] public noncomputable section

open Bundle CovariantDerivative TauCeti TauCeti.Manifold ContMDiffRiemannianMetric Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)

/-- Nonnegativity of the index for every smooth periodic normal field,
including a field expressed by two antiperiodic factors. -/
theorem periodicIndex (hg : NoConjugatePoints g) (γ : MarkedOrbit g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
    ∀ (σ : ℝ) (N : ∀ t : ℝ, TangentSpace IB (c t)) (y : ℝ → ℝ),
      (σ = -1 ∨ σ = 1) ∧
      ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t)) ∧
      (∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
        inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1) ∧
      (∀ t : ℝ, ∃ ht : c (t + γ.period) = c t, (ht ▸ N (t + γ.period)) = σ • N t) ∧
      ContDiff ℝ ∞ y ∧
      (∀ t : ℝ, y (t + γ.period) = σ * y t) →
      0 ≤ ∫ t in (0 : ℝ)..γ.period,
        (deriv y t) ^ 2 - g.scalarCurvature (c t) / 2 * y t ^ 2 :=
  Provider.periodicIndex g hg γ

end GrassmannianYangyang
