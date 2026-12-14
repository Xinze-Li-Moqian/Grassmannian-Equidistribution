module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti TauCeti.Manifold Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
open scoped TauCeti
local notation "𝔻" => (Metric.ball (0 : ℂ) 1)
variable (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))
  (hs : SurjOn p 𝔻 univ)
include hp hs in

/-- Gelfert–Ruggiero, Section 6.1, items 2 and 3, for the Section 4 quotient. -/
theorem externalGRSpec
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
  (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
    ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    let stable := fun c b : ℝ → ℂ ↦ ∀ u : ℝ,
      Tendsto (fun t ↦ d (b u) (c t) - t) atTop (𝓝 (-u))
    let related := fun v w : S ↦
      (∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧ stable c b) ∧
      ∀ c b : ℝ → ℂ, lifts v c → lifts w b → stable c b →
        ∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C
    ∀ {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X) (q : C(S,X)),
      (Function.Surjective q ∧ (∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z)) ∧
      (∀ v w : S, q v = q w ↔ related v w)) →
      ∀ ε > (0 : ℝ), ∃ T > (0 : ℝ), ∀ n : ℕ, 2 ≤ n → ∀ (x : ℕ → X) (t : ℕ → ℝ),
        (∀ k : ℕ, k ≤ n → T ≤ t (k+1) - t k) →
        ∃ r : ℕ → ℝ, r 0 = 0 ∧ ∀ k : ℕ, k ≤ n →
          |r (k+1) - r k| < ε ∧
          ∃ (y : X) (τ : ℝ), 0 < τ ∧ ψ τ y = y ∧
            |τ - (t (k+1) - t 0)| ≤ ((k : ℝ) + 1) * ε ∧
            ∀ j : ℕ, j ≤ k → ∀ u ∈ Icc (t j) (t (j+1) - T),
              dist (ψ (u + r j) y) (ψ (u - t j) (x j)) < ε := by sorry

end GrassmannianYangyang
