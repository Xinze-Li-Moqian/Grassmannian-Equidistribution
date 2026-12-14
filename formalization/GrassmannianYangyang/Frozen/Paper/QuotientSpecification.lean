module

public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import GrassmannianYangyang.Provider.Paper.QuotientSpecification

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
variable {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)
local notation "m₀" => (liouville g : Measure (UnitSphere g))
include hp hs in

/-- GE-S6-spec. Approximate each finite test list by one periodic law. -/
theorem quotientSpecification
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
  (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
    ∀ t : ℝ, 0 < t → 0 < j t * deriv j t))
    (q : C(S,X)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    let related := fun v w : S ↦ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
      (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧
      Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)
    (Function.Surjective q ∧ (∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z)) ∧
      (∀ v w : S, q v = q w ↔ related v w)) →
    ∀ {n : ℕ} (f : Fin n → C(X,ℝ)) (ε : ℝ), 0 < ε → ∃ x : X, ∃ T > 0, ψ T x = x ∧
      ∀ i : Fin n, |(∫ t in (0:ℝ)..T, f i (ψ t x))/T - ∫ z, f i (q z) ∂m₀| < ε :=
  Provider.quotientSpecification g p hp hs ψ hχ ho hf q

end GrassmannianYangyang
